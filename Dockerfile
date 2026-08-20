FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY global-distribution-map.pdf /usr/share/nginx/html/global-distribution-map.pdf
