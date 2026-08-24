#!/bin/bash

# Builda a imagem Docker a partir do Dockerfile na pasta atual.
# -t ingestion-service: dá o nome "ingestion-service" à imagem.
docker build -t ingestion-service .