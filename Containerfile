FROM quay.io/hummingbird/rust:1.100-builder@sha256:c08724a573663e86a016d0132abe8034e0eeac53fd0ce595f449f54017ca1646 AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:5520b45f8ca0983878a9d668e31be1db93d2aad272258f085b0922ae5c6194ea
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
