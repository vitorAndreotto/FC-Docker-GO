FROM golang:1.25-alpine3.23 AS build

WORKDIR /usr/src/app

RUN apk add --no-cache upx

COPY src .

RUN CGO_ENABLED=0 go build -ldflags="-s -w" -trimpath -o /usr/local/bin/app main.go \
    && upx --best --lzma /usr/local/bin/app

FROM scratch
COPY --from=build /usr/local/bin/app /app
CMD [ "/app" ]