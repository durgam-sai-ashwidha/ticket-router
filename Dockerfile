FROM python:3.11-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

# Install application dependencies
COPY requirements-serve.txt .

RUN pip install --no-cache-dir -r requirements-serve.txt

# Install CPU-only PyTorch
RUN pip install --no-cache-dir torch \
    --index-url https://download.pytorch.org/whl/cpu

# Copy backend source code
COPY app/ ./app/
COPY src/ ./src/

# Download the existing Experiment 2 model release
RUN python -c "import urllib.request, zipfile; url='https://github.com/durgam-sai-ashwidha/ticket-router/releases/download/model-v1.0.0/ticketrouter-exp2-model.zip'; urllib.request.urlretrieve(url, '/tmp/model.zip'); zipfile.ZipFile('/tmp/model.zip').extractall('experiments/exp2/models'); print('Experiment 2 model downloaded successfully')"

# Verify required model files
RUN test -f experiments/exp2/models/config.json && \
    test -f experiments/exp2/models/featurizer.json && \
    test -f experiments/exp2/models/model.pt

# Render provides PORT at runtime
CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000}"]
