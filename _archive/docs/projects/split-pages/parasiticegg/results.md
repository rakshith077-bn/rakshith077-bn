title: Results

<nav class="subnav"><a href="../">Overview</a><a href="../method/">Method</a><a href="../results/" aria-current="page">Results</a></nav>

## Headline

The Peft-Kit approach, using LoRA on a Vision Transformer, reached an **F1 score of 0.983 and accuracy of 0.983**. It outperformed ResNet50 and Faster R-CNN baselines and came close to the top ICIP 2022 entries without their large ensembles or compute. Results held across 5-fold cross-validation and the holdout set.

## Phase by phase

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

## Against the ICIP 2022 leaders

| Team | Approach | F1 | mIoU |
|---|---|---:|---:|
| NEGu (1st) | CBNetV2, a composite of FPN backbones, with pseudo-labelling | 0.995 | 0.942 |
| ZUSFTA (2nd) | With pseudo-labelling | 0.989 | 0.932 |
| BAD crew | Ensemble of 5 models: Cascade R-CNN, GFL with FPN, HTC, HRNetV2, HTC X101 | 0.987 | 0.930 |

!!! note "Reading this comparison"
    The challenge was scored as object detection (finding and labelling each egg, measured by mIoU), while these results are image classification. The F1 scores show the approach is competitive, but the two are not a like-for-like ranking.

## What this shows

Training a small fraction of a ViT's parameters gave accuracy comparable to the challenge's top models, on deliberately degraded images, without large architectures or heavy compute. That makes it a realistic option for screening in low-resource settings.
