title: Quickstart

<nav class="subnav"><a href="../">Overview</a><a href="../quickstart/" aria-current="page">Quickstart</a><a href="../how-it-works/">How it works</a></nav>

## Requirements

- Python 3.10. Later versions cause dependency conflicts with PyTorch.
- A GPU is optional but strongly recommended; training time grows with the size of your dataset.

## 1. Create an environment

```bash
python3.10 -m venv .venv
source .venv/bin/activate
```

## 2. Install

From the Peft-Kit folder:

```bash
chmod +x peft.sh
./peft.sh
```

## 3. Arrange your data

One folder per class. The folder name becomes the label.

```text
sample_data/
└── folder/
    ├── class1/
    ├── class2/
    └── ...
```

## 4. Fine-tune

```bash
cd src
python3 finetune.py --data-path sample_data --num-epochs 10 --batch-size 16
```

The trained model is saved as a `.pth` file in the same directory. Run `python3 finetune.py --help` for every option.

## 5. Extract features

Use the fine-tuned model to turn images into feature vectors for other classifiers:

```bash
python3 feature_extraction.py --model_path model.pth --dataset_path sample_data
```

Run `python3 feature_extraction.py --help` for every option.
