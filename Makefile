MAIN ?= main

.PHONY: build clean shell

build:
	docker compose run --rm latex latexmk $(MAIN).tex

clean:
	docker compose run --rm latex latexmk -C $(MAIN).tex

shell:
	docker compose run --rm latex bash
