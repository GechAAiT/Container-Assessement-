# ---------- Build stage ----------
FROM golang:1.25.5-alpine AS builder

WORKDIR /build

# Copy go.mod and go.sum
COPY much-to-do/Server/MuchToDo/go.mod much-to-do/Server/MuchToDo/go.sum ./

# Download dependencies
RUN go mod download

# Copy all source code
COPY much-to-do/Server/MuchToDo/ .

# Build the main package
RUN go build -o app ./cmd/api

# ---------- Runtime stage ----------
FROM alpine:latest
RUN apk --no-cache add ca-certificates

WORKDIR /app
COPY --from=builder /build/app .

EXPOSE 8080
CMD ["./app"]
