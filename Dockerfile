FROM nginx:alpine
ENV PORT=8080
COPY default.conf.template /etc/nginx/templates/default.conf.template
COPY dist /usr/share/nginx/html
RUN chmod -R a+rX /usr/share/nginx/html
