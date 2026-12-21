CASK_FILES := $(wildcard Casks/*.rb)

.PHONY: check fix syntax lint format

check: syntax lint

fix:
	$(MAKE) format
	$(MAKE) check

format:
	brew style --fix $(CASK_FILES)

syntax:
	@for file in $(CASK_FILES); do \
		ruby -c "$$file" || exit 1; \
	done

lint:
	brew style $(CASK_FILES)
