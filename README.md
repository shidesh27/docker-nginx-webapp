
# Containerized Web Application Using Docker

## Project Overview

This project demonstrates the containerization of a static web application using Docker and Nginx.

A custom Dockerfile defines the application image, while Docker Compose provides a simplified approach to configuring and managing the container.

## Technologies Used

- Docker
- Docker Compose
- Nginx
- Linux / Ubuntu
- HTML
- CSS

## Project Architecture

1. Created a static HTML web application.
2. Configured Nginx to serve the application.
3. Created a custom Dockerfile.
4. Configured Docker Compose for container management.
5. Configured host-to-container port mapping.
6. Added a container health check.
7. Documented troubleshooting commands.

## Project Structure

```text
docker-nginx-webapp/
├── app/
│   └── index.html
├── nginx/
│   └── nginx.conf
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
└── README.md
```

## Setup Instructions

### Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/docker-nginx-webapp.git
cd docker-nginx-webapp
```

### Build Docker Image

```bash
docker compose build
```

### Start Application

```bash
docker compose up -d
```

### Access Application

Open http://localhost:8080

## Troubleshooting Commands

```bash
docker ps
docker logs nginx-webapp
docker inspect nginx-webapp
docker exec nginx-webapp nginx -t
docker compose ps
docker compose down
```

## Key Learning Areas

- Docker image creation using Dockerfile.
- Container lifecycle management.
- Docker Compose configuration.
- Port mapping.
- Nginx web server configuration.
- Container health monitoring.
- Container troubleshooting.

## Author

Shidesh Patil 

