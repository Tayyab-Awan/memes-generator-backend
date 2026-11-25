# Build stage
FROM node:24-alpine AS BUILDER
RUN npm i -g pnpm@12.18.0

WORKDIR /app
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

RUN pnpm install --frozen-lockfile

COPY . .
RUN pnpm run build

# Runtime stage
FROM node:24-alpine AS RUNNER

WORKDIR /app
ENV NODE_ENV=production

COPY --from=BUILDER /app/package.json /app/pnpm-lock.yaml /app/pnpm-workspace.yaml ./
RUN npm i -g pnpm@12.18.0 && pnpm install --frozen-lockfile --prod && npm uninstall -g pnpm

COPY --from=BUILDER /app/dist ./dist

USER node
EXPOSE 5000

CMD ["node", "dist/main.js"]
