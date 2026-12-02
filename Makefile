# Variables
MIX=mix
GLEAM_FIRST_YEAR=2026
# Strip leading zeros so DAY=1 and DAY=01 both work
DAY_NUMBER=$(shell echo $(DAY) | sed 's/^0*//')
PADDED_DAY=$(shell printf '%02d' $(DAY_NUMBER))
GLEAM_SOLUTION=gleam/src/y$(YEAR)/day$(PADDED_DAY).gleam

# Default target: Show usage
help:
	@echo "Usage:"
	@echo "  make new YEAR=YYYY DAY=DD     # Generate a new solution template for the given year and day"
	@echo "  make run YEAR=YYYY DAY=DD     # Run the solution for the given year and day"
	@echo "  make fmt                      # Format the codebase"

# Ensure YEAR and DAY are defined
check-variables:
	@if [ -z "$(YEAR)" ] || [ -z "$(DAY)" ]; then \
		echo "Error: YEAR and DAY must be provided. Usage: make <target> YEAR=YYYY DAY=DD"; \
		exit 1; \
	fi

# Generate a new solution template
new: check-variables
	@if [ $(YEAR) -ge $(GLEAM_FIRST_YEAR) ]; then \
		if [ -e $(GLEAM_SOLUTION) ]; then echo "$(GLEAM_SOLUTION) already exists. Aborting."; exit 1; fi; \
		mkdir -p gleam/src/y$(YEAR) data/$(YEAR); \
		sed -e 's/__YEAR__/$(YEAR)/' -e 's/__DAY__/$(DAY_NUMBER)/' gleam/template.gleam > $(GLEAM_SOLUTION); \
		touch data/$(YEAR)/$(PADDED_DAY).txt; \
		echo "Created $(GLEAM_SOLUTION) and data/$(YEAR)/$(PADDED_DAY).txt"; \
	else \
		$(MIX) solution.new --year $(YEAR) --day $(DAY); \
	fi

# Run the solution
run: check-variables
	@if [ $(YEAR) -ge $(GLEAM_FIRST_YEAR) ]; then \
		cd gleam && gleam run -m y$(YEAR)/day$(PADDED_DAY); \
	else \
		$(MIX) run lib/solutions/$(YEAR)/$(DAY).exs; \
	fi

# Format the codebase
fmt:
	@$(MIX) format
	@cd gleam && gleam format src
