FROM python:3.11.0-alpine3.16

RUN /sbin/apk add --no-cache libpq
RUN /usr/sbin/adduser -g python -D python

USER python
RUN /usr/local/bin/python -m venv /home/python/venv

COPY --chown=python:python requirements.txt /home/python/success-api/requirements.txt
RUN /home/python/venv/bin/pip install --no-cache-dir --requirement /home/python/success-api/requirements.txt

ENV APP_VERSION="2021.2" \
    PATH="/home/python/venv/bin:${PATH}" \
    PYTHONUNBUFFERED="1" \
    TZ="Etc/UTC"

COPY --chown=python:python get-data.py /home/python/success-api/get-data.py

ENTRYPOINT ["/home/python/venv/bin/python"]

LABEL org.opencontainers.image.authors="William Jackson <wjackson@informatica.com>" \
      org.opencontainers.image.source="https://github.com/informatica-na-presales-ops/success-api" \
      org.opencontainers.image.version="${APP_VERSION}"
