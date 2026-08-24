#!/bin/bash

# Endereço completo da imagem na nuvem, guardado numa variável pra não repetir.
IMAGE="us-central1-docker.pkg.dev/pivotal-leaf-506415-q5/python-apps/ingestion-service"

# Dá à imagem local a etiqueta com o endereço de destino na nuvem.
docker tag ingestion-service $IMAGE

# Envia a imagem do seu PC pro Artifact Registry.
docker push $IMAGE

# Sobe (ou atualiza) o serviço no Cloud Run usando essa imagem.
# --image: qual imagem o Cloud Run deve rodar.
# --region: região onde o serviço roda.
# --allow-unauthenticated: permite acesso à URL sem autenticação (ok pra teste).
# --cpu: número de vCPUs (1 é o padrão do Cloud Run).
# --memory: quantidade de RAM (512Mi é o padrão do Cloud Run).
# --min-instances: mínimo de containers sempre ativos (0 = pode desligar sem tráfego, mais barato).
# --max-instances: teto de containers que podem subir sob carga.
gcloud run deploy ingestion-service \
  --image=$IMAGE \
  --region=us-central1 \
  --allow-unauthenticated \
  --cpu=1 \
  --memory=512Mi \
  --min-instances=0 \
  --max-instances=10