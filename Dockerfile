FROM ghcr.io/containerbase/base:15.1.31@sha256:174c85e0356918d32fc5f51628222820254aa31c2c8fe0da55c4d510c2711112

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
