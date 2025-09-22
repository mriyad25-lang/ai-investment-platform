FROM node:20-alpine AS deps
WORKDIR /app
COPY package*.json ./
COPY apps ./apps
COPY packages ./packages
RUN npm install

FROM node:20-alpine AS build
WORKDIR /app
COPY --from=deps /app /app
RUN npm run build -w @platform/api

FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV API_PORT=8080
COPY --from=build /app /app
EXPOSE 8080
CMD ["node", "apps/api/dist/main.js"]
