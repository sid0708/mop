# Using files from pulsar-all docker image for pulsar
FROM apachepulsar/pulsar-standalone:2.6.1 AS pulsar

# Copy pulsar files from pulsar-all
# COPY --from=pulsar /pulsar /pulsar

# copy pulsar MQTT handler
COPY release/mqtt-impl/target/pulsar-protocol-handler-mqtt-0.3.0-SNAPSHOT.nar /pulsar/protocols/
COPY release/pulsar-io-netty-2.6.1.nar /pulsar/

COPY conf/standalone.conf /pulsar/conf/
COPY conf/netty-source-config.yaml /pulsar/conf/

# RUN apt-get update && apt-get upgrade -y

# RUN apt-get install io.netty:netty-all:4.1.44.Final
# RUN apt-get install libnetty-java>=4.1.44
# RUN apt-get install netty=1:4.1.7-4

WORKDIR /pulsar

EXPOSE 80 8080 6650 1883

# CMD ["supervisord", "-n"]

