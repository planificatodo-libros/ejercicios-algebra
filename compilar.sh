#!/bin/bash
# Compila todas las fichas (o las indicadas) y arma el cuadernillo.
#   ./compilar.sh              -> todas
#   ./compilar.sh F22*.tex     -> solo esas
set -e
cd "$(dirname "$0")"
FILES=${@:-F*.tex}
for f in $FILES; do
  echo "Compilando $f"
  pdflatex -interaction=nonstopmode -halt-on-error "$f" >/dev/null   # 1.ª pasada
  pdflatex -interaction=nonstopmode -halt-on-error "$f" >/dev/null   # 2.ª: ubica la cabecera
done
if command -v pdfunite >/dev/null; then pdfunite F*.pdf Cuadernillo-fichas-algebra.pdf && echo "Cuadernillo listo"; fi
rm -f *.aux *.log *.out
