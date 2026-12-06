VERSION ?= 1.0.0

.PHONY: all bootstrap build test test-gui verify clean update submodules

all: build

submodules:
	git submodule update --init --recursive

bootstrap: submodules
	@echo "submodules ready"

build: submodules
	$(MAKE) -C ubton-build build

test:
	$(MAKE) -C ubton-build test

test-gui:
	$(MAKE) -C ubton-build test-gui

verify:
	$(MAKE) -C ubton-build verify

clean:
	$(MAKE) -C ubton-build clean

update:
	git submodule update --remote --merge
