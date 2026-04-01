
# for the backend, you can use the following Dockerfile:
# FROM node:20-alpine

# COPY ./backend .

# RUN npm install 

# CMD ["node", "server.js"] 

# for the whole application, you can use the following Dockerfile:
FROM node:20-alpine as frontend-builder

COPY ./frontend /app

WORKDIR /app

RUN npm install 

RUN npm run build


# for the backend 

FROM node:20-alpine

COPY ./backend /app

WORKDIR /app

RUN npm install

# copy the built frontend files to the backend's public directory

COPY --from=frontend-builder /app/dist /app/public

CMD ["node", "server.js"]