FROM oven/bun:1.2.21 AS build

WORKDIR /app/docs

COPY docs/package.json docs/bun.lock ./
RUN bun install --frozen-lockfile

COPY docs/ ./
RUN bun run build

FROM nginx:1.27.4-alpine

COPY --from=build /app/docs/dist /usr/share/nginx/html

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
