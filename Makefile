include .env

build:
	sudo docker buildx build -t "grigandal625/at-tutoring-skills-front:latest" .
start:
	sudo docker run --name at-tutoring-skills-front -d -p "${PORT}:${PORT}" --env-file .env grigandal625/at-tutoring-skills-front:latest
stop:
	if sudo docker kill at-tutoring-skills-front; then echo "killed"; fi
	if sudo docker container rm at-tutoring-skills-front; then echo "removed"; fi
push:
	sudo docker push grigandal625/at-tutoring-skills-front:latest