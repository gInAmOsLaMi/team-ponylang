FROM fedora:45@sha256:a7d72ba2745b100a3351087472e5ee7b2450af7cf331e7673007e3817612839c

RUN dnf -y install \
      bash \
      clang \
      gcc \
      libatomic \
      make \
      openssl-devel \
      postgresql \
      python3 \
      shadow-utils \
      zlib-devel \
    && dnf clean all \
    && useradd --create-home --uid 1000 pony \
    && mkdir -p /work/project \
    && chown pony:pony /work/project

COPY .toolchain /opt/pony

ENV PATH="/opt/pony/bin:${PATH}" \
    PONYC=ponyc

USER pony
WORKDIR /work/project

CMD ["bash"]
