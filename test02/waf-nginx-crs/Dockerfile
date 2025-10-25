FROM owasp/modsecurity-crs:nginx-1.24

# Copy custom configuration
COPY nginx.conf /etc/nginx/nginx.conf
COPY modsecurity.conf /etc/nginx/modsecurity.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
