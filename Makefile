PACKAGE_REGISTRY := registry.petuum.com
PACKAGE_PATH := /dev/pulsar
PACKAGE_NAME := pulsar-mop

# NETTY_ package does not include mqtt handler
NETTY_PACKAGE_NAME := pulsar-netty

# PACKAGE_VERSION := $(shell ../../GENVER)
# PACKAGE_VERSION := 2.6.1-1228 # last version
# PACKAGE_VERSION := 2.6.1-031816
# PACKAGE_VERSION := 2.6.3-051803

PACKAGE_VERSION := 2.6.4-061802

NETTY_PACKAGE_VERSION := 2.6.3-051801

DOCKER := docker

PACKAGE_REPOSITORY   := $(PACKAGE_REGISTRY)$(PACKAGE_PATH)/$(PACKAGE_NAME)

NETTY_PACKAGE_REPOSITORY   := $(PACKAGE_REGISTRY)$(PACKAGE_PATH)/$(NETTY_PACKAGE_NAME)

IMAGE_TAG    		:= $(PACKAGE_REPOSITORY):$(PACKAGE_VERSION)

NETTY_IMAGE_TAG    := $(NETTY_PACKAGE_REPOSITORY):$(NETTY_PACKAGE_VERSION)

TEST_TAG     := $(PACKAGE_REPOSITORY):test-$(PACKAGE_VERSION)

build-test: 
	$(DOCKER) build --tag $(TEST_TAG) .

push-test: build-test
	$(DOCKER) push $(TEST_TAG)

build: 
	$(DOCKER) build --tag $(IMAGE_TAG) .

release: build
	$(DOCKER) push $(IMAGE_TAG)

build-netty:
	$(DOCKER) build --tag $(NETTY_IMAGE_TAG) -f Dockerfile.netty .
	

all: debug

.PHONY: all debug release

