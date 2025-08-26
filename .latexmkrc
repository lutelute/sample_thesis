# LaTeX compilation configuration
# Automatically detect and add LaTeX paths for macOS/Linux systems

# Try to find and add common LaTeX paths
if (-d "/usr/local/texlive/2025/bin/universal-darwin") {
    $ENV{'PATH'} = "/usr/local/texlive/2025/bin/universal-darwin:" . $ENV{'PATH'};
} elsif (-d "/usr/local/texlive/2024/bin/universal-darwin") {
    $ENV{'PATH'} = "/usr/local/texlive/2024/bin/universal-darwin:" . $ENV{'PATH'};
} elsif (-d "/usr/local/texlive/2023/bin/universal-darwin") {
    $ENV{'PATH'} = "/usr/local/texlive/2023/bin/universal-darwin:" . $ENV{'PATH'};
}

# Use platex for Japanese documents
$latex = 'platex %O %S';
$bibtex = 'pbibtex %O %B';
$dvipdf = 'dvipdfmx %O -o %D %S';
$makeindex = 'mendex %O -o %D %S';

# Force DVI output mode
$pdf_mode = 0;
$dvi_mode = 1;

# Output directory
$out_dir = '.';

# Clean up intermediate files
$clean_ext = "aux bbl blg dvi fdb_latexmk fls log synctex.gz toc lof lot";

# Automatically run bibtex/biber when needed
$bibtex_use = 2;