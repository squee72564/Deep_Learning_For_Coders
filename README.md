# Deep Learning for Coders (fastai + PyTorch)

Notes and notebooks while working through "Deep Learning for Coders with fastai &
PyTorch".

## Setup

This repo assumes a local `.venv` managed by `uv`.

```bash
uv venv
uv pip install -r requirements.txt
```

## Run Commands in the Venv

Use the wrapper to run any command with the venv activated:

```bash
./scripts/with_env.sh python -c "import torch; print(torch.cuda.is_available())"
```

## Notebooks

Notebooks live in `notebook/`.

## GPU Check

```bash
./scripts/with_env.sh python scripts/gpu_check.py
```
