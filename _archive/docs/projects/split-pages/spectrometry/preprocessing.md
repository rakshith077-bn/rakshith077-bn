title: Preprocessing

<nav class="subnav"><a href="../">Overview</a><a href="../preprocessing/" aria-current="page">Preprocessing</a><a href="../taxonomy/">Taxonomic proximity</a></nav>

Raw spectra vary widely in scale, and more than 30% of values are zero. Four steps turn them into comparable, low-noise inputs.

## 1. Normalization

Each spectrum is divided by its sum so spectra share a scale. A spectrum whose sum is zero would divide by zero, so its result is set to `NaN` and then replaced with 0. The spectrum stays consistent and no information is lost.

## 2. Smoothing: Savitzky–Golay filter

The filter fits successive low-order polynomials to windows of the spectrum. Unlike a moving average, it reduces noise while keeping features such as peak height. For points $(x_j, y_j)$, $j = 1 \ldots n$, each smoothed value is a weighted sum of its neighbours with $m$ convolution coefficients $C_i$:

$$
Y_{j} = \sum_{i=(1-m)/2}^{(m-1)/2} C_{i}\, y_{j+i}
$$

## 3. Baseline correction: asymmetric least squares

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

## 4. Peak picking

A peak is any value at or above an intensity threshold $r$. Choosing $r$ is a trade-off. A study of MALDI-TOF signal thresholds (*Impact of Adjusting the Minimum Signal-Intensity Threshold in MALDI-TOF MS: a Metrics-Based Overview*) found that the default of 600 arbitrary units excluded low-intensity peaks, and that lowering it to 3 increased detected peaks by 50–100% for organisms such as *Ewingella americana*. A lower threshold also picks up more noise; the study offset this with more laser shots, typically 2,000 to 10,000, whose ensemble averaging reduced random noise and improved the signal-to-noise ratio.
