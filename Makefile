# Springfield Scoop - Makefile
# Experimental application to convert news headlines into Simpson's characters

# Variables
PYTHON := python3
UV := uv
VENV_DIR := .venv
PROJECT_NAME := springfield-scoop
MAIN_SCRIPT := main.py
SRC_DIR := src
OUTPUTS_DIR := outputs
BUILD_DIR := build
DIST_DIR := dist

# Default target
.DEFAULT_GOAL := help

# Phony targets
.PHONY: help install clean run build test lint format check-uv

# Help target - displays available commands
help:
	@echo "Springfield Scoop - Available Make targets:"
	@echo ""
	@echo "  install    - Install dependencies using uv and set up virtual environment"
	@echo "  clean      - Remove cache files, build artifacts, and virtual environment"
	@echo "  run        - Execute the main application"
	@echo "  build      - Build distribution packages"
	@echo "  lint       - Run code linting"
	@echo "  format     - Format code using black"
	@echo "  help       - Show this help message"
	@echo ""
	@echo "Usage: make <target>"

# Check if uv is installed, install if not
check-uv:
	@if ! command -v $(UV) >/dev/null 2>&1; then \
		echo "Installing uv..."; \
		curl -LsSf https://astral.sh/uv/install.sh | sh; \
		echo "Please restart your shell or run 'source ~/.bashrc' to use uv"; \
		exit 1; \
	fi

# Install dependencies and set up development environment
install: check-uv
	@echo "Setting up Springfield Scoop development environment..."
	@echo "Creating virtual environment with uv..."
	$(UV) venv $(VENV_DIR)
	@echo "Installing dependencies from requirements.txt..."
	$(UV) pip install -r requirements.txt
	@echo "Installing project in development mode..."
	$(UV) pip install -e .
	@echo ""
	@echo "✅ Installation complete!"
	@echo "To activate the virtual environment, run:"
	@echo "  source $(VENV_DIR)/bin/activate"

# Clean up generated files and directories
clean:
	@echo "Cleaning up Springfield Scoop project..."
	@echo "Removing Python cache files..."
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name "*.egg-info" -exec rm -rf {} + 2>/dev/null || true
	@echo "Removing build artifacts..."
	rm -rf $(BUILD_DIR)
	rm -rf $(DIST_DIR)
	rm -rf .pytest_cache
	rm -rf .coverage
	@echo "Removing virtual environment..."
	rm -rf $(VENV_DIR)
	@echo "Cleaning example outputs..."
	rm -f $(OUTPUTS_DIR)/simpsons_news_*.md
	@echo "✅ Cleanup complete!"

# Run the main application
run:
	@echo "Running Springfield Scoop..."
	@if [ ! -d "$(VENV_DIR)" ]; then \
		echo "❌ Virtual environment not found. Please run 'make install' first."; \
		exit 1; \
	fi
	@echo "Executing main script..."
	$(VENV_DIR)/bin/python $(MAIN_SCRIPT)

# Build distribution packages
build: check-uv
	@echo "Building Springfield Scoop distribution packages..."
	@if [ ! -d "$(VENV_DIR)" ]; then \
		echo "❌ Virtual environment not found. Please run 'make install' first."; \
		exit 1; \
	fi
	@echo "Installing build dependencies..."
	$(UV) pip install build
	@echo "Creating distribution packages..."
	$(VENV_DIR)/bin/python -m build
	@echo "✅ Build complete! Check $(DIST_DIR)/ for packages."

# Lint code using available linters
lint:
	@echo "Running code linting..."
	@if [ ! -d "$(VENV_DIR)" ]; then \
		echo "❌ Virtual environment not found. Please run 'make install' first."; \
		exit 1; \
	fi
	@echo "Installing linting tools..."
	$(UV) pip install flake8 pylint
	@echo "Running flake8..."
	$(VENV_DIR)/bin/flake8 $(SRC_DIR)/ $(MAIN_SCRIPT) --max-line-length=88 --ignore=E203,W503
	@echo "Running pylint..."
	$(VENV_DIR)/bin/pylint $(SRC_DIR)/ $(MAIN_SCRIPT) --disable=C0114,C0116,R0903

# Format code using black
format:
	@echo "Formatting code with black..."
	@if [ ! -d "$(VENV_DIR)" ]; then \
		echo "❌ Virtual environment not found. Please run 'make install' first."; \
		exit 1; \
	fi
	@echo "Installing black..."
	$(UV) pip install black
	@echo "Formatting Python files..."
	$(VENV_DIR)/bin/black $(SRC_DIR)/ $(MAIN_SCRIPT)
	@echo "✅ Code formatting complete!"

# Development workflow - install, format, lint, and run
dev: install format lint run

# Show project status
status:
	@echo "Springfield Scoop Project Status:"
	@echo "================================="
	@echo "Virtual Environment: $(if $(wildcard $(VENV_DIR)),✅ Present,❌ Missing)"
	@echo "Main Script: $(if $(wildcard $(MAIN_SCRIPT)),✅ Present,❌ Missing)"
	@echo "Source Directory: $(if $(wildcard $(SRC_DIR)),✅ Present,❌ Missing)"
	@echo "Requirements File: $(if $(wildcard requirements.txt),✅ Present,❌ Missing)"
	@echo "Example Outputs: $(shell ls -1 $(OUTPUTS_DIR)/simpsons_news_*.md 2>/dev/null | wc -l) files"
	@echo ""
	@echo "UV Installation: $(if $(shell command -v $(UV) 2>/dev/null),✅ Installed,❌ Not installed)"
	@echo "Python Version: $(shell $(PYTHON) --version 2>/dev/null || echo 'Not found')"
