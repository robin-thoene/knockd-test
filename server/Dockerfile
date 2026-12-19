FROM ubuntu:22.04
RUN apt-get update && apt-get install -y openssh-server knockd vim ufw
RUN ufw default deny incoming
RUN useradd test
RUN echo "test:test" | chpasswd
RUN mkdir -p /run/sshd
COPY ./entrypoint.sh .
RUN chmod +x entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
