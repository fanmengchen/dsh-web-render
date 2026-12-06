FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    DSH_HOME=/dsh-home \
    PORT=10000

WORKDIR /app

# system deps for the native runtime + git
RUN apt-get update && apt-get install -y --no-install-recommends \
      git ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*

# Python deps: pydantic from pypi, DSH wheels from tsinghua mirror (pre-release)
RUN pip install --no-cache-dir --index-url https://pypi.org/simple \
      "pydantic>=2.12,<3" \
    && pip install --no-cache-dir --pre --no-deps --index-url https://pypi.tuna.tsinghua.edu.cn/simple \
      deepseek-harness-runtime-bin==0.2.3a3 \
      deepseek-harness-sdk==0.2.3a3

RUN mkdir -p "$DSH_HOME"

COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

EXPOSE 10000
CMD ["/app/start.sh"]
