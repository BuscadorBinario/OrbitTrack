FROM node:22-alpine
WORKDIR /app
COPY package.json ./
COPY backend/node-api/package.json backend/node-api/package-lock.json ./backend/node-api/
RUN npm ci --prefix backend/node-api --omit=dev
COPY . .
ENV NODE_ENV=production PORT=3000 HOST=0.0.0.0
EXPOSE 3000
CMD ["node","backend/node-api/server.js"]
