PREFIX ?= /usr
MANDIR ?= $(PREFIX)/man
DESTDIR ?=

.PHONY: all install uninstall clean

all: src/salix.1.gz

src/salix.1: src/salix.t2t
	txt2tags -t man -i $< -o $@

src/salix.1.gz: src/salix.1
	gzip -c $< > $@

install: all
	install -D -m 644 src/salix.1.gz $(DESTDIR)$(MANDIR)/man1/salix.1.gz

uninstall:
	rm -f $(DESTDIR)$(MANDIR)/man1/salix.1.gz

clean:
	rm -f src/salix.1 src/salix.1.gz
