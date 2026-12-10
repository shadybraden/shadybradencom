# renovate: datasource=docker depName=hugomods/hugo
ARG HUGO_VERSION=0.165.0
# renovate: datasource=docker depName=git.holmlab.org/shady/nginx
ARG NGINX_VERSION=1.31.10

FROM docker.io/hugomods/hugo:${HUGO_VERSION} AS builder

WORKDIR /src
COPY . .

RUN hugo build --minify --environment production --destination /output

FROM git.holmlab.org/shady/nginx:${NGINX_VERSION}

COPY default.conf /etc/nginx/conf.d/default.conf
COPY --from=builder --chown=101:101 /output /usr/share/nginx/html

EXPOSE 8088
