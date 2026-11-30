FROM tellyhubcloud/telly-wzml:latest

USER root
WORKDIR /usr/src/app

COPY requirements.txt .
RUN uv venv --clear /opt/venv
ENV PATH="/opt/venv/bin:$PATH" \
    PYTHONPATH="/usr/src/app"
RUN uv pip install --no-cache-dir -r requirements.txt

COPY . .

CMD ["bash", "start.sh"]
