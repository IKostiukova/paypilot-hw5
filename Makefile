# SET=l06_security PROFILE=lesson-06 make eval
# The PayPilot stand must already answer on localhost:8000.

SET     ?= l06_security
PROFILE ?= lesson-06
GATE    ?= all
IMAGE   ?= python:3.12-slim
STAND_URL ?= http://host.docker.internal:8000

RUN = docker run --rm --add-host host.docker.internal:host-gateway \
      -v "$(CURDIR)":/work -w /work \
      -e SERVICE_URL=$(STAND_URL) -e SET=$(SET) -e PYTHONDONTWRITEBYTECODE=1 \
      $(IMAGE) python

.PHONY: eval validate

eval:       ## run the set; exit code 1 means at least one case is red
	$(RUN) evals/cli.py --set $(SET) --profile $(PROFILE) --gate $(GATE)

validate:   ## load the set with loader.py, call nothing
	$(RUN) evals/cli.py --set $(SET) --dry-run
