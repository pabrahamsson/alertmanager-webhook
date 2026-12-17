FROM quay.io/hummingbird/rust:1.100-builder@sha256:758b9b2b6cd1d9f7b2c4db13ea614ae00fdcc02bf80d0b13a63b480f108582d4 AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:5937ae7f9cbded449cca8eed2cc9b09bee28391304356f9917744baef1551e5b
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
