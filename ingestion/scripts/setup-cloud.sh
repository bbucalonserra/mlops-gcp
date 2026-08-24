#!/bin/bash

source "$(dirname "$0")/../../.env"

# Cria o repositório no Artifact Registry (o "armazém" das imagens na nuvem).
# python-apps é o nome do repositório.
# Esta etapa pode ser feita diretamente no browser.
# No entanto, só é possivel enviar arquivos docker via docker-push.
# --repository-format=docker: guarda imagens Docker.
# --location=us-central1: região onde fica hospedado.
gcloud artifacts repositories create $REPOSITORY \
  --repository-format=docker \
  --location=$REGION

# Autoriza seu Docker local a enviar imagens pra esse endereço do Artifact Registry.
# Sem isso, o docker push falha por falta de permissão.
gcloud auth configure-docker $REGION-docker.pkg.dev