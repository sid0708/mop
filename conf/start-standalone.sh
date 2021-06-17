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

# setting backlog_quota/retention policy
# public/default ns is used in standalone/pcn for now
bin/pulsar-admin namespaces set-retention -s $DEFAULT_NS_RETENTION_SIZE -t 24h public/default
if [ $? -eq 0 ]; then
    echo "namespace public/default retention policy set"
fi
bin/pulsar-admin namespaces set-backlog-quota --limit $DEFAULT_NS_BACKLOG_QUOTA --policy consumer_backlog_eviction public/default
if [ $? -eq 0 ]; then
    echo "namespace public/default backlog-quota policy set"
fi
bin/pulsar-admin namespaces set-message-ttl -ttl $DEFAULT_NS_MSG_SIZE public/default
if [ $? -eq 0 ]; then
    echo "namespace public/default message_ttl policy set"
fi

if [ ! -z "$NETTY_TENANT_P66" -a "$NETTY_TENANT_P66" != " " ]; then
    ./start-netty.sh
fi

fg %1
