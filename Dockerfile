# Multi-stage Dockerfile for building a production image
FROM node:18-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM node:18-alpine AS runtime
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY --from=builder /app/dist ./dist
# If you have a server entry (e.g., server.js), copy it:
# COPY --from=builder /app/server.js ./server.js
ENV NODE_ENV=production
EXPOSE 3000
# Update CMD to match your production start command
CMD ["node", "server.js"]
