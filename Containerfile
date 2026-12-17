FROM quay.io/hummingbird/rust:1.100-builder@sha256:b6ac79d43c591778783d471447f9772ff12cc56d7a854c0e02aeee8746bfd036 AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:5937ae7f9cbded449cca8eed2cc9b09bee28391304356f9917744baef1551e5b
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
