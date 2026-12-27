CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4759-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4759 demo
grafico:
	./bin/ara4759 grafico assets/grafico.svg
serve:
	./bin/ara4759 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4759 demo
	./bin/ara4759 grafico /tmp/ara4759-grafico.svg
	diff assets/grafico.svg /tmp/ara4759-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4759-bin
clean:
	rm -f bin/ara4759-bin
