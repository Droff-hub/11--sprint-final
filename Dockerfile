FROM golang:1.21 AS builder

WORKDIR /app

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -mod=vendor -ldflags="-extldflags=-static" -o tracker .

FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/tracker .
COPY --from=builder /app/tracker.db .

CMD ["./tracker"]