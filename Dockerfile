ARG BASE_IMAGE=python:3.13-slim-bookworm
ARG APP_FOLDER=/var/www/shell

FROM ${BASE_IMAGE} AS base_builder
ARG KNOWN_HOSTS
ARG ENVIRONMENT

RUN : "---------- install OS libs ----------" \
    && apt-get update -y \
    && apt-get install -y --no-install-recommends \
        build-essential \
        git \
        openssh-client \
        build-essential \
        libssl-dev \
        libffi-dev \
        make \
        gcc \
        libpq-dev \
        zlib1g-dev \
    && apt-get purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false \
    && rm -rf /var/lib/apt/lists/*

FROM base_builder AS dependencies_builder

WORKDIR ${APP_FOLDER}

COPY requirements/*.txt /tmp/requirements/

RUN : "---------- build project dependencies --------------" \
    && python -m pip install --upgrade pip  \
    && if [ "$ENVIRONMENT" = "development" ]; then \
        python -m pip wheel --wheel-dir=/root/wheels -r /tmp/requirements/dev.txt; \
    else \
        python -m pip wheel --wheel-dir=/root/wheels -r /tmp/requirements/prod.txt; \
    fi

# Final app image
FROM ${BASE_IMAGE} AS app_final_image
ARG APP_FOLDER

WORKDIR ${APP_FOLDER}

COPY --from=dependencies_builder /root/wheels /root/wheels
COPY ./etc/health_check.sh /
COPY ./etc/gunicorn_runner.sh /
COPY ./etc/entrypoint.sh /
COPY ./etc/*.sh ./etc/
COPY ./app ./app/
COPY ./config ./config/
COPY .env ./
COPY ./log ./log/

RUN : "---------- install container extras ----------" \
    && apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    procps \
    curl \
    netcat-traditional \
    openssl;

RUN : "---------- install project libs ----------" \
    && WHEELS=$(cd /root/wheels; ls -1 *.whl | awk -F - '{ gsub("_", "-", $1); print $1 }' | uniq) \
    && python -m pip install --no-index --find-links=/root/wheels $WHEELS;


# Django app
EXPOSE 8000

WORKDIR ${APP_FOLDER}
ENTRYPOINT ["/entrypoint.sh"]

HEALTHCHECK \
    --start-period=15s \
    --timeout=14s \
    --retries=1 \
    --interval=20s \
    CMD /health_check.sh
