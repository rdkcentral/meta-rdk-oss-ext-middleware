FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:"

SRC_URI:append = " \
    file://dnsmasq-no-negcache.conf \
    file://IPv4linklocal-fallback.patch \
    file://IPv4linklocal-rfc3927-rate-limit-and-reprobe.patch \
    file://IPv4linklocal-n-acd-announce-before-address-configured.patch \
    file://IPv4linklocal-n-acd-rfc-probe-max-2s.patch \
"

EXTRA_OEMESON:append = " -Dmore_asserts=no"

do_install:append() {
    install -d ${D}${sysconfdir}
    install -d ${D}${sysconfdir}/NetworkManager/
    install -d ${D}${sysconfdir}/NetworkManager/dnsmasq.d/
    install -m 0644 ${WORKDIR}/dnsmasq-no-negcache.conf ${D}${sysconfdir}/NetworkManager/dnsmasq.d/dnsmasq-no-negcache.conf
}
