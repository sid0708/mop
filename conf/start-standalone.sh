#!/bin/bash

source_logname="post-start-sources"
current_time=$(date '+%m-%d-%y-%H-%M-%S')
source_filename=logs/$source_logname.$current_time

# turn on bash's job control
set -m

echo "Starting Pulsar broker..." > $source_filename

bin/pulsar standalone -nss &

echo "Waiting for pulsar broker to be ready..." >> $source_filename

# MUST make sure the pulsar broker is started
sleep 60s

if [ ! -z "$NETTY_TENANT_P66" -a "$NETTY_TENANT_P66" != " " ]; then
    # create namespace for p66
    # bin/pulsar-admin namespaces create $NETTY_TENANT_P66/$NETTY_NAMESPACE_P66
    # TODO: grant permission and set retention policy
    ./start-netty.sh
fi

fg %1
