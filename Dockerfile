FROM ghcr.io/containerbase/base:15.1.26@sha256:aaa88b1a5240bb89d6934b1c01d486dcad185960cbdaa21949fcba1455c462d3

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
