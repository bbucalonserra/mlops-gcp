python -m venv .venv;
source .venv/Scripts/activate;
pip install -r requirements.txt;
pre-commit install -c .pre-commit-config.yaml;