FROM quay.io/hummingbird/rust:1.100-builder@sha256:cb1b611ddec03a4441619031af69912ebf148e43af8469af27ab07eb968db160 AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:5520b45f8ca0983878a9d668e31be1db93d2aad272258f085b0922ae5c6194ea
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
