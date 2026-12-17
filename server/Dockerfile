FROM ubuntu:22.04
RUN apt-get update && apt-get install -y openssh-server knockd vim
RUN useradd test
RUN echo "test:test" | chpasswd
RUN mkdir -p /run/sshd
ENTRYPOINT ["/usr/sbin/sshd", "-D", "-e"]
