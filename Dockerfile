FROM nginx:alpine

# Copy the existing static website into Nginx
COPY . /usr/share/nginx/html/

# Configure Nginx to listen on port 3000
RUN sed -i 's/listen[[:space:]]*80;/listen 3000;/g' /etc/nginx/conf.d/default.conf

EXPOSE 3000

CMD ["nginx", "-g", "daemon off;"]
