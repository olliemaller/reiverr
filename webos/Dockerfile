# syntax=docker/dockerfile:1

FROM node:24-alpine AS frontend

WORKDIR /usr/src/app

COPY package.json package-lock.json ./
COPY frontend/package.json ./frontend/package.json
RUN npm i

COPY frontend ./frontend
RUN npm run --prefix frontend build:webos

FROM node:24-alpine

RUN npm install -g @webos-tools/cli@3.2.6

WORKDIR /usr/src/app

# The app folder ares-package packs: appinfo.json and the icons, with the frontend's TV bundle next to them
COPY webos/appinfo.json webos/icon.png webos/largeIcon.png ./app/
COPY --from=frontend /usr/src/app/frontend/dist.webos ./app/
# --no-minify: the bundle is minified already
RUN ares-package --no-minify ./app -o ./out && mv ./out/*.ipk ./Reiverr.ipk

COPY --chmod=755 webos/install.sh ./install.sh
ENTRYPOINT ["/usr/src/app/install.sh"]
