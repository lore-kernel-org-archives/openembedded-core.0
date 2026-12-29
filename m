Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2007.1798527139270560264
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 22:52:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=GjyEznsT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.168.131, mailfrom: bkosuri@qti.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mRvw1016857;
	Tue, 29 Dec 2026 06:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9WuHBZ5rOwX
	tiGRvRA7CTlinqwQvxPoDn0NbUCJii2s=; b=GjyEznsTdEIzhgkB/JkkF2a4VeJ
	Linj8+ANxcG0lpWK7M1I58BNTms4mt/w6adO5kS7s3wCarNgCqwQQRezgGiFzcTx
	Sdcx3VV272jeyG0jlHU9eAeraGbbRW7t+kJCdCgVp1qKMSZjhSQxP1nvkDvYcZZe
	iLdWmHoGwRo2B7OjHUkBReFZHFcvds58Eg9b5wH0m/uIp9vSGggrK7xpdqUpu/VV
	S5JtQMbQ6Qp7NYpDoetwpWg9JtIe0lR+z9JIK8G87q4PKf8E0Vde0I8xSlPHEAHO
	2O/+6UugT4Edx3iILWHeKsevvpMxoNf8n2JOdPFmk98FzwzgKX7gkpNRKaQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd1w0m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 06:17:47 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT6H5rm4004968;
	Tue, 29 Dec 2026 06:17:44 GMT
Received: from hu-bkosuri-hyd.qualcomm.com (hu-bkosuri-hyd.qualcomm.com [10.147.255.80])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTP id 6BT6Hill4005590;
	Tue, 29 Dec 2026 06:17:44 +0000 (GMT)
From: Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
        Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
Subject: [PATCH v2 1/3] gobject-introspection: add nativesdk support
Date: Tue, 29 Dec 2026 11:47:42 +0530
Message-Id: <20261229061744.2507846-2-bkosuri@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229061744.2507846-1-bkosuri@qti.qualcomm.com>
References: <20261216071735.90164-1-bkosuri@qti.qualcomm.com>
 <20261229061744.2507846-1-bkosuri@qti.qualcomm.com>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: 4jfBwE4kdsj6dsn1DfnfcX3gNVryhGcx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNCBTYWx0ZWRfX+TcpGftMwntC
 m1k/n2wgShI1SKh7adC+C2ebvJU34WnExVp8xHUaV42apP21HgH8LOYTNfDZsBw7xwPEXWe7kQf
 z0Yh8ra3Q/ZQqtUgEWreL538n3r76bc=
X-Proofpoint-GUID: 4jfBwE4kdsj6dsn1DfnfcX3gNVryhGcx
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33508b cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=FajUYo0WEMYg2m-N5sQA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNCBTYWx0ZWRfX5qzzX04aN2rS
 b7R5f8DPuyCEw4PKp+G+LHLWq66mZqdIhvp12kB8Yf+hJJSdaH2MeIIj5TtFmzi+0U2qn1QEDH3
 b1286Ck8UyMcMcjjB/A1boPCmikIc/rxFXi5XwwA2xrEmv5dQFCBlnNG4FKxWbdqj6niVrauAyP
 msRH+EqzsUTIJG3kqtjSPLAhJyRpU0KdJm2yi1frJNQy8GBZLCOE6StoFmvdmbb7V4rrrKP5/lk
 aAPA3n1eSb4ygtYkzdj4tX6f0li/aXRfPPJSbDJElkMrWCwePH5T0M+QUVwrqQecT4iRxv51t27
 7Wvway+gbdp0X6rxO1YvO15e+RXV+TnY4JbqmPUTU1flGeMpN7Fw0rGAPXdKCMXi/z06SVsOP2Y
 sbVyGq85Qv+lS4dHA/QXKrrY1sL6alsjbQVDKifDqTwhRg82WzEAjJ3WeYfecq+a5V2Ndj81R6G
 OnS1Nkl6Sg5+DWmDyTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290024
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 06:53:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253781
Content-Type: text/plain; charset="utf-8"

External SDK builds that generate GIR and typelib data need
g-ir-scanner and the related scanner support in the SDK host sysroot.
The existing recipe only provides native and target variants, so SDKs
cannot include those host-side tools.

Add a nativesdk variant, disable its own introspection data generation
to avoid a circular dependency, and install SDK wrappers matching the
existing target cross-introspection flow. The wrappers run target helper
binaries through qemu and prefer the SDK target objdump when resolving
shared library dependencies.

AI-Generated: Uses Codex
Signed-off-by: Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
---
 .../gobject-introspection_1.86.0.bb           | 71 ++++++++++++++++++-
 1 file changed, 69 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb b/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb
index 5e6eceeb06..da8171a822 100644
--- a/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb
+++ b/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb
@@ -25,6 +25,7 @@ MULTILIB_SCRIPTS = "${PN}-tools:${bindir}/g-ir-annotation-tool ${PN}-tools:${bin
 
 DEPENDS += " libffi zlib flex-native bison-native"
 DEPENDS:append:class-native = " glib-2.0"
+DEPENDS:append:class-nativesdk = " glib-2.0"
 DEPENDS:append:class-target = " glib-2.0-initial"
 
 # target build needs qemu to run temporary introspection binaries created
@@ -40,6 +41,7 @@ PACKAGECONFIG ?= ""
 PACKAGECONFIG[doctool] = "-Ddoctool=enabled,-Ddoctool=disabled,python3-mako,"
 
 EXTRA_OEMESON = "-Dtests=false -Dcairo=disabled"
+EXTRA_OEMESON:append:class-nativesdk = " -Dbuild_introspection_data=false"
 
 # Configure target build to use native tools of itself and to use a qemu wrapper
 # and optionally to generate introspection data
@@ -59,6 +61,12 @@ do_configure:prepend:class-native() {
         sed -i -e '1s,#!.*,#!${USRBINPATH}/env python3,' ${S}/tools/g-ir-tool-template.in
 }
 
+do_configure:prepend:class-nativesdk() {
+        # Tweak the nativesdk python scripts so they continue to work after
+        # the SDK is relocated.
+        sed -i -e '1s,#!.*,#!${USRBINPATH}/env python3,' ${S}/tools/g-ir-tool-template.in
+}
+
 do_configure:prepend:class-target() {
         # Write out a qemu wrapper that will be given to gi-scanner so that it
         # can run target helper binaries through that.
@@ -134,6 +142,63 @@ do_install:append:class-target() {
         install ${B}/g-ir-scanner-lddwrapper ${D}${bindir}/
 }
 
+do_install:append:class-nativesdk() {
+        install -d ${D}${bindir}/
+
+        cat > ${D}${bindir}/g-ir-scanner-lddwrapper << 'EOF'
+#!/bin/sh
+if [ -n "$TARGET_PREFIX" ] && command -v "$TARGET_PREFIX"objdump >/dev/null 2>&1; then
+    exec "$TARGET_PREFIX"objdump -p "$@"
+fi
+exec $OBJDUMP -p "$@"
+EOF
+        chmod +x ${D}${bindir}/g-ir-scanner-lddwrapper
+
+        cat > ${D}${bindir}/g-ir-scanner-qemuwrapper << 'EOF'
+#!/bin/sh
+export GIO_MODULE_DIR=${SDKTARGETSYSROOT}/usr/${OECORE_BASELIB}/gio/modules-dummy
+qemu_arch=$OECORE_TARGET_ARCH
+case "$qemu_arch" in
+    i?86) qemu_arch=i386 ;;
+    powerpc) qemu_arch=ppc ;;
+    powerpc64) qemu_arch=ppc64 ;;
+    powerpc64le) qemu_arch=ppc64le ;;
+esac
+qemuwrapper=$OECORE_NATIVE_SYSROOT/usr/bin/crossscripts/qemuwrapper
+if [ -x "$qemuwrapper" ]; then
+    exec "$qemuwrapper" \
+        -L ${SDKTARGETSYSROOT} \
+        -E LD_LIBRARY_PATH="${GIR_EXTRA_LIBS_PATH}:${SDKTARGETSYSROOT}/usr/${OECORE_BASELIB}:${SDKTARGETSYSROOT}/${OECORE_BASELIB}" \
+        "$@"
+fi
+exec "$OECORE_NATIVE_SYSROOT/usr/bin/qemu-$qemu_arch" \
+    -L ${SDKTARGETSYSROOT} \
+    -E LD_LIBRARY_PATH="${GIR_EXTRA_LIBS_PATH}:${SDKTARGETSYSROOT}/usr/${OECORE_BASELIB}:${SDKTARGETSYSROOT}/${OECORE_BASELIB}" \
+    "$@"
+EOF
+        chmod +x ${D}${bindir}/g-ir-scanner-qemuwrapper
+
+        cat > ${D}${bindir}/g-ir-scanner-wrapper << 'EOF'
+#!/bin/sh
+export GI_SCANNER_DISABLE_CACHE=1
+exec g-ir-scanner \
+    --lib-dirs-envvar=GIR_EXTRA_LIBS_PATH \
+    --use-binary-wrapper=${OECORE_NATIVE_SYSROOT}/usr/bin/g-ir-scanner-qemuwrapper \
+    --use-ldd-wrapper=${OECORE_NATIVE_SYSROOT}/usr/bin/g-ir-scanner-lddwrapper \
+    --add-include-path=${SDKTARGETSYSROOT}/usr/share/gir-1.0 \
+    --add-include-path=${SDKTARGETSYSROOT}/usr/${OECORE_BASELIB}/gir-1.0 \
+    "$@"
+EOF
+        chmod +x ${D}${bindir}/g-ir-scanner-wrapper
+
+        cat > ${D}${bindir}/g-ir-compiler-wrapper << 'EOF'
+#!/bin/sh
+exec ${OECORE_NATIVE_SYSROOT}/usr/bin/g-ir-scanner-qemuwrapper \
+    ${SDKTARGETSYSROOT}/usr/bin/g-ir-compiler "$@"
+EOF
+        chmod +x ${D}${bindir}/g-ir-compiler-wrapper
+}
+
 # we need target versions of introspection tools in sysroot so that they can be run via qemu
 # when building introspection files in other packages
 SYSROOT_DIRS:append:class-target = " ${bindir}"
@@ -160,7 +225,7 @@ gi_ldsoconf_sysroot_preprocess () {
 }
 
 # Remove wrapper files from the package, only used for cross-compiling
-PACKAGE_PREPROCESS_FUNCS += "gi_package_preprocess"
+PACKAGE_PREPROCESS_FUNCS:append:class-target = " gi_package_preprocess"
 gi_package_preprocess() {
 	rm -f ${PKGD}${bindir}/g-ir-scanner-qemuwrapper
 	rm -f ${PKGD}${bindir}/g-ir-scanner-wrapper
@@ -179,6 +244,8 @@ FILES:${PN}-tools = "\
     ${libdir}/gobject-introspection/giscanner \
 "
 
+RDEPENDS:${PN}-tools:append:class-nativesdk = " nativesdk-qemu"
+
 # .typelib files are needed at runtime and so they go to the main package
 FILES:${PN}:append = " ${libdir}/girepository-*/*.typelib"
 
@@ -210,4 +277,4 @@ RDEPENDS:${PN}-tools = "\
     python3-xml \
 "
 
-BBCLASSEXTEND = "native"
+BBCLASSEXTEND = "native nativesdk"
-- 
2.34.1

