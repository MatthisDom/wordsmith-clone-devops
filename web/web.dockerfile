FROM golang:alpine AS builder
WORKDIR /app
COPY ./dispatcher.go ./
RUN CGO_ENABLED=0 go build dispatcher.go

FROM alpine:3.25 AS runner
WORKDIR /app
COPY ./static/ ./static/
COPY --from=builder /app/dispatcher .
EXPOSE 80
CMD ["./dispatcher"]
