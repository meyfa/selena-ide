ARG BUILDPLATFORM

# build
FROM --platform=$BUILDPLATFORM node:26.15.1-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . ./
RUN npm run prod

# production
FROM nginx:1.31.11-alpine
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
