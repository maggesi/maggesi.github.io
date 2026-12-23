QUARTO ?= quarto
PYTHON ?= python3

.PHONY: preview build check clean

preview:
	$(QUARTO) preview

build: clean
	$(QUARTO) render

check:
	$(PYTHON) scripts/check_site.py _site

clean:
	$(PYTHON) scripts/clean.py
