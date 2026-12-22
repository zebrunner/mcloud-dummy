# The program is built by the Go image of the build platform for the target one, the image has no other package
FROM --platform=${BUILDPLATFORM} golang:1.27.5-alpine@sha256:116c17d8c68fa18fe4d06e6701246279c4640780f2b45d91282fa33b3bc8e3b1 AS build

WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY cmd/ cmd/
COPY internal/ internal/
ARG TARGETOS=linux
ARG TARGETARCH=amd64
ARG VERSION=dev
RUN CGO_ENABLED=0 GOOS=${TARGETOS} GOARCH=${TARGETARCH} go build -trimpath -ldflags "-s -w -X main.version=${VERSION}" -o /out/mcloud-dummy ./cmd/mcloud-dummy

FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

# the defaults of the configuration, all of them are documented in README.md
ENV DUMMY_CONFIG=/opt/zebrunner/devices.yml \
    DUMMY_HOST="" \
    # empty: the control of the devices file, :8800 without it
    DUMMY_CONTROL="" \
    LOGGER_LEVEL=INFO

WORKDIR /opt/zebrunner/

COPY --from=build /out/mcloud-dummy /opt/zebrunner/mcloud-dummy
COPY examples/devices.yml /opt/zebrunner/devices.yml

ARG VERSION=dev
LABEL org.opencontainers.image.title="Zebrunner MCloud dummy devices" \
      org.opencontainers.image.description="Dummy Android and iOS devices for testing the Zebrunner MCloud device farm" \
      org.opencontainers.image.source="https://github.com/zebrunner/mcloud-dummy" \
      org.opencontainers.image.licenses="Apache-2.0" \
      org.opencontainers.image.version="${VERSION}"

EXPOSE 8800

ENTRYPOINT ["/opt/zebrunner/mcloud-dummy"]

HEALTHCHECK --interval=20s --timeout=5s --start-period=10s --retries=3 \
    CMD ["/opt/zebrunner/mcloud-dummy", "-healthcheck"]
