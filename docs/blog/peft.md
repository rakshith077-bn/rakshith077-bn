title: Fine-tuning a Vision Transformer when you can't afford to

Large models win benchmarks. The teams at the top of the ICIP 2022 parasitic egg challenge used ensembles of five detection models and composite backbones. A clinic that needs to screen stool samples doesn't have that hardware, and neither did I. So the question I set out to answer was simple: how close can a small training budget get?

## The problem

The [Chula-ParasitEgg-11](../projects/parasiticegg.md) dataset has 11,000 microscope images of parasite eggs, deliberately degraded with blur, noise, cropping and contrast changes so that models trained on it survive real-world image quality. A ResNet50 feature extractor got me to 0.877 accuracy, and tuning its configuration to 0.956. Good, but the leaders were near 0.99 F1.

Vision Transformers were the obvious next step. They are also expensive: ViT-Base has about 86 million parameters, and fine-tuning all of them needs memory I didn't have.

## The idea: train the update, not the model

Parameter-efficient fine-tuning (PEFT) starts from an observation about what fine-tuning actually changes. When you adapt a pretrained model to a new task, the change to each weight matrix, $\Delta W$, tends to be low-rank. LoRA (Low-Rank Adaptation) exploits that by writing the update as two thin matrices:

$$
W = W_0 + BA
$$

The pretrained $W_0$ stays frozen and only $B$ and $A$ train. For a 768 × 768 matrix at rank 8, that is about 2% of the values. The model keeps everything it learned during pretraining, and the task-specific part becomes a small, cheap adapter.

## Building Peft-Kit

I wrapped this into [Peft-Kit](../projects/peftkit.md), a command-line toolkit, so the method would be reusable rather than buried in a notebook. Today it is one command:

```bash
peftkit train --data-path flower_photos --num-epochs 10 --output peftkit_model
peftkit predict photo.jpg --model-dir peftkit_model --top-k 3
```

It fine-tunes `google/vit-base-patch16-224` with LoRA on the query and value projections, uses the Lion optimizer to keep optimizer memory down, and trains about 0.35% of the model's parameters. The saved model is roughly 1 MB.

## What happened

The LoRA-tuned ViT reached **0.983 F1 and 0.983 accuracy**. Feeding its features to a logistic regression in df-analyze gave 0.987 accuracy and 0.997 AUROC, consistent across 5-fold cross-validation and the holdout set. That's within a few points of the challenge leaders, from a model that trains on modest hardware. ([Full results](../projects/parasiticegg.md#results))

One honest caveat: the challenge was scored as object detection, and my results are classification. The comparison shows the approach is competitive. It isn't a leaderboard placing.

## What I'd do next

- **Explain the predictions.** A ViT is a black box. For a diagnostic tool, showing which regions of the image drove a decision matters as much as accuracy.
- **Tune automatically.** Rank and learning rate are still set by hand. Early stopping on a validation set now guards against overfitting, but a search would find better settings.
- **Use less memory still,** with gradient accumulation, so larger batches fit on smaller GPUs and 8 GB laptops.

The main lesson: before reaching for a bigger model, check how much of the model actually needs to change.

*An earlier version of this post is on [Medium](https://medium.com/@rakshithbn/parameter-efficient-fine-tuning-of-vision-transformers-with-lora-for-image-classification-b87701a25b8f).*
