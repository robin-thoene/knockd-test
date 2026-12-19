#!/bin/bash
knock_ports() {
	host=$1
	shift
	for port in "$@"; do
		nmap -Pn --host-timeout 100 --max-retries 0 -p "$port" "$host"
	done
}

knock_ports ssh-server 8881 7777 9991
