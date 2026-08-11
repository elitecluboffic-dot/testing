#!/bin/bash
echo "tunneluser:${SSH_PASSWORD}" | chpasswd
exec /usr/sbin/sshd -D
