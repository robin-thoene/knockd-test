#!/bin/bash
/usr/sbin/ufw default deny incoming
/usr/sbin/ufw enable --force
/usr/sbin/knockd -d
exec /usr/sbin/sshd -D -e
