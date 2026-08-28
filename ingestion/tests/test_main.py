from unittest.mock import MagicMock

import pytest
from fastapi import HTTPException
from google.cloud import bigquery

import main


@pytest.fixture
def mock_client(monkeypatch):
    """Replace the module-level bigquery client in main.py with a MagicMock."""
    mock = MagicMock()
    monkeypatch.setattr(main, "client", mock)
    return mock


def test_health_check_returns_ok():
    assert main.health_check() == {"status": "ok"}


def test_ingest_csv_returns_num_rows_on_success(mock_client):
    mock_client.get_table.return_value = MagicMock(num_rows=344)

    result = main.ingest_csv()

    assert result == {"rows_loaded": 344}


def test_ingest_csv_calls_load_table_from_uri_with_expected_args(mock_client):
    mock_client.get_table.return_value = MagicMock(num_rows=0)

    main.ingest_csv()

    mock_client.load_table_from_uri.assert_called_once()
    args, kwargs = mock_client.load_table_from_uri.call_args
    assert args[0] == main.CSV_URI
    assert args[1] == main.TABLE_ID

    job_config = kwargs["job_config"]
    assert job_config.source_format == bigquery.SourceFormat.CSV
    assert job_config.skip_leading_rows == 1
    assert job_config.write_disposition == bigquery.WriteDisposition.WRITE_TRUNCATE


def test_ingest_csv_waits_for_load_job_to_finish(mock_client):
    mock_client.get_table.return_value = MagicMock(num_rows=0)
    load_job = mock_client.load_table_from_uri.return_value

    main.ingest_csv()

    load_job.result.assert_called_once()


def test_ingest_csv_fetches_destination_table_after_load(mock_client):
    mock_client.get_table.return_value = MagicMock(num_rows=0)

    main.ingest_csv()

    mock_client.get_table.assert_called_once_with(main.TABLE_ID)


def test_ingest_csv_raises_http_500_when_load_job_fails(mock_client):
    load_job = mock_client.load_table_from_uri.return_value
    load_job.result.side_effect = Exception("load job failed")

    with pytest.raises(HTTPException) as exc_info:
        main.ingest_csv()

    assert exc_info.value.status_code == 500
    assert exc_info.value.detail == "load job failed"
    mock_client.get_table.assert_not_called()


def test_ingest_csv_raises_http_500_when_load_table_from_uri_fails(mock_client):
    mock_client.load_table_from_uri.side_effect = Exception("could not start job")

    with pytest.raises(HTTPException) as exc_info:
        main.ingest_csv()

    assert exc_info.value.status_code == 500
    assert exc_info.value.detail == "could not start job"
