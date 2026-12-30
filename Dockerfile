FROM ghcr.io/containerbase/base:15.1.70@sha256:0cb74f206a1cddcdf4f8e7a16a700e182b38e0f857b183974e6b3b2fd0159e7f

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
