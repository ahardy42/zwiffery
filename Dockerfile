FROM python:3.11-slim-bookworm

# piwheels has prebuilt scipy and numpy wheels for 32-bit Pi OS.
# Those wheels load the system OpenBLAS library.
ENV PIP_EXTRA_INDEX_URL=https://www.piwheels.org/simple \
    PIP_NO_CACHE_DIR=1 \
    PYTHONUNBUFFERED=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends libopenblas0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements-docker.txt .
RUN pip install -r requirements-docker.txt

COPY virtual_trainer.py config.py ./

ENTRYPOINT ["python3", "virtual_trainer.py"]
