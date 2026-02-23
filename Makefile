.PHONY: build test run docker-build docker-run deploy

build:
	go build -o server ./app

test:
	go test -v ./app/...

run: build
	./server

docker-build:
	docker build -t k8s-microservice-demo:latest .

docker-run: docker-build
	docker run -p 8080:8080 k8s-microservice-demo:latest

deploy:
	kubectl apply -f k8s/
