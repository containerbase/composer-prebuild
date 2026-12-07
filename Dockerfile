FROM ghcr.io/containerbase/base:15.1.14@sha256:d4d52db0ec0d7e85851baea72f529e9db1e3b4fc5fa60386bc100ba3ba1a69c2

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
