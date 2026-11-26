SHELL=/bin/bash

aisstream.zip: aisstream
	rm -f $@
	zip -r $@ $<

aisstream: pyproject.toml $(wildcard plugin.* *.py *.*js *.css *.json *.svg *.md icons/*)
	mkdir -p $@
	cp -rv * $@ || true
	rm -rf $@/__*
	sed -i 's/^__version__.*/__version__ = $(shell grep version $< | cut -d' ' -f3)/' $@/plugin.py

clean:
	rm -rf aisstream.zip aisstream __pycache__
