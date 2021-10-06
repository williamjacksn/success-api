FROM python:3.10.0-alpine3.14

RUN /sbin/apk add --no-cache libpq
RUN /usr/sbin/adduser -g python -D python

USER python
RUN /usr/local/bin/python -m venv /home/python/venv

COPY --chown=python:python requirements.txt /home/python/pudding-api/requirements.txt
RUN /home/python/venv/bin/pip install --no-cache-dir --requirement /home/python/pudding-api/requirements.txt

ENV APP_VERSION="2021.2" \
    PATH="/home/python/venv/bin:${PATH}" \
    PYTHONUNBUFFERED="1" \
    TZ="Etc/UTC"

COPY --chown=python:python get-data.py /home/python/pudding-api/get-data.py

ENTRYPOINT ["/home/python/venv/bin/python"]

LABEL org.opencontainers.image.authors="William Jackson <wjackson@informatica.com>" \
      org.opencontainers.image.source="https://github.com/informatica-na-presales-ops/pudding-api" \
      org.opencontainers.image.version="${APP_VERSION}"
