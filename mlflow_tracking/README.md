# TicketRouter MLflow Tracking Server

This directory contains the Docker configuration
for deploying MLflow separately on Render.

## Components

- MLflow 3.19.0
- PostgreSQL backend store
- Persistent artifact storage
- Render-hosted tracking server

## Environment variables

MLFLOW_BACKEND_STORE_URI

PORT

## Artifact storage

/var/data/artifacts

The Render service must have a persistent disk
mounted at /var/data.
