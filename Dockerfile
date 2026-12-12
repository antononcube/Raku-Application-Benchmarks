FROM rakudo-star:latest

ENV PATH="/root/.local/bin:${PATH}"

RUN apt-get update \
    && apt-get install --yes --no-install-recommends git build-essential cmake cargo \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /root
RUN git clone https://github.com/antononcube/Raku-Application-Benchmarks

WORKDIR /root/Raku-Application-Benchmarks
RUN /bin/bash scripts/mutsu-clone-and-build.sh \
    && /bin/bash scripts/rakupp-clone-and-build.sh \
    && /bin/bash scripts/rakudo-package-installation.sh \
    && /bin/bash scripts/rakupp-package-installation.sh \
    && /bin/bash scripts/mutsu-package-installation.sh
