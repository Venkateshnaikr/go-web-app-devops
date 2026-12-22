
# Stage 1: Build the Go application
FROM golang:1.22 AS builder

WORKDIR /app

COPY go.mod ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o go-web-app .

# Stage 2: Create the final image
FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/go-web-app .

COPY --from=builder /app/static ./static

EXPOSE 8080

CMD ["./go-web-app"]
