FROM node:lts as builder

WORKDIR /app

COPY package.json ./


RUN npm install -g pnpm
RUN pnpm install

COPY . .

ENV NODE_OPTIONS=--max-old-space-size=4096

ARG VITE_BASE_API

ENV VITE_BASE_API=${VITE_BASE_API}

RUN pnpm run build

FROM nginx:latest

COPY --from=builder /app/dist /usr/share/nginx/html

COPY ./nginx/default.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]