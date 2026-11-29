#IA 462 Final Aaron
#builder iamge
FROM python:3.11-slim@sha256:61e01f72680f86a5279ad510818ab7b2ee9f049822589d4e34e33e044360356c AS builder

LABEL maintainer="awolf11@emich.edu"
LABEL description="IA 462 Midterm - Supply-Chain-Hardened App"

#copy requirements
WORKDIR /build
COPY requirements.lock .
COPY updateSetupTools.lock .

#install requirements
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
RUN pip install --no-cache-dir --require-hashes -r requirements.lock

#update setuptools for trivy
RUN pip install  --no-cache-dir --upgrade --force-reinstall --require-hashes -r updateSetupTools.lock


#runtime image
FROM python:3.11-slim@sha256:61e01f72680f86a5279ad510818ab7b2ee9f049822589d4e34e33e044360356c AS runtime

#update zlib for trivy scan
RUN apt-get update \
    && apt-get install -y --only-upgrade zlib1g libzstd1\
    && rm -rf /var/lib/apt/lists/*

#create non root user
RUN groupadd --system appgroup && \
    useradd  --system --gid appgroup --home /app --shell /usr/sbin/nologin appuser

#update setuptools for trivy
WORKDIR /tmp
COPY updateSetupTools.lock .
RUN pip install  --no-cache-dir --upgrade --force-reinstall --require-hashes -r updateSetupTools.lock
RUN rm -rf /tmp

#add venv to path
ENV PATH="/opt/venv/bin:$PATH"

#copy files
WORKDIR /app
COPY --from=builder /opt/venv /opt/venv
COPY --chown=appuser:appgroup app/ ./app/

#run image
USER appuser
EXPOSE 5000

HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
  CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://127.0.0.1:5000/health', timeout=3)"]

CMD ["python3", "app/app.py"]
