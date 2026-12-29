FROM ghcr.io/containerbase/base:15.1.67@sha256:1410d97757491eb67beb3baee366a16c5182535ae42ace72ed81410cc46486f9

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
