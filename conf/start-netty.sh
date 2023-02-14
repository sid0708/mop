#!/bin/bash

source_logname="post-start-sources"
consumer_logname="post-start-consumers"
current_time=$(date '+%m-%d-%y-%H-%M-%S')
source_filename=logs/$source_logname.$current_time

# turn on bash's job control
# set -m

# create namespace for p66
# bin/pulsar-admin namespaces create $NETTY_TENANT_P66/$NETTY_NAMESPACE_P66

if [ ! -z "$NETTY_TENANT_P66" -a "$NETTY_TENANT_P66" != " " ]; then
    echo "Starting Pulsar netty connectors..." > $source_filename

    # start netty source connector for p66/sweeny
    bin/pulsar-admin sources create --archive connectors/pulsar-io-netty-2.10.3.3.nar \
        --tenant $NETTY_TENANT_P66 --namespace $NETTY_NAMESPACE_P66 --name $NETTY_SOURCE_P66_SWEENY \
        --destination-topic-name $NETTY_TENANT_P66/$NETTY_NAMESPACE_P66/$NETTY_TOPIC_P66_SWEENY \
        --source-config-file conf/$NETTY_CONF_P66_SWEENY --parallelism $NETTY_SOURCE_REPLICA &

    echo "Waiting for the first source to be ready..." >> $source_filename
    sleep 10s

    # bin/pulsar-admin topics unsubscribe -s $SUB1 persistent://$TENANT/$NAMESPACE/$TOPIC1
    # bin/pulsar-admin sources delete --name $SOURCE1

    # start netty source connector for p66/woodriver
    bin/pulsar-admin sources create --archive connectors/pulsar-io-netty-2.10.3.3.nar \
        --tenant $NETTY_TENANT_P66 --namespace $NETTY_NAMESPACE_P66 --name $NETTY_SOURCE_P66_WOODRIVER \
        --destination-topic-name $NETTY_TENANT_P66/$NETTY_NAMESPACE_P66/$NETTY_TOPIC_P66_WOODRIVER \
        --source-config-file conf/$NETTY_CONF_P66_WOODRIVER --parallelism $NETTY_SOURCE_REPLICA &

    # make sure the sources are started
    sleep 10s

    echo "Pulsar source connectors started succesfully."  >> $source_filename
    bin/pulsar-admin sources list >> $source_filename

    consumer_filename=logs/$consumer_logname.$current_time

    # Optionally, start consumers on the above topics
    echo "Starting Pulsar consumers..."  > $consumer_filename

    # start consumer for topic netty-topic
    # bin/pulsar-client consume -t Exclusive -s sub1-sweeny $NETTY_TENANT_P66/$NETTY_NAMESPACE_P66/$NETTY_TOPIC_P66_SWEENY -n 0 >> $consumer_filename &

    # echo "Pulsar consumers started succesfully."  >> $consumer_filename
fi

# fg %1
