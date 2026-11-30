# --------------------------------------------------
# Base Image
# --------------------------------------------------
FROM nginxinc/nginx-unprivileged:stable-alpine

# --------------------------------------------------
# Application Metadata
# --------------------------------------------------
LABEL org.opencontainers.image.title="DevOps Web Application" \
      org.opencontainers.image.description="Containerized web application deployed using Docker and Kubernetes" \
      org.opencontainers.image.version="1.0.0" \
      org.opencontainers.image.vendor="DevOps Project"

# --------------------------------------------------
# Application Configuration
# --------------------------------------------------
WORKDIR /usr/share/nginx/html

# Copy application files with correct ownership
COPY --chown=nginx:nginx index.html .

# --------------------------------------------------
# Container Configuration
# --------------------------------------------------

# Run application as non-root user
USER nginx

# Expose Nginx application port
EXPOSE 8080

# --------------------------------------------------
# Health Check
# --------------------------------------------------
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD wget -q --spider http://127.0.0.1:8080/ || exit 1
