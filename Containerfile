FROM quay.io/hummingbird/rust:1.100-builder@sha256:5f5532a6229b8cb7f2ba6ac802ed07410f8bc819f59103d2db487959b959ce1f AS builder
WORKDIR /usr/src/app
COPY Cargo.* .
COPY src/ src
RUN dnf install -y openssl-devel gcc && \
  dnf clean all && \
  cargo build --release

FROM quay.io/hummingbird/core-runtime:latest-openssl@sha256:1eeb3faaae9a20afb62f65aab65db449c8f87b3e5912f81443087b26caff04d8
COPY --from=builder /usr/src/app/target/release/alertmanager-webhook /usr/local/bin/alertmanager-webhook
ENTRYPOINT ["alertmanager-webhook"]
