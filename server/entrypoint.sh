#!/bin/bash

ufw enable
exec /usr/sbin/sshd -D -e
