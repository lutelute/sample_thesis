# Sample Thesis Template with Hansen Chapter Style

This is a clean, professional LaTeX thesis template based on the D_thesis_lute layout, featuring the beautiful Hansen chapter style with large, faded chapter numbers positioned behind elegant chapter titles.

## Features

- **Hansen Chapter Style**: Large, translucent chapter numbers (4cm font size) positioned behind chapter titles
- **University Logo**: Integrated university logo on the title page
- **Nomenclature**: Comprehensive symbol and abbreviation list with automatic generation
- **Chapter-based Organization**: Structured directories for figures, tables, and references per chapter
- **Multiple Figure Formats**: Support for EPS, PNG, and PDF figures
- **Subfigure Support**: Easy integration of subfigures and complex layouts
- **Automatic Compilation**: Multiple compilation methods with PATH problem resolution
- **Professional Typography**: Uses kpfonts and proper spacing throughout
- **Cross-platform Compatibility**: Works on macOS, Linux, and Windows

## Directory Structure

```
sample_thesis/
├── main.tex                 # Main thesis file with Hansen style
├── references.bib          # Main bibliography file
├── compile.sh              # Compilation script
├── Makefile               # Make-based compilation
├── .latexmkrc             # Latexmk configuration
└── chapters/              # Chapter-specific content
    ├── chapter1/
    │   ├── chapter1.tex
    │   ├── chap1_figs/    # Chapter 1 figures
    │   └── references/
    ├── chapter2/
    │   ├── chapter2.tex
    │   ├── chap2_figs/    # Chapter 2 figures
    │   └── references/
    └── conclusion/
        ├── conclusion.tex
        └── conclusion_figs/
```

## Hansen Chapter Style

The Hansen chapter style creates a distinctive look with:
- **Large chapter numbers**: 4cm tall, gray, sans-serif numbers
- **Elegant positioning**: Chapter numbers appear faded behind titles
- **Professional spacing**: Carefully tuned vertical and horizontal spacing
- **Right-aligned layout**: Chapter titles and numbers aligned to the right margin

## Compilation Methods

### Method 1: Using the compilation script (Recommended)
```bash
./compile.sh
```

### Method 2: Using Makefile
```bash
make              # Compile the thesis
make clean        # Remove intermediate files
make cleanall     # Remove all generated files
make rebuild      # Clean and rebuild everything
```

### Method 3: Using latexmk directly
```bash
latexmk -pdf main.tex
```

### Method 4: Manual compilation
```bash
platex main.tex
pbibtex main
platex main.tex
platex main.tex
dvipdfmx main.dvi
```

## Getting Started

1. **Edit main.tex**: Update the title, author, and document information
2. **Add chapters**: Create your chapter files in the `chapters/` directory
3. **Include figures**: Place figures in chapter-specific `figures/` subdirectories
4. **Update references**: Add your bibliography entries to chapter-specific `.bib` files
5. **Compile**: Use any of the compilation methods above

## Chapter Organization

Each chapter should have its own directory with:
- `chapterX.tex`: The main chapter content
- `chapX_figs/`: Chapter-specific figures directory
- `references/`: Chapter-specific bibliography files

Example chapter structure:
```latex
\chapter{Your Chapter Title}
\label{chap:your-chapter}

Your chapter content goes here.

\section{Section Title}
Content with figures and citations.

\begin{figure}[htbp]
\centering
\includegraphics[width=0.8\textwidth]{your-figure}
\caption{Your figure caption}
\label{fig:your-figure}
\end{figure}
```

## Requirements

- LaTeX distribution (TeX Live, MacTeX, or MiKTeX)
- Japanese LaTeX support (platex, pbibtex)
- Required packages: kpfonts, titlesec, xcolor, graphicx, subfigure

## Installation Guide

### macOS Installation

1. **Install MacTeX (Recommended)**
   ```bash
   # Using Homebrew
   brew install --cask mactex
   
   # Or download from: https://www.tug.org/mactex/
   ```

2. **Verify Installation**
   ```bash
   # Check if platex is available
   platex --version
   
   # Check if makeindex is available  
   makeindex --version
   ```

3. **Update PATH (if needed)**
   ```bash
   # Add to ~/.zshrc or ~/.bash_profile
   export PATH="/usr/local/texlive/2025/bin/universal-darwin:$PATH"
   ```

### Windows Installation

1. **Install TeX Live or MiKTeX**
   
   **Option A: TeX Live (Recommended)**
   - Download from: https://www.tug.org/texlive/windows.html
   - Run the installer and select full installation
   - This includes Japanese LaTeX support

   **Option B: MiKTeX**
   ```powershell
   # Using winget
   winget install MiKTeX.MiKTeX
   
   # Or download from: https://miktex.org/download
   ```

2. **Install Required Packages (MiKTeX)**
   ```cmd
   # Open MiKTeX Console and install packages or use command line
   mpm --install=kpfonts
   mpm --install=titlesec
   mpm --install=xcolor
   mpm --install=nomencl
   mpm --install=subfigure
   ```

3. **Verify Installation**
   ```cmd
   platex --version
   makeindex --version
   ```

### Linux Installation

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install texlive-full
sudo apt-get install texlive-lang-japanese
```

**CentOS/RHEL:**
```bash
sudo yum install texlive-scheme-full
sudo yum install texlive-collection-langcjk
```

**Arch Linux:**
```bash
sudo pacman -S texlive-most texlive-langjapanese
```

## Troubleshooting

### PATH Issues
The template includes automatic PATH detection for common LaTeX installations. If compilation fails with "command not found" errors, ensure your LaTeX distribution is properly installed.

### Font Issues
If you encounter font-related errors, try installing the full LaTeX distribution or the specific font packages mentioned in the requirements.

### Figure Issues
Ensure figure paths are correctly specified and that figures are placed in the appropriate directories as outlined in the directory structure.

## License

This template is based on the D_thesis_lute template and is provided for academic use. Feel free to modify and distribute according to your needs.