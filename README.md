# 🚀 Dockerized Node.js App

![Node.js](https://img.shields.io/badge/Node.js-18-green)
![Docker](https://img.shields.io/badge/Docker-%E2%9C%93-blue)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

This project demonstrates how to build and run a Node.js application using Docker.
It includes the correct commands for building the Docker image and running the application inside a container with live code updates.

## 📁 Project Structure

```
/project
├── Dockerfile
├── package.json
├── package-lock.json
└── src/
    └── index.js
```

## 🚀 Quick Start

### Prerequisites

* Docker installed on your system
* Node.js project with `package.json`

### 1️⃣ Build Docker Image

```
docker build -t d1 .
```

### 2️⃣ Run Docker Container

```
docker run --name d1-test --rm \
  -v /app/node_modules \
  -v ${PWD}:/app \
  d1
```

### Flags Explanation

* `--rm` → Auto-remove container when stopped
* `-v /app/node_modules` → Prevent overwriting node_modules inside the container
* `-v ${PWD}:/app` → Bind-mount your current project directory inside the container

## 🔍 How It Works

### 📌 docker build

* Reads instructions from Dockerfile
* Installs dependencies
* Prepares isolated Node.js environment
* Tags the final image as **d1**

### 📌 docker run

* Creates container from image
* Loads your code using live mount (`${PWD}:/app`)
* Keeps Node modules inside container properly

## 🌱 Development Workflow

1. Update code locally
2. Docker uses updated files inside container
3. No need to rebuild image for each change
4. Container removed automatically on stop

## 🛑 Stop Running Container

```
docker stop d1-test
```

## 🧱 Dockerfile

```
# Base image
FROM node:18

# Set working directory
WORKDIR /app

# Copy package.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all files
COPY . .

# Expose port
EXPOSE 3000

# Start app
CMD ["npm", "run", "dev"]
```

## 📦 Example package.json

```
{
  "name": "docker-node-app",
  "version": "1.0.0",
  "description": "Dockerized Node.js application",
  "main": "src/index.js",
  "scripts": {
    "dev": "node src/index.js",
    "start": "node src/index.js"
  },
  "dependencies": {
    "express": "^4.18.0"
  }
}
```

## 📝 Example src/index.js

```
const express = require('express');
const app = express();
const PORT = 3000;

app.get('/', (req, res) => {
  res.send('🚀 Hello from Dockerized Node.js App!');
});

app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
```

## 🖥️ Platform Specific Notes

### Linux/macOS

```
docker run --name d1-test --rm -v /app/node_modules -v ${PWD}:/app d1
```

### Windows (PowerShell)

```
docker run --name d1-test --rm -v /app/node_modules -v ${pwd}:/app d1
```

### Windows (CMD)

```
docker run --name d1-test --rm -v /app/node_modules -v %cd%:/app d1
```

## ⭐ Useful Docker Commands

```
docker ps
docker ps -a
docker images
docker rm <id>
docker rmi <id>
docker logs d1-test
docker exec -it d1-test bash
```

## 🔧 Troubleshooting

### Port already in use?

```
docker stop $(docker ps -q --filter "publish=3000")
```

### Permission issues?

```
docker system prune
docker build -t d1 .
```

### Node modules not working?

* Ensure `node_modules` is in `.dockerignore`
* Delete local `node_modules` and let Docker manage

## 🚀 Production Deployment

Optimized Dockerfile:

```
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production

COPY . .

EXPOSE 3000

CMD ["npm", "start"]
```

## 📚 Additional Resources

* Docker Documentation
* Node.js Docker Best Practices
* Docker Compose Guides

## 🤝 Contributing

1. Fork repo
2. Create branch
3. Commit changes
4. Push and open PR

## 📄 License

MIT License

## 🙏 Acknowledgments

* Node.js community
* Docker team
* Open source contributors
