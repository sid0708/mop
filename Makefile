PACKAGE_PATH := /dev/pulsar
PACKAGE_NAME := pulsar-mop
PACKAGE_VERSION := $(shell ../../GENVER)
PACKAGE_REGISTRY := registry.petuum.com

DOCKER := docker
PACKAGE_REPOSITORY   := $(PACKAGE_REGISTRY)$(PACKAGE_PATH)/$(PACKAGE_NAME)

IMAGE_TAG    := $(PACKAGE_REPOSITORY):$(PACKAGE_VERSION)
TEST_TAG     := $(PACKAGE_REPOSITORY):2.6.1-001

build:
	# $(DOCKER) run -ti -v ${PWD}/src:/src -w /src golang:1.12 go build -o server .

build-test: build
	$(DOCKER) build --tag $(TEST_TAG) .

push-test: build-test
	$(DOCKER) push $(TEST_TAG)

build-release: build
	$(DOCKER) build --tag $(IMAGE_TAG) .

release: build-release
	$(DOCKER) push $(IMAGE_TAG)

all: debug

.PHONY: all debug release

