FROM tellyhubcloud/telly-wzml:latest

USER root
WORKDIR /usr/src/app

COPY requirements.txt .
RUN uv pip install --python /usr/src/app/.venv/bin/python --no-cache-dir -r requirements.txt

COPY . .

USER app
CMD ["bash", "start.sh"]
