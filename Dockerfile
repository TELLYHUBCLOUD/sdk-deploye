
FROM tellyhubcloud/telly-wzml:latest

WORKDIR /app
RUN chmod 777 /app

COPY requirements.txt .
RUN uv venv --clear /app/.venv
ENV PATH="/app/.venv/bin:$PATH"
# Install Python dependencies
RUN uv pip install --no-cache-dir -r requirements.txt
COPY . .
# Remove Windows CRLF line endings from shell scripts
RUN find . -maxdepth 1 -type f -name "*.sh" -exec sed -i 's/\r$//' {} +
# Start application
CMD ["bash", "start.sh"]
