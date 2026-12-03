FROM ghcr.io/containerbase/base:15.1.8@sha256:e85287fed1d87040b32d48e9dc2fd470b6f4104fc5ab79834ed6b486affedfdc

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
