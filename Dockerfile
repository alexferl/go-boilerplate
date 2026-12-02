# syntax=docker/dockerfile:1

FROM golang:1.27-alpine AS builder

WORKDIR /build

RUN apk add --no-cache git

RUN addgroup -g 65532 -S nonroot && \
    adduser -u 65532 -S -D -G nonroot -s /sbin/nologin nonroot

COPY go.mod go.sum ./
RUN --mount=type=cache,target=/go/pkg/mod \
    go mod download

COPY . .

ARG GOOS=linux
ARG GOARCH=amd64
ARG CGO_ENABLED=0

RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    CGO_ENABLED=${CGO_ENABLED} GOOS=${GOOS} GOARCH=${GOARCH} \
    go build -trimpath -ldflags="-s -w" -o /build/app ./cmd/app

FROM scratch

COPY --from=builder /etc/passwd /etc/passwd
COPY --from=builder /build/app /app

USER nonroot

ENTRYPOINT ["/app"]
