FROM python:3.11-slim

WORKDIR /app

COPY mlflow_tracking/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 5000

CMD ["sh", "-c", "mlflow server --host 0.0.0.0 --port ${PORT:-5000} --backend-store-uri \"$MLFLOW_BACKEND_STORE_URI\" --artifacts-destination /var/data/artifacts"]
