from fastapi import FastAPI, HTTPException
from google.cloud import bigquery

app = FastAPI()

# Autentification.
client = bigquery.Client()

CSV_URI = "gs://personal-mlmodel-prd-penguindata/penguins.csv"
TABLE_ID = "pivotal-leaf-506415-q5.penguins_schema.penguins"

@app.get("/")
def health_check():
    return {"status": "ok"}

@app.post("/ingest")
def ingest_csv():
    """ Write format of source (csv), skip first row (header), and overwrite data. """
    job_config = bigquery.LoadJobConfig(
        source_format=bigquery.SourceFormat.CSV,
        skip_leading_rows=1,
        write_disposition=bigquery.WriteDisposition.WRITE_TRUNCATE,
    )

    try:
        load_job = client.load_table_from_uri(
            CSV_URI, TABLE_ID, job_config=job_config
        )
        load_job.result()
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

    destination_table = client.get_table(TABLE_ID)
    return {"rows_loaded": destination_table.num_rows}