FROM node:20-alpine

WORKDIR /app

COPY package.json pnpm-lock.yaml ./

RUN npm install pnpm -g

RUN pnpm install

COPY . .

RUN pnpm build

CMD ["pnpm", "start"]