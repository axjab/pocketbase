FROM alpine:latest

ARG PB_VERSION

LABEL \
    org.opencontainers.image.title="PocketBase" \
    org.opencontainers.image.version=$PB_VERSION \
    org.opencontainers.image.description="PocketBase server in a compose file" \
    org.opencontainers.image.documentation="https://github.com/axjab/pocketbase"

LABEL org.opencontainers.image.description DESCRIPTION

RUN apk add --no-cache \
    unzip \
    ca-certificates

# download and unzip PocketBase
ADD https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip /tmp/pb.zip
RUN unzip /tmp/pb.zip -d /pb/
COPY ./hooks /pb/pb_hooks
# COPY ./migrations /pb/pb_migrations

EXPOSE 8080

# start PocketBase
CMD ["/pb/pocketbase", "serve", "--http=0.0.0.0:8080"]
