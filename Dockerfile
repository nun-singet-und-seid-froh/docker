FROM ubuntu:26.04
COPY upgrade.sh install-*.sh ./
RUN ./upgrade.sh && ./install-garamond.sh && ./install-lilypond.sh && ./install-xelatex.sh && ./install-site.sh
