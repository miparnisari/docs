RTD_PORT ?= 8000
RTD_OUT := tmp/rtd

.PHONY: vendor
vendor: ## vendor hugo modules
	./hack/vendor

.PHONY: rtd-build
rtd-build: ## build the site with the commands from .readthedocs.yaml, output in tmp/rtd/html
	docker build -t docs-rtd hack/rtd
	rm -rf $(RTD_OUT)
	mkdir -p $(RTD_OUT)
	docker run --rm \
		-v "$(CURDIR)":/project -w /project \
		-e HOME=/tmp/rtd-home \
		-e READTHEDOCS_OUTPUT=/project/$(RTD_OUT) \
		-e READTHEDOCS_CANONICAL_URL=http://localhost:$(RTD_PORT)/ \
		docs-rtd hack/rtd/build.sh

.PHONY: rtd
rtd: rtd-build ## build like Read the Docs, then serve at http://localhost:$(RTD_PORT)
	python3 -m http.server $(RTD_PORT) -d $(RTD_OUT)/html
