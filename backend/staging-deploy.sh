#!/bin/bash

set -xe

docker login -u ${CI_REGISTRY_USER} -p ${CI_REGISTRY_PASSWORD} ${CI_REGISTRY}
docker network create -d bridge momo_network || true
docker rm -f momo-backend || true
docker run -d --name momo-backend \
  --network=momo_network \
  "${CI_REGISTRY_IMAGE}/momo-backend:$VERSION"
