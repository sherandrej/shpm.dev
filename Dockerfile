FROM ghcr.io/gohugoio/hugo:v0.152.2 AS build
USER root
WORKDIR /src
COPY . .
RUN hugo --minify --destination /out

FROM nginxinc/nginx-unprivileged:1.29-alpine
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /out /usr/share/nginx/html
