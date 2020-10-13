# Using files from pulsar-all docker image for pulsar
FROM apachepulsar/pulsar-standalone:2.6.1 AS pulsar

# Copy pulsar files from pulsar-all
# COPY --from=pulsar /pulsar /pulsar

# copy pulsar MQTT handler
COPY mqtt-impl/target/pulsar-protocol-handler-mqtt-0.3.0-SNAPSHOT.nar /pulsar/protocols/

COPY standalone.conf /pulsar/conf/

WORKDIR /pulsar

EXPOSE 80 8080 6650 1883

# CMD ["supervisord", "-n"]

