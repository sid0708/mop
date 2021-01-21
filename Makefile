PACKAGE_REGISTRY := registry.petuum.com
PACKAGE_PATH := /dev/pulsar
PACKAGE_NAME := pulsar-mop
# PACKAGE_VERSION := $(shell ../../GENVER)
# PACKAGE_VERSION := 2.6.1-1118 # last version
# PACKAGE_VERSION := 2.6.1-1228 # last version
PACKAGE_VERSION := 2.6.1-0117

DOCKER := docker
PACKAGE_REPOSITORY   := $(PACKAGE_REGISTRY)$(PACKAGE_PATH)/$(PACKAGE_NAME)

IMAGE_TAG    := $(PACKAGE_REPOSITORY):$(PACKAGE_VERSION)
TEST_TAG     := $(PACKAGE_REPOSITORY):test-$(PACKAGE_VERSION)

build-test: 
	$(DOCKER) build --tag $(TEST_TAG) .

push-test: build-test
	$(DOCKER) push $(TEST_TAG)

build: 
	$(DOCKER) build --tag $(IMAGE_TAG) .

release: build
	$(DOCKER) push $(IMAGE_TAG)

build-s1:
	$(DOCKER) build --tag $(IMAGE_TAG)-s1 -f Dockerfile.s1 .
	

all: debug

.PHONY: all debug release

