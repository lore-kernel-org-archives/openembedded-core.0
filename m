Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5834.1797406896074384834
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 23:41:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=jmcgGSbs;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.180.131, mailfrom: bkosuri@qti.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rNC8105849
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 07:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=8U6tuE4ApCuxJVEx8TpNyJlesqn8fmh6X3v
	N2JF8CtE=; b=jmcgGSbsOB/z6sNIlVGjkAOhrR/fmMCEQ1Uqqv6PiVZzYNs7xYw
	1M+agpPwgjtKwhfMfo46t3If1GM5NdQBLhL0dRYcG93WqYZpPaZsLBOf2toiATUG
	viwVmB0rQj8Ylu9ZKqP24jAuNFQwXpFBNAywoEkN9kR8wAzfrGID5qgFFCBlsX4O
	8DrrjCI+Z7vNNp9Xc7pOQKFVUnxQpAq4+Me8L0BKbQn0/OsiP/isAyUyeki1+MZZ
	LErBGCXtiq9zPmHlYg16hu5A7/r/qW7DwhjJiLMyKHgs9N9yD2RkUVwZPOap8dan
	qvHD1ycX2gyXuEBv4WKhQTtgWDaFV41qQjg==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1ra7b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 07:17:39 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7HaRp368500;
	Wed, 16 Dec 2026 07:17:36 GMT
Received: from hu-bkosuri-hyd.qualcomm.com (hu-bkosuri-hyd.qualcomm.com [10.147.255.80])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTP id 6BG7HZW4368494;
	Wed, 16 Dec 2026 07:17:36 +0000 (GMT)
From: Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
Subject: [PATCH] gobject-introspection: add nativesdk support
Date: Wed, 16 Dec 2026 12:47:35 +0530
Message-Id: <20261216071735.90164-1-bkosuri@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXycF1ZX9lWe4x
 zxsUlh41JjNafSq3UGfjL/NtomJdwvqRQWe/djzmzjMIUhvSBeaIgNEWwz1eRgIX9PSTDQ0AT3d
 ZIyMx5sspLyb5Pt6wJUMKd/tNkMIwdGdKtZfmX4WMKIUlT7P7bpBHs1trJeBSu7JDM9z/Q6dtRP
 osVWSLDsf528S30w/SKt7kUHaQDwT9BjsY7QX3fIuYWDv3AvSwd3XiqlFiks12rWKHxOgK3q4vL
 33otL6I6KixVkKhpXqm1ow8n4+FzRgw8zB61JVVUOAJDyb3674arq88mT6c4QI8zb7cLB1LIRfu
 0/jlB+Tyz7c28BvBc1yklhvAP/S4WG1nVdLYpKP7if/e5KC+YS5v+Eh8JiJSjZBhTMy4+m4JZCl
 x/1SAN+CAHf6dg2KWK/Z2g7UhaEl+4eQRDCKBEBdYR/eDicbdDZL2+DQku94M1ssrp+3fIjreT4
 svIYgGIB818zS22ZO7w==
X-Proofpoint-ORIG-GUID: elVgxPwHiYXnGiPDcE95lDjzzNs-wyvw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX9jqrJOs2AXM7
 d0dScegE0Uf6Q5Iz77/5c9croGuTF3lJREdEaRT4Hds1OTBMDOKVXGsyeEpViJjVAxH7shorWZi
 I6YEVRp9ls0XLJnkwvzjREITBkRVQwE=
X-Proofpoint-GUID: elVgxPwHiYXnGiPDcE95lDjzzNs-wyvw
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b223b13 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=FajUYo0WEMYg2m-N5sQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1011 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160028
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 08:21:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253066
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

Tested with a qcom-multimedia-proprietary-image SDK build.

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

