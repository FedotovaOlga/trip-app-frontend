# ──── Stage 1 : Build Angular ────
FROM node:22-alpine AS builder
WORKDIR /app

# Copy package.json and install dependencies
COPY package*.json ./
RUN npm ci --silent

# Copy source code and build
COPY . .
RUN npm run build -- --configuration=production

# ──── Stage 2 : Nginx to serve static files ────
FROM nginx:1.25-alpine
COPY --from=builder /app/dist/trip-app-frontend/browser /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
