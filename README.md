# Dockerized Flask Application

This is a simple Flask application containerized with Docker.

## Files Included

- `app.py` - The main Flask application
- `requirements.txt` - Python dependencies
- `Dockerfile` - Docker configuration for building the image

## How to Build and Run

### Build the Docker Image

```bash
docker build -t flask-app .
```

### Run the Container

```bash
docker run -p 5000:5000 flask-app
```

The application will be accessible at `http://localhost:5000`

### Endpoints

- `/` - Returns "Hello from Dockerized Flask App!"
- `/health` - Returns health check status

## Prerequisites

- Docker installed on your system