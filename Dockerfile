FROM ghcr.io/dockhippie/golang:1.27@sha256:2d5dc92e494ac43468621154c9c3cda5e811c8c5508d8841b64d6124834274ec AS build

# renovate: datasource=github-releases depName=scaleway/scaleway-cli
ENV SCW_VERSION=2.68.0

RUN git clone -b v${SCW_VERSION} https://github.com/scaleway/scaleway-cli.git /srv/app/src && \
  cd /srv/app/src && \
  GO111MODULE=on go install ./cmd/scw

FROM ghcr.io/dockhippie/alpine:3.25@sha256:79dd7478d75f106262c7930623cd82d6d6df14617c8ce64493d493b604633d5c
ENTRYPOINT [""]

RUN apk update && \
  apk upgrade && \
  rm -rf /var/cache/apk/*

COPY --from=build /srv/app/bin/scw /usr/bin/
