#!/bin/bash

# LaTeX compilation script with automatic PATH detection
# Supports both latexmk and manual compilation

# Function to find and add LaTeX to PATH
setup_latex_path() {
    local latex_paths=(
        "/usr/local/texlive/2025/bin/universal-darwin"
        "/usr/local/texlive/2024/bin/universal-darwin"
        "/usr/local/texlive/2023/bin/universal-darwin"
        "/usr/local/texlive/2022/bin/universal-darwin"
        "/Library/TeX/texbin"
        "/usr/bin"
    )
    
    for path in "${latex_paths[@]}"; do
        if [ -d "$path" ]; then
            export PATH="$path:$PATH"
            echo "Added LaTeX path: $path"
            break
        fi
    done
}

# Setup LaTeX PATH
setup_latex_path

# Check if latexmk is available
if command -v latexmk >/dev/null 2>&1; then
    echo "Using latexmk for compilation..."
    latexmk -pdf main.tex
else
    echo "Using manual compilation..."
    # Manual compilation process
    platex main.tex
    pbibtex main
    platex main.tex
    platex main.tex
    dvipdfmx main.dvi
fi

echo "Compilation completed!"