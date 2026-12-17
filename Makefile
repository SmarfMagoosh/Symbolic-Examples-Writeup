default:
	pdflatex --output-directory=out paper.tex
	bibtex out/paper
	pdflatex --output-directory=out paper.tex
	pdflatex --output-directory=out paper.tex
	mv out/*.pdf .

prev:
	pdflatex --output-directory=out writeup.tex
	mv out/*.pdf .

thesis:
	pdflatex --output-directory=binghamton-template/out binghamton-template/main.tex
	bibtex binghamton-template/out/main
	pdflatex --output-directory=binghamton-template/out binghamton-template/main.tex
	pdflatex --output-directory=binghamton-template/out binghamton-template/main.tex
	mv binghamton-template/out/*.pdf .
