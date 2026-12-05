FROM node:22-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY server.js ./
ARG APP_VERSION=dev
ENV NODE_ENV=production APP_VERSION=$APP_VERSION
EXPOSE 3000
USER node
CMD ["node", "server.js"]
