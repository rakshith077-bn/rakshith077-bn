title: Peft-Kit

Fine-tune Google's Vision Transformer on your own image folders with LoRA (Low-Rank Adaptation). Peft-Kit trains small adapter matrices instead of the whole model, so only about 0.35% of the parameters learn, and a fine-tuned model saves to roughly 1 MB.

<p class="facts"><span>Version 0.3.0</span><span>Python 3.10–3.12</span><span>google/vit-base-patch16-224</span><span>LoRA + Lion</span><span>50 tests</span><span>MIT licence</span><a href="https://github.com/rakshith077-bn/peft-kit">Source on GitHub</a></p>

## The pipeline

<!-- vale off -->
<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 1270 102" style="min-width:1016px;aspect-ratio:1270/102" role="img" aria-label="Peft-Kit pipeline from image folders to a saved model"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="16" width="170" height="70" rx="8" class="db "/><text x="95.0" y="47.0" text-anchor="middle" class="dt">Image folders</text><text x="95.0" y="65.0" text-anchor="middle" class="ds">one folder per class</text><line x1="182" y1="51.0" x2="223" y2="51.0" class="da" marker-end="url(#da)"/><rect x="226" y="16" width="170" height="70" rx="8" class="db "/><text x="311.0" y="47.0" text-anchor="middle" class="dt">Split 70/15/15</text><text x="311.0" y="65.0" text-anchor="middle" class="ds">stratified by class</text><line x1="398" y1="51.0" x2="439" y2="51.0" class="da" marker-end="url(#da)"/><rect x="442" y="16" width="170" height="70" rx="8" class="db "/><text x="527.0" y="47.0" text-anchor="middle" class="dt">ViT encoder</text><text x="527.0" y="65.0" text-anchor="middle" class="ds">pretrained, frozen</text><line x1="614" y1="51.0" x2="655" y2="51.0" class="da" marker-end="url(#da)"/><rect x="658" y="16" width="170" height="70" rx="8" class="db hl"/><text x="743.0" y="47.0" text-anchor="middle" class="dt">LoRA on query, value</text><text x="743.0" y="65.0" text-anchor="middle" class="ds">rank 8 · trained</text><line x1="830" y1="51.0" x2="871" y2="51.0" class="da" marker-end="url(#da)"/><rect x="874" y="16" width="170" height="70" rx="8" class="db "/><text x="959.0" y="47.0" text-anchor="middle" class="dt">Best epoch kept</text><text x="959.0" y="65.0" text-anchor="middle" class="ds">early stopping</text><line x1="1046" y1="51.0" x2="1087" y2="51.0" class="da" marker-end="url(#da)"/><rect x="1090" y="16" width="170" height="70" rx="8" class="db "/><text x="1175.0" y="47.0" text-anchor="middle" class="dt">peftkit_model/</text><text x="1175.0" y="65.0" text-anchor="middle" class="ds">about 1 MB</text></svg></div><figcaption>Only the LoRA adapters (highlighted) and the classifier head learn. The test split is scored once, at the end.</figcaption></figure>
<!-- vale on -->

## Features

- **One command, three jobs:** `peftkit train`, `peftkit predict` and `peftkit extract`.
- **Honest evaluation by default.** Data is split 70/15/15 into train, validation and test sets, stratified so every class appears in each. The test set is only used once, at the end, for per-class precision, recall and F1.
- **Keeps the best epoch.** The model is scored on the validation set after every epoch, the best weights are restored, and training stops early after `--patience` epochs without improvement.
- **Runs on whatever you have.** CUDA on NVIDIA, MPS on Apple Silicon, otherwise CPU. No extra packages.
- **Small, portable models.** Only the adapters and the classifier head are saved; the base ViT downloads from Hugging Face once and is cached.
- **Usable from Python** as well as the command line, through the `Predictor` class.

## Results

On the Chula-ParasitEgg-11 dataset of degraded microscope images, Peft-Kit reached an **F1 score of 0.983 and accuracy of 0.983**, close to the top entries of the ICIP 2022 challenge without their large ensembles. These results come from the research version of Peft-Kit, before the 0.2 and 0.3 rewrites. See [Parasitic Egg Detection](parasiticegg.md#results) for the full numbers and caveats.

## Quickstart

### Install

```bash
git clone https://github.com/rakshith077-bn/peft-kit.git
cd peft-kit
python3 -m venv venv
source venv/bin/activate
./install.sh         # pinned dependencies + Peft-Kit itself
```

Or install by hand: `pip install -r requirements.txt && pip install -e ".[dev]"`.

### Arrange your data

One folder per class; folder names become class names. At least 2 classes are needed, and non-image files such as `.DS_Store` are ignored.

```text
dataset_path/
├── class1/
│   ├── img001.jpg
│   └── ...
├── class2/
└── ...
```

To try it quickly, download [TF Flowers](https://storage.googleapis.com/download.tensorflow.org/example_images/flower_photos.tgz) (3,670 images, 5 classes) and extract it; it already uses this layout.

### Train

```bash
peftkit train --data-path flower_photos --num-epochs 10 --output peftkit_model
```

| Option | Default | What it does |
|---|---:|---|
| `--num-epochs` | 10 | Maximum epochs |
| `--batch-size` | 16 | Images per step |
| `--lr` | 1e-4 | Peak learning rate for Lion |
| `--lora-r` | 8 | LoRA rank; alpha is set to twice the rank |
| `--patience` | 3 | Epochs without validation improvement before stopping |
| `--val-size`, `--test-size` | 0.15 each | Held-out fractions |
| `--no-augment` | off | Turns off crop, flip and colour augmentation. Use it for text or digits, where a flip changes the meaning |
| `--seed` | 42 | Seed for splits, augmentation and initialization |

!!! warning "Memory on 8 GB machines"
    On base M1 Macs and other 8 GB machines, keep `--batch-size` at 16 or below. Larger batches push the system into swap and training becomes more than 10× slower. For reference, TF Flowers trains at about 4–5 minutes per epoch on an M1 at batch size 16.

### Predict

```bash
peftkit predict photo.jpg more_photos/ --model-dir peftkit_model --top-k 3
peftkit predict photo.jpg --json
```

From Python:

```python
from peftkit.predict import Predictor

predictor = Predictor("peftkit_model")
predictor.predict(["photo.jpg"], top_k=3)
# [[{"label": "roses", "confidence": 0.97}, ...]]
```

### Export scores

```bash
peftkit extract --data-path flower_photos --model-dir peftkit_model --output scores.csv
```

One row per image: the model's raw score (logit) for each class, one column per class, plus a `label` column with the image's folder name. Useful as input to other classifiers.

### What gets saved

| File in `--output` | Contents |
|---|---|
| `adapter_model.safetensors` | Trained LoRA adapters and classifier head |
| `adapter_config.json` | LoRA settings |
| `peftkit.json` | Class names, base model, hyperparameters, training history and test metrics |

## How it works

### Vision Transformers see images as patches

A Vision Transformer (ViT) splits each image into 16 × 16 pixel patches, turns each patch into an embedding, and uses a transformer encoder to model how the patches relate. ViT-Base has about 86 million parameters. Fine-tuning all of them needs memory and compute that a small lab or a laptop doesn't have.

### LoRA trains a small update instead

Fine-tuning changes a weight matrix $W_0$ by an update $\Delta W$. LoRA approximates that update with two thin matrices:

$$
W = W_0 + \Delta W = W_0 + BA, \qquad B \in \mathbb{R}^{d \times r},\; A \in \mathbb{R}^{r \times k},\; r \ll \min(d, k)
$$

$W_0$ stays frozen; only $A$ and $B$ train. At Peft-Kit's default rank of 8, each adapted 768 × 768 matrix trains 12,288 values instead of 589,824. Across the model, the adapters plus the classifier head come to about 0.35% of all parameters.

<!-- vale off -->
<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 802 190" style="min-width:641px;aspect-ratio:802/190" role="img" aria-label="LoRA adds a trainable low-rank path beside the frozen weight matrix"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="40" width="150" height="90" rx="8" class="db "/><text x="85.0" y="81.0" text-anchor="middle" class="dt">Input x</text><text x="85.0" y="99.0" text-anchor="middle" class="ds">d = 768</text><line x1="162" y1="85" x2="238" y2="40" class="da" marker-end="url(#da)"/><line x1="162" y1="85" x2="238" y2="140" class="da" marker-end="url(#da)"/><rect x="240" y="10" width="200" height="64" rx="8" class="db "/><text x="340.0" y="38.0" text-anchor="middle" class="dt">W₀  (768 × 768)</text><text x="340.0" y="56.0" text-anchor="middle" class="ds">frozen</text><rect x="240" y="108" width="90" height="64" rx="8" class="db hl"/><text x="285.0" y="136.0" text-anchor="middle" class="dt">A</text><text x="285.0" y="154.0" text-anchor="middle" class="ds">r × 768</text><line x1="332" y1="140" x2="348" y2="140" class="da" marker-end="url(#da)"/><rect x="350" y="108" width="90" height="64" rx="8" class="db hl"/><text x="395.0" y="136.0" text-anchor="middle" class="dt">B</text><text x="395.0" y="154.0" text-anchor="middle" class="ds">768 × r</text><line x1="442" y1="42" x2="528" y2="78" class="da" marker-end="url(#da)"/><line x1="442" y1="140" x2="528" y2="100" class="da" marker-end="url(#da)"/><circle cx="548" cy="88" r="18" class="db"/><text x="548" y="94" text-anchor="middle" class="dt">+</text><line x1="568" y1="88" x2="640" y2="88" class="da" marker-end="url(#da)"/><rect x="642" y="56" width="150" height="64" rx="8" class="db "/><text x="717.0" y="84.0" text-anchor="middle" class="dt">Output h</text><text x="717.0" y="102.0" text-anchor="middle" class="ds">W₀x + BAx</text></svg></div><figcaption>The frozen path (W₀) and the trainable low-rank path (B·A, highlighted) are added together. Only A and B change during training.</figcaption></figure>
<!-- vale on -->

### Design choices

| Choice | Why |
|---|---|
| Adapt the query and value projections in every encoder layer | The setup from the original LoRA paper: most of the benefit for a fraction of the parameters |
| Rank 8, alpha 16, dropout 0.1 | Small enough to train on a laptop; alpha at twice the rank keeps the update's scale stable as rank changes |
| Train the classifier head fully | The 1,000-class ImageNet head is replaced to match your classes, so it starts untrained |
| Lion optimizer, weight decay 0.01 | Keeps one state per parameter instead of Adam's two, saving optimizer memory |
| Cosine schedule with 10% warmup | Avoids large early steps on the freshly initialized head, then decays smoothly |
| Light augmentation (random resized crop 70–100%, horizontal flip, colour jitter) | Helps small datasets generalize; can be turned off where flips change meaning |
| float32 weights | float16 is unstable for training and unsupported for many CPU operations |

## Quality

- **50 tests** with pytest, using a tiny ViT and generated images, so they run in seconds with no downloads or GPU.
- **GitHub Actions CI** runs ruff linting and the tests on Python 3.10, 3.11 and 3.12 on every push and pull request.
- **Pre-commit hooks** run ruff before every commit.

```bash
pip install -e ".[dev]"
pre-commit install
pytest
ruff check . && ruff format --check .
```

## Changelog

| Version | Highlights |
|---|---|
| 0.3.0 | One `peftkit` command with `train`, `predict` and `extract`; `extract` writes per-class scores; CI on Python 3.10–3.12; ruff and pre-commit; type hints |
| 0.2.0 | Restructured as an installable package, fixed pipeline bugs, added `predict` and a test suite |
| Research version | Scripts used for the parasitic egg experiments |

## Roadmap

- **Explain predictions.** Vision Transformers are hard to interpret; showing which image regions drove a prediction is the next big step.
- **Support tabular datasets.**
- **Tune hyperparameters automatically** instead of by hand.
- **Gradient accumulation,** so larger effective batches fit in limited memory.
