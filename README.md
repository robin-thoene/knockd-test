# knockd-test

## Running the setup

1. start the compose setup using `docker compose -f docker-compose.yaml up -d --build --force-recreate`
2. connect into the containers using `docker exec -it CONTAINER_NAME /bin/bash`
3. try to ssh into the server using
   - username: test
   - password: test
   - hostname: ssh-server
   - -> `ssh test@ssh-server`

## Setup documentation

![compose diagram](./assets/compose-diagram.png)

The [docker-compose.yaml](./docker-compose.yaml) creates a setup of ssh clients and one server over
different networks. With that you can test the expected results:

- container outside the same network **can not** ssh into the server
- container in the same network, but without the knock config **can not** ssh into the server
- container in the same network and with valid knock config **can** shh into the server

