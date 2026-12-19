#!/bin/bash

/usr/sbin/ufw enable
/usr/sbin/knockd -d
exec /usr/sbin/sshd -D -e
