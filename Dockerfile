FROM debian:bookworm

ARG scc_VERSION
ARG BUILD_VERSION
ARG FULL_VERSION
ARG ARCH
ARG SCC_RELEASE

RUN mkdir -p /output/usr/bin \
    /output/usr/share/doc/scc \
    /output/usr/share/bash-completion/completions \
    /output/usr/share/fish/vendor_completions.d \
    /output/usr/share/zsh/vendor-completions \
    /output/DEBIAN

COPY ${SCC_RELEASE}/scc /output/usr/bin/
COPY ${SCC_RELEASE}/completions/scc /output/usr/share/bash-completion/completions/
COPY ${SCC_RELEASE}/completions/scc.fish /output/usr/share/fish/vendor_completions.d/
COPY ${SCC_RELEASE}/completions/_scc /output/usr/share/zsh/vendor-completions/
COPY output/DEBIAN/control /output/DEBIAN/
COPY output/DEBIAN/postinst /output/DEBIAN/postinst
COPY output/copyright /output/usr/share/doc/scc/
COPY output/changelog.Debian /output/usr/share/doc/scc/
COPY output/README.md /output/usr/share/doc/scc/

RUN sed -i "s/FULL_VERSION/${FULL_VERSION%_*}/" /output/usr/share/doc/scc/changelog.Debian \
 && gzip -9n /output/usr/share/doc/scc/changelog.Debian
RUN sed -i "s/scc_VERSION/$scc_VERSION/" /output/DEBIAN/control \
 && sed -i "s/BUILD_VERSION/$BUILD_VERSION/" /output/DEBIAN/control \
 && sed -i "s/SUPPORTED_ARCHITECTURES/$ARCH/" /output/DEBIAN/control

# Host umask leaks through COPY (trap 33): normalise the modes.
RUN chmod 755 /output/usr/bin/scc /output/DEBIAN/postinst \
 && find /output/usr/share -type f -exec chmod 644 {} + \
 && find /output -type d -exec chmod 755 {} + \
 && chmod 644 /output/DEBIAN/control

RUN dpkg-deb --root-owner-group -Zxz --build /output /scc_${FULL_VERSION}.deb
