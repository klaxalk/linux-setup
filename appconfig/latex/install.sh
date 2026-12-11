#!/bin/bash

source "$(dirname "$0")/../lib.sh" "$@"

if ask "Set up for Latex development?" n; then

  sudo apt-get -y install texlive texlive-latex-extra texlive-lang-czechslovak texlive-science texlive-pstricks latexmk texmaker texlive-font-utils texlive-fonts-extra texlive-bibtex-extra biber okular pdf-presenter-console dvipng sketch

fi
