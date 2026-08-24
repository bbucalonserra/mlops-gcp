source "$(dirname "$0")/../../.env"

# Roda o container localmente pra testar antes de subir pra nuvem.
# MSYS_NO_PATHCONV=1: impede o Git Bash de traduzir os caminhos Linux pra Windows.
# -p 8080:8080: liga a porta 8080 do seu PC à porta 8080 do container.
# -v ...adc.json...: injeta sua credencial local dentro do container pra ele autenticar no GCP.
# -e GOOGLE_APPLICATION_CREDENTIALS: diz ao código onde achar essa credencial.
# -e GOOGLE_CLOUD_PROJECT: informa qual projeto GCP usar.
MSYS_NO_PATHCONV=1 docker run -p 8080:8080 -v "$HOME/AppData/Roaming/gcloud/application_default_credentials.json:/tmp/keys/adc.json" -e GOOGLE_APPLICATION_CREDENTIALS=/tmp/keys/adc.json -e GOOGLE_CLOUD_PROJECT=$PROJECT_ID $SERVICE