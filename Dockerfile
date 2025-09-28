FROM golang:1.24

WORKDIR /usr/src/app

COPY go.sum go.mod ./

RUN go mod download

COPY *.go *.db ./

RUN GO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /my_app

CMD ["/my_app"]

