FROM mcr.microsoft.com/devcontainers/base:ubuntu

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
        texlive-full \
        latexmk \
        biber \
        chktex \
        make \
        git \
        libyaml-tiny-perl libfile-homedir-perl libunicode-linebreak-perl \
        python3-pygments \
    && apt-get clean && rm -rf /var/lib/apt/lists/*
