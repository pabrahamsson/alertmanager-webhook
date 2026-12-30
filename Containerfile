FROM quay.io/hummingbird/rust:1.100-builder@sha256:1ebf7df36c83dadb05c84ee6fc42de256aa6ca29908669b89349077c62d3a3bf AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:343a3fb5fcb718cf53f56281d3b557f363d034fc708f5998c89ba95e0114536c
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
