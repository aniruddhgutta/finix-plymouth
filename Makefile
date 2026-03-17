PREFIX ?= /usr/share
THEMEDIR = $(PREFIX)/plymouth/themes/finix-theme
DESTDIR ?=

IMAGES = $(wildcard images/*.png)

install:
	install -d $(DESTDIR)$(THEMEDIR)/images
	install -m 644 finix-theme.script $(DESTDIR)$(THEMEDIR)/
	install -m 644 $(IMAGES) $(DESTDIR)$(THEMEDIR)/images/
	sed 's|@themedir@|$(THEMEDIR)|g' finix-theme.plymouth.in > $(DESTDIR)$(THEMEDIR)/finix-theme.plymouth

.PHONY: install
