FROM quay.io/hummingbird/rust:1.100-builder@sha256:b6ac79d43c591778783d471447f9772ff12cc56d7a854c0e02aeee8746bfd036 AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:f8877806f731e63245f63f259259ff8e9743eaf784562651f83ae78103463e9f
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
