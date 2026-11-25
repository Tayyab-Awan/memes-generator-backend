FROM node:24-alpine
RUN npm i -g pnpm@12.18.0

WORKDIR /app
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

RUN pnpm install --frozen-lockfile

COPY . .

EXPOSE 5000

RUN pnpm run build
ENV NODE_ENV=production

CMD ["node", "dist/main.js"]
