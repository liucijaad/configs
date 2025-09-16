#!/usr/bin/env bash

NETWORK_NAME=$(LANG=C nmcli d | grep connected  | awk '{print $4}')

echo $NETWORK_NAME | awk '{print $1}'
