src_dir = ./src
build_dir = ./build

CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -O2
LDFLAGS =

year_dirs := $(wildcard $(src_dir)/*)
years := $(notdir $(year_dirs))
days := $(shell seq -w 1 25)

$(build_dir):
	@mkdir -p $(build_dir)

$(build_dir)/%: $(src_dir)/%.cpp | $(build_dir)
	@mkdir -p $(@D)
	@$(CC) $(CFLAGS) -o $@ $< $(LDFLAGS)

define year_day_template
.PHONY: $(1)/day$(2)
$(1)/day$(2): $(build_dir)/$(1)/day$(2)
endef

$(foreach year,$(years),\
  $(foreach day,$(days),\
    $(eval $(call year_day_template,$(year),$(day)))))
  

.PHONY: clean
clean:
	@rm -rf $(build_dir)

.PHONY: all
all:
	@echo "Available targets: $(years)/day## (where ## is 01-25)"
	@echo "Example: make 2022/day01"

.PHONY: help
help:
	@echo "Usage:"
	@echo "  make <year>/day<number>  - Build specific day (e.g., make 2022/day01)"
	@echo "  make all                 - Show available targets"
	@echo "  make clean               - Remove build directory"
	@echo "  make help                - Show this help"
	@echo ""
	@echo "Available years: $(years)"

