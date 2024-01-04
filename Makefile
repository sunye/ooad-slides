SLIDE_DIR  := src/slides/asciidoc
SITE_DIR := target/site
BOOK_DIR := target/book
RESOURCE_SOURCE_DIR := static/
RESOURCE_TARGET_DIR := $(SITE_DIR)

# Reveal.js
REVEALJS_DIR=$(SITE_DIR)/reveal.js

SLIDE_SOURCES := $(wildcard $(SLIDE_DIR)/*.adoc)
SLIDE_TARGETS := $(patsubst $(SLIDE_DIR)/%.adoc, $(SITE_DIR)/%.html, $(SLIDE_SOURCES))

.PHONY: clean slides book serve


$(SITE_DIR)/%.html: $(SLIDE_DIR)/%.adoc 
	@echo '[Generating Reveal.js website]'
	
	bundle exec asciidoctor-revealjs \
		-r asciidoctor-diagram \
		-r asciidoctor-chart \
		-o $@ $<

$(BOOK_DIR)/book.pdf: src/book/asciidoc/book.adoc
	@echo '[Generating PDF files]'
	bundle exec asciidoctor-pdf \
		-r asciidoctor-diagram \
		--attribute imagesdir=../../images \
		--attribute allow-uri-read=true \
		-o $@ $<

slides: resources $(SLIDE_TARGETS)
	bundle exec asciidoctor-revealjs --version

book: $(BOOK_DIR)/book.pdf

resources: prepare 
	@echo '[Preparing resources]'
	mkdir -p $(RESOURCE_TARGET_DIR)
	rsync -r $(RESOURCE_SOURCE_DIR)/  $(RESOURCE_TARGET_DIR)

prepare: $(REVEALJS_DIR) 

$(REVEALJS_DIR):
	git clone -b 5.0.2 --depth 1 https://github.com/hakimel/reveal.js.git $(REVEALJS_DIR) 2> /dev/null || (cd $(REVEALJS_DIR) ; git pull)

clean:
	rm -rf target

serve:
	live-server ./target/site	&
