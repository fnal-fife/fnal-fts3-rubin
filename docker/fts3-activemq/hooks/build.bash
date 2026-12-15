#!/bin/bash

DATE=$(date +%Y%m%d)
FTS_VERSION=3.14.6
IMAGE_VERSION=0.2.0

podman build --platform linux/amd64 \
  --build-arg IMAGE_VERSION=$FTS_VERSION \
  -t ${1:-localbuild/fts3-activemq:$FTS_VERSION-$IMAGE_VERSION-$DATE} \
  -t ghcr.io/fnal-fife/fts3-activemq:$FTS_VERSION-$IMAGE_VERSION-$DATE \
  -t ghcr.io/fnal-fife/fts3-activemq:$FTS_VERSION-$IMAGE_VERSION \
  -f Containerfile .
