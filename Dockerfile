FROM tellyhubcloud/telly-wzml:latest
USER root
WORKDIR /app
RUN chmod 777 /app

# Install C/C++ build tools
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN uv venv --clear /app/.venv
ENV PATH="/app/.venv/bin:$PATH"
RUN uv pip install --no-cache-dir -r requirements.txt
COPY . .
RUN find . -maxdepth 1 -type f -name "*.sh" -exec sed -i 's/\r$//' {} +

CMD ["bash", "start.sh"]
