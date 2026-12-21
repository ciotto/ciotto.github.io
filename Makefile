virtualenv:
	python3 -m venv .virtualenv

requirements:
	.virtualenv/bin/pip install -r requirements.txt

init: virtualenv requirements

build: build-cv
	.virtualenv/bin/python src/make.py

runserver:
	cd docs && python3 -m http.server 8000

build-cv:
	cd markdown-cv && jekyll build -d ../docs/cv --config _config.yml,_config-build.yml

runserver-cv:
	cd markdown-cv && jekyll serve

CHROME ?= /Applications/Google Chrome.app/Contents/MacOS/Google Chrome

pdf-cv: build-cv
	"$(CHROME)" --headless --disable-gpu --no-pdf-header-footer \
		--print-to-pdf="$(CURDIR)/docs/cv/cv.pdf" \
		"file://$(CURDIR)/docs/cv/index.html"

.PHONY: virtualenv requirements init build runserver build-cv runserver-cv pdf-cv
