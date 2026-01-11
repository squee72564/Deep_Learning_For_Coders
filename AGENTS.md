# Repository Guidelines

## Project Structure & Module Organization
- `src/`: reusable Python code and helpers for exercises.
- `notebook/`: Jupyter notebooks for each chapter (e.g., `notebook/chapter_1.ipynb`).
- `data/`: local datasets and downloaded assets (not tracked).
- `scripts/`: small utilities (e.g., `scripts/with_env.sh`, `scripts/gpu_check.py`).
- `requirements.txt`: pinned environment dependencies.

## Build, Test, and Development Commands
- Create the environment and install deps:
  - `uv venv`
  - `uv pip install -r requirements.txt`
- Run any command inside the venv:
  - `./scripts/with_env.sh python -c "import fastai"`
- Agents should prefer the wrapper so venv activation persists within a
  single command invocation.
- GPU sanity check:
  - `./scripts/with_env.sh python scripts/gpu_check.py`
- Start notebooks (from shell):
  - `./scripts/with_env.sh jupyter lab`

## Coding Style & Naming Conventions
- Python code uses 4-space indentation.
- Prefer `snake_case` for functions/variables and `CamelCase` for classes.
- Keep scripts small and single-purpose; put reusable logic in `src/`.

## Testing Guidelines
- No test framework is set up yet.
- If you add tests, place them under `tests/` and use `pytest` conventions
  (e.g., `tests/test_text_classifier.py`).

## Commit & Pull Request Guidelines
- Use conventional commits, as seen in history:
  - `chore(scripts): add venv command wrapper`
  - `docs(notebook): add chapter 1 notebook`
- Keep commits atomic and scoped.
- PRs should include a short description of changes and any relevant context
  (e.g., notebook outputs or GPU assumptions).

## Environment Notes
- A local `.venv/` is expected; use `./scripts/with_env.sh` to run commands
  consistently.
- In sandboxed environments with a read-only filesystem, commands that need a
  temp directory (e.g., importing `torch`) may require elevated permissions.
- Large assets and intermediate artifacts belong in `data/` or `.tmp/` and
  should remain untracked.
