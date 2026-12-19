# syntax=docker/dockerfile:1.7
FROM golang:1.25-alpine AS builder
WORKDIR /src/Server/MuchToDo
COPY Server/MuchToDo/go.mod Server/MuchToDo/go.sum ./
RUN go mod download
COPY Server/MuchToDo/ ./
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags='-s -w' -o /out/much-todo ./cmd/api

FROM alpine:3.22
RUN addgroup -S app && adduser -S -G app app && apk add --no-cache ca-certificates wget
WORKDIR /app
COPY --from=builder /out/much-todo /app/much-todo
USER app
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 CMD wget -q -O - http://127.0.0.1:8080/health >/dev/null || exit 1
ENTRYPOINT ["/app/much-todo"]
