# Use lightweight, unprivileged Nginx image
FROM nginxinc/nginx-unprivileged:stable-alpine

# Add application metadata
LABEL org.opencontainers.image.title="DevOps Web Application"
LABEL org.opencontainers.image.description="Docker and Kubernetes deployment project"

# Copy application files into Nginx web directory
COPY --chown=nginx:nginx index.html /usr/share/nginx/html/index.html

# Expose application port
EXPOSE 8080
