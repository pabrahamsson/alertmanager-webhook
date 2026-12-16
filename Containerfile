FROM quay.io/hummingbird/rust:1.100-builder@sha256:758b9b2b6cd1d9f7b2c4db13ea614ae00fdcc02bf80d0b13a63b480f108582d4 AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:f8877806f731e63245f63f259259ff8e9743eaf784562651f83ae78103463e9f
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
