prefix = /usr
bindir = $(prefix)/bin
datadir = $(prefix)/share/sutta

REPONAME = vlastavesely/bilara-data
TARBALL_URI = https://api.github.com/repos/$(REPONAME)/tarball/published


all: data

published.tar.gz:
	wget $(TARBALL_URI) -qO published.tar.gz

data: data/pa data/en

data/pa: published.tar.gz
	mkdir -p $@
	tar -C data/pa -xf $< --wildcards '*/root/pli/ms/sutta/*' --strip-components=5

data/en: published.tar.gz
	mkdir -p $@
	tar -C data/en -xf $< --wildcards '*/translation/en/sujato/sutta/*' --strip-components=5

install:
	install -m 0755 -d $(bindir) $(datadir)
	install -m 0755 sutta $(bindir)
	cp -rf data $(datadir)

uninstall:
	rm -f $(bindir)/sutta
	rm -rf $(datadir)

clean:
	rm -f published.tar.gz
	rm -rf data
