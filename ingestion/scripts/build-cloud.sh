#!/bin/bash

source "$(dirname "$0")/../../.env"

# Builda a imagem Docker a partir do Dockerfile na pasta atual.
# O "." referencia o diretorio atual, portanto irá procurar um arquivo chamado
# Dockerfile e irá rodar o mesmo.
# -t $SERVICE: dá o nome (ingestion-service) à imagem.
docker build -t $SERVICE .