FROM golang:1.25-alpine3.23 AS build

WORKDIR /usr/src/app

COPY src .

RUN go build -v -o /usr/local/bin/app main.go 

FROM scratch
WORKDIR /usr/src/app
COPY --from=build /usr/local/bin/app /app
CMD [ "/app" ]