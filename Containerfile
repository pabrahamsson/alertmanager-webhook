FROM quay.io/hummingbird/rust:1.100-builder@sha256:459b8f80ac54b46025240ad1f1f190529fcb5df90b385a04269e34d5efbef528 AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:04b6b1518cc28f19fcdea24290a988011bae11668f2cc1e0b1c146e1c0adba05
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
