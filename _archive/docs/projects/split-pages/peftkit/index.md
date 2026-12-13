title: Peft-Kit

<nav class="subnav"><a href="./" aria-current="page">Overview</a><a href="quickstart/">Quickstart</a><a href="how-it-works/">How it works</a></nav>

A lightweight command-line toolkit, written in Python, for fine-tuning Vision Transformers on image classification with LoRA (Low-Rank Adaptation). Instead of updating every weight in the model, it trains small adapter matrices, which cuts memory and compute while keeping accuracy close to much heavier models.

<p class="facts"><span>Python 3.10</span><span>PyTorch</span><span>google/vit-base-patch16-224</span><span>Lion optimizer</span></p>

## The pipeline

<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 1270 102" style="min-width:1016px;aspect-ratio:1270/102" role="img" aria-label="Peft-Kit pipeline from image folders to a trained model file"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="16" width="170" height="70" rx="8" class="db "/><text x="95.0" y="47.0" text-anchor="middle" class="dt">Image folders</text><text x="95.0" y="65.0" text-anchor="middle" class="ds">one folder per class</text><line x1="182" y1="51.0" x2="223" y2="51.0" class="da" marker-end="url(#da)"/><rect x="226" y="16" width="170" height="70" rx="8" class="db "/><text x="311.0" y="47.0" text-anchor="middle" class="dt">Patch + embed</text><text x="311.0" y="65.0" text-anchor="middle" class="ds">16 × 16 patches</text><line x1="398" y1="51.0" x2="439" y2="51.0" class="da" marker-end="url(#da)"/><rect x="442" y="16" width="170" height="70" rx="8" class="db "/><text x="527.0" y="47.0" text-anchor="middle" class="dt">ViT encoder</text><text x="527.0" y="65.0" text-anchor="middle" class="ds">pretrained, frozen</text><line x1="614" y1="51.0" x2="655" y2="51.0" class="da" marker-end="url(#da)"/><rect x="658" y="16" width="170" height="70" rx="8" class="db hl"/><text x="743.0" y="47.0" text-anchor="middle" class="dt">LoRA adapters</text><text x="743.0" y="65.0" text-anchor="middle" class="ds">the only trained weights</text><line x1="830" y1="51.0" x2="871" y2="51.0" class="da" marker-end="url(#da)"/><rect x="874" y="16" width="170" height="70" rx="8" class="db "/><text x="959.0" y="47.0" text-anchor="middle" class="dt">Classifier head</text><text x="959.0" y="65.0" text-anchor="middle" class="ds">one output per class</text><line x1="1046" y1="51.0" x2="1087" y2="51.0" class="da" marker-end="url(#da)"/><rect x="1090" y="16" width="170" height="70" rx="8" class="db "/><text x="1175.0" y="47.0" text-anchor="middle" class="dt">model.pth</text><text x="1175.0" y="65.0" text-anchor="middle" class="ds">+ extracted features</text></svg></div><figcaption>Only the LoRA adapters (highlighted) and the classifier head learn; the pretrained Vision Transformer stays frozen.</figcaption></figure>

## Results

On the [Chula-ParasitEgg-11](../parasiticegg/index.md) dataset of degraded microscope images, Peft-Kit reached an **F1 score of 0.983 and accuracy of 0.983**, outperforming ResNet50 and Faster R-CNN baselines and landing near the top entries of the ICIP 2022 challenge without their large ensembles. Validated with 5-fold cross-validation and a holdout set. [Full results and caveats](../parasiticegg/results.md).

## Features

- Fine-tunes `google/vit-base-patch16-224` with LoRA adapters, keeping the pretrained weights frozen.
- Uses the GPU for data loading, training and evaluation when one is available.
- Supports the Lion optimizer.
- Exports the trained model as a `.pth` file, and extracts features from it for downstream classifiers.

## Limitations

- **Training time grows with dataset size,** and the number of epochs is set by hand, so long runs can overfit.
- **Python version:** PyTorch dependencies conflict with Python 3.11 and 3.12 or later. Use Python 3.10.
- **Interpretability:** Vision Transformers are hard to explain. Peft-Kit doesn't yet show why the model made a prediction.

## Roadmap

- Support for tabular datasets.
- Hyperparameter search, to find efficient settings automatically.
- Gradient accumulation, for training large batches in limited memory.
- Faster training in resource-constrained environments.
- Built-in accuracy, precision, recall and F1 reporting.

Next: [Quickstart](quickstart.md) · [How it works](how-it-works.md)
