FROM node:20-bookworm-slim

RUN apt update && \
  apt upgrade -y && \
  apt install -y \
  chromium \
  fonts-ipafont-gothic \
  fonts-wqy-zenhei \
  fonts-thai-tlwg \
  fonts-kacst \
  fonts-freefont-ttf \
  libxss1 \
  libgtk2.0-0 \
  libnss3 \
  libatk-bridge2.0-0 \
  libdrm2 \
  libxkbcommon0 \
  libgbm1 \
  libasound2 && \
  rm -rf /var/lib/apt/lists/*

WORKDIR /app



COPY package.json pnpm-lock.yaml ./

RUN npm install pnpm -g

# Puppeteer は同梱ブラウザをダウンロードしない（システム Chromium を使用）
ENV PUPPETEER_SKIP_DOWNLOAD=1
RUN pnpm install --frozen-lockfile

COPY . .

RUN pnpm build

ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium
CMD ["pnpm", "start"]