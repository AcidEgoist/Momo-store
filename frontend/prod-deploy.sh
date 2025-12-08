#!/bin/bash

set -xe

docker login -u ${CI_REGISTRY_USER} -p ${CI_REGISTRY_PASSWORD} ${CI_REGISTRY}
docker network create -d bridge momo_network || true
docker rm -f momo-frontend || true
docker run -d --name momo-frontend \
  --network=momo_network \
  -p 80:80 \
  -e NODE_ENV=production \
  -v ~/default.conf:/etc/nginx/conf.d/default.conf \
  "${CI_REGISTRY_IMAGE}/momo-frontend:$VERSION"
