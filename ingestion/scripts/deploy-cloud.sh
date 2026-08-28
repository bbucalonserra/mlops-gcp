#!/bin/bash

# $0 é o caminho deste próprio script; dirname "$0" pega só a pasta dele (ingestion/scripts).
# "../../.env" sobe duas pastas (scripts -> ingestion -> raiz do repo) até achar o .env.
# source lê esse arquivo e cria as variáveis dele (ex: PROJECT_ID) aqui dentro do script.
source "$(dirname "$0")/../../.env"

# Endereço completo da imagem na nuvem, guardado numa variável pra não repetir.
IMAGE="$REGION-docker.pkg.dev/$PROJECT_ID/$REPOSITORY/$SERVICE"

# Dá à imagem local a etiqueta com o endereço de destino na nuvem.
docker tag $SERVICE $IMAGE

# Envia a imagem do seu PC pro Artifact Registry.
docker push $IMAGE

# Sobe (ou atualiza) o serviço no Cloud Run usando essa imagem.
# --image: qual imagem o Cloud Run deve rodar.
# --region: região onde o serviço roda.
# --allow-unauthenticated: permite acesso à URL sem autenticação (ok pra teste).
# --cpu: número de vCPUs (1 é o padrão do Cloud Run).
# --memory: quantidade de RAM (512Mi é o padrão do Cloud Run, 500MB).
# -- Instancias: são processos ativos simultaneamente. O CPU + memory alocados são POR INSTANCIA,
# portanto ao ter 1 cpu e 512mi com 10 instâncias, temos 10 desses conjuntos no máximo.
# --min-instances: mínimo de containers sempre ativos (0 = pode desligar sem tráfego, mais barato). 
# --max-instances: teto de containers que podem subir sob carga.
gcloud run deploy $SERVICE \
  --image=$IMAGE \
  --region=$REGION \
  --allow-unauthenticated \
  --cpu=1 \
  --memory=512Mi \
  --min-instances=0 \
  --max-instances=10