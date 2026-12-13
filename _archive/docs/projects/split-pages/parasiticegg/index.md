title: Parasitic Egg Detection

<nav class="subnav"><a href="./" aria-current="page">Overview</a><a href="method/">Method</a><a href="results/">Results</a></nav>

description: ICIP 2022 Grand Challenge problem

Classifying parasitic eggs in degraded, low-quality microscope images, with methods light enough for resource-constrained clinics. This is the problem [Peft-Kit](../peftkit/index.md) was built for: closing the gap between light architectures and the heavy models that top the leaderboards.

<p class="facts"><span>ICIP 2022 Grand Challenge</span><span>Chula-ParasitEgg-11</span><span>11,000 images</span><span>F1 0.983</span></p>

## Why it matters

About 24% of the world's population is infected with soil-transmitted helminths, parasitic worms that live in the gut and shed thousands of eggs at a time. Diagnosis still depends on a trained technician examining a stool sample under a microscope. It takes about 30 minutes per sample, has low sensitivity, and isn't practical on site. Automated detection could make routine screening possible where skilled technicians are scarce.

Convolutional networks already show strong potential here, but parasite eggs vary in shape and the images are often poor, so models need careful fine-tuning. And the best-performing models are large ensembles that small clinics can't run.

## Approach

<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 1054 102" style="min-width:843px;aspect-ratio:1054/102" role="img" aria-label="Parasitic egg pipeline"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="16" width="170" height="70" rx="8" class="db "/><text x="95.0" y="47.0" text-anchor="middle" class="dt">Chula-ParasitEgg-11</text><text x="95.0" y="65.0" text-anchor="middle" class="ds">11,000 images</text><line x1="182" y1="51.0" x2="223" y2="51.0" class="da" marker-end="url(#da)"/><rect x="226" y="16" width="170" height="70" rx="8" class="db "/><text x="311.0" y="47.0" text-anchor="middle" class="dt">Degradation</text><text x="311.0" y="65.0" text-anchor="middle" class="ds">crop, blur, noise, gamma</text><line x1="398" y1="51.0" x2="439" y2="51.0" class="da" marker-end="url(#da)"/><rect x="442" y="16" width="170" height="70" rx="8" class="db hl"/><text x="527.0" y="47.0" text-anchor="middle" class="dt">Features</text><text x="527.0" y="65.0" text-anchor="middle" class="ds">ResNet50 · then Peft-Kit</text><line x1="614" y1="51.0" x2="655" y2="51.0" class="da" marker-end="url(#da)"/><rect x="658" y="16" width="170" height="70" rx="8" class="db "/><text x="743.0" y="47.0" text-anchor="middle" class="dt">df-analyze</text><text x="743.0" y="65.0" text-anchor="middle" class="ds">NB, RF, SGD, LR, KNN…</text><line x1="830" y1="51.0" x2="871" y2="51.0" class="da" marker-end="url(#da)"/><rect x="874" y="16" width="170" height="70" rx="8" class="db "/><text x="959.0" y="47.0" text-anchor="middle" class="dt">Evaluation</text><text x="959.0" y="65.0" text-anchor="middle" class="ds">holdout + 5-fold CV</text></svg></div><figcaption>Both phases share the pipeline; only the feature extractor changes, from ResNet50 in phase 1 to a LoRA-tuned ViT in phase 2.</figcaption></figure>

1. **Phase 1:** extract image features with a ResNet50 model and run them through [df-analyze](https://github.com/stfxecutables/df-analyze), an automated machine learning tool that tests many classifiers.
2. **Phase 2:** fine-tune a Vision Transformer with Peft-Kit, then run the same df-analyze comparison.

Details: [Method](method.md) · [Results](results.md)
