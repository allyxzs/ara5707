CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5707-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5707 demo
grafico:
	./bin/ara5707 grafico assets/grafico.svg
serve:
	./bin/ara5707 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5707 demo
	./bin/ara5707 grafico /tmp/ara5707-grafico.svg
	diff assets/grafico.svg /tmp/ara5707-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5707-bin
clean:
	rm -f bin/ara5707-bin
