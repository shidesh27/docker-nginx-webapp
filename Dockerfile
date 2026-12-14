
FROM nginx:alpine

# Copy website files into Nginx web directory
COPY app/index.html /usr/share/nginx/html/index.html

# Copy custom Nginx configuration
COPY nginx/nginx.conf /etc/nginx/conf.d/default.conf

# Expose Nginx HTTP port
EXPOSE 80

# Run Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
