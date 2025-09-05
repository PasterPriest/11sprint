FROM golang:1.22
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o tracker-app
CMD ["/app/tracker-app"]

#Сборка образа docker build -t pasterpriest/tracker-app:v1 .
#Запуск контейнера docker run --rm -p 8080:8080 pasterpriest/tracker-app:v1
