title: Method

<nav class="subnav"><a href="../">Overview</a><a href="../method/" aria-current="page">Method</a><a href="../results/">Results</a></nav>

## Dataset

[Chula-ParasitEgg-11](https://icip2022challenge.piclab.ai/dataset/) contains 11,000 microscope images of parasitic eggs from 11 classes with different shapes and textures, taken from fecal smear samples.

## Deliberately degraded images

The images were degraded on purpose, so that models trained on them would hold up on low-quality images from real clinics. Samples were examined by direct simple smear, fixed in 10% formalin and stored at 4 °C. Then:

| Step | Degradation |
|---|---|
| 1. Crop | Each side cropped by a random 0–30% |
| 2. Gaussian blur | Standard deviation between 0.0 and 3.0 |
| 3. Motion blur | On 10% of images, kernel size deviation 0.0–25.5, each colour channel separately |
| 4. Poisson noise | Adaptive lambda, adding −25 to +25 to the S channel in HSV colour space |
| 5. Contrast | Gamma correction with gamma between 0.5 and 2.0 |

## Modelling

All classification models were built with [df-analyze](https://github.com/stfxecutables/df-analyze), which runs a dataset against many algorithms (Naive Bayes, Random Forest, SGD, Logistic Regression, KNN and others) and evaluates each on a holdout set and with 5-fold cross-validation.

**Baseline.** Raw images through df-analyze with no preprocessing gave low recall, accuracy and F1 scores, which set the starting point.

**Phase 1.** Features from a ResNet50 model, passed to df-analyze, tested across several configurations.

**Phase 2.** Features from a Vision Transformer fine-tuned with [Peft-Kit](../peftkit/index.md), passed to df-analyze the same way.
