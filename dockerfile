FROM node:20-slim

RUN apt-get update && \
  apt-get upgrade -y && \
  apt-get install -y \
  chromium \
  fonts-ipafont-gothic \
  fonts-wqy-zenhei \
  fonts-thai-tlwg \
  fonts-kacst \
  fonts-freefont-ttf \
  --no-install-recommends && \
  rm -rf /var/lib/apt/lists/*

WORKDIR /app


COPY package.json pnpm-lock.yaml ./

RUN npm install pnpm -g

# Puppeteer は同梱ブラウザをダウンロードしない（システム Chromium を使用）
ENV PUPPETEER_SKIP_DOWNLOAD="true"
RUN pnpm install --frozen-lockfile

COPY . .

RUN pnpm build

ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium
CMD ["pnpm", "start"]