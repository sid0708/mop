# Using files from pulsar-all docker image for pulsar
# FROM apachepulsar/pulsar-standalone:2.6.1 AS pulsar
# FROM registry.petuum.com/dev/pulsar-standalone:p66-latest AS pulsar
FROM registry.petuum.com/dev/pulsar-standalone-2.6.1:p66-0123 AS pulsar

USER 0
# copy pulsar MQTT handler
COPY release/pulsar-protocol-handler-mqtt-0.3.0-SNAPSHOT.nar /pulsar/protocols/
# COPY release/pulsar-io-netty-2.6.1.nar /pulsar/

COPY conf/standalone.conf /pulsar/conf/
COPY conf/netty-config-sweeny.yaml /pulsar/conf/
COPY conf/netty-config-woodriver.yaml /pulsar/conf/
COPY conf/start-standalone.sh /pulsar/
COPY conf/start-netty.sh /pulsar/
COPY clients/* /pulsar/clients/

RUN chown -R 5000:5000 /pulsar/conf

# RUN apt-get update && apt-get upgrade -y

# RUN apt-get install io.netty:netty-all:4.1.44.Final
# RUN apt-get install libnetty-java>=4.1.44
# RUN apt-get install netty=1:4.1.7-4

WORKDIR /pulsar

EXPOSE 80 8080 6650 1883

USER 5000

# CMD ["supervisord", "-n"]

