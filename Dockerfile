FROM nginx:1.27-alpine
LABEL org.opencontainers.image.title="Crave Food Ordering Demo"
LABEL org.opencontainers.image.description="Static food ordering demo served by Nginx"
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
