FROM texlive/texlive:latest

RUN apt-get update && apt-get install -y --no-install-recommends \
    fonts-ipaexfont \
    fonts-noto-cjk \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
