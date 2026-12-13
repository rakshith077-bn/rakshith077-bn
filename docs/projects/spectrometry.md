title: Mass Spectrometry

Identifying bacterial species from their MALDI-TOF mass spectra. Each species leaves a spectral fingerprint, but closely related species leave nearly identical ones. This project cleans the spectra, picks out the peaks that matter, and studies how taxonomic closeness makes some species hard to tell apart.

<p class="facts"><span>571 spectra</span><span>213 strains</span><span>1,300 features</span><span>Multi-label</span></p>

## The data

| | |
|---|---|
| Pure spectra | 571 spectra from 213 strains of 20 Gram-positive and 20 Gram-negative species |
| Features | 1,300 numeric intensity values per spectrum |
| Mixtures | 10 species pairs at varying taxonomic distance (same genus, different genera, different Gram type), each at 9 concentration ratios with 2 replicates: 360 spectra, plus 80 pure spectra |

Each species carries its strain and spectrum counts; for example *Bacillus cereus* (ID `BAC.CEU`) has 10 strains and 26 spectra.

## The questions

Published work mostly extends support vector machines, which are built for binary splits. This dataset is multi-label and high-dimensional, with spatial structure along the spectrum, so the project asked:

1. Do convolutional networks beat simpler approaches at labelling pure spectra, given that spectra have spatial dependencies?
2. Which evaluation measures and methods should be standard for large spectral data with spatial dependencies?

## Approach

<!-- vale off -->
<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 1180 102" style="min-width:944px;aspect-ratio:1180/102" role="img" aria-label="Spectrometry processing pipeline"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="16" width="160" height="70" rx="8" class="db "/><text x="90.0" y="47.0" text-anchor="middle" class="dt">Raw spectra</text><text x="90.0" y="65.0" text-anchor="middle" class="ds">571 × 1,300</text><line x1="172" y1="51.0" x2="207" y2="51.0" class="da" marker-end="url(#da)"/><rect x="210" y="16" width="160" height="70" rx="8" class="db "/><text x="290.0" y="47.0" text-anchor="middle" class="dt">Normalize</text><text x="290.0" y="65.0" text-anchor="middle" class="ds">divide by sum</text><line x1="372" y1="51.0" x2="407" y2="51.0" class="da" marker-end="url(#da)"/><rect x="410" y="16" width="160" height="70" rx="8" class="db "/><text x="490.0" y="47.0" text-anchor="middle" class="dt">Savitzky–Golay</text><text x="490.0" y="65.0" text-anchor="middle" class="ds">smooth, keep peaks</text><line x1="572" y1="51.0" x2="607" y2="51.0" class="da" marker-end="url(#da)"/><rect x="610" y="16" width="160" height="70" rx="8" class="db "/><text x="690.0" y="47.0" text-anchor="middle" class="dt">ALS baseline</text><text x="690.0" y="65.0" text-anchor="middle" class="ds">pybaselines</text><line x1="772" y1="51.0" x2="807" y2="51.0" class="da" marker-end="url(#da)"/><rect x="810" y="16" width="160" height="70" rx="8" class="db "/><text x="890.0" y="47.0" text-anchor="middle" class="dt">Peak picking</text><text x="890.0" y="65.0" text-anchor="middle" class="ds">intensity ≥ r</text><line x1="972" y1="51.0" x2="1007" y2="51.0" class="da" marker-end="url(#da)"/><rect x="1010" y="16" width="160" height="70" rx="8" class="db "/><text x="1090.0" y="47.0" text-anchor="middle" class="dt">Models</text><text x="1090.0" y="65.0" text-anchor="middle" class="ds">nested CV · LRAP</text></svg></div><figcaption>Each spectrum is normalized, smoothed, baseline-corrected and reduced to its peaks before any model sees it.</figcaption></figure>
<!-- vale on -->

- **Nested cross-validation** keeps the class distribution intact in every split, which matters for a small dataset, and prevents overfitting during hyperparameter tuning.
- **Ranking-based evaluation.** Some species are especially hard to predict, so the evaluation adds Hamming loss and micro and macro precision through label ranking average precision (LRAP), which scores how well each sample's labels are ranked.
- **Tree-based models** such as XGBoost and LightGBM, whose decision paths can be plotted to see how the model reaches an answer and tune it further.

## Preprocessing

Raw spectra vary widely in scale, and more than 30% of values are zero. Four steps turn them into comparable, low-noise inputs.

### 1. Normalization

Each spectrum is divided by its sum so spectra share a scale. A spectrum whose sum is zero would divide by zero, so its result is set to `NaN` and then replaced with 0. The spectrum stays consistent and no information is lost.

### 2. Smoothing: Savitzky–Golay filter

The filter fits successive low-order polynomials to windows of the spectrum. Unlike a moving average, it reduces noise while keeping features such as peak height. For points $(x_j, y_j)$, $j = 1 \ldots n$, each smoothed value is a weighted sum of its neighbours with $m$ convolution coefficients $C_i$:

$$
Y_{j} = \sum_{i=(1-m)/2}^{(m-1)/2} C_{i}\, y_{j+i}
$$

### 3. Baseline correction: asymmetric least squares

Peaks sit above the baseline and noise dips below it. Asymmetric least squares (ALS) penalizes positive deviations more than negative ones, so the fitted baseline follows the floor of the spectrum rather than its peaks. The [pybaselines](https://pybaselines.readthedocs.io) implementation repeats this for a set number of iterations, minimizing

$$
S = \sum_{i=1}^{N} w_{i}(y_{i} - z_{i})^{2} + \lambda \sum_{i=1}^{N-d} (\Delta^{d}z_{i})^{2}
$$

where $y_i$ is the observed intensity, $z_i$ the baseline at index $i$, and $w_i$ a weight that depends on which side of the baseline the point falls:

$$
w_{i} =
\begin{cases}
p & \text{if } y_{i} > z_{i} \\
1 - p & \text{if } y_{i} < z_{i}
\end{cases}
$$

The baseline is the solution of the linear system $(W + \lambda D_{d}^{T}D_{d})z = Wy$.

### 4. Peak picking

A peak is any value at or above an intensity threshold $r$. Choosing $r$ is a trade-off. A study of MALDI-TOF signal thresholds (*Impact of Adjusting the Minimum Signal-Intensity Threshold in MALDI-TOF MS: a Metrics-Based Overview*) found that the default of 600 arbitrary units excluded low-intensity peaks, and that lowering it to 3 increased detected peaks by 50–100% for organisms such as *Ewingella americana*. A lower threshold also picks up more noise; the study offset this with more laser shots, typically 2,000 to 10,000, whose ensemble averaging reduced random noise and improved the signal-to-noise ratio.

## Taxonomic proximity

The closer two species are taxonomically, the more alike their MALDI-TOF spectra, and the harder their combined fingerprints are to separate. Two cases show both ends.

### Hard to separate: *Bacillus cereus* and *B. thuringiensis*

Both belong to the genus *Bacillus* and are extremely close. Genetic evidence suggests *B. anthracis*, *B. cereus* and *B. thuringiensis* may be one species: the only established difference between *B. cereus* and *B. thuringiensis* is the genes for insecticidal toxins, usually carried on plasmids. If those plasmids are lost, *B. thuringiensis* can no longer be told apart from *B. cereus*.

### Easier: *Clostridium difficile* and *C. glycolicum*

Same genus, but distinct metabolic and protein profiles, so their spectra separate well.

### Binarization: *Shigella* and *E. coli*

Binarizing the most prominent peaks showed that the *Shigella* species (*S. boydii*, *S. flexneri*, *S. sonnei*) sit very close to *Escherichia coli*. Some *Shigella* strains are often treated as a variant of *Escherichia*, and the two share so many proteins that their spectral profiles overlap.

This matters clinically. *Shigella* is told apart from *E. coli* by pathogenicity, physiology (it doesn't ferment lactose or decarboxylate lysine) and serology, in four serogroups: A (*S. dysenteriae*, 12 serotypes), B (*S. flexneri*, 6), C (*S. boydii*, 18) and D (*S. sonnei*, 1). Yet 16S rRNA sequencing and MALDI-TOF MS can't separate them, and *Shigella*-like enteroinvasive *E. coli* causes the same dysentery. Because antimicrobial resistance changes with serogroup, correct identification decides the right treatment.

### Clustering the species

The species were clustered hierarchically with complete linkage over Euclidean distance. The distance between clusters $r$ and $s$, with centroids $\bar{x}_r, \bar{x}_s$ and sizes $n_r, n_s$, is

$$
d^2(r, s) = \frac{2 n_r n_s}{n_r + n_s} \lVert \bar{x}_r - \bar{x}_s \rVert_2^2
$$

The resulting dendrogram groups species by spectral similarity, and those groups track taxonomic proximity.
