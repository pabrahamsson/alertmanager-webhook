FROM quay.io/hummingbird/rust:1.100-builder@sha256:67d4c5f4c3b11ad20f4e9f7e6a685f1c024a23934f1869a76f406fb088da1ae8 AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:5520b45f8ca0983878a9d668e31be1db93d2aad272258f085b0922ae5c6194ea
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
