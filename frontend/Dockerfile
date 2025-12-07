FROM node:16.20.0-alpine3.18 AS builder
WORKDIR /usr/app
COPY . .
COPY *.json .
RUN npm install && NODE_ENV=production npm run build

FROM nginx:stable-alpine3.17-slim
WORKDIR /app/frontend
COPY --from=builder /usr/app/dist/ ./
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
