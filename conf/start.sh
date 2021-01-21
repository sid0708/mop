#!/bin/bash

TENANT="public"
NAMESPACE="default"
TOPIC1="netty-topic"
SUB1="netty-sub"

SOURCE1="netty"

source_logname="post-start-sources"
consumer_logname="post-start-consumers"
current_time=$(date '+%m-%d-%y-%H-%M-%S')
source_filename=logs/$source_logname.$current_time

# turn on bash's job control
set -m

echo "Starting Pulsar broker..." > $source_filename

bin/pulsar standalone &

echo "Waiting for broker to be ready..." >> $source_filename
# make sure the pulsar broker is started
sleep 60s

# bin/pulsar-admin topics unsubscribe -s $SUB1 persistent://$TENANT/$NAMESPACE/$TOPIC1
# bin/pulsar-admin sources delete --name $SOURCE1

echo "Starting Pulsar source connectors..." >> $source_filename

# start netty source connector 10660
bin/pulsar-admin sources create --archive connectors/pulsar-io-netty-2.6.1.nar --tenant $TENANT --namespace $NAMESPACE --name $SOURCE1 --destination-topic-name $TOPIC1 --source-config-file conf/netty-source-config.yaml --parallelism 1 &

# make sure the sources are started
sleep 10s

echo "Pulsar source connectors started succesfully."  >> $source_filename
bin/pulsar-admin sources list >> $source_filename

consumer_filename=logs/$consumer_logname.$current_time
echo "Starting Pulsar consumers..."  > $consumer_filename

# start consumer for topic netty-topic
bin/pulsar-client consume -t Exclusive -s $SUB1 $TOPIC1 -n 0 >> $consumer_filename &

# echo "Pulsar consumers started succesfully."  >> $consumer_filename

fg %1
