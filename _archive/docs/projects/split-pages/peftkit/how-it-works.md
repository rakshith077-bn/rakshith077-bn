title: How it works

<nav class="subnav"><a href="../">Overview</a><a href="../quickstart/">Quickstart</a><a href="../how-it-works/" aria-current="page">How it works</a></nav>

## Vision Transformers see images as patches

A Vision Transformer (ViT) splits each image into fixed-size patches, 16 × 16 pixels for `vit-base-patch16-224`. Each patch is flattened and projected into an embedding, and a transformer encoder models how the patches relate to each other. A classification head reads the result.

This works well, but a ViT-Base model has about 86 million parameters. Fine-tuning all of them for a new dataset needs memory and compute that a small lab, or a laptop, doesn't have.

## LoRA trains a small update instead

Fine-tuning changes a weight matrix $W_0$ by some update $\Delta W$. LoRA's observation is that this update can be approximated by the product of two thin matrices:

$$
W = W_0 + \Delta W = W_0 + BA, \qquad B \in \mathbb{R}^{d \times r},\; A \in \mathbb{R}^{r \times k},\; r \ll \min(d, k)
$$

$W_0$ stays frozen. Only $A$ and $B$ are trained. With rank $r = 8$ on a 768 × 768 attention matrix, that is 12,288 trainable values instead of 589,824, about 2%.

<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 802 190" style="min-width:641px;aspect-ratio:802/190" role="img" aria-label="LoRA adds a trainable low-rank path beside the frozen weight matrix"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="40" width="150" height="90" rx="8" class="db "/><text x="85.0" y="81.0" text-anchor="middle" class="dt">Input x</text><text x="85.0" y="99.0" text-anchor="middle" class="ds">d = 768</text><line x1="162" y1="85" x2="238" y2="40" class="da" marker-end="url(#da)"/><line x1="162" y1="85" x2="238" y2="140" class="da" marker-end="url(#da)"/><rect x="240" y="10" width="200" height="64" rx="8" class="db "/><text x="340.0" y="38.0" text-anchor="middle" class="dt">W₀  (768 × 768)</text><text x="340.0" y="56.0" text-anchor="middle" class="ds">frozen</text><rect x="240" y="108" width="90" height="64" rx="8" class="db hl"/><text x="285.0" y="136.0" text-anchor="middle" class="dt">A</text><text x="285.0" y="154.0" text-anchor="middle" class="ds">r × 768</text><line x1="332" y1="140" x2="348" y2="140" class="da" marker-end="url(#da)"/><rect x="350" y="108" width="90" height="64" rx="8" class="db hl"/><text x="395.0" y="136.0" text-anchor="middle" class="dt">B</text><text x="395.0" y="154.0" text-anchor="middle" class="ds">768 × r</text><line x1="442" y1="42" x2="528" y2="78" class="da" marker-end="url(#da)"/><line x1="442" y1="140" x2="528" y2="100" class="da" marker-end="url(#da)"/><circle cx="548" cy="88" r="18" class="db"/><text x="548" y="94" text-anchor="middle" class="dt">+</text><line x1="568" y1="88" x2="640" y2="88" class="da" marker-end="url(#da)"/><rect x="642" y="56" width="150" height="64" rx="8" class="db "/><text x="717.0" y="84.0" text-anchor="middle" class="dt">Output h</text><text x="717.0" y="102.0" text-anchor="middle" class="ds">W₀x + BAx</text></svg></div><figcaption>The frozen path (W₀) and the trainable low-rank path (B·A, highlighted) are added together. Only A and B change during training.</figcaption></figure>

The result: training fits on modest hardware, each fine-tuned model is a small adapter rather than a full copy, and accuracy stays close to full fine-tuning.

## Design choices

| Choice | Why |
|---|---|
| Freeze the pretrained ViT | Keeps the general visual features learned on large datasets, and keeps memory low |
| LoRA adapters instead of full fine-tuning | Trains about 2% of the values per adapted matrix, so a run fits on modest hardware |
| Lion optimizer | Uses less optimizer memory than Adam, which matters in resource-constrained training |
| Export `.pth` and extracted features | Lets other classifiers, such as those in [df-analyze](https://github.com/stfxecutables/df-analyze), work from the learned features |
