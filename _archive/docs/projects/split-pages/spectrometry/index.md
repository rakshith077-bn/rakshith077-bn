title: Mass Spectrometry

<nav class="subnav"><a href="./" aria-current="page">Overview</a><a href="preprocessing/">Preprocessing</a><a href="taxonomy/">Taxonomic proximity</a></nav>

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

<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 1180 102" style="min-width:944px;aspect-ratio:1180/102" role="img" aria-label="Spectrometry processing pipeline"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="16" width="160" height="70" rx="8" class="db "/><text x="90.0" y="47.0" text-anchor="middle" class="dt">Raw spectra</text><text x="90.0" y="65.0" text-anchor="middle" class="ds">571 × 1,300</text><line x1="172" y1="51.0" x2="207" y2="51.0" class="da" marker-end="url(#da)"/><rect x="210" y="16" width="160" height="70" rx="8" class="db "/><text x="290.0" y="47.0" text-anchor="middle" class="dt">Normalize</text><text x="290.0" y="65.0" text-anchor="middle" class="ds">divide by sum</text><line x1="372" y1="51.0" x2="407" y2="51.0" class="da" marker-end="url(#da)"/><rect x="410" y="16" width="160" height="70" rx="8" class="db "/><text x="490.0" y="47.0" text-anchor="middle" class="dt">Savitzky–Golay</text><text x="490.0" y="65.0" text-anchor="middle" class="ds">smooth, keep peaks</text><line x1="572" y1="51.0" x2="607" y2="51.0" class="da" marker-end="url(#da)"/><rect x="610" y="16" width="160" height="70" rx="8" class="db "/><text x="690.0" y="47.0" text-anchor="middle" class="dt">ALS baseline</text><text x="690.0" y="65.0" text-anchor="middle" class="ds">pybaselines</text><line x1="772" y1="51.0" x2="807" y2="51.0" class="da" marker-end="url(#da)"/><rect x="810" y="16" width="160" height="70" rx="8" class="db "/><text x="890.0" y="47.0" text-anchor="middle" class="dt">Peak picking</text><text x="890.0" y="65.0" text-anchor="middle" class="ds">intensity ≥ r</text><line x1="972" y1="51.0" x2="1007" y2="51.0" class="da" marker-end="url(#da)"/><rect x="1010" y="16" width="160" height="70" rx="8" class="db "/><text x="1090.0" y="47.0" text-anchor="middle" class="dt">Models</text><text x="1090.0" y="65.0" text-anchor="middle" class="ds">nested CV · LRAP</text></svg></div><figcaption>Each spectrum is normalized, smoothed, baseline-corrected and reduced to its peaks before any model sees it.</figcaption></figure>

- **Nested cross-validation** keeps the class distribution intact in every split, which matters for a small dataset, and prevents overfitting during hyperparameter tuning.
- **Ranking-based evaluation.** Some species are especially hard to predict, so the evaluation adds Hamming loss and micro and macro precision through label ranking average precision (LRAP), which scores how well each sample's labels are ranked.
- **Tree-based models** such as XGBoost and LightGBM, whose decision paths can be plotted to see how the model reaches an answer and tune it further.

Details: [Preprocessing](preprocessing.md) · [Taxonomic proximity](taxonomy.md)
