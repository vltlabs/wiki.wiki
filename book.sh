#!/bin/sh
# dependencies:
#   gimli https://github.com/walle/gimli
#   pdftk https://www.pdflabs.com/tools/pdftk-server
gimli -recursive -s book.css -merge -outputfilename wiki1
pdftk wiki1.pdf cat 3-end output wiki.pdf
rm wiki1.pdf