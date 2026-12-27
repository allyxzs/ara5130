CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5130-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5130 demo
grafico:
	./bin/ara5130 grafico assets/grafico.svg
serve:
	./bin/ara5130 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5130 demo
	./bin/ara5130 grafico /tmp/ara5130-grafico.svg
	diff assets/grafico.svg /tmp/ara5130-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5130-bin
clean:
	rm -f bin/ara5130-bin
