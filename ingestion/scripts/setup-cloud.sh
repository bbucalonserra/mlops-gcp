#!/bin/bash

# Cria o repositório no Artifact Registry (o "armazém" das imagens na nuvem).
# python-apps é o nome do repositório.
# --repository-format=docker: guarda imagens Docker.
# --location=us-central1: região onde fica hospedado.
gcloud artifacts repositories create python-apps \
  --repository-format=docker \
  --location=us-central1

# Autoriza seu Docker local a enviar imagens pra esse endereço do Artifact Registry.
# Sem isso, o docker push falha por falta de permissão.
gcloud auth configure-docker us-central1-docker.pkg.dev