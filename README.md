
# Containerized Web Application Using Docker

![Docker](https://img.shields.io/badge/Docker-Containerization-blue?logo=docker)
![Nginx](https://img.shields.io/badge/Nginx-Web%20Server-green?logo=nginx)
![Docker Compose](https://img.shields.io/badge/Docker%20Compose-Orchestration-blue?logo=docker)
![HTML](https://img.shields.io/badge/HTML-Frontend-orange?logo=html5)
![Linux](https://img.shields.io/badge/Linux-Environment-black?logo=linux)

## 1. Project Overview

This project demonstrates the containerization of a static web application using Docker and Nginx.

A custom Dockerfile is used to package the web application and Nginx configuration into a Docker image. Docker Compose is used to configure and manage the application container.

The application is designed to run inside an isolated Docker container and can be accessed through a web browser using port mapping.

### Project Objectives

- Develop a static web application using HTML and CSS.
- Configure Nginx as the web server.
- Create a custom Docker image using a Dockerfile.
- Manage the application container using Docker Compose.
- Configure host-to-container port mapping.
- Implement container health checks.
- Understand container monitoring and troubleshooting.

---

## 2. Technologies Used

| Technology | Purpose |
|---|---|
| Docker | Application containerization |
| Dockerfile | Docker image build instructions |
| Docker Compose | Container configuration and management |
| Nginx | Web server |
| HTML | Webpage structure |
| CSS | Webpage styling |
| Linux / Ubuntu | Development environment |
| Git & GitHub | Version control and project hosting |

---

## 3. Project Architecture

The application follows a containerized web application architecture.

### Architecture Diagram

```mermaid
flowchart TD
    A["User / Web Browser"] -->|"HTTP Request :8080"| B["Host Machine"]
    B -->|"Port Mapping 8080:80"| C["Docker Container"]

    D["Docker Compose"] -->|"Build and Manage"| C
    E["Dockerfile"] -->|"Build Instructions"| F["Docker Image"]
    F -->|"Creates"| C

    C --> G["Nginx Web Server"]
    H["nginx.conf"] -->|"Server Configuration"| G
    I["index.html"] -->|"Static Web Content"| G

    G -->|"HTTP Response"| A

    style A fill:#dbeafe,stroke:#2563eb,color:#172554
    style B fill:#e0f2fe,stroke:#0284c7,color:#172554
    style C fill:#dcfce7,stroke:#16a34a,color:#14532d
    style G fill:#fef3c7,stroke:#d97706,color:#78350f
    style F fill:#ede9fe,stroke:#7c3aed,color:#4c1d95
```

### Architecture Components

**1. User / Web Browser**

The user accesses the application through:

`http://localhost:8080`

**2. Host Machine**

The host machine runs Docker Desktop and provides the Docker Engine required to build and run containers.

**3. Docker Image**

The Docker image is built using the custom Dockerfile and the official Nginx Alpine base image.

**4. Docker Container**

The container provides an isolated environment where the Nginx web server and static application run.

**5. Nginx Web Server**

Nginx receives HTTP requests and serves the static HTML application to the browser.

**6. Docker Compose**

Docker Compose defines the application service, build configuration, port mapping, restart policy and health check.

---

## 4. Application Workflow

The following diagram explains the application development and deployment workflow.

```mermaid
flowchart TD
    A["Create HTML and CSS Application"] --> B["Configure Nginx"]
    B --> C["Create Custom Dockerfile"]
    C --> D["Build Docker Image"]
    D --> E["Configure Docker Compose"]
    E --> F["Start Docker Container"]
    F --> G["Nginx Starts Inside Container"]
    G --> H["User Accesses Application"]
    H --> I["Application Served Through Port 8080"]

    style A fill:#dbeafe,stroke:#2563eb,color:#172554
    style D fill:#ede9fe,stroke:#7c3aed,color:#4c1d95
    style F fill:#dcfce7,stroke:#16a34a,color:#14532d
    style I fill:#fef3c7,stroke:#d97706,color:#78350f
```

### Workflow Explanation

1. Develop a static webpage using HTML and CSS.
2. Create an Nginx configuration file.
3. Write a custom Dockerfile using the official Nginx Alpine image.
4. Copy application files and Nginx configuration into the image.
5. Configure Docker Compose to manage the application container.
6. Configure port mapping from host port 8080 to container port 80.
7. Add a health check to monitor the web server response.
8. Access the application through a web browser.

---

## 5. Project Directory Structure

```text
docker-nginx-webapp/
│
├── app/
│   └── index.html
│
├── nginx/
│   └── nginx.conf
│
├── screenshots/
│   ├── application-preview.png
│   └── project-architecture.png
│
├── Dockerfile
│
├── docker-compose.yml
│
├── .dockerignore
│
└── README.md
```

### File Descriptions

| File | Description |
|---|---|
| app/index.html | Contains HTML structure and CSS styling |
| nginx/nginx.conf | Defines Nginx server configuration |
| Dockerfile | Contains Docker image build instructions |
| docker-compose.yml | Defines application service and container settings |
| .dockerignore | Excludes unnecessary files from Docker build context |
| screenshots/ | Stores project illustrations and execution screenshots |
| README.md | Contains project documentation |

---

## 6. Dockerfile Configuration

The Dockerfile defines how the application image is created.

```dockerfile
FROM nginx:alpine

COPY app/index.html /usr/share/nginx/html/index.html

COPY nginx/nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
```

### Dockerfile Instructions

| Instruction | Purpose |
|---|---|
| FROM | Selects the Nginx Alpine base image |
| COPY | Copies application files into the image |
| EXPOSE | Documents the HTTP port used by Nginx |
| CMD | Starts Nginx in the foreground |

---

## 7. Docker Compose Configuration

Docker Compose is used to define and manage the application container.

```yaml
services:
  web:
    build:
      context: .
      dockerfile: Dockerfile

    container_name: nginx-webapp

    ports:
      - "8080:80"

    restart: unless-stopped

    healthcheck:
      test: ["CMD-SHELL", "wget -q -O /dev/null http://127.0.0.1/ || exit 1"]
      interval: 30s
      timeout: 5s
      retries: 3
      start_period: 10s
```

### Configuration Explanation

| Configuration | Purpose |
|---|---|
| services | Defines application services |
| build | Specifies Docker image build configuration |
| context | Defines the build context directory |
| dockerfile | Specifies Dockerfile location |
| container_name | Assigns a container name |
| ports | Maps host port 8080 to container port 80 |
| restart | Defines the container restart policy |
| healthcheck | Checks whether Nginx responds successfully |

### Understanding Port Mapping

`8080:80`

- 8080 represents the host machine port.
- 80 represents the container port.

The browser sends requests to port 8080, which Docker forwards to port 80 inside the container.

---

## 8. Nginx Configuration

Nginx is configured to serve the static web application.

```nginx
server {
    listen 80;
    server_name localhost;

    root /usr/share/nginx/html;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }

    error_page 404 /404.html;

    location ~ /\. {
        deny all;
    }
}
```

### Configuration Explanation

- `listen 80`: Listens for HTTP requests on port 80.
- `server_name localhost`: Defines the server name.
- `root`: Specifies the website document directory.
- `index`: Defines the default webpage.
- `location /`: Handles incoming requests.
- `try_files`: Checks whether the requested file exists.
- `error_page`: Defines the error page location.
- `deny all`: Blocks access to hidden files.

---

## 9. Application Access

After building the Docker image and starting the container, the application is designed to be accessed through:

**Application URL:** http://localhost:8080

### Request Flow

1. User opens the application in a browser.
2. Browser sends an HTTP request to port 8080.
3. Docker forwards the request to container port 80.
4. Nginx receives the request.
5. Nginx serves the index.html webpage.
6. Browser displays the application.

---

## 10. Docker Commands

The following commands are used for container management and troubleshooting.

| Command | Purpose |
|---|---|
| `docker --version` | Checks Docker version |
| `docker compose version` | Checks Docker Compose version |
| `docker compose config` | Validates Compose configuration |
| `docker compose build` | Builds the Docker image |
| `docker compose up -d` | Starts the application |
| `docker ps` | Lists running containers |
| `docker ps -a` | Lists all containers |
| `docker logs nginx-webapp` | Displays container logs |
| `docker inspect nginx-webapp` | Displays container configuration |
| `docker exec -it nginx-webapp sh` | Opens a shell inside the container |
| `docker exec nginx-webapp nginx -t` | Validates Nginx configuration |
| `docker compose ps` | Checks Compose service status |
| `docker compose restart` | Restarts application services |
| `docker compose down` | Stops and removes Compose containers |

---

## 11. Setup and Deployment Instructions

### Step 1: Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/docker-nginx-webapp.git

cd docker-nginx-webapp
```

### Step 2: Validate Docker Compose Configuration

```bash
docker compose config
```

### Step 3: Build Docker Image

```bash
docker compose build
```

### Step 4: Start Application

```bash
docker compose up -d
```

### Step 5: Check Running Container

```bash
docker ps
```

### Step 6: Access Application

Open the following URL:

```text
http://localhost:8080
```

### Step 7: Stop Application

```bash
docker compose down
```

---

## 12. Troubleshooting Scenarios

### Scenario 1: Application Not Accessible

**Possible Causes:**
- Container is not running.
- Incorrect port mapping.
- Nginx service is not running.

**Troubleshooting Commands:**

```bash
docker ps -a
docker logs nginx-webapp
docker inspect nginx-webapp
```

### Scenario 2: Nginx Configuration Error

**Possible Causes:**
- Incorrect Nginx syntax.
- Incorrect configuration file path.
- Invalid server configuration.

**Troubleshooting Command:**

```bash
docker exec nginx-webapp nginx -t
```

### Scenario 3: Container Exits Unexpectedly

**Possible Causes:**
- Incorrect startup command.
- Invalid configuration.
- Application startup failure.

**Troubleshooting Commands:**

```bash
docker logs nginx-webapp

docker inspect nginx-webapp
```

### Scenario 4: Port Already in Use

**Possible Cause:**

Another application is already using host port 8080.

**Solution:**

Change the port mapping in docker-compose.yml.

```yaml
ports:
  - "8081:80"
```

The application can then be accessed using:

`http://localhost:8081`

---

## 13. Screenshots and Visual Documentation

### Application Preview

![Application Preview](screenshots/application-preview.png)

### Project Architecture

![Project Architecture](screenshots/project-architecture.png)

*Note: Illustrative visuals are used to explain the intended application design and architecture. Actual execution screenshots should be added after running and verifying the project.*

---

## 14. Key Learning Outcomes

- Understanding Docker image and container concepts.
- Writing custom Dockerfiles.
- Containerizing static web applications.
- Configuring Nginx web servers.
- Managing containers using Docker Compose.
- Understanding host and container port mapping.
- Configuring container health checks.
- Monitoring containers through logs and inspection.
- Understanding basic application troubleshooting.

---

## 15. Future Enhancements

The project can be extended with:

- Multi-stage Docker builds.
- Nginx reverse proxy configuration.
- HTTPS support using SSL/TLS.
- Docker image optimization.
- CI/CD integration using GitHub Actions.
- Deployment on AWS EC2.
- Monitoring and logging integration.

---

## 16. Author

**Shidesh Patil**
Devops Enthusiast
---

*This repository contains the source code and configuration for a Dockerized Nginx web application.*
