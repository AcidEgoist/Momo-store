FROM golang:alpine AS builder
COPY . /build
WORKDIR /build
RUN go build -o /target/momo-store ./cmd/api

FROM alpine
WORKDIR /app
COPY --from=builder /target/momo-store /app
EXPOSE 8081
CMD ["./momo-store"]
