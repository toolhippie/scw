FROM ghcr.io/dockhippie/golang:1.27@sha256:11ae52bac314afb7f6cd45c9d109a6416fbf514994bedc4c5f3f7986f375232b AS build

# renovate: datasource=github-releases depName=scaleway/scaleway-cli
ENV SCW_VERSION=2.69.0

RUN git clone -b v${SCW_VERSION} https://github.com/scaleway/scaleway-cli.git /srv/app/src && \
  cd /srv/app/src && \
  GO111MODULE=on go install ./cmd/scw

FROM ghcr.io/dockhippie/alpine:3.25@sha256:e466a0b41f71fa1c8007a84cf8192dff1f138ff9bf2fd44cf8b23eea1acce38c
ENTRYPOINT [""]

RUN apk update && \
  apk upgrade && \
  rm -rf /var/cache/apk/*

COPY --from=build /srv/app/bin/scw /usr/bin/
