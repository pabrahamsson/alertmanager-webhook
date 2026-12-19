FROM quay.io/hummingbird/rust:1.100-builder@sha256:ae82138ebd2d3f9eaed003ecb7f21e2ce851b1b493b0baadefe0342d35d66f9a AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:5937ae7f9cbded449cca8eed2cc9b09bee28391304356f9917744baef1551e5b
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
