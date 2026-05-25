PYTHON ?= python3

.PHONY: build test check

build:
	$(PYTHON) -m compileall -q skills

test:
	$(PYTHON) -m unittest discover -s skills/render-tufte-chart/tests -p 'test_*.py'

check: build test
