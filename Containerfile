FROM quay.io/hummingbird/rust:1.101-builder@sha256:bfd37fe80750e0a68320f04a437b97d7f0f41d32483d8144078983c92630356e AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:343a3fb5fcb718cf53f56281d3b557f363d034fc708f5998c89ba95e0114536c
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
