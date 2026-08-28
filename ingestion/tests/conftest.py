import sys
from pathlib import Path
from unittest.mock import MagicMock, patch

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "src"))

# `main.py` instantiates a real bigquery.Client() at import time, which
# would try to hit real GCP credentials. Patch the class before importing
# so the module-level `client` becomes a MagicMock instead.
with patch("google.cloud.bigquery.Client") as mock_client_cls:
    mock_client_cls.return_value = MagicMock()
    import main  # noqa: E402
