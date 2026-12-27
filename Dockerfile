FROM nginx:alpine
ENV PORT=8080
COPY default.conf.template /etc/nginx/templates/default.conf.template
COPY dist /usr/share/nginx/html
RUN chmod -R a+rX /usr/share/nginx/html
COPY stock.sh /opt/stock.sh
CMD ["sh","-c","sh /opt/stock.sh & exec /docker-entrypoint.sh nginx -g 'daemon off;'"]
