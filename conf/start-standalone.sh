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

if [ -z "$PULSAR_NETTY_ENABLED" ]; then
    # p66 namespace should be created already
    bin/pulsar-admin namespaces public $NETTY_NAMESPACE_P66
    if [ $? -eq 0 ]; then
        echo "$NETTY_NAMESPACE_P66 already exsited"
        break
    fi
    bin/pulsar-admin namespaces create $NETTY_TENANT_P66/$NETTY_NAMESPACE_P66 &
    sleep 10s    
    
    # bin/pulsar-admin topics unsubscribe -s $SUB1 persistent://$TENANT/$NAMESPACE/$TOPIC1
    # bin/pulsar-admin sources delete --name $SOURCE1
    echo "Starting Pulsar source connectors..." >> $source_filename

    # start netty source connector for p66/sweeny
    bin/pulsar-admin sources create --archive connectors/pulsar-io-netty-2.6.1.nar --tenant $NETTY_TENANT_P66 --namespace $NETTY_NAMESPACE_P66 --name $NETTY_SOURCE_P66_SWEENY --destination-topic-name $NETTY_TOPIC_P66_SWEENY --source-config-file conf/$NETTY_CONF_P66_SWEENY --parallelism 1 &

    # echo "Waiting for the first source to be ready..." >> $source_filename
    sleep 10s

    # start netty source connector for p66/woodriver
    bin/pulsar-admin sources create --archive connectors/pulsar-io-netty-2.6.1.nar --tenant $NETTY_TENANT_P66 --namespace $NETTY_NAMESPACE_P66 --name $NETTY_SOURCE_P66_WOODRIVER --destination-topic-name $NETTY_TOPIC_P66_WOODRIVER --source-config-file conf/$NETTY_CONF_P66_WOODRIVER --parallelism 1 &

    # make sure the sources are started
    sleep 10s

    # echo "Pulsar netty connectors started succesfully."  >> $source_filename
    bin/pulsar-admin sources list >> $source_filename

    # consumer_filename=logs/$consumer_logname.$current_time
    echo "Starting Pulsar consumers..."  > $consumer_filename

    # start consumer for topic netty-topic
    # bin/pulsar-client consume -t Exclusive -s $SUB1 $NETTY_TOPIC_P66_SWEENY -n 0 >> $consumer_filename &

    # echo "Pulsar consumers started succesfully."  >> $consumer_filename
fi

fg %1
