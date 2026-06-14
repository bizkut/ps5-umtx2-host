#   Copyright (C) 2026
#
# This file is free software; you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the
# Free Software Foundation; either version 3 of the License, or (at your
# option) any later version.

ifdef PS5_PAYLOAD_SDK
    include $(PS5_PAYLOAD_SDK)/toolchain/prospero.mk
else
    $(error PS5_PAYLOAD_SDK is undefined)
endif

VERSION_TAG := $(shell git describe --abbrev=6 --dirty --always --tags 2>/dev/null || echo unknown)
TITLE_ID    := BIZK00001
ASSETS      := assets/param.json assets/idlesauce.png

CFLAGS := -Wall -Werror -DVERSION_TAG=\"$(VERSION_TAG)\" -I.
CFLAGS += -DTITLE_ID=\"$(TITLE_ID)\"

all: umtx2-host.elf

umtx2-host.elf: install.c payload.c $(ASSETS)
	@trap 'rm -f .payload.elf' EXIT; \
	$(CC) $(CFLAGS) -o .payload.elf payload.c && \
	$(CC) $(CFLAGS) -o $@ install.c -lSceIpmi -lSceAppInstUtil

clean:
	rm -f *.elf .payload.elf

.PHONY: all clean
