
# Production-ready Dockerfile for backend
FROM node:18-alpine

WORKDIR /usr/src/app

# Install dependencies (only production)
COPY package*.json ./
RUN npm install --production --silent

# Copy application source
COPY . .

# Set environment defaults (can be overridden at runtime)
ENV NODE_ENV=production
ENV SERVER_PORT=9000

EXPOSE 9000

# Start the app
CMD ["node", "server.js"]

