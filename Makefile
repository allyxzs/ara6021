CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6021-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6021 demo
grafico:
	./bin/ara6021 grafico assets/grafico.svg
serve:
	./bin/ara6021 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6021 demo
	./bin/ara6021 grafico /tmp/ara6021-grafico.svg
	diff assets/grafico.svg /tmp/ara6021-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6021-bin
clean:
	rm -f bin/ara6021-bin
