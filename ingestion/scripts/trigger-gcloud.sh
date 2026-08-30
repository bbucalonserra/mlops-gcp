cd "$(dirname "$0")/../.."

gcloud builds submit --config=ingestion/cloudbuild.yaml .