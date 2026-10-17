.PHONY: stow install

default: install stow

PACKAGES = $(patsubst %/, %, $(wildcard */))

stow:
	@stow $(PACKAGES) --target $(HOME)

install:
	@brew bundle --verbose
