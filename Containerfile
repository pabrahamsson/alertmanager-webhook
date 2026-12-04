FROM quay.io/hummingbird/rust:1.100-builder@sha256:459b8f80ac54b46025240ad1f1f190529fcb5df90b385a04269e34d5efbef528 AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:3a684e9a272a1f56d5455546bea9946289aeb73e5a8db4fb34eca3f72cf2572f
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
