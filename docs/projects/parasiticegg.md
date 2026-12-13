title: Parasitic Egg Detection

description: ICIP 2022 Grand Challenge problem

Classifying parasitic eggs in degraded, low-quality microscope images, with methods light enough for resource-constrained clinics. This is the problem [Peft-Kit](peftkit.md) was built for: closing the gap between light architectures and the heavy models that top the leaderboards.

<p class="facts"><span>ICIP 2022 Grand Challenge</span><span>Chula-ParasitEgg-11</span><span>11,000 images</span><span>F1 0.983</span></p>

## Why it matters

About 24% of the world's population is infected with soil-transmitted helminths, parasitic worms that live in the gut and shed thousands of eggs at a time. Diagnosis still depends on a trained technician examining a stool sample under a microscope. It takes about 30 minutes per sample, has low sensitivity, and isn't practical on site. Automated detection could make routine screening possible where skilled technicians are scarce.

Convolutional networks already show strong potential here, but parasite eggs vary in shape and the images are often poor, so models need careful fine-tuning. And the best-performing models are large ensembles that small clinics can't run.

## Approach

<!-- vale off -->
<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 1054 102" style="min-width:843px;aspect-ratio:1054/102" role="img" aria-label="Parasitic egg pipeline"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="16" width="170" height="70" rx="8" class="db "/><text x="95.0" y="47.0" text-anchor="middle" class="dt">Chula-ParasitEgg-11</text><text x="95.0" y="65.0" text-anchor="middle" class="ds">11,000 images</text><line x1="182" y1="51.0" x2="223" y2="51.0" class="da" marker-end="url(#da)"/><rect x="226" y="16" width="170" height="70" rx="8" class="db "/><text x="311.0" y="47.0" text-anchor="middle" class="dt">Degradation</text><text x="311.0" y="65.0" text-anchor="middle" class="ds">crop, blur, noise, gamma</text><line x1="398" y1="51.0" x2="439" y2="51.0" class="da" marker-end="url(#da)"/><rect x="442" y="16" width="170" height="70" rx="8" class="db hl"/><text x="527.0" y="47.0" text-anchor="middle" class="dt">Features</text><text x="527.0" y="65.0" text-anchor="middle" class="ds">ResNet50 · then Peft-Kit</text><line x1="614" y1="51.0" x2="655" y2="51.0" class="da" marker-end="url(#da)"/><rect x="658" y="16" width="170" height="70" rx="8" class="db "/><text x="743.0" y="47.0" text-anchor="middle" class="dt">df-analyze</text><text x="743.0" y="65.0" text-anchor="middle" class="ds">NB, RF, SGD, LR, KNN…</text><line x1="830" y1="51.0" x2="871" y2="51.0" class="da" marker-end="url(#da)"/><rect x="874" y="16" width="170" height="70" rx="8" class="db "/><text x="959.0" y="47.0" text-anchor="middle" class="dt">Evaluation</text><text x="959.0" y="65.0" text-anchor="middle" class="ds">holdout + 5-fold CV</text></svg></div><figcaption>Both phases share the pipeline; only the feature extractor changes, from ResNet50 in phase 1 to a LoRA-tuned ViT in phase 2.</figcaption></figure>
<!-- vale on -->

1. **Phase 1:** extract image features with a ResNet50 model and run them through [df-analyze](https://github.com/stfxecutables/df-analyze), an automated machine learning tool that tests many classifiers.
2. **Phase 2:** fine-tune a Vision Transformer with Peft-Kit, then run the same df-analyze comparison.

## Method

### Dataset

[Chula-ParasitEgg-11](https://icip2022challenge.piclab.ai/dataset/) contains 11,000 microscope images of parasitic eggs from 11 classes with different shapes and textures, taken from fecal smear samples.

### Deliberately degraded images

The images were degraded on purpose, so that models trained on them would hold up on low-quality images from real clinics. Samples were examined by direct simple smear, fixed in 10% formalin and stored at 4 °C. Then:

| Step | Degradation |
|---|---|
| 1. Crop | Each side cropped by a random 0–30% |
| 2. Gaussian blur | Standard deviation between 0.0 and 3.0 |
| 3. Motion blur | On 10% of images, kernel size deviation 0.0–25.5, each colour channel separately |
| 4. Poisson noise | Adaptive lambda, adding −25 to +25 to the S channel in HSV colour space |
| 5. Contrast | Gamma correction with gamma between 0.5 and 2.0 |

### Modelling

All classification models were built with [df-analyze](https://github.com/stfxecutables/df-analyze), which runs a dataset against many algorithms (Naive Bayes, Random Forest, SGD, Logistic Regression, KNN and others) and evaluates each on a holdout set and with 5-fold cross-validation.

**Baseline.** Raw images through df-analyze with no preprocessing gave low recall, accuracy and F1 scores, which set the starting point.

**Phase 1.** Features from a ResNet50 model, passed to df-analyze, tested across several configurations.

**Phase 2.** Features from a Vision Transformer fine-tuned with [Peft-Kit](peftkit.md), passed to df-analyze the same way.

## Results

### Headline

The Peft-Kit approach, using LoRA on a Vision Transformer, reached an **F1 score of 0.983 and accuracy of 0.983**. It outperformed ResNet50 and Faster R-CNN baselines and came close to the top ICIP 2022 entries without their large ensembles or compute. Results held across 5-fold cross-validation and the holdout set.

### Phase by phase

| Phase | Model | Accuracy | F1 | AUROC |
|---|---|---:|---:|---:|
| 1 · ResNet50 features | ResNet50 baseline | 0.877 | | |
| 1 · ResNet50 features | Best configuration | 0.956 | | |
| 1 · ResNet50 features | SGD | 0.911 | 0.911 | 0.980 |
| 1 · ResNet50 features | Logistic Regression | 0.908 | 0.988 | 0.995 |
| 2 · Peft-Kit features | Logistic Regression | 0.987 | 0.987 | 0.997 |
| 2 · Peft-Kit features | Random Forest | 0.976 | | |
| Peft-Kit end to end | ViT + LoRA | 0.983 | 0.983 | |

In phase 2, Random Forest and KNN improved markedly and were consistent across configurations. AUROC values were the same on the holdout set and in 5-fold validation.

### Against the ICIP 2022 leaders

| Team | Approach | F1 | mIoU |
|---|---|---:|---:|
| NEGu (first place) | CBNetV2, a composite of FPN backbones, with pseudo-labelling | 0.995 | 0.942 |
| ZUSFTA (second place) | With pseudo-labelling | 0.989 | 0.932 |
| BAD crew | Ensemble of 5 models: Cascade R-CNN, GFL with FPN, HTC, HRNetV2, HTC X101 | 0.987 | 0.930 |

!!! note "Reading this comparison"
    The challenge was scored as object detection (finding and labelling each egg, measured by mIoU), while these results are image classification. The F1 scores show the approach is competitive, but the two are not a like-for-like ranking.

### What this shows

Training a small fraction of a ViT's parameters gave accuracy comparable to the challenge's top models, on deliberately degraded images, without large architectures or heavy compute. That makes it a realistic option for screening in low-resource settings.
