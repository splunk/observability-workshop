FROM golang:1.27-alpine AS builder
WORKDIR /src
COPY go.mod main.go ./
RUN CGO_ENABLED=0 go build -ldflags="-s -w" -o /cpu-burn .

FROM httpd:2.4-alpine
COPY --from=builder /cpu-burn /usr/local/apache2/cgi-bin/cpu-burn
COPY httpd-hpa.conf /usr/local/apache2/conf/extra/httpd-hpa.conf
RUN apk upgrade --no-cache && \
    chmod 755 /usr/local/apache2/cgi-bin/cpu-burn && \
    echo "Include conf/extra/httpd-hpa.conf" >> /usr/local/apache2/conf/httpd.conf

EXPOSE 80

LABEL org.opencontainers.image.source="https://github.com/splunk/observability-workshop" \
      org.opencontainers.image.description="Minimal Apache httpd + static Go CGI CPU-burn workload for Kubernetes HPA workshops (no PHP)"
