FROM ghcr.io/containerbase/base:15.1.13@sha256:caf0f7ca4929ce0c26b660b588384854a66bb723013dee4753f361b269e96e5f

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
