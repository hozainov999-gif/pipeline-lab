#!/usr/bin/env bash
set -euo pipefail
version=${1:?Укажите версию релиза}
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
registry=${JCR_REGISTRY:-localhost:18081}
owner=${GH_OWNER:-hozainov999-gif}
image=${GH_IMAGE:-pipeline-lab}
source_image="$registry/docker/$owner/$image:$version"
staging="$registry/docker-staging-local/pipeline-lab:$version"
docker pull "$source_image"
docker tag "$source_image" "$staging"
docker push "$staging"
jf rt docker-promote pipeline-lab docker-staging-local docker-release-local \
  --source-tag "$version" --copy
jf rt s "docker-release-local/pipeline-lab/$version/*"
