FROM node:22-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build

###################################

FROM node:lts-alpine

# install simple http server for serving static content
RUN npm install -g http-server@14.1.1

# make the 'app' folder the current working directory
WORKDIR /app

COPY --from=builder /app/dist /app/dist

EXPOSE 8080

CMD [ "http-server", "dist", "-p", "8080", "--proxy", "http://localhost:8080?" ]
