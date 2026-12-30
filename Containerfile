FROM quay.io/hummingbird/rust:1.100-builder@sha256:ae07b9e15a0811ff0c348d358c8666278c5f55f4a6b7ef1a6313ea47c3795928 AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:343a3fb5fcb718cf53f56281d3b557f363d034fc708f5998c89ba95e0114536c
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
