FROM python:3.11-slim

WORKDIR /app

COPY mlflow_tracking/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 10000

CMD ["sh", "-c", "mlflow server --host 0.0.0.0 --port ${PORT:-10000} --backend-store-uri sqlite:////tmp/mlflow.db --artifacts-destination /tmp/mlflow-artifacts --workers 1 --allowed-hosts '*'"]
