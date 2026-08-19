# Multi-stage Dockerfile for React frontend
# Build stage
FROM node:18-alpine AS build

WORKDIR /app

# Install deps
COPY package*.json ./
RUN npm install --silent

# Copy source
COPY . .

# Allow passing API URL at build time: `--build-arg REACT_APP_API_URL=https://api.example.com`
ARG REACT_APP_API_URL
ENV REACT_APP_API_URL=${REACT_APP_API_URL}

# Build the app (React reads REACT_APP_* at build time)
RUN npm run build

# Production stage
FROM nginx:stable-alpine

# Copy build output to nginx html folder
COPY --from=build /app/build /usr/share/nginx/html

# Optional: custom nginx config could be copied here
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
