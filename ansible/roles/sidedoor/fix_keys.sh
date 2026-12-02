#!/bin/bash -ex

# remove old key from known_hosts
ssh root@blue "ssh-keygen -f '/etc/sidedoor/known_hosts' -R 'ps1.fpgas.online'"

# get current key from server, store to known_hosts
ssh root@blue "ssh-keyscan -q -H ps1.fpgas.online >> /etc/sidedoor/known_hosts"

# fix owner
ssh root@blue "chown sidedoor: /etc/sidedoor/known_hosts"


# re-create public key from private key
ssh root@blue "ssh-keygen -e -f /etc/sidedoor/id_rsa > /etc/sidedoor/id_rsa.pub"

# install pirvate key on server
ssh -A root@blue "ssh-copy-id -F /etc/sidedoor/config videoteam@ps1.fpgas.online"
