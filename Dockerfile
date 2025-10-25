# Stage 1: Build frontend
FROM node:18 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Stage 2: Run with a simple Node server
FROM node:18
WORKDIR /app
COPY --from=build /app/dist ./dist
RUN npm install -g serve
EXPOSE 4173

CMD ["serve", "-s", "dist", "-l", "4173"]
