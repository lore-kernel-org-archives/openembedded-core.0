Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5194.1797574408549337436
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 22:13:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=qkb7aBdi;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=pJphOSct;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a287c8b678-250da57d-aa20-47cb-aaac-e8f5b56c1319-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797574407;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=lsNExEEno0Q2oIFISeywa++VjRFCKJXcPmML2t9/JMs=;
	b=qkb7aBdi1/Vb2/D0TsFrWqTNPsctmKfMCuRD6ZaJ9lse0aMlCPZFYKn7/gIivfX+
	zOtmrrmtOHJq261WNjq5JbF8wdfiDM0BDUJLDpkzMsNGxrAcjAIP2qLXv3hpwoizsms
	kt2KjZ4QCOE/qqYWxGY3iPJfO46wT9X70wFW2G6o=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797574407;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=lsNExEEno0Q2oIFISeywa++VjRFCKJXcPmML2t9/JMs=;
	b=pJphOSctoCbvsUvKfRRhket/c+NGMssY9LwEv+qZdmVAL9MuhqdpR9pUNhm5Zp0j
	6YjNbXS8fH2/8nAtS1/pifVIQLMEQKH0c00lpp1si0+z31yaPNqUF9y+bgNbabaSVAI
	lAebSF1/416ARfLboohgF/I1bVbNaHaczfcF/hEw=
Content-Type: multipart/mixed; boundary="===============0591709707115530334=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-uv-build: upgrading to 0.14.0 SUCCEEDED
Message-ID: <010101a287c8b678-250da57d-aa20-47cb-aaac-e8f5b56c1319-000000@us-west-2.amazonses.com>
Date: Fri, 18 Dec 2026 06:13:27 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.18-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 06:13:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253254

--===============0591709707115530334==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-uv-build* to *0.14.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-uv-build-upgrade-0.13.13-0.14.0.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 0a433f3738585b57c0d751d3fc187314c5ee339c Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 18 Dec 2026 06:04:55 +0000
Subject: [PATCH] python3-uv-build: upgrade 0.13.13 -> 0.14.0

---
 .../python/python3-uv-build-crates.inc        | 96 ++++++++-----------
 ..._0.13.13.bb => python3-uv-build_0.14.0.bb} |  2 +-
 2 files changed, 39 insertions(+), 59 deletions(-)
 rename meta/recipes-devtools/python/{python3-uv-build_0.13.13.bb => python3-uv-build_0.14.0.bb} (92%)

diff --git a/meta/recipes-devtools/python/python3-uv-build-crates.inc b/meta/recipes-devtools/python/python3-uv-build-crates.inc
index 705d7c183c..52a3e73b26 100644
--- a/meta/recipes-devtools/python/python3-uv-build-crates.inc
+++ b/meta/recipes-devtools/python/python3-uv-build-crates.inc
@@ -11,11 +11,10 @@ SRC_URI += " \
     crate://crates.io/anstyle-query/1.1.5 \
     crate://crates.io/anstyle-wincon/3.0.11 \
     crate://crates.io/anyhow/1.0.104 \
-    crate://crates.io/archive-trait/0.0.18 \
+    crate://crates.io/archive-trait/0.0.21 \
     crate://crates.io/arcstr/1.2.0 \
     crate://crates.io/arrayvec/0.7.8 \
     crate://crates.io/astral-mail-headers/0.0.1 \
-    crate://crates.io/astral-tokio-tar/0.7.1 \
     crate://crates.io/astral-version-ranges/0.2.3 \
     crate://crates.io/astral_async_zip/0.0.24 \
     crate://crates.io/async-compression/0.4.50 \
@@ -23,7 +22,6 @@ SRC_URI += " \
     crate://crates.io/backon/1.6.0 \
     crate://crates.io/base64/0.22.1 \
     crate://crates.io/base64/0.23.1 \
-    crate://crates.io/bitflags/1.3.2 \
     crate://crates.io/bitflags/2.13.2 \
     crate://crates.io/block-buffer/0.10.4 \
     crate://crates.io/block-buffer/0.12.1 \
@@ -46,14 +44,11 @@ SRC_URI += " \
     crate://crates.io/console/0.16.6 \
     crate://crates.io/cpufeatures/0.2.17 \
     crate://crates.io/cpufeatures/0.3.0 \
-    crate://crates.io/crc32fast/1.5.3 \
+    crate://crates.io/crc32fast/1.5.5 \
     crate://crates.io/crypto-common/0.1.7 \
     crate://crates.io/crypto-common/0.2.2 \
     crate://crates.io/csv/1.4.0 \
     crate://crates.io/csv-core/0.1.13 \
-    crate://crates.io/defmt/1.1.0 \
-    crate://crates.io/defmt-macros/1.1.0 \
-    crate://crates.io/defmt-parser/1.0.0 \
     crate://crates.io/digest/0.10.7 \
     crate://crates.io/digest/0.11.3 \
     crate://crates.io/displaydoc/0.2.5 \
@@ -69,7 +64,7 @@ SRC_URI += " \
     crate://crates.io/errno/0.3.14 \
     crate://crates.io/fastrand/2.5.0 \
     crate://crates.io/fixedbitset/0.5.7 \
-    crate://crates.io/flate2/1.1.10 \
+    crate://crates.io/flate2/1.1.11 \
     crate://crates.io/foldhash/0.1.5 \
     crate://crates.io/foldhash/0.2.0 \
     crate://crates.io/form_urlencoded/1.2.2 \
@@ -112,9 +107,9 @@ SRC_URI += " \
     crate://crates.io/is_terminal_polyfill/1.70.2 \
     crate://crates.io/itertools/0.14.0 \
     crate://crates.io/itoa/1.0.17 \
-    crate://crates.io/jiff/0.2.38 \
-    crate://crates.io/jiff-core/0.1.0 \
-    crate://crates.io/jiff-static/0.2.38 \
+    crate://crates.io/jiff/0.2.43 \
+    crate://crates.io/jiff-core/0.1.8 \
+    crate://crates.io/jiff-static/0.2.43 \
     crate://crates.io/js-sys/0.3.91 \
     crate://crates.io/junction/2.1.0 \
     crate://crates.io/lazy_static/1.5.0 \
@@ -150,8 +145,6 @@ SRC_URI += " \
     crate://crates.io/portable-atomic/1.13.1 \
     crate://crates.io/portable-atomic-util/0.2.6 \
     crate://crates.io/potential_utf/0.1.4 \
-    crate://crates.io/proc-macro-error-attr2/2.0.0 \
-    crate://crates.io/proc-macro-error2/2.0.1 \
     crate://crates.io/proc-macro2/1.0.107 \
     crate://crates.io/ptr_meta/0.3.1 \
     crate://crates.io/ptr_meta_derive/0.3.1 \
@@ -161,7 +154,7 @@ SRC_URI += " \
     crate://crates.io/redox_syscall/0.5.15 \
     crate://crates.io/ref-cast/1.0.27 \
     crate://crates.io/ref-cast-impl/1.0.27 \
-    crate://crates.io/reflink-copy/0.1.30 \
+    crate://crates.io/reflink-copy/0.1.33 \
     crate://crates.io/regex/1.13.1 \
     crate://crates.io/regex-automata/0.4.18 \
     crate://crates.io/regex-syntax/0.8.11 \
@@ -193,7 +186,7 @@ SRC_URI += " \
     crate://crates.io/simdutf8/0.1.5 \
     crate://crates.io/similar/2.7.0 \
     crate://crates.io/slab/0.4.12 \
-    crate://crates.io/smallvec/1.16.4 \
+    crate://crates.io/smallvec/1.16.5 \
     crate://crates.io/smawk/0.3.2 \
     crate://crates.io/socket2/0.6.3 \
     crate://crates.io/spdx/0.13.6 \
@@ -201,16 +194,16 @@ SRC_URI += " \
     crate://crates.io/strip-ansi-escapes/0.2.1 \
     crate://crates.io/strsim/0.11.1 \
     crate://crates.io/syn/2.0.118 \
-    crate://crates.io/syn/3.0.9 \
+    crate://crates.io/syn/3.0.10 \
     crate://crates.io/synstructure/0.13.2 \
-    crate://crates.io/tar-codec/0.0.18 \
-    crate://crates.io/tar-framing/0.0.18 \
+    crate://crates.io/tar-codec/0.0.21 \
+    crate://crates.io/tar-framing/0.0.21 \
     crate://crates.io/temp-env/0.3.6 \
     crate://crates.io/tempfile/3.27.0 \
     crate://crates.io/terminal_size/0.4.4 \
-    crate://crates.io/test-case/3.4.0 \
-    crate://crates.io/test-case-core/3.4.0 \
-    crate://crates.io/test-case-macros/3.4.0 \
+    crate://crates.io/test-case/3.4.1 \
+    crate://crates.io/test-case-core/3.4.1 \
+    crate://crates.io/test-case-macros/3.4.1 \
     crate://crates.io/textwrap/0.16.4 \
     crate://crates.io/thiserror/2.0.21 \
     crate://crates.io/thiserror-impl/2.0.21 \
@@ -220,12 +213,11 @@ SRC_URI += " \
     crate://crates.io/tinyvec_macros/0.1.1 \
     crate://crates.io/tokio/1.54.1 \
     crate://crates.io/tokio-macros/2.7.0 \
-    crate://crates.io/tokio-stream/0.1.19 \
-    crate://crates.io/toml/1.1.8+spec-1.1.0 \
+    crate://crates.io/toml/1.2.1+spec-1.1.0 \
     crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 \
-    crate://crates.io/toml_edit/0.25.17+spec-1.1.0 \
+    crate://crates.io/toml_edit/0.25.19+spec-1.1.0 \
     crate://crates.io/toml_parser/1.1.5+spec-1.1.0 \
-    crate://crates.io/toml_writer/1.1.3+spec-1.1.0 \
+    crate://crates.io/toml_writer/1.2.0+spec-1.1.0 \
     crate://crates.io/tracing/0.1.44 \
     crate://crates.io/tracing-attributes/0.1.31 \
     crate://crates.io/tracing-core/0.1.36 \
@@ -241,7 +233,7 @@ SRC_URI += " \
     crate://crates.io/url/2.5.8 \
     crate://crates.io/utf8_iter/1.0.4 \
     crate://crates.io/utf8parse/0.2.2 \
-    crate://crates.io/uuid/1.29.0 \
+    crate://crates.io/uuid/1.29.2 \
     crate://crates.io/valuable/0.1.1 \
     crate://crates.io/version_check/0.9.5 \
     crate://crates.io/vte/0.14.1 \
@@ -290,14 +282,12 @@ SRC_URI += " \
     crate://crates.io/writeable/0.6.2 \
     crate://crates.io/yoke/0.8.1 \
     crate://crates.io/yoke-derive/0.8.1 \
-    crate://crates.io/zerocopy/0.8.63 \
-    crate://crates.io/zerocopy-derive/0.8.63 \
     crate://crates.io/zerofrom/0.1.6 \
     crate://crates.io/zerofrom-derive/0.1.6 \
     crate://crates.io/zerotrie/0.2.3 \
     crate://crates.io/zerovec/0.11.5 \
     crate://crates.io/zerovec-derive/0.11.2 \
-    crate://crates.io/zlib-rs/0.6.3 \
+    crate://crates.io/zlib-rs/0.6.9 \
     crate://crates.io/zmij/1.0.21 \
 "
 
@@ -310,11 +300,10 @@ SRC_URI[anstyle-parse-1.0.0.sha256sum] = "52ce7f38b242319f7cabaa6813055467063ecd
 SRC_URI[anstyle-query-1.1.5.sha256sum] = "40c48f72fd53cd289104fc64099abca73db4166ad86ea0b4341abe65af83dadc"
 SRC_URI[anstyle-wincon-3.0.11.sha256sum] = "291e6a250ff86cd4a820112fb8898808a366d8f9f58ce16d1f538353ad55747d"
 SRC_URI[anyhow-1.0.104.sha256sum] = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
-SRC_URI[archive-trait-0.0.18.sha256sum] = "53f50fcbc4079db999da03e10f4f1aa2661d77de78b49e816573107d7d2354ee"
+SRC_URI[archive-trait-0.0.21.sha256sum] = "b4d684a3ccde726fc7ae74f6a0fcfdc832b6e51d17e250dae1ec2898ea17153c"
 SRC_URI[arcstr-1.2.0.sha256sum] = "03918c3dbd7701a85c6b9887732e2921175f26c350b4563841d0958c21d57e6d"
 SRC_URI[arrayvec-0.7.8.sha256sum] = "d3fb67a6e08acf24fdeccbac2cb6ac4305825bd1f117462e0e6f2f193345ad56"
 SRC_URI[astral-mail-headers-0.0.1.sha256sum] = "dc019ecca82cfc91ffa31ab4ffe705aaa706399840a7152926b7eee736da410a"
-SRC_URI[astral-tokio-tar-0.7.1.sha256sum] = "821ed36daf7c40d00a7b62759f9833fb279fb7c87dd989ec0a4d626dcd8d1dca"
 SRC_URI[astral-version-ranges-0.2.3.sha256sum] = "b315acc4dc7f0d3ccdd557a01b6a89fa2d896e99a450b98e829fc8152f0b2f98"
 SRC_URI[astral_async_zip-0.0.24.sha256sum] = "adefb98234d90e98944c7b952ad0882ccd9009f9a8fe65d086f199fc49a3f19f"
 SRC_URI[async-compression-0.4.50.sha256sum] = "ee19bd99b43e3691acbad4e840420a4881cea6c0b66a208125a824f8fd53f5a1"
@@ -322,7 +311,6 @@ SRC_URI[autocfg-1.5.0.sha256sum] = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954e
 SRC_URI[backon-1.6.0.sha256sum] = "cffb0e931875b666fc4fcb20fee52e9bbd1ef836fd9e9e04ec21555f9f85f7ef"
 SRC_URI[base64-0.22.1.sha256sum] = "72b3254f16251a8381aa12e40e3c4d2f0199f8c6508fbecb9d91f575e0fbb8c6"
 SRC_URI[base64-0.23.1.sha256sum] = "ac07cdecf99051d9a5238b80f35af32cdeba5b336e55d957b318b50137e18da5"
-SRC_URI[bitflags-1.3.2.sha256sum] = "bef38d45163c2f1dde094a7dfd33ccf595c92905c8f8f4fdc18d06fb1037718a"
 SRC_URI[bitflags-2.13.2.sha256sum] = "3ded4057c258ba199e2d26386d3af3780957ecaee6c4ef4041c6b4b8b97c0b06"
 SRC_URI[block-buffer-0.10.4.sha256sum] = "3078c7629b62d3f0439517fa394996acacc5cbc91c5a20d8c658e77abd503a71"
 SRC_URI[block-buffer-0.12.1.sha256sum] = "d2f6c7dbe95a6ed67ad9f18e57daf93a2f034c524b99fd2b76d18fdfeb6660aa"
@@ -345,14 +333,11 @@ SRC_URI[compression-core-0.4.33.sha256sum] = "6e8ccc4ea9f6acc32d102c0f6d471d11d9
 SRC_URI[console-0.16.6.sha256sum] = "e96a4956774c13c126a8b5af4daa79384f4d826534c95a02d76afb39e2ab64e3"
 SRC_URI[cpufeatures-0.2.17.sha256sum] = "59ed5838eebb26a2bb2e58f6d5b5316989ae9d08bab10e0e6d103e656d1b0280"
 SRC_URI[cpufeatures-0.3.0.sha256sum] = "8b2a41393f66f16b0823bb79094d54ac5fbd34ab292ddafb9a0456ac9f87d201"
-SRC_URI[crc32fast-1.5.3.sha256sum] = "0ba106e844045ddc02c20768ac4b0b7cb45f2cc2ecbd833ac9f5dacb183c2055"
+SRC_URI[crc32fast-1.5.5.sha256sum] = "2b929dd2a135771f40afabd1073f85eed59c800b7c61901e5c254270497dad64"
 SRC_URI[crypto-common-0.1.7.sha256sum] = "78c8292055d1c1df0cce5d180393dc8cce0abec0a7102adb6c7b1eef6016d60a"
 SRC_URI[crypto-common-0.2.2.sha256sum] = "ce6e4c961d6cd6c9a86db418387425e8bdeaf05b3c8bc1411e6dca4c252f1453"
 SRC_URI[csv-1.4.0.sha256sum] = "52cd9d68cf7efc6ddfaaee42e7288d3a99d613d4b50f76ce9827ae0c6e14f938"
 SRC_URI[csv-core-0.1.13.sha256sum] = "704a3c26996a80471189265814dbc2c257598b96b8a7feae2d31ace646bb9782"
-SRC_URI[defmt-1.1.0.sha256sum] = "a6e524506490a1953d237cb87b1cfc1e46f88c18f10a22dfe0f507dc6bfc7f7f"
-SRC_URI[defmt-macros-1.1.0.sha256sum] = "f0a27770e9c8f719a79d8b638281f4d828f77d8fd61e0bd94451b9b85e576a0b"
-SRC_URI[defmt-parser-1.0.0.sha256sum] = "10d60334b3b2e7c9d91ef8150abfb6fa4c1c39ebbcf4a81c2e346aad939fee3e"
 SRC_URI[digest-0.10.7.sha256sum] = "9ed9a281f7bc9b7576e61468ba615a66a5c8cfdff42420a70aa82701a3b1e292"
 SRC_URI[digest-0.11.3.sha256sum] = "f1dd6dbb5841937940781866fa1281a1ff7bd3bf827091440879f9994983d5c2"
 SRC_URI[displaydoc-0.2.5.sha256sum] = "97369cbbc041bc366949bc74d34658d6cda5621039731c6310521892a3a20ae0"
@@ -368,7 +353,7 @@ SRC_URI[equivalent-1.0.2.sha256sum] = "877a4ace8713b0bcf2a4e7eec82529c029f1d0619
 SRC_URI[errno-0.3.14.sha256sum] = "39cab71617ae0d63f51a36d69f866391735b51691dbda63cf6f96d042b63efeb"
 SRC_URI[fastrand-2.5.0.sha256sum] = "da7c62ceae207dd37ea5b845da6a0696c799f85e97da1ab5b7910be3c1c80223"
 SRC_URI[fixedbitset-0.5.7.sha256sum] = "1d674e81391d1e1ab681a28d99df07927c6d4aa5b027d7da16ba32d1d21ecd99"
-SRC_URI[flate2-1.1.10.sha256sum] = "6e634e2e0ebac1ee034020da1ca582e17ffe4e0f5e985823721e168928136dcb"
+SRC_URI[flate2-1.1.11.sha256sum] = "626d4928326b646e70f65ed36fc7cf9f206bdb68a0019ee7c6b4709da4e084c4"
 SRC_URI[foldhash-0.1.5.sha256sum] = "d9c4f5dac5e15c24eb999c26181a6ca40b39fe946cbe4c263c7209467bc83af2"
 SRC_URI[foldhash-0.2.0.sha256sum] = "77ce24cb58228fbb8aa041425bb1050850ac19177686ea6e0f41a70416f56fdb"
 SRC_URI[form_urlencoded-1.2.2.sha256sum] = "cb4cb245038516f5f85277875cdaa4f7d2c9a0fa0468de06ed190163b1581fcf"
@@ -411,9 +396,9 @@ SRC_URI[ipnet-2.12.0.sha256sum] = "d98f6fed1fde3f8c21bc40a1abb88dd75e67924f9cffc
 SRC_URI[is_terminal_polyfill-1.70.2.sha256sum] = "a6cb138bb79a146c1bd460005623e142ef0181e3d0219cb493e02f7d08a35695"
 SRC_URI[itertools-0.14.0.sha256sum] = "2b192c782037fadd9cfa75548310488aabdbf3d2da73885b31bd0abd03351285"
 SRC_URI[itoa-1.0.17.sha256sum] = "92ecc6618181def0457392ccd0ee51198e065e016d1d527a7ac1b6dc7c1f09d2"
-SRC_URI[jiff-0.2.38.sha256sum] = "b2b005715dcbeb0089a3c0dab99f2ff1cc3b2525323552703d648585d342a383"
-SRC_URI[jiff-core-0.1.0.sha256sum] = "7feca88439efe53da3754500c1851dedf3cb36c524dd5cf8225cc0794de95d09"
-SRC_URI[jiff-static-0.2.38.sha256sum] = "2cc9817253cf7c7ee4684451bd327e88d6f3658014e54a29198625590650695c"
+SRC_URI[jiff-0.2.43.sha256sum] = "26699905cc795a23e3949585cc7ba3ee8ade090872a27e4316304a777297894a"
+SRC_URI[jiff-core-0.1.8.sha256sum] = "e599b80292e597019b8b3e392de3f4bea2959ddfb8c7dff60e035e9e311a2c1b"
+SRC_URI[jiff-static-0.2.43.sha256sum] = "4b4ff49b2887190c760b86207b55cdcaabbdecaf7a0660d68aa2ed6f652abf0a"
 SRC_URI[js-sys-0.3.91.sha256sum] = "b49715b7073f385ba4bc528e5747d02e66cb39c6146efb66b781f131f0fb399c"
 SRC_URI[junction-2.1.0.sha256sum] = "cde48f36530cbd91b65f050101e6c056d6eb743cea2a8f0f19beef69c6742ff8"
 SRC_URI[lazy_static-1.5.0.sha256sum] = "bbd2bcb4c963f2ddae06a2efc7e9f3591312473c50c6685e1f298068316e66fe"
@@ -449,8 +434,6 @@ SRC_URI[pin-project-lite-0.2.17.sha256sum] = "a89322df9ebe1c1578d689c92318e07096
 SRC_URI[portable-atomic-1.13.1.sha256sum] = "c33a9471896f1c69cecef8d20cbe2f7accd12527ce60845ff44c153bb2a21b49"
 SRC_URI[portable-atomic-util-0.2.6.sha256sum] = "091397be61a01d4be58e7841595bd4bfedb15f1cd54977d79b8271e94ed799a3"
 SRC_URI[potential_utf-0.1.4.sha256sum] = "b73949432f5e2a09657003c25bca5e19a0e9c84f8058ca374f49e0ebe605af77"
-SRC_URI[proc-macro-error-attr2-2.0.0.sha256sum] = "96de42df36bb9bba5542fe9f1a054b8cc87e172759a1868aa05c1f3acc89dfc5"
-SRC_URI[proc-macro-error2-2.0.1.sha256sum] = "11ec05c52be0a07b08061f7dd003e7d7092e0472bc731b4af7bb1ef876109802"
 SRC_URI[proc-macro2-1.0.107.sha256sum] = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
 SRC_URI[ptr_meta-0.3.1.sha256sum] = "0b9a0cf95a1196af61d4f1cbdab967179516d9a4a4312af1f31948f8f6224a79"
 SRC_URI[ptr_meta_derive-0.3.1.sha256sum] = "7347867d0a7e1208d93b46767be83e2b8f978c3dad35f775ac8d8847551d6fe1"
@@ -460,7 +443,7 @@ SRC_URI[rancor-0.1.1.sha256sum] = "a063ea72381527c2a0561da9c80000ef822bdd7c3241b
 SRC_URI[redox_syscall-0.5.15.sha256sum] = "7e8af0dde094006011e6a740d4879319439489813bd0bcdc7d821beaeeff48ec"
 SRC_URI[ref-cast-1.0.27.sha256sum] = "7e440fb4e4b4147295338efb76001ab9e4efc0e5839df2c47fc5ac2381d365c3"
 SRC_URI[ref-cast-impl-1.0.27.sha256sum] = "92ecd8964f8453721699a1ed72037b0db49ce2f5a5138486ee89bed6f67cdf3a"
-SRC_URI[reflink-copy-0.1.30.sha256sum] = "d9dd7ab4af0363d5ccfd2838d782a28196cf32a5cc2e4fe3c5dc83f2be588b8b"
+SRC_URI[reflink-copy-0.1.33.sha256sum] = "20d23b61573e4e96a48e3196327eedc4d50e30ba1ea1eae3f08187b44542e642"
 SRC_URI[regex-1.13.1.sha256sum] = "f020237b6c8eed93db2e2cb53c00c60a8e1bc73da7d073199a1180401450218d"
 SRC_URI[regex-automata-0.4.18.sha256sum] = "ad8553b9b26413251cbf30e620595c7a41b3887f03da04579c0e6b0d6a06b4b2"
 SRC_URI[regex-syntax-0.8.11.sha256sum] = "d6f6ff9a378485b298a5286656da665ba74413d36db0979633275d2e708145d4"
@@ -492,7 +475,7 @@ SRC_URI[simd-adler32-0.3.8.sha256sum] = "e320a6c5ad31d271ad523dcf3ad13e2767ad8b1
 SRC_URI[simdutf8-0.1.5.sha256sum] = "e3a9fe34e3e7a50316060351f37187a3f546bce95496156754b601a5fa71b76e"
 SRC_URI[similar-2.7.0.sha256sum] = "bbbb5d9659141646ae647b42fe094daf6c6192d1620870b449d9557f748b2daa"
 SRC_URI[slab-0.4.12.sha256sum] = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
-SRC_URI[smallvec-1.16.4.sha256sum] = "d0d5d4b1981b8bbbb7aed204cae5726d683d5d6ac7e74ec54122ea28f315e7c8"
+SRC_URI[smallvec-1.16.5.sha256sum] = "149309498a5f7334b12ddae0cad8aba81ce785fe91755068867e017cf98fee46"
 SRC_URI[smawk-0.3.2.sha256sum] = "b7c388c1b5e93756d0c740965c41e8822f866621d41acbdf6336a6a168f8840c"
 SRC_URI[socket2-0.6.3.sha256sum] = "3a766e1110788c36f4fa1c2b71b387a7815aa65f88ce0229841826633d93723e"
 SRC_URI[spdx-0.13.6.sha256sum] = "646c5a367da914e3babcb9cd8e91c37ccaac42325b8f86f036513ad103f2a716"
@@ -500,16 +483,16 @@ SRC_URI[stable_deref_trait-1.2.1.sha256sum] = "6ce2be8dc25455e1f91df71bfa12ad37d
 SRC_URI[strip-ansi-escapes-0.2.1.sha256sum] = "2a8f8038e7e7969abb3f1b7c2a811225e9296da208539e0f79c5251d6cac0025"
 SRC_URI[strsim-0.11.1.sha256sum] = "7da8b5736845d9f2fcb837ea5d9e2628564b3b043a70948a3f0b778838c5fb4f"
 SRC_URI[syn-2.0.118.sha256sum] = "1b9ae57f904213ebb649ce6895b8a66c66f0203b9319718f69a5612a065b1422"
-SRC_URI[syn-3.0.9.sha256sum] = "d78c8dee4c7bf0e14673097256fed6142ce9d3b85a408189d07482442145823b"
+SRC_URI[syn-3.0.10.sha256sum] = "4ae9ccbea3a7b0b09443036490c8f34a8b1b760fd345e5c0dae0aac718faea79"
 SRC_URI[synstructure-0.13.2.sha256sum] = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
-SRC_URI[tar-codec-0.0.18.sha256sum] = "57e49f65fba3d570e68ef8130a09ed553e6ab88d2596488e0a6d8e2fb0fc679f"
-SRC_URI[tar-framing-0.0.18.sha256sum] = "33e7456b6adc17327405b2c68a8725b129ce4c540f04cfa56a4ba69a04268566"
+SRC_URI[tar-codec-0.0.21.sha256sum] = "8395160834c17b93af7a47a40cbc078a6d16043e4649d6092f1486393c65d535"
+SRC_URI[tar-framing-0.0.21.sha256sum] = "757e71f3fdfec8b8e40d4ee7c179b22dbfacc6eb1a5b5b2f618613457e105dac"
 SRC_URI[temp-env-0.3.6.sha256sum] = "96374855068f47402c3121c6eed88d29cb1de8f3ab27090e273e420bdabcf050"
 SRC_URI[tempfile-3.27.0.sha256sum] = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
 SRC_URI[terminal_size-0.4.4.sha256sum] = "230a1b821ccbd75b185820a1f1ff7b14d21da1e442e22c0863ea5f08771a8874"
-SRC_URI[test-case-3.4.0.sha256sum] = "124953e7f67cb0b2fcfb87e899e4ae5a64fb68e2e160767933cc67b646fb0042"
-SRC_URI[test-case-core-3.4.0.sha256sum] = "bd097615b407247e102046ba34426bb594923ab3554cf0f3cdfed050f1a5a3e8"
-SRC_URI[test-case-macros-3.4.0.sha256sum] = "f4ce35ece947bccac166e1ded639133827a953f69a48ba134d17f91108333082"
+SRC_URI[test-case-3.4.1.sha256sum] = "ae6e80608d2037173d7d59a09089d249e43352c182f6dde6b00d138bcb7cfdbe"
+SRC_URI[test-case-core-3.4.1.sha256sum] = "29b8e1f65819001927b8cdcbb5560f2428212f2e5ab5684e3c6815a4d80e72db"
+SRC_URI[test-case-macros-3.4.1.sha256sum] = "802d6165a14df1598b7290a8c546df402940d3cfbe82d15c0fd35de176771693"
 SRC_URI[textwrap-0.16.4.sha256sum] = "6ecfad6c3abc80a577f2b91c1e412ee57e7a060d430b553c1b0c940974ebcd49"
 SRC_URI[thiserror-2.0.21.sha256sum] = "09e52cb86a36cede5cb101bf8908837b3e4c6e5e59fe7fd85c23fb56200d189e"
 SRC_URI[thiserror-impl-2.0.21.sha256sum] = "fe5197923287db20a58125f0bc85c062f7f2c892de97b18c356f9efb14b28524"
@@ -519,12 +502,11 @@ SRC_URI[tinyvec-1.11.0.sha256sum] = "3e61e67053d25a4e82c844e8424039d9745781b3fc4
 SRC_URI[tinyvec_macros-0.1.1.sha256sum] = "1f3ccbac311fea05f86f61904b462b55fb3df8837a366dfc601a0161d0532f20"
 SRC_URI[tokio-1.54.1.sha256sum] = "b52fd3255258d26fac7264ab5a76b53c13367136dc011d3d6ad4f8ed070396a3"
 SRC_URI[tokio-macros-2.7.0.sha256sum] = "385a6cb71ab9ab790c5fe8d67f1645e6c450a7ce006a33de03daa956cf70a496"
-SRC_URI[tokio-stream-0.1.19.sha256sum] = "a3d06f0b082ba57c26b79407372e57cf2a1e28124f78e9479fe80322cf53420b"
-SRC_URI[toml-1.1.8+spec-1.1.0.sha256sum] = "20489e00e4d8741d6be680764cc12e270655e375a20d1011e844a9c3379e678d"
+SRC_URI[toml-1.2.1+spec-1.1.0.sha256sum] = "d5755c51863cdac711f1956baf8eb9588e060755f7d3c4c979e70ea1e1f32cd7"
 SRC_URI[toml_datetime-1.1.3+spec-1.1.0.sha256sum] = "173f25c883cd2176a2d8212155638c0a60d484a9d84546d270866f40f56b6e49"
-SRC_URI[toml_edit-0.25.17+spec-1.1.0.sha256sum] = "e3641d5bbb5349a79e1020a242d251efbc546ad8048d133958323ce9c40a9c9c"
+SRC_URI[toml_edit-0.25.19+spec-1.1.0.sha256sum] = "dd43688c4858d7264ae1cf9a9f874a67c3feb74a883b1cd7bebd6a4ea8307218"
 SRC_URI[toml_parser-1.1.5+spec-1.1.0.sha256sum] = "baa693a8032d7e1cada7d0041e96126df243179ff061456783ac7f12bda4744c"
-SRC_URI[toml_writer-1.1.3+spec-1.1.0.sha256sum] = "06bdbd8cfc056b8d2e2e85f29b56a3bdbecb527cef81eb39e3e7b98af4652770"
+SRC_URI[toml_writer-1.2.0+spec-1.1.0.sha256sum] = "009dbb7700f11c55ef83aebbe4c0e9cf1f1ac0844bd8d6f00dc38f302026e13a"
 SRC_URI[tracing-0.1.44.sha256sum] = "63e71662fa4b2a2c3a26f570f037eb95bb1f85397f3cd8076caed2f026a6d100"
 SRC_URI[tracing-attributes-0.1.31.sha256sum] = "7490cfa5ec963746568740651ac6781f701c9c5ea257c58e057f3ba8cf69e8da"
 SRC_URI[tracing-core-0.1.36.sha256sum] = "db97caf9d906fbde555dd62fa95ddba9eecfd14cb388e4f491a66d74cd5fb79a"
@@ -540,7 +522,7 @@ SRC_URI[unscanny-0.1.0.sha256sum] = "e9df2af067a7953e9c3831320f35c1cc0600c30d44d
 SRC_URI[url-2.5.8.sha256sum] = "ff67a8a4397373c3ef660812acab3268222035010ab8680ec4215f38ba3d0eed"
 SRC_URI[utf8_iter-1.0.4.sha256sum] = "b6c140620e7ffbb22c2dee59cafe6084a59b5ffc27a8859a5f0d494b5d52b6be"
 SRC_URI[utf8parse-0.2.2.sha256sum] = "06abde3611657adf66d383f00b093d7faecc7fa57071cce2578660c9f1010821"
-SRC_URI[uuid-1.29.0.sha256sum] = "4a0e2d11620c50695fe12bbbfde96b3477fe606e7284c22d505c12ce51214514"
+SRC_URI[uuid-1.29.2.sha256sum] = "bed99139f7dac9b5cfe5f17be4d66dc7079a34dee1d74bcc77217119240e267c"
 SRC_URI[valuable-0.1.1.sha256sum] = "ba73ea9cf16a25df0c8caa16c51acb937d5712a8429db78a3ee29d5dcacd3a65"
 SRC_URI[version_check-0.9.5.sha256sum] = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
 SRC_URI[vte-0.14.1.sha256sum] = "231fdcd7ef3037e8330d8e17e61011a2c244126acc0a982f4040ac3f9f0bc077"
@@ -589,12 +571,10 @@ SRC_URI[winx-0.36.4.sha256sum] = "3f3fd376f71958b862e7afb20cfe5a22830e1963462f3a
 SRC_URI[writeable-0.6.2.sha256sum] = "9edde0db4769d2dc68579893f2306b26c6ecfbe0ef499b013d731b7b9247e0b9"
 SRC_URI[yoke-0.8.1.sha256sum] = "72d6e5c6afb84d73944e5cedb052c4680d5657337201555f9f2a16b7406d4954"
 SRC_URI[yoke-derive-0.8.1.sha256sum] = "b659052874eb698efe5b9e8cf382204678a0086ebf46982b79d6ca3182927e5d"
-SRC_URI[zerocopy-0.8.63.sha256sum] = "e5fe1f8f1b06191a00962174c61aa5005e0bb391a6d80d07e24d115c01a92ed8"
-SRC_URI[zerocopy-derive-0.8.63.sha256sum] = "863ad3ac83293fb4d740aedbfdc9240dd8d1a50c1099acd76ce80ce7c7230c7f"
 SRC_URI[zerofrom-0.1.6.sha256sum] = "50cc42e0333e05660c3587f3bf9d0478688e15d870fab3346451ce7f8c9fbea5"
 SRC_URI[zerofrom-derive-0.1.6.sha256sum] = "d71e5d6e06ab090c67b5e44993ec16b72dcbaabc526db883a360057678b48502"
 SRC_URI[zerotrie-0.2.3.sha256sum] = "2a59c17a5562d507e4b54960e8569ebee33bee890c70aa3fe7b97e85a9fd7851"
 SRC_URI[zerovec-0.11.5.sha256sum] = "6c28719294829477f525be0186d13efa9a3c602f7ec202ca9e353d310fb9a002"
 SRC_URI[zerovec-derive-0.11.2.sha256sum] = "eadce39539ca5cb3985590102671f2567e659fca9666581ad3411d59207951f3"
-SRC_URI[zlib-rs-0.6.3.sha256sum] = "3be3d40e40a133f9c916ee3f9f4fa2d9d63435b5fbe1bfc6d9dae0aa0ada1513"
+SRC_URI[zlib-rs-0.6.9.sha256sum] = "aa76918995d776d9dd34d371030be228d021137449771493d56e29f77e4148ac"
 SRC_URI[zmij-1.0.21.sha256sum] = "b8848ee67ecc8aedbaf3e4122217aff892639231befc6a1b58d29fff4c2cabaa"
diff --git a/meta/recipes-devtools/python/python3-uv-build_0.13.13.bb b/meta/recipes-devtools/python/python3-uv-build_0.14.0.bb
similarity index 92%
rename from meta/recipes-devtools/python/python3-uv-build_0.13.13.bb
rename to meta/recipes-devtools/python/python3-uv-build_0.14.0.bb
index 787925dbc6..f3d4ae96d0 100644
--- a/meta/recipes-devtools/python/python3-uv-build_0.13.13.bb
+++ b/meta/recipes-devtools/python/python3-uv-build_0.14.0.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://LICENSE-APACHE;md5=86d3f3a95c324c9479bd8986968f4327 \
                     file://crates/uv-pep508/License-BSD;md5=ef7a6027dc4c2389b9afad7e690274c7 \
                     "
 
-SRC_URI[sha256sum] = "4336d47a34f6162f907af241091bbb3b38db7d612436b861de5c931ad9727838"
+SRC_URI[sha256sum] = "7dde1268624cdb440aee5c56b601527db31c85eb5b8fd58de68fa80d75121c61"
 
 require ${BPN}-crates.inc
 
-- 
2.47.1


--===============0591709707115530334==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-uv-build-upgrade-0.13.13-0.14.0.patch"

RnJvbSAwYTQzM2YzNzM4NTg1YjU3YzBkNzUxZDNmYzE4NzMxNGM1ZWUzMzljIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTggRGVjIDIwMjYgMDY6MDQ6NTUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXV2LWJ1aWxkOiB1cGdyYWRlIDAuMTMuMTMgLT4gMC4xNC4wCgotLS0KIC4uLi9weXRo
b24vcHl0aG9uMy11di1idWlsZC1jcmF0ZXMuaW5jICAgICAgICB8IDk2ICsrKysrKysrLS0tLS0t
LS0tLS0KIC4uLl8wLjEzLjEzLmJiID0+IHB5dGhvbjMtdXYtYnVpbGRfMC4xNC4wLmJifSB8ICAy
ICstCiAyIGZpbGVzIGNoYW5nZWQsIDM5IGluc2VydGlvbnMoKyksIDU5IGRlbGV0aW9ucygtKQog
cmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtdXYtYnVpbGRfMC4x
My4xMy5iYiA9PiBweXRob24zLXV2LWJ1aWxkXzAuMTQuMC5iYn0gKDkyJSkKCmRpZmYgLS1naXQg
YS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGQtY3JhdGVzLmlu
YyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZC1jcmF0ZXMu
aW5jCmluZGV4IDcwNWQ3YzE4M2MuLjUyYTNlNzNiMjYgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBl
cy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZC1jcmF0ZXMuaW5jCisrKyBiL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZC1jcmF0ZXMuaW5jCkBAIC0x
MSwxMSArMTEsMTAgQEAgU1JDX1VSSSArPSAiIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9hbnN0
eWxlLXF1ZXJ5LzEuMS41IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9hbnN0eWxlLXdpbmNvbi8z
LjAuMTEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2FueWhvdy8xLjAuMTA0IFwKLSAgICBjcmF0
ZTovL2NyYXRlcy5pby9hcmNoaXZlLXRyYWl0LzAuMC4xOCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vYXJjaGl2ZS10cmFpdC8wLjAuMjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2FyY3N0ci8x
LjIuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXJyYXl2ZWMvMC43LjggXAogICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL2FzdHJhbC1tYWlsLWhlYWRlcnMvMC4wLjEgXAotICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL2FzdHJhbC10b2tpby10YXIvMC43LjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Fz
dHJhbC12ZXJzaW9uLXJhbmdlcy8wLjIuMyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXN0cmFs
X2FzeW5jX3ppcC8wLjAuMjQgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2FzeW5jLWNvbXByZXNz
aW9uLzAuNC41MCBcCkBAIC0yMyw3ICsyMiw2IEBAIFNSQ19VUkkgKz0gIiBcCiAgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vYmFja29uLzEuNi4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9iYXNlNjQv
MC4yMi4xIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9iYXNlNjQvMC4yMy4xIFwKLSAgICBjcmF0
ZTovL2NyYXRlcy5pby9iaXRmbGFncy8xLjMuMiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYml0
ZmxhZ3MvMi4xMy4yIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9ibG9jay1idWZmZXIvMC4xMC40
IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9ibG9jay1idWZmZXIvMC4xMi4xIFwKQEAgLTQ2LDE0
ICs0NCwxMSBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2NvbnNvbGUv
MC4xNi42IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9jcHVmZWF0dXJlcy8wLjIuMTcgXAogICAg
IGNyYXRlOi8vY3JhdGVzLmlvL2NwdWZlYXR1cmVzLzAuMy4wIFwKLSAgICBjcmF0ZTovL2NyYXRl
cy5pby9jcmMzMmZhc3QvMS41LjMgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2NyYzMyZmFzdC8x
LjUuNSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY3J5cHRvLWNvbW1vbi8wLjEuNyBcCiAgICAg
Y3JhdGU6Ly9jcmF0ZXMuaW8vY3J5cHRvLWNvbW1vbi8wLjIuMiBcCiAgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vY3N2LzEuNC4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9jc3YtY29yZS8wLjEuMTMg
XAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2RlZm10LzEuMS4wIFwKLSAgICBjcmF0ZTovL2NyYXRl
cy5pby9kZWZtdC1tYWNyb3MvMS4xLjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2RlZm10LXBh
cnNlci8xLjAuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vZGlnZXN0LzAuMTAuNyBcCiAgICAg
Y3JhdGU6Ly9jcmF0ZXMuaW8vZGlnZXN0LzAuMTEuMyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
ZGlzcGxheWRvYy8wLjIuNSBcCkBAIC02OSw3ICs2NCw3IEBAIFNSQ19VUkkgKz0gIiBcCiAgICAg
Y3JhdGU6Ly9jcmF0ZXMuaW8vZXJybm8vMC4zLjE0IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9m
YXN0cmFuZC8yLjUuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vZml4ZWRiaXRzZXQvMC41Ljcg
XAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2ZsYXRlMi8xLjEuMTAgXAorICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL2ZsYXRlMi8xLjEuMTEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2ZvbGRoYXNoLzAu
MS41IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9mb2xkaGFzaC8wLjIuMCBcCiAgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vZm9ybV91cmxlbmNvZGVkLzEuMi4yIFwKQEAgLTExMiw5ICsxMDcsOSBAQCBT
UkNfVVJJICs9ICIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2lzX3Rlcm1pbmFsX3BvbHlmaWxs
LzEuNzAuMiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vaXRlcnRvb2xzLzAuMTQuMCBcCiAgICAg
Y3JhdGU6Ly9jcmF0ZXMuaW8vaXRvYS8xLjAuMTcgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2pp
ZmYvMC4yLjM4IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9qaWZmLWNvcmUvMC4xLjAgXAotICAg
IGNyYXRlOi8vY3JhdGVzLmlvL2ppZmYtc3RhdGljLzAuMi4zOCBcCisgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vamlmZi8wLjIuNDMgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2ppZmYtY29yZS8wLjEu
OCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vamlmZi1zdGF0aWMvMC4yLjQzIFwKICAgICBjcmF0
ZTovL2NyYXRlcy5pby9qcy1zeXMvMC4zLjkxIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9qdW5j
dGlvbi8yLjEuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vbGF6eV9zdGF0aWMvMS41LjAgXApA
QCAtMTUwLDggKzE0NSw2IEBAIFNSQ19VUkkgKz0gIiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
cG9ydGFibGUtYXRvbWljLzEuMTMuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcG9ydGFibGUt
YXRvbWljLXV0aWwvMC4yLjYgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3BvdGVudGlhbF91dGYv
MC4xLjQgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Byb2MtbWFjcm8tZXJyb3ItYXR0cjIvMi4w
LjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Byb2MtbWFjcm8tZXJyb3IyLzIuMC4xIFwKICAg
ICBjcmF0ZTovL2NyYXRlcy5pby9wcm9jLW1hY3JvMi8xLjAuMTA3IFwKICAgICBjcmF0ZTovL2Ny
YXRlcy5pby9wdHJfbWV0YS8wLjMuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHRyX21ldGFf
ZGVyaXZlLzAuMy4xIFwKQEAgLTE2MSw3ICsxNTQsNyBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3JlZG94X3N5c2NhbGwvMC41LjE1IFwKICAgICBjcmF0ZTovL2NyYXRl
cy5pby9yZWYtY2FzdC8xLjAuMjcgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3JlZi1jYXN0LWlt
cGwvMS4wLjI3IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9yZWZsaW5rLWNvcHkvMC4xLjMwIFwK
KyAgICBjcmF0ZTovL2NyYXRlcy5pby9yZWZsaW5rLWNvcHkvMC4xLjMzIFwKICAgICBjcmF0ZTov
L2NyYXRlcy5pby9yZWdleC8xLjEzLjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3JlZ2V4LWF1
dG9tYXRhLzAuNC4xOCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcmVnZXgtc3ludGF4LzAuOC4x
MSBcCkBAIC0xOTMsNyArMTg2LDcgQEAgU1JDX1VSSSArPSAiIFwKICAgICBjcmF0ZTovL2NyYXRl
cy5pby9zaW1kdXRmOC8wLjEuNSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2ltaWxhci8yLjcu
MCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2xhYi8wLjQuMTIgXAotICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL3NtYWxsdmVjLzEuMTYuNCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc21hbGx2ZWMv
MS4xNi41IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zbWF3ay8wLjMuMiBcCiAgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vc29ja2V0Mi8wLjYuMyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc3BkeC8w
LjEzLjYgXApAQCAtMjAxLDE2ICsxOTQsMTYgQEAgU1JDX1VSSSArPSAiIFwKICAgICBjcmF0ZTov
L2NyYXRlcy5pby9zdHJpcC1hbnNpLWVzY2FwZXMvMC4yLjEgXAogICAgIGNyYXRlOi8vY3JhdGVz
LmlvL3N0cnNpbS8wLjExLjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3N5bi8yLjAuMTE4IFwK
LSAgICBjcmF0ZTovL2NyYXRlcy5pby9zeW4vMy4wLjkgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlv
L3N5bi8zLjAuMTAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3N5bnN0cnVjdHVyZS8wLjEzLjIg
XAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rhci1jb2RlYy8wLjAuMTggXAotICAgIGNyYXRlOi8v
Y3JhdGVzLmlvL3Rhci1mcmFtaW5nLzAuMC4xOCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGFy
LWNvZGVjLzAuMC4yMSBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGFyLWZyYW1pbmcvMC4wLjIx
IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby90ZW1wLWVudi8wLjMuNiBcCiAgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vdGVtcGZpbGUvMy4yNy4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby90ZXJtaW5h
bF9zaXplLzAuNC40IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby90ZXN0LWNhc2UvMy40LjAgXAot
ICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rlc3QtY2FzZS1jb3JlLzMuNC4wIFwKLSAgICBjcmF0ZTov
L2NyYXRlcy5pby90ZXN0LWNhc2UtbWFjcm9zLzMuNC4wIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5p
by90ZXN0LWNhc2UvMy40LjEgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rlc3QtY2FzZS1jb3Jl
LzMuNC4xIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby90ZXN0LWNhc2UtbWFjcm9zLzMuNC4xIFwK
ICAgICBjcmF0ZTovL2NyYXRlcy5pby90ZXh0d3JhcC8wLjE2LjQgXAogICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL3RoaXNlcnJvci8yLjAuMjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RoaXNlcnJv
ci1pbXBsLzIuMC4yMSBcCkBAIC0yMjAsMTIgKzIxMywxMSBAQCBTUkNfVVJJICs9ICIgXAogICAg
IGNyYXRlOi8vY3JhdGVzLmlvL3Rpbnl2ZWNfbWFjcm9zLzAuMS4xIFwKICAgICBjcmF0ZTovL2Ny
YXRlcy5pby90b2tpby8xLjU0LjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rva2lvLW1hY3Jv
cy8yLjcuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9raW8tc3RyZWFtLzAuMS4xOSBcCi0g
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9tbC8xLjEuOCtzcGVjLTEuMS4wIFwKKyAgICBjcmF0ZTov
L2NyYXRlcy5pby90b21sLzEuMi4xK3NwZWMtMS4xLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlv
L3RvbWxfZGF0ZXRpbWUvMS4xLjMrc3BlYy0xLjEuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
dG9tbF9lZGl0LzAuMjUuMTcrc3BlYy0xLjEuMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9t
bF9lZGl0LzAuMjUuMTkrc3BlYy0xLjEuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9tbF9w
YXJzZXIvMS4xLjUrc3BlYy0xLjEuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9tbF93cml0
ZXIvMS4xLjMrc3BlYy0xLjEuMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9tbF93cml0ZXIv
MS4yLjArc3BlYy0xLjEuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdHJhY2luZy8wLjEuNDQg
XAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RyYWNpbmctYXR0cmlidXRlcy8wLjEuMzEgXAogICAg
IGNyYXRlOi8vY3JhdGVzLmlvL3RyYWNpbmctY29yZS8wLjEuMzYgXApAQCAtMjQxLDcgKzIzMyw3
IEBAIFNSQ19VUkkgKz0gIiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdXJsLzIuNS44IFwKICAg
ICBjcmF0ZTovL2NyYXRlcy5pby91dGY4X2l0ZXIvMS4wLjQgXAogICAgIGNyYXRlOi8vY3JhdGVz
LmlvL3V0ZjhwYXJzZS8wLjIuMiBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdXVpZC8xLjI5LjAg
XAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3V1aWQvMS4yOS4yIFwKICAgICBjcmF0ZTovL2NyYXRl
cy5pby92YWx1YWJsZS8wLjEuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdmVyc2lvbl9jaGVj
ay8wLjkuNSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdnRlLzAuMTQuMSBcCkBAIC0yOTAsMTQg
KzI4MiwxMiBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3dyaXRlYWJs
ZS8wLjYuMiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8veW9rZS8wLjguMSBcCiAgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8veW9rZS1kZXJpdmUvMC44LjEgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3pl
cm9jb3B5LzAuOC42MyBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vemVyb2NvcHktZGVyaXZlLzAu
OC42MyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vemVyb2Zyb20vMC4xLjYgXAogICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3plcm9mcm9tLWRlcml2ZS8wLjEuNiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vemVyb3RyaWUvMC4yLjMgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3plcm92ZWMvMC4xMS41
IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby96ZXJvdmVjLWRlcml2ZS8wLjExLjIgXAotICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3psaWItcnMvMC42LjMgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3ps
aWItcnMvMC42LjkgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3ptaWovMS4wLjIxIFwKICIKIApA
QCAtMzEwLDExICszMDAsMTAgQEAgU1JDX1VSSVthbnN0eWxlLXBhcnNlLTEuMC4wLnNoYTI1NnN1
bV0gPSAiNTJjZTdmMzhiMjQyMzE5ZjdjYWJhYTY4MTMwNTU0NjcwNjNlY2QKIFNSQ19VUklbYW5z
dHlsZS1xdWVyeS0xLjEuNS5zaGEyNTZzdW1dID0gIjQwYzQ4ZjcyZmQ1M2NkMjg5MTA0ZmM2NDA5
OWFiY2E3M2RiNDE2NmFkODZlYTBiNDM0MWFiZTY1YWY4M2RhZGMiCiBTUkNfVVJJW2Fuc3R5bGUt
d2luY29uLTMuMC4xMS5zaGEyNTZzdW1dID0gIjI5MWU2YTI1MGZmODZjZDRhODIwMTEyZmI4ODk4
ODA4YTM2NmQ4ZjlmNThjZTE2ZDFmNTM4MzUzYWQ1NTc0N2QiCiBTUkNfVVJJW2FueWhvdy0xLjAu
MTA0LnNoYTI1NnN1bV0gPSAiMzMwYTVlZDA3ZmE1NGU0NzAyYzlkNmM0MTc0Zjc0NDI3ZmMwZWY2
ZTIxNGJiZDY3N2FlNTBhNTA5OTk0NjQ3MCIKLVNSQ19VUklbYXJjaGl2ZS10cmFpdC0wLjAuMTgu
c2hhMjU2c3VtXSA9ICI1M2Y1MGZjYmM0MDc5ZGI5OTlkYTAzZTEwZjRmMWFhMjY2MWQ3N2RlNzhi
NDllODE2NTczMTA3ZDdkMjM1NGVlIgorU1JDX1VSSVthcmNoaXZlLXRyYWl0LTAuMC4yMS5zaGEy
NTZzdW1dID0gImI0ZDY4NGEzY2NkZTcyNmZjN2FlNzRmNmEwZmNmZGM4MzJiNmU1MWQxN2UyNTBk
YWUxZWMyODk4ZWExNzE1M2MiCiBTUkNfVVJJW2FyY3N0ci0xLjIuMC5zaGEyNTZzdW1dID0gIjAz
OTE4YzNkYmQ3NzAxYTg1YzZiOTg4NzczMmUyOTIxMTc1ZjI2YzM1MGI0NTYzODQxZDA5NThjMjFk
NTdlNmQiCiBTUkNfVVJJW2FycmF5dmVjLTAuNy44LnNoYTI1NnN1bV0gPSAiZDNmYjY3YTZlMDhh
Y2YyNGZkZWNjYmFjMmNiNmFjNDMwNTgyNWJkMWYxMTc0NjJlMGU2ZjJmMTkzMzQ1YWQ1NiIKIFNS
Q19VUklbYXN0cmFsLW1haWwtaGVhZGVycy0wLjAuMS5zaGEyNTZzdW1dID0gImRjMDE5ZWNjYTgy
Y2ZjOTFmZmEzMWFiNGZmZTcwNWFhYTcwNjM5OTg0MGE3MTUyOTI2YjdlZWU3MzZkYTQxMGEiCi1T
UkNfVVJJW2FzdHJhbC10b2tpby10YXItMC43LjEuc2hhMjU2c3VtXSA9ICI4MjFlZDM2ZGFmN2M0
MGQwMGE3YjYyNzU5Zjk4MzNmYjI3OWZiN2M4N2RkOTg5ZWMwYTRkNjI2ZGNkOGQxZGNhIgogU1JD
X1VSSVthc3RyYWwtdmVyc2lvbi1yYW5nZXMtMC4yLjMuc2hhMjU2c3VtXSA9ICJiMzE1YWNjNGRj
N2YwZDNjY2RkNTU3YTAxYjZhODlmYTJkODk2ZTk5YTQ1MGI5OGU4MjlmYzgxNTJmMGIyZjk4Igog
U1JDX1VSSVthc3RyYWxfYXN5bmNfemlwLTAuMC4yNC5zaGEyNTZzdW1dID0gImFkZWZiOTgyMzRk
OTBlOTg5NDRjN2I5NTJhZDA4ODJjY2Q5MDA5ZjlhOGZlNjVkMDg2ZjE5OWZjNDlhM2YxOWYiCiBT
UkNfVVJJW2FzeW5jLWNvbXByZXNzaW9uLTAuNC41MC5zaGEyNTZzdW1dID0gImVlMTliZDk5YjQz
ZTM2OTFhY2JhZDRlODQwNDIwYTQ4ODFjZWE2YzBiNjZhMjA4MTI1YTgyNGY4ZmQ1M2Y1YTEiCkBA
IC0zMjIsNyArMzExLDYgQEAgU1JDX1VSSVthdXRvY2ZnLTEuNS4wLnNoYTI1NnN1bV0gPSAiYzA4
NjA2ZjhjM2NiZjRjZTZlYzhlMjhmYjAwMTRhMmMwODY3MDhmZTk1NGUKIFNSQ19VUklbYmFja29u
LTEuNi4wLnNoYTI1NnN1bV0gPSAiY2ZmYjBlOTMxODc1YjY2NmZjNGZjYjIwZmVlNTJlOWJiZDFl
ZjgzNmZkOWU5ZTA0ZWMyMTU1NWY5Zjg1ZjdlZiIKIFNSQ19VUklbYmFzZTY0LTAuMjIuMS5zaGEy
NTZzdW1dID0gIjcyYjMyNTRmMTYyNTFhODM4MWFhMTJlNDBlM2M0ZDJmMDE5OWY4YzY1MDhmYmVj
YjlkOTFmNTc1ZTBmYmI4YzYiCiBTUkNfVVJJW2Jhc2U2NC0wLjIzLjEuc2hhMjU2c3VtXSA9ICJh
YzA3Y2RlY2Y5OTA1MWQ5YTUyMzhiODBmMzVhZjMyY2RlYmE1YjMzNmU1NWQ5NTdiMzE4YjUwMTM3
ZTE4ZGE1IgotU1JDX1VSSVtiaXRmbGFncy0xLjMuMi5zaGEyNTZzdW1dID0gImJlZjM4ZDQ1MTYz
YzJmMWRkZTA5NGE3ZGZkMzNjY2Y1OTVjOTI5MDVjOGY4ZjRmZGMxOGQwNmZiMTAzNzcxOGEiCiBT
UkNfVVJJW2JpdGZsYWdzLTIuMTMuMi5zaGEyNTZzdW1dID0gIjNkZWQ0MDU3YzI1OGJhMTk5ZTJk
MjYzODZkM2FmMzc4MDk1N2VjYWVlNmM0ZWY0MDQxYzZiNGI4Yjk3YzBiMDYiCiBTUkNfVVJJW2Js
b2NrLWJ1ZmZlci0wLjEwLjQuc2hhMjU2c3VtXSA9ICIzMDc4Yzc2MjliNjJkM2YwNDM5NTE3ZmEz
OTQ5OTZhY2FjYzVjYmM5MWM1YTIwZDhjNjU4ZTc3YWJkNTAzYTcxIgogU1JDX1VSSVtibG9jay1i
dWZmZXItMC4xMi4xLnNoYTI1NnN1bV0gPSAiZDJmNmM3ZGJlOTVhNmVkNjdhZDlmMThlNTdkYWY5
M2EyZjAzNGM1MjRiOTlmZDJiNzZkMThmZGZlYjY2NjBhYSIKQEAgLTM0NSwxNCArMzMzLDExIEBA
IFNSQ19VUklbY29tcHJlc3Npb24tY29yZS0wLjQuMzMuc2hhMjU2c3VtXSA9ICI2ZThjY2M0ZWE5
ZjZhY2MzMmQxMDJjMGY2ZDQ3MWQxMWQ5CiBTUkNfVVJJW2NvbnNvbGUtMC4xNi42LnNoYTI1NnN1
bV0gPSAiZTk2YTQ5NTY3NzRjMTNjMTI2YThiNWFmNGRhYTc5Mzg0ZjRkODI2NTM0Yzk1YTAyZDc2
YWZiMzllMmFiNjRlMyIKIFNSQ19VUklbY3B1ZmVhdHVyZXMtMC4yLjE3LnNoYTI1NnN1bV0gPSAi
NTllZDU4MzhlZWJiMjZhMmJiMmU1OGY2ZDViNTMxNjk4OWFlOWQwOGJhYjEwZTBlNmQxMDNlNjU2
ZDFiMDI4MCIKIFNSQ19VUklbY3B1ZmVhdHVyZXMtMC4zLjAuc2hhMjU2c3VtXSA9ICI4YjJhNDEz
OTNmNjZmMTZiMDgyM2JiNzkwOTRkNTRhYzVmYmQzNGFiMjkyZGRhZmI5YTA0NTZhYzlmODdkMjAx
IgotU1JDX1VSSVtjcmMzMmZhc3QtMS41LjMuc2hhMjU2c3VtXSA9ICIwYmExMDZlODQ0MDQ1ZGRj
MDJjMjA3NjhhYzRiMGI3Y2I0NWYyY2MyZWNiZDgzM2FjOWY1ZGFjYjE4M2MyMDU1IgorU1JDX1VS
SVtjcmMzMmZhc3QtMS41LjUuc2hhMjU2c3VtXSA9ICIyYjkyOWRkMmExMzU3NzFmNDBhZmFiZDEw
NzNmODVlZWQ1OWM4MDBiN2M2MTkwMWU1YzI1NDI3MDQ5N2RhZDY0IgogU1JDX1VSSVtjcnlwdG8t
Y29tbW9uLTAuMS43LnNoYTI1NnN1bV0gPSAiNzhjODI5MjA1NWQxYzFkZjBjY2U1ZDE4MDM5M2Rj
OGNjZTBhYmVjMGE3MTAyYWRiNmM3YjFlZWY2MDE2ZDYwYSIKIFNSQ19VUklbY3J5cHRvLWNvbW1v
bi0wLjIuMi5zaGEyNTZzdW1dID0gImNlNmU0Yzk2MWQ2Y2Q2YzlhODZkYjQxODM4NzQyNWU4YmRl
YWYwNWIzYzhiYzE0MTFlNmRjYTRjMjUyZjE0NTMiCiBTUkNfVVJJW2Nzdi0xLjQuMC5zaGEyNTZz
dW1dID0gIjUyY2Q5ZDY4Y2Y3ZWZjNmRkZmFhZWU0MmU3Mjg4ZDNhOTlkNjEzZDRiNTBmNzZjZTk4
MjdhZTBjNmUxNGY5MzgiCiBTUkNfVVJJW2Nzdi1jb3JlLTAuMS4xMy5zaGEyNTZzdW1dID0gIjcw
NGEzYzI2OTk2YTgwNDcxMTg5MjY1ODE0ZGJjMmMyNTc1OThiOTZiOGE3ZmVhZTJkMzFhY2U2NDZi
Yjk3ODIiCi1TUkNfVVJJW2RlZm10LTEuMS4wLnNoYTI1NnN1bV0gPSAiYTZlNTI0NTA2NDkwYTE5
NTNkMjM3Y2I4N2IxY2ZjMWU0NmY4OGMxOGYxMGEyMmRmZTBmNTA3ZGM2YmZjN2Y3ZiIKLVNSQ19V
UklbZGVmbXQtbWFjcm9zLTEuMS4wLnNoYTI1NnN1bV0gPSAiZjBhMjc3NzBlOWM4ZjcxOWE3OWQ4
YjYzODI4MWY0ZDgyOGY3N2Q4ZmQ2MWUwYmQ5NDQ1MWI5Yjg1ZTU3NmEwYiIKLVNSQ19VUklbZGVm
bXQtcGFyc2VyLTEuMC4wLnNoYTI1NnN1bV0gPSAiMTBkNjAzMzRiM2IyZTdjOWQ5MWVmODE1MGFi
ZmI2ZmE0YzFjMzllYmJjZjRhODFjMmUzNDZhYWQ5MzlmZWUzZSIKIFNSQ19VUklbZGlnZXN0LTAu
MTAuNy5zaGEyNTZzdW1dID0gIjllZDlhMjgxZjdiYzliNzU3NmU2MTQ2OGJhNjE1YTY2YTVjOGNm
ZGZmNDI0MjBhNzBhYTgyNzAxYTNiMWUyOTIiCiBTUkNfVVJJW2RpZ2VzdC0wLjExLjMuc2hhMjU2
c3VtXSA9ICJmMWRkNmRiYjU4NDE5Mzc5NDA3ODE4NjZmYTEyODFhMWZmN2JkM2JmODI3MDkxNDQw
ODc5Zjk5OTQ5ODNkNWMyIgogU1JDX1VSSVtkaXNwbGF5ZG9jLTAuMi41LnNoYTI1NnN1bV0gPSAi
OTczNjljYmJjMDQxYmMzNjY5NDliYzc0ZDM0NjU4ZDZjZGE1NjIxMDM5NzMxYzYzMTA1MjE4OTJh
M2EyMGFlMCIKQEAgLTM2OCw3ICszNTMsNyBAQCBTUkNfVVJJW2VxdWl2YWxlbnQtMS4wLjIuc2hh
MjU2c3VtXSA9ICI4NzdhNGFjZTg3MTNiMGJjZjJhNGU3ZWVjODI1MjljMDI5ZjFkMDYxOQogU1JD
X1VSSVtlcnJuby0wLjMuMTQuc2hhMjU2c3VtXSA9ICIzOWNhYjcxNjE3YWUwZDYzZjUxYTM2ZDY5
Zjg2NjM5MTczNWI1MTY5MWRiZGE2M2NmNmY5NmQwNDJiNjNlZmViIgogU1JDX1VSSVtmYXN0cmFu
ZC0yLjUuMC5zaGEyNTZzdW1dID0gImRhN2M2MmNlYWUyMDdkZDM3ZWE1Yjg0NWRhNmEwNjk2Yzc5
OWY4NWU5N2RhMWFiNWI3OTEwYmUzYzFjODAyMjMiCiBTUkNfVVJJW2ZpeGVkYml0c2V0LTAuNS43
LnNoYTI1NnN1bV0gPSAiMWQ2NzRlODEzOTFkMWUxYWI2ODFhMjhkOTlkZjA3OTI3YzZkNGFhNWIw
MjdkN2RhMTZiYTMyZDFkMjFlY2Q5OSIKLVNSQ19VUklbZmxhdGUyLTEuMS4xMC5zaGEyNTZzdW1d
ID0gIjZlNjM0ZTJlMGViYWMxZWUwMzQwMjBkYTFjYTU4MmUxN2ZmZTRlMGY1ZTk4NTgyMzcyMWUx
Njg5MjgxMzZkY2IiCitTUkNfVVJJW2ZsYXRlMi0xLjEuMTEuc2hhMjU2c3VtXSA9ICI2MjZkNDky
ODMyNmI2NDZlNzBmNjVlZDM2ZmM3Y2Y5ZjIwNmJkYjY4YTAwMTllZTdjNmI0NzA5ZGE0ZTA4NGM0
IgogU1JDX1VSSVtmb2xkaGFzaC0wLjEuNS5zaGEyNTZzdW1dID0gImQ5YzRmNWRhYzVlMTVjMjRl
Yjk5OWMyNjE4MWE2Y2E0MGIzOWZlOTQ2Y2JlNGMyNjNjNzIwOTQ2N2JjODNhZjIiCiBTUkNfVVJJ
W2ZvbGRoYXNoLTAuMi4wLnNoYTI1NnN1bV0gPSAiNzdjZTI0Y2I1ODIyOGZiYjhhYTA0MTQyNWJi
MTA1MDg1MGFjMTkxNzc2ODZlYTZlMGY0MWE3MDQxNmY1NmZkYiIKIFNSQ19VUklbZm9ybV91cmxl
bmNvZGVkLTEuMi4yLnNoYTI1NnN1bV0gPSAiY2I0Y2IyNDUwMzg1MTZmNWY4NTI3Nzg3NWNkYWE0
ZjdkMmM5YTBmYTA0NjhkZTA2ZWQxOTAxNjNiMTU4MWZjZiIKQEAgLTQxMSw5ICszOTYsOSBAQCBT
UkNfVVJJW2lwbmV0LTIuMTIuMC5zaGEyNTZzdW1dID0gImQ5OGY2ZmVkMWZkZTNmOGMyMWJjNDBh
MWFiYjg4ZGQ3NWU2NzkyNGY5Y2ZmYwogU1JDX1VSSVtpc190ZXJtaW5hbF9wb2x5ZmlsbC0xLjcw
LjIuc2hhMjU2c3VtXSA9ICJhNmNiMTM4YmI3OWExNDZjMWJkNDYwMDA1NjIzZTE0MmVmMDE4MWUz
ZDAyMTljYjQ5M2UwMmY3ZDA4YTM1Njk1IgogU1JDX1VSSVtpdGVydG9vbHMtMC4xNC4wLnNoYTI1
NnN1bV0gPSAiMmIxOTJjNzgyMDM3ZmFkZDljZmE3NTU0ODMxMDQ4OGFhYmRiZjNkMmRhNzM4ODVi
MzFiZDBhYmQwMzM1MTI4NSIKIFNSQ19VUklbaXRvYS0xLjAuMTcuc2hhMjU2c3VtXSA9ICI5MmVj
YzY2MTgxODFkZWYwNDU3MzkyY2NkMGVlNTExOThlMDY1ZTAxNmQxZDUyN2E3YWMxYjZkYzdjMWYw
OWQyIgotU1JDX1VSSVtqaWZmLTAuMi4zOC5zaGEyNTZzdW1dID0gImIyYjAwNTcxNWRjYmViMDA4
OWEzYzBkYWI5OWYyZmYxY2MzYjI1MjUzMjM1NTI3MDNkNjQ4NTg1ZDM0MmEzODMiCi1TUkNfVVJJ
W2ppZmYtY29yZS0wLjEuMC5zaGEyNTZzdW1dID0gIjdmZWNhODg0MzllZmU1M2RhMzc1NDUwMGMx
ODUxZGVkZjNjYjM2YzUyNGRkNWNmODIyNWNjMDc5NGRlOTVkMDkiCi1TUkNfVVJJW2ppZmYtc3Rh
dGljLTAuMi4zOC5zaGEyNTZzdW1dID0gIjJjYzk4MTcyNTNjZjdjN2VlNDY4NDQ1MWJkMzI3ZTg4
ZDZmMzY1ODAxNGU1NGEyOTE5ODYyNTU5MDY1MDY5NWMiCitTUkNfVVJJW2ppZmYtMC4yLjQzLnNo
YTI1NnN1bV0gPSAiMjY2OTk5MDVjYzc5NWEyM2UzOTQ5NTg1Y2M3YmEzZWU4YWRlMDkwODcyYTI3
ZTQzMTYzMDRhNzc3Mjk3ODk0YSIKK1NSQ19VUklbamlmZi1jb3JlLTAuMS44LnNoYTI1NnN1bV0g
PSAiZTU5OWI4MDI5MmU1OTcwMTliOGIzZTM5MmRlM2Y0YmVhMjk1OWRkZmI4YzdkZmY2MGUwMzVl
OWUzMTFhMmMxYiIKK1NSQ19VUklbamlmZi1zdGF0aWMtMC4yLjQzLnNoYTI1NnN1bV0gPSAiNGI0
ZmY0OWIyODg3MTkwYzc2MGI4NjIwN2I1NWNkY2FhYmJkZWNhZjdhMDY2MGQ2OGFhMmVkNmY2NTJh
YmYwYSIKIFNSQ19VUklbanMtc3lzLTAuMy45MS5zaGEyNTZzdW1dID0gImI0OTcxNWI3MDczZjM4
NWJhNGJjNTI4ZTU3NDdkMDJlNjZjYjM5YzYxNDZlZmI2NmI3ODFmMTMxZjBmYjM5OWMiCiBTUkNf
VVJJW2p1bmN0aW9uLTIuMS4wLnNoYTI1NnN1bV0gPSAiY2RlNDhmMzY1MzBjYmQ5MWI2NWYwNTAx
MDFlNmMwNTZkNmViNzQzY2VhMmE4ZjBmMTliZWVmNjljNjc0MmZmOCIKIFNSQ19VUklbbGF6eV9z
dGF0aWMtMS41LjAuc2hhMjU2c3VtXSA9ICJiYmQyYmNiNGM5NjNmMmRkYWUwNmEyZWZjN2U5ZjM1
OTEzMTI0NzNjNTBjNjY4NWUxZjI5ODA2ODMxNmU2NmZlIgpAQCAtNDQ5LDggKzQzNCw2IEBAIFNS
Q19VUklbcGluLXByb2plY3QtbGl0ZS0wLjIuMTcuc2hhMjU2c3VtXSA9ICJhODkzMjJkZjllYmUx
YzE1NzhkNjg5YzkyMzE4ZTA3MDk2CiBTUkNfVVJJW3BvcnRhYmxlLWF0b21pYy0xLjEzLjEuc2hh
MjU2c3VtXSA9ICJjMzNhOTQ3MTg5NmYxYzY5Y2VjZWY4ZDIwY2JlMmY3YWNjZDEyNTI3Y2U2MDg0
NWZmNDRjMTUzYmIyYTIxYjQ5IgogU1JDX1VSSVtwb3J0YWJsZS1hdG9taWMtdXRpbC0wLjIuNi5z
aGEyNTZzdW1dID0gIjA5MTM5N2JlNjFhMDFkNGJlNThlNzg0MTU5NWJkNGJmZWRiMTVmMWNkNTQ5
NzdkNzliODI3MWU5NGVkNzk5YTMiCiBTUkNfVVJJW3BvdGVudGlhbF91dGYtMC4xLjQuc2hhMjU2
c3VtXSA9ICJiNzM5NDk0MzJmNWUyYTA5NjU3MDAzYzI1YmNhNWUxOWEwZTljODRmODA1OGNhMzc0
ZjQ5ZTBlYmU2MDVhZjc3IgotU1JDX1VSSVtwcm9jLW1hY3JvLWVycm9yLWF0dHIyLTIuMC4wLnNo
YTI1NnN1bV0gPSAiOTZkZTQyZGYzNmJiOWJiYTU1NDJmZTlmMWEwNTRiOGNjODdlMTcyNzU5YTE4
NjhhYTA1YzFmM2FjYzg5ZGZjNSIKLVNSQ19VUklbcHJvYy1tYWNyby1lcnJvcjItMi4wLjEuc2hh
MjU2c3VtXSA9ICIxMWVjMDVjNTJiZTBhMDdiMDgwNjFmN2RkMDAzZTdkNzA5MmUwNDcyYmM3MzFi
NGFmN2JiMWVmODc2MTA5ODAyIgogU1JDX1VSSVtwcm9jLW1hY3JvMi0xLjAuMTA3LnNoYTI1NnN1
bV0gPSAiOTg1ZTdlYzliYjc0NWU2Y2U2NTM1YjU0NGQ4NGQ2Y2Q2ZjdhZDhiZDcxMWMzOTg5Mzhh
ZTk4M2I5MWE3NjZkOSIKIFNSQ19VUklbcHRyX21ldGEtMC4zLjEuc2hhMjU2c3VtXSA9ICIwYjlh
MGNmOTVhMTE5NmFmNjFkNGYxY2JkYWI5NjcxNzk1MTZkOWE0YTQzMTJhZjFmMzE5NDhmOGY2MjI0
YTc5IgogU1JDX1VSSVtwdHJfbWV0YV9kZXJpdmUtMC4zLjEuc2hhMjU2c3VtXSA9ICI3MzQ3ODY3
ZDBhN2UxMjA4ZDkzYjQ2NzY3YmU4M2UyYjhmOTc4YzNkYWQzNWY3NzVhYzhkODg0NzU1MWQ2ZmUx
IgpAQCAtNDYwLDcgKzQ0Myw3IEBAIFNSQ19VUklbcmFuY29yLTAuMS4xLnNoYTI1NnN1bV0gPSAi
YTA2M2VhNzIzODE1MjdjMmEwNTYxZGE5YzgwMDAwZWY4MjJiZGQ3YzMyNDFiCiBTUkNfVVJJW3Jl
ZG94X3N5c2NhbGwtMC41LjE1LnNoYTI1NnN1bV0gPSAiN2U4YWYwZGRlMDk0MDA2MDExZTZhNzQw
ZDQ4NzkzMTk0Mzk0ODk4MTNiZDBiY2RjN2Q4MjFiZWFlZWZmNDhlYyIKIFNSQ19VUklbcmVmLWNh
c3QtMS4wLjI3LnNoYTI1NnN1bV0gPSAiN2U0NDBmYjRlNGI0MTQ3Mjk1MzM4ZWZiNzYwMDFhYjll
NGVmYzBlNTgzOWRmMmM0N2ZjNWFjMjM4MWQzNjVjMyIKIFNSQ19VUklbcmVmLWNhc3QtaW1wbC0x
LjAuMjcuc2hhMjU2c3VtXSA9ICI5MmVjZDg5NjRmODQ1MzcyMTY5OWExZWQ3MjAzN2IwZGI0OWNl
MmY1YTUxMzg0ODZlZTg5YmVkNmY2N2NkZjNhIgotU1JDX1VSSVtyZWZsaW5rLWNvcHktMC4xLjMw
LnNoYTI1NnN1bV0gPSAiZDlkZDdhYjRhZjAzNjNkNWNjZmQyODM4ZDc4MmEyODE5NmNmMzJhNWNj
MmU0ZmUzYzVkYzgzZjJiZTU4OGI4YiIKK1NSQ19VUklbcmVmbGluay1jb3B5LTAuMS4zMy5zaGEy
NTZzdW1dID0gIjIwZDIzYjYxNTczZTRlOTZhNDhlMzE5NjMyN2VlZGM0ZDUwZTMwYmExZWExZWFl
M2YwODE4N2I0NDU0MmU2NDIiCiBTUkNfVVJJW3JlZ2V4LTEuMTMuMS5zaGEyNTZzdW1dID0gImYw
MjAyMzdiNmM4ZWVkOTNkYjJlMmNiNTNjMDBjNjBhOGUxYmM3M2RhN2QwNzMxOTlhMTE4MDQwMTQ1
MDIxOGQiCiBTUkNfVVJJW3JlZ2V4LWF1dG9tYXRhLTAuNC4xOC5zaGEyNTZzdW1dID0gImFkODU1
M2I5YjI2NDEzMjUxY2JmMzBlNjIwNTk1YzdhNDFiMzg4N2YwM2RhMDQ1NzljMGU2YjBkNmEwNmI0
YjIiCiBTUkNfVVJJW3JlZ2V4LXN5bnRheC0wLjguMTEuc2hhMjU2c3VtXSA9ICJkNmY2ZmY5YTM3
ODQ4NWIyOThhNTI4NjY1NmRhNjY1YmE3NDQxM2QzNmRiMDk3OTYzMzI3NWQyZTcwODE0NWQ0IgpA
QCAtNDkyLDcgKzQ3NSw3IEBAIFNSQ19VUklbc2ltZC1hZGxlcjMyLTAuMy44LnNoYTI1NnN1bV0g
PSAiZTMyMGE2YzVhZDMxZDI3MWFkNTIzZGNmM2FkMTNlMjc2N2FkOGIxCiBTUkNfVVJJW3NpbWR1
dGY4LTAuMS41LnNoYTI1NnN1bV0gPSAiZTNhOWZlMzRlM2U3YTUwMzE2MDYwMzUxZjM3MTg3YTNm
NTQ2YmNlOTU0OTYxNTY3NTRiNjAxYTVmYTcxYjc2ZSIKIFNSQ19VUklbc2ltaWxhci0yLjcuMC5z
aGEyNTZzdW1dID0gImJiYmI1ZDk2NTkxNDE2NDZhZTY0N2I0MmZlMDk0ZGFmNmM2MTkyZDE2MjA4
NzBiNDQ5ZDk1NTdmNzQ4YjJkYWEiCiBTUkNfVVJJW3NsYWItMC40LjEyLnNoYTI1NnN1bV0gPSAi
MGM3OTBkZTIzMTI0ZjlhYjQ0NTQ0ZDdhYzA1ZDYwNDQwYWRjNTg2NDc5Y2U1MDFjMWQ2ZDdkYTNj
ZDhjOWNmNSIKLVNSQ19VUklbc21hbGx2ZWMtMS4xNi40LnNoYTI1NnN1bV0gPSAiZDBkNWQ0YjE5
ODFiOGJiYmI3YWVkMjA0Y2FlNTcyNmQ2ODNkNWQ2YWM3ZTc0ZWM1NDEyMmVhMjhmMzE1ZTdjOCIK
K1NSQ19VUklbc21hbGx2ZWMtMS4xNi41LnNoYTI1NnN1bV0gPSAiMTQ5MzA5NDk4YTVmNzMzNGIx
MmRkYWUwY2FkOGFiYTgxY2U3ODVmZTkxNzU1MDY4ODY3ZTAxN2NmOThmZWU0NiIKIFNSQ19VUklb
c21hd2stMC4zLjIuc2hhMjU2c3VtXSA9ICJiN2MzODhjMWI1ZTkzNzU2ZDBjNzQwOTY1YzQxZTg4
MjJmODY2NjIxZDQxYWNiZGY2MzM2YTZhMTY4Zjg4NDBjIgogU1JDX1VSSVtzb2NrZXQyLTAuNi4z
LnNoYTI1NnN1bV0gPSAiM2E3NjZlMTExMDc4OGMzNmY0ZmExYzJiNzFiMzg3YTc4MTVhYTY1Zjg4
Y2UwMjI5ODQxODI2NjMzZDkzNzIzZSIKIFNSQ19VUklbc3BkeC0wLjEzLjYuc2hhMjU2c3VtXSA9
ICI2NDZjNWEzNjdkYTkxNGUzYmFiY2I5Y2Q4ZTkxYzM3Y2NhYWM0MjMyNWI4Zjg2ZjAzNjUxM2Fk
MTAzZjJhNzE2IgpAQCAtNTAwLDE2ICs0ODMsMTYgQEAgU1JDX1VSSVtzdGFibGVfZGVyZWZfdHJh
aXQtMS4yLjEuc2hhMjU2c3VtXSA9ICI2Y2UyYmU4ZGMyNTQ1NWUxZjkxZGY3MWJmYTEyYWQzN2QK
IFNSQ19VUklbc3RyaXAtYW5zaS1lc2NhcGVzLTAuMi4xLnNoYTI1NnN1bV0gPSAiMmE4ZjgwMzhl
N2U3OTY5YWJiM2YxYjdjMmE4MTEyMjVlOTI5NmRhMjA4NTM5ZTBmNzljNTI1MWQ2Y2FjMDAyNSIK
IFNSQ19VUklbc3Ryc2ltLTAuMTEuMS5zaGEyNTZzdW1dID0gIjdkYThiNTczNjg0NWQ5ZjJmY2I4
MzdlYTVkOWUyNjI4NTY0YjNiMDQzYTcwOTQ4YTNmMGI3Nzg4MzhjNWZiNGYiCiBTUkNfVVJJW3N5
bi0yLjAuMTE4LnNoYTI1NnN1bV0gPSAiMWI5YWU1N2Y5MDQyMTNlYmI2NDljZTY4OTViOGE2NmM2
NmYwMjAzYjkzMTk3MThmNjlhNTYxMmEwNjViMTQyMiIKLVNSQ19VUklbc3luLTMuMC45LnNoYTI1
NnN1bV0gPSAiZDc4YzhkZWU0YzdiZjBlMTQ2NzMwOTcyNTZmZWQ2MTQyY2U5ZDNiODVhNDA4MTg5
ZDA3NDgyNDQyMTQ1ODIzYiIKK1NSQ19VUklbc3luLTMuMC4xMC5zaGEyNTZzdW1dID0gIjRhZTlj
Y2JlYTNhN2IwYjA5NDQzMDM2NDkwYzhmMzRhOGIxYjc2MGZkMzQ1ZTVjMGRhZTBhYWM3MThmYWVh
NzkiCiBTUkNfVVJJW3N5bnN0cnVjdHVyZS0wLjEzLjIuc2hhMjU2c3VtXSA9ICI3MjhhNzBmM2Ri
YWY1YmFiN2YwYzRiMWFjOGQ3YWU1ZWE2MGE0YjU1NDljOGE1OTE0MzYxYzk5MTQ3YTcwOWQyIgot
U1JDX1VSSVt0YXItY29kZWMtMC4wLjE4LnNoYTI1NnN1bV0gPSAiNTdlNDlmNjVmYmEzZDU3MGU2
OGVmODEzMGEwOWVkNTUzZTZhYjg4ZDI1OTY0ODhlMGE2ZDhlMmZiMGZjNjc5ZiIKLVNSQ19VUklb
dGFyLWZyYW1pbmctMC4wLjE4LnNoYTI1NnN1bV0gPSAiMzNlNzQ1NmI2YWRjMTczMjc0MDViMmM2
OGE4NzI1YjEyOWNlNGM1NDBmMDRjZmE1NmE0YmE2OWEwNDI2ODU2NiIKK1NSQ19VUklbdGFyLWNv
ZGVjLTAuMC4yMS5zaGEyNTZzdW1dID0gIjgzOTUxNjA4MzRjMTdiOTNhZjdhNDdhNDBjYmMwNzhh
NmQxNjA0M2U0NjQ5ZDYwOTJmMTQ4NjM5M2M2NWQ1MzUiCitTUkNfVVJJW3Rhci1mcmFtaW5nLTAu
MC4yMS5zaGEyNTZzdW1dID0gIjc1N2U3MWYzZmRmZWM4YjhlNDBkNGVlN2MxNzliMjJkYmZhY2M2
ZWIxYTViNWIyZjYxODYxMzQ1N2UxMDVkYWMiCiBTUkNfVVJJW3RlbXAtZW52LTAuMy42LnNoYTI1
NnN1bV0gPSAiOTYzNzQ4NTUwNjhmNDc0MDJjMzEyMWM2ZWVkODhkMjljYjFkZThmM2FiMjcwOTBl
MjczZTQyMGJkYWJjZjA1MCIKIFNSQ19VUklbdGVtcGZpbGUtMy4yNy4wLnNoYTI1NnN1bV0gPSAi
MzI0OTdlOWE0YzdiMzg1MzJlZmNkZWJlZWY4Nzk3MDdhYTlmNzk0Mjk2YTRmMDI0NGY2ZjY5ZTli
Yzg1NzRiZCIKIFNSQ19VUklbdGVybWluYWxfc2l6ZS0wLjQuNC5zaGEyNTZzdW1dID0gIjIzMGEx
YjgyMWNjYmQ3NWIxODU4MjBhMWYxZmY3YjE0ZDIxZGExZTQ0MmUyMmMwODYzZWE1ZjA4NzcxYTg4
NzQiCi1TUkNfVVJJW3Rlc3QtY2FzZS0zLjQuMC5zaGEyNTZzdW1dID0gIjEyNDk1M2U3ZjY3Y2Iw
YjJmY2ZiODdlODk5ZTRhZTVhNjRmYjY4ZTJlMTYwNzY3OTMzY2M2N2I2NDZmYjAwNDIiCi1TUkNf
VVJJW3Rlc3QtY2FzZS1jb3JlLTMuNC4wLnNoYTI1NnN1bV0gPSAiYmQwOTc2MTViNDA3MjQ3ZTEw
MjA0NmJhMzQ0MjZiYjU5NDkyM2FiMzU1NGNmMGYzY2RmZWQwNTBmMWE1YTNlOCIKLVNSQ19VUklb
dGVzdC1jYXNlLW1hY3Jvcy0zLjQuMC5zaGEyNTZzdW1dID0gImY0Y2UzNWVjZTk0N2JjY2FjMTY2
ZTFkZWQ2MzkxMzM4MjdhOTUzZjY5YTQ4YmExMzRkMTdmOTExMDgzMzMwODIiCitTUkNfVVJJW3Rl
c3QtY2FzZS0zLjQuMS5zaGEyNTZzdW1dID0gImFlNmU4MDYwOGQyMDM3MTczZDdkNTlhMDkwODlk
MjQ5ZTQzMzUyYzE4MmY2ZGRlNmIwMGQxMzhiY2I3Y2ZkYmUiCitTUkNfVVJJW3Rlc3QtY2FzZS1j
b3JlLTMuNC4xLnNoYTI1NnN1bV0gPSAiMjliOGUxZjY1ODE5MDAxOTI3YjhjZGNiYjU1NjBmMjQy
ODIxMmYyZTVhYjU2ODRlM2M2ODE1YTRkODBlNzJkYiIKK1NSQ19VUklbdGVzdC1jYXNlLW1hY3Jv
cy0zLjQuMS5zaGEyNTZzdW1dID0gIjgwMmQ2MTY1YTE0ZGYxNTk4YjcyOTBhOGM1NDZkZjQwMjk0
MGQzY2ZiZTgyZDE1YzBmZDM1ZGUxNzY3NzE2OTMiCiBTUkNfVVJJW3RleHR3cmFwLTAuMTYuNC5z
aGEyNTZzdW1dID0gIjZlY2ZhZDZjM2FiYzgwYTU3N2YyYjkxYzFlNDEyZWU1N2U3YTA2MGQ0MzBi
NTUzYzFiMGM5NDA5NzRlYmNkNDkiCiBTUkNfVVJJW3RoaXNlcnJvci0yLjAuMjEuc2hhMjU2c3Vt
XSA9ICIwOWU1MmNiODZhMzZjZWRlNWNiMTAxYmY4OTA4ODM3YjNlNGM2ZTVlNTlmZTdmZDg1YzIz
ZmI1NjIwMGQxODllIgogU1JDX1VSSVt0aGlzZXJyb3ItaW1wbC0yLjAuMjEuc2hhMjU2c3VtXSA9
ICJmZTUxOTc5MjMyODdkYjIwYTU4MTI1ZjBiYzg1YzA2MmY3ZjJjODkyZGU5N2IxOGMzNTZmOWVm
YjE0YjI4NTI0IgpAQCAtNTE5LDEyICs1MDIsMTEgQEAgU1JDX1VSSVt0aW55dmVjLTEuMTEuMC5z
aGEyNTZzdW1dID0gIjNlNjFlNjcwNTNkMjVhNGU4MmM4NDRlODQyNDAzOWQ5NzQ1NzgxYjNmYzQK
IFNSQ19VUklbdGlueXZlY19tYWNyb3MtMC4xLjEuc2hhMjU2c3VtXSA9ICIxZjNjY2JhYzMxMWZl
YTA1Zjg2ZjYxOTA0YjQ2MmI1NWZiM2RmODgzN2EzNjZkZmM2MDFhMDE2MWQwNTMyZjIwIgogU1JD
X1VSSVt0b2tpby0xLjU0LjEuc2hhMjU2c3VtXSA9ICJiNTJmZDMyNTUyNThkMjZmYWM3MjY0YWI1
YTc2YjUzYzEzMzY3MTM2ZGMwMTFkM2Q2YWQ0ZjhlZDA3MDM5NmEzIgogU1JDX1VSSVt0b2tpby1t
YWNyb3MtMi43LjAuc2hhMjU2c3VtXSA9ICIzODVhNmNiNzFhYjlhYjc5MGM1ZmU4ZDY3ZjE2NDVl
NmM0NTBhN2NlMDA2YTMzZGUwM2RhYTk1NmNmNzBhNDk2IgotU1JDX1VSSVt0b2tpby1zdHJlYW0t
MC4xLjE5LnNoYTI1NnN1bV0gPSAiYTNkMDZmMGIwODJiYTU3YzI2Yjc5NDA3MzcyZTU3Y2YyYTFl
MjgxMjRmNzhlOTQ3OWZlODAzMjJjZjUzNDIwYiIKLVNSQ19VUklbdG9tbC0xLjEuOCtzcGVjLTEu
MS4wLnNoYTI1NnN1bV0gPSAiMjA0ODllMDBlNGQ4NzQxZDZiZTY4MDc2NGNjMTJlMjcwNjU1ZTM3
NWEyMGQxMDExZTg0NGE5YzMzNzllNjc4ZCIKK1NSQ19VUklbdG9tbC0xLjIuMStzcGVjLTEuMS4w
LnNoYTI1NnN1bV0gPSAiZDU3NTVjNTE4NjNjZGFjNzExZjE5NTZiYWY4ZWI5NTg4ZTA2MDc1NWY3
ZDNjNGM5NzllNzBlYTFlMWYzMmNkNyIKIFNSQ19VUklbdG9tbF9kYXRldGltZS0xLjEuMytzcGVj
LTEuMS4wLnNoYTI1NnN1bV0gPSAiMTczZjI1Yzg4M2NkMjE3NmEyZDgyMTIxNTU2MzhjMGE2MGQ0
ODRhOWQ4NDU0NmQyNzA4NjZmNDBmNTZiNmU0OSIKLVNSQ19VUklbdG9tbF9lZGl0LTAuMjUuMTcr
c3BlYy0xLjEuMC5zaGEyNTZzdW1dID0gImUzNjQxZDViYmI1MzQ5YTc5ZTEwMjBhMjQyZDI1MWVm
YmM1NDZhZDgwNDhkMTMzOTU4MzIzY2U5YzQwYTljOWMiCitTUkNfVVJJW3RvbWxfZWRpdC0wLjI1
LjE5K3NwZWMtMS4xLjAuc2hhMjU2c3VtXSA9ICJkZDQzNjg4YzQ4NThkNzI2NGFlMWNmOWE5Zjg3
NGE2N2MzZmViNzRhODgzYjFjZDdiZWJkNmE0ZWE4MzA3MjE4IgogU1JDX1VSSVt0b21sX3BhcnNl
ci0xLjEuNStzcGVjLTEuMS4wLnNoYTI1NnN1bV0gPSAiYmFhNjkzYTgwMzJkN2UxY2FkYTdkMDA0
MWU5NjEyNmRmMjQzMTc5ZmYwNjE0NTY3ODNhYzdmMTJiZGE0NzQ0YyIKLVNSQ19VUklbdG9tbF93
cml0ZXItMS4xLjMrc3BlYy0xLjEuMC5zaGEyNTZzdW1dID0gIjA2YmRiZDhjZmMwNTZiOGQyZTJl
ODVmMjliNTZhM2JkYmVjYjUyN2NlZjgxZWIzOWUzZTdiOThhZjQ2NTI3NzAiCitTUkNfVVJJW3Rv
bWxfd3JpdGVyLTEuMi4wK3NwZWMtMS4xLjAuc2hhMjU2c3VtXSA9ICIwMDlkYmI3NzAwZjExYzU1
ZWY4M2FlYmJlNGMwZTljZjFmMWFjMDg0NGJkOGQ2ZjAwZGMzOGYzMDIwMjZlMTNhIgogU1JDX1VS
SVt0cmFjaW5nLTAuMS40NC5zaGEyNTZzdW1dID0gIjYzZTcxNjYyZmE0YjJhMmMzYTI2ZjU3MGYw
MzdlYjk1YmIxZjg1Mzk3ZjNjZDgwNzZjYWVkMmYwMjZhNmQxMDAiCiBTUkNfVVJJW3RyYWNpbmct
YXR0cmlidXRlcy0wLjEuMzEuc2hhMjU2c3VtXSA9ICI3NDkwY2ZhNWVjOTYzNzQ2NTY4NzQwNjUx
YWM2NzgxZjcwMWM5YzVlYTI1N2M1OGUwNTdmM2JhOGNmNjllOGRhIgogU1JDX1VSSVt0cmFjaW5n
LWNvcmUtMC4xLjM2LnNoYTI1NnN1bV0gPSAiZGI5N2NhZjlkOTA2ZmJkZTU1NWRkNjJmYTk1ZGRi
YTllZWNmZDE0Y2IzODhlNGY0OTFhNjZkNzRjZDVmYjc5YSIKQEAgLTU0MCw3ICs1MjIsNyBAQCBT
UkNfVVJJW3Vuc2Nhbm55LTAuMS4wLnNoYTI1NnN1bV0gPSAiZTlkZjJhZjA2N2E3OTUzZTljMzgz
MTMyMGYzNWMxY2MwNjAwYzMwZDQ0ZAogU1JDX1VSSVt1cmwtMi41Ljguc2hhMjU2c3VtXSA9ICJm
ZjY3YThhNDM5NzM3M2MzZWY2NjA4MTJhY2FiMzI2ODIyMjAzNTAxMGFiODY4MGVjNDIxNWYzOGJh
M2QwZWVkIgogU1JDX1VSSVt1dGY4X2l0ZXItMS4wLjQuc2hhMjU2c3VtXSA9ICJiNmMxNDA2MjBl
N2ZmYmIyMmMyZGVlNTljYWZlNjA4NGE1OWI1ZmZjMjdhODg1OWE1ZjBkNDk0YjVkNTJiNmJlIgog
U1JDX1VSSVt1dGY4cGFyc2UtMC4yLjIuc2hhMjU2c3VtXSA9ICIwNmFiZGUzNjExNjU3YWRmNjZk
MzgzZjAwYjA5M2Q3ZmFlY2M3ZmE1NzA3MWNjZTI1Nzg2NjBjOWYxMDEwODIxIgotU1JDX1VSSVt1
dWlkLTEuMjkuMC5zaGEyNTZzdW1dID0gIjRhMGUyZDExNjIwYzUwNjk1ZmUxMmJiYmZkZTk2YjM0
NzdmZTYwNmU3Mjg0YzIyZDUwNWMxMmNlNTEyMTQ1MTQiCitTUkNfVVJJW3V1aWQtMS4yOS4yLnNo
YTI1NnN1bV0gPSAiYmVkOTkxMzlmN2RhYzliNWNmZTVmMTdiZTRkNjZkYzcwNzlhMzRkZWUxZDc0
YmNjNzcyMTcxMTkyNDBlMjY3YyIKIFNSQ19VUklbdmFsdWFibGUtMC4xLjEuc2hhMjU2c3VtXSA9
ICJiYTczZWE5Y2YxNmEyNWRmMGM4Y2FhMTZjNTFhY2I5MzdkNTcxMmE4NDI5ZGI3OGEzZWUyOWQ1
ZGNhY2QzYTY1IgogU1JDX1VSSVt2ZXJzaW9uX2NoZWNrLTAuOS41LnNoYTI1NnN1bV0gPSAiMGI5
MjhmMzNkOTc1ZmM2YWQ5Zjg2YzhmMjgzODUzYWQyNmJkZDViMTBiN2YxNTQyYWEyZmExNWUyMjg5
MTA1YSIKIFNSQ19VUklbdnRlLTAuMTQuMS5zaGEyNTZzdW1dID0gIjIzMWZkY2Q3ZWYzMDM3ZTgz
MzBkOGUxN2U2MTAxMWEyYzI0NDEyNmFjYzBhOTgyZjQwNDBhYzNmOWYwYmMwNzciCkBAIC01ODks
MTIgKzU3MSwxMCBAQCBTUkNfVVJJW3dpbngtMC4zNi40LnNoYTI1NnN1bV0gPSAiM2YzZmQzNzZm
NzE5NThiODYyZTdhZmIyMGNmZTVhMjI4MzBlMTk2MzQ2MmYzYQogU1JDX1VSSVt3cml0ZWFibGUt
MC42LjIuc2hhMjU2c3VtXSA9ICI5ZWRkZTBkYjQ3NjlkMmRjNjg1Nzk4OTNmMjMwNmIyNmM2ZWNm
YmUwZWY0OTliMDEzZDczMWI3YjkyNDdlMGI5IgogU1JDX1VSSVt5b2tlLTAuOC4xLnNoYTI1NnN1
bV0gPSAiNzJkNmU1YzZhZmI4NGQ3Mzk0NGU1Y2VkYjA1MmM0NjgwZDU2NTczMzcyMDE1NTVmOWYy
YTE2Yjc0MDZkNDk1NCIKIFNSQ19VUklbeW9rZS1kZXJpdmUtMC44LjEuc2hhMjU2c3VtXSA9ICJi
NjU5MDUyODc0ZWI2OThlZmU1YjllOGNmMzgyMjA0Njc4YTAwODZlYmY0Njk4MmI3OWQ2Y2EzMTgy
OTI3ZTVkIgotU1JDX1VSSVt6ZXJvY29weS0wLjguNjMuc2hhMjU2c3VtXSA9ICJlNWZlMWY4ZjFi
MDYxOTFhMDA5NjIxNzRjNjFhYTUwMDVlMGJiMzkxYTZkODBkMDdlMjRkMTE1YzAxYTkyZWQ4Igot
U1JDX1VSSVt6ZXJvY29weS1kZXJpdmUtMC44LjYzLnNoYTI1NnN1bV0gPSAiODYzYWQzYWM4MzI5
M2ZiNGQ3NDBhZWRiZmRjOTI0MGRkOGQxYTUwYzEwOTlhY2Q3NmNlODBjZTdjNzIzMGM3ZiIKIFNS
Q19VUklbemVyb2Zyb20tMC4xLjYuc2hhMjU2c3VtXSA9ICI1MGNjNDJlMDMzM2UwNTY2MGMzNTg3
ZjNiZjlkMDQ3ODY4OGUxNWQ4NzBmYWIzMzQ2NDUxY2U3ZjhjOWZiZWE1IgogU1JDX1VSSVt6ZXJv
ZnJvbS1kZXJpdmUtMC4xLjYuc2hhMjU2c3VtXSA9ICJkNzFlNWQ2ZTA2YWIwOTBjNjdiNWU0NDk5
M2VjMTZiNzJkY2JhYWJjNTI2ZGI4ODNhMzYwMDU3Njc4YjQ4NTAyIgogU1JDX1VSSVt6ZXJvdHJp
ZS0wLjIuMy5zaGEyNTZzdW1dID0gIjJhNTljMTdhNTU2MmQ1MDdlNGI1NDk2MGU4NTY5ZWJlZTMz
YmVlODkwYzcwYWEzZmU3Yjk3ZTg1YTlmZDc4NTEiCiBTUkNfVVJJW3plcm92ZWMtMC4xMS41LnNo
YTI1NnN1bV0gPSAiNmMyODcxOTI5NDgyOTQ3N2Y1MjViZTAxODZkMTNlZmE5YTNjNjAyZjdlYzIw
MmNhOWUzNTNkMzEwZmI5YTAwMiIKIFNSQ19VUklbemVyb3ZlYy1kZXJpdmUtMC4xMS4yLnNoYTI1
NnN1bV0gPSAiZWFkY2UzOTUzOWNhNWNiMzk4NTU5MDEwMjY3MWYyNTY3ZTY1OWZjYTk2NjY1ODFh
ZDM0MTFkNTkyMDc5NTFmMyIKLVNSQ19VUklbemxpYi1ycy0wLjYuMy5zaGEyNTZzdW1dID0gIjNi
ZTNkNDBlNDBhMTMzZjljOTE2ZWUzZjlmNGZhMmQ5ZDYzNDM1YjVmYmUxYmZjNmQ5ZGFlMGFhMGFk
YTE1MTMiCitTUkNfVVJJW3psaWItcnMtMC42Ljkuc2hhMjU2c3VtXSA9ICJhYTc2OTE4OTk1ZDc3
NmQ5ZGQzNGQzNzEwMzBiZTIyOGQwMjExMzc0NDk3NzE0OTNkNTZlMjlmNzdlNDE0OGFjIgogU1JD
X1VSSVt6bWlqLTEuMC4yMS5zaGEyNTZzdW1dID0gImI4ODQ4ZWU2N2VjYzhhZWRiYWYzZTQxMjIy
MTdhZmY4OTI2MzkyMzFiZWZjNmExYjU4ZDI5ZmZmNGMyY2FiYWEiCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGRfMC4xMy4xMy5iYiBiL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZF8wLjE0LjAuYmIKc2lt
aWxhcml0eSBpbmRleCA5MiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhv
bi9weXRob24zLXV2LWJ1aWxkXzAuMTMuMTMuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0
b29scy9weXRob24vcHl0aG9uMy11di1idWlsZF8wLjE0LjAuYmIKaW5kZXggNzg3OTI1ZGJjNi4u
ZjNkNGFlOTZkMCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRo
b24zLXV2LWJ1aWxkXzAuMTMuMTMuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhv
bi9weXRob24zLXV2LWJ1aWxkXzAuMTQuMC5iYgpAQCAtMTIsNyArMTIsNyBAQCBMSUNfRklMRVNf
Q0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFLUFQQUNIRTttZDU9ODZkM2YzYTk1YzMyNGM5NDc5YmQ4
OTg2OTY4ZjQzMjcgXAogICAgICAgICAgICAgICAgICAgICBmaWxlOi8vY3JhdGVzL3V2LXBlcDUw
OC9MaWNlbnNlLUJTRDttZDU9ZWY3YTYwMjdkYzRjMjM4OWI5YWZhZDdlNjkwMjc0YzcgXAogICAg
ICAgICAgICAgICAgICAgICAiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI0MzM2ZDQ3YTM0ZjYx
NjJmOTA3YWYyNDEwOTFiYmIzYjM4ZGI3ZDYxMjQzNmI4NjFkZTVjOTMxYWQ5NzI3ODM4IgorU1JD
X1VSSVtzaGEyNTZzdW1dID0gIjdkZGUxMjY4NjI0Y2RiNDQwYWVlNWM1NmI2MDE1MjdkYjMxYzg1
ZWI1YjhmZDU4ZGU2OGZhODBkNzUxMjFjNjEiCiAKIHJlcXVpcmUgJHtCUE59LWNyYXRlcy5pbmMK
IAotLSAKMi40Ny4xCgo=

--===============0591709707115530334==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses -> /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info -> /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-uv-build (sysroot):
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info was added
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/licenses/LICENSE-APACHE was added
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/licenses/LICENSE-MIT was added
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses/LICENSE-APACHE was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses/LICENSE-MIT was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/WHEEL was removed

--===============0591709707115530334==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-uv-build: PV changed from "0.13.13" to "0.14.0"
packages/x86-64-v3-poky-linux/python3-uv-build: SRC_URI changed from "https://files.pythonhosted.org/packages/source/u/uv_build/uv_build-0.13.13.tar.gz crate://crates.io/adler2/2.0.1 crate://crates.io/aho-corasick/1.1.4 crate://crates.io/ambient-authority/0.0.2 crate://crates.io/anstream/1.0.0 crate://crates.io/anstyle/1.0.14 crate://crates.io/anstyle-parse/1.0.0 crate://crates.io/anstyle-query/1.1.5 crate://crates.io/anstyle-wincon/3.0.11 crate://crates.io/anyhow/1.0.104 crate://crates.io/archive-trait/0.0.18 crate://crates.io/arcstr/1.2.0 crate://crates.io/arrayvec/0.7.8 crate://crates.io/astral-mail-headers/0.0.1 crate://crates.io/astral-tokio-tar/0.7.1 crate://crates.io/astral-version-ranges/0.2.3 crate://crates.io/astral_async_zip/0.0.24 crate://crates.io/async-compression/0.4.50 crate://crates.io/autocfg/1.5.0 crate://crates.io/backon/1.6.0 crate://crates.io/base64/0.22.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/1.3.2 crate://crates.io/bitflags/2.13.2 crate://
 crates.io/block-buffer/0.10.4 crate://crates.io/block-buffer/0.12.1 crate://crates.io/boxcar/0.2.14 crate://crates.io/bstr/1.12.1 crate://crates.io/bumpalo/3.20.2 crate://crates.io/bytecheck/0.8.3 crate://crates.io/bytecheck_derive/0.8.3 crate://crates.io/bytes/1.12.1 crate://crates.io/cap-primitives/4.0.3 crate://crates.io/cap-std/4.0.3 crate://crates.io/cfg-if/1.0.4 crate://crates.io/clap/4.6.7 crate://crates.io/clap_builder/4.6.7 crate://crates.io/clap_derive/4.6.7 crate://crates.io/clap_lex/1.1.0 crate://crates.io/colorchoice/1.0.5 crate://crates.io/compression-codecs/0.4.45 crate://crates.io/compression-core/0.4.33 crate://crates.io/console/0.16.6 crate://crates.io/cpufeatures/0.2.17 crate://crates.io/cpufeatures/0.3.0 crate://crates.io/crc32fast/1.5.3 crate://crates.io/crypto-common/0.1.7 crate://crates.io/crypto-common/0.2.2 crate://crates.io/csv/1.4.0 crate://crates.io/csv-core/0.1.13 crate://crates.io/defmt/1.1.0 crate://crates.io/defmt-macros/1.1.0 crate://crates.io/defmt-
 parser/1.0.0 crate://crates.io/digest/0.10.7 crate://crates.io/digest/0.11.3 crate://crates.io/displaydoc/0.2.5 crate://crates.io/dunce/1.0.5 crate://crates.io/dyn-clone/1.0.20 crate://crates.io/either/1.19.0 crate://crates.io/encode_unicode/1.0.0 crate://crates.io/encoding_rs/0.8.35 crate://crates.io/encoding_rs_io/0.1.8 crate://crates.io/enumflags2/0.7.12 crate://crates.io/enumflags2_derive/0.7.12 crate://crates.io/equivalent/1.0.2 crate://crates.io/errno/0.3.14 crate://crates.io/fastrand/2.5.0 crate://crates.io/fixedbitset/0.5.7 crate://crates.io/flate2/1.1.10 crate://crates.io/foldhash/0.1.5 crate://crates.io/foldhash/0.2.0 crate://crates.io/form_urlencoded/1.2.2 crate://crates.io/fs-err/3.3.1 crate://crates.io/fs-set-times/0.20.3 crate://crates.io/futures/0.3.34 crate://crates.io/futures-channel/0.3.34 crate://crates.io/futures-core/0.3.34 crate://crates.io/futures-executor/0.3.34 crate://crates.io/futures-io/0.3.34 crate://crates.io/futures-lite/2.6.1 crate://crates.io/futures
 -macro/0.3.34 crate://crates.io/futures-sink/0.3.34 crate://crates.io/futures-task/0.3.34 crate://crates.io/futures-util/0.3.34 crate://crates.io/generic-array/0.14.7 crate://crates.io/getrandom/0.4.3 crate://crates.io/globset/0.4.21 crate://crates.io/hashbrown/0.15.5 crate://crates.io/hashbrown/0.17.1 crate://crates.io/heck/0.5.0 crate://crates.io/hex/0.4.3 crate://crates.io/hybrid-array/0.4.13 crate://crates.io/icu_collections/2.1.1 crate://crates.io/icu_locale_core/2.1.1 crate://crates.io/icu_normalizer/2.1.1 crate://crates.io/icu_normalizer_data/2.1.1 crate://crates.io/icu_properties/2.1.2 crate://crates.io/icu_properties_data/2.1.2 crate://crates.io/icu_provider/2.1.1 crate://crates.io/idna/1.1.0 crate://crates.io/idna_adapter/1.2.1 crate://crates.io/indexmap/2.14.2 crate://crates.io/indoc/2.0.8 crate://crates.io/insta/1.49.0 crate://crates.io/io-extras/0.19.0 crate://crates.io/io-lifetimes/2.0.4 crate://crates.io/io-lifetimes/3.0.1 crate://crates.io/ipnet/2.12.0 crate://crates
 .io/is_terminal_polyfill/1.70.2 crate://crates.io/itertools/0.14.0 crate://crates.io/itoa/1.0.17 crate://crates.io/jiff/0.2.38 crate://crates.io/jiff-core/0.1.0 crate://crates.io/jiff-static/0.2.38 crate://crates.io/js-sys/0.3.91 crate://crates.io/junction/2.1.0 crate://crates.io/lazy_static/1.5.0 crate://crates.io/libc/0.2.191 crate://crates.io/linux-raw-sys/0.12.1 crate://crates.io/litemap/0.8.1 crate://crates.io/lock_api/0.4.14 crate://crates.io/log/0.4.29 crate://crates.io/matchers/0.2.0 crate://crates.io/maybe-owned/0.3.4 crate://crates.io/memchr/2.8.3 crate://crates.io/miniz_oxide/0.9.1 crate://crates.io/mio/1.2.0 crate://crates.io/munge/0.4.7 crate://crates.io/munge_macro/0.4.7 crate://crates.io/nu-ansi-term/0.50.3 crate://crates.io/once_cell/1.21.4 crate://crates.io/once_cell_polyfill/1.70.2 crate://crates.io/owo-colors/4.4.0 crate://crates.io/parking/2.2.1 crate://crates.io/parking_lot/0.12.5 crate://crates.io/parking_lot_core/0.9.12 crate://crates.io/path-slash/0.2.1 crate
 ://crates.io/percent-encoding/2.3.2 crate://crates.io/pest/2.8.6 crate://crates.io/pest_derive/2.8.6 crate://crates.io/pest_generator/2.8.6 crate://crates.io/pest_meta/2.8.6 crate://crates.io/petgraph/0.8.3 crate://crates.io/pin-project/1.1.11 crate://crates.io/pin-project-internal/1.1.11 crate://crates.io/pin-project-lite/0.2.17 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/portable-atomic-util/0.2.6 crate://crates.io/potential_utf/0.1.4 crate://crates.io/proc-macro-error-attr2/2.0.0 crate://crates.io/proc-macro-error2/2.0.1 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/ptr_meta/0.3.1 crate://crates.io/ptr_meta_derive/0.3.1 crate://crates.io/quote/1.0.47 crate://crates.io/r-efi/6.0.0 crate://crates.io/rancor/0.1.1 crate://crates.io/redox_syscall/0.5.15 crate://crates.io/ref-cast/1.0.27 crate://crates.io/ref-cast-impl/1.0.27 crate://crates.io/reflink-copy/0.1.30 crate://crates.io/regex/1.13.1 crate://crates.io/regex-automata/0.4.18 crate://crates.io/regex-synt
 ax/0.8.11 crate://crates.io/rend/0.5.3 crate://crates.io/rkyv/0.8.18 crate://crates.io/rkyv_derive/0.8.18 crate://crates.io/rustc-hash/2.1.3 crate://crates.io/rustix/1.1.6 crate://crates.io/rustix-linux-procfs/0.1.1 crate://crates.io/rustversion/1.0.22 crate://crates.io/ryu/1.0.23 crate://crates.io/same-file/1.0.6 crate://crates.io/schemars/1.2.3 crate://crates.io/schemars_derive/1.2.3 crate://crates.io/scopeguard/1.2.0 crate://crates.io/seahash/4.1.0 crate://crates.io/self-replace/1.5.1 crate://crates.io/serde/1.0.229 crate://crates.io/serde_core/1.0.229 crate://crates.io/serde_derive/1.0.229 crate://crates.io/serde_derive_internals/0.30.0 crate://crates.io/serde_json/1.0.154 crate://crates.io/serde_spanned/1.1.3 crate://crates.io/sha2/0.10.9 crate://crates.io/sha2/0.11.0 crate://crates.io/sharded-slab/0.1.7 crate://crates.io/signal-hook-registry/1.4.8 crate://crates.io/simd-adler32/0.3.8 crate://crates.io/simdutf8/0.1.5 crate://crates.io/similar/2.7.0 crate://crates.io/slab/0.4.12
  crate://crates.io/smallvec/1.16.4 crate://crates.io/smawk/0.3.2 crate://crates.io/socket2/0.6.3 crate://crates.io/spdx/0.13.6 crate://crates.io/stable_deref_trait/1.2.1 crate://crates.io/strip-ansi-escapes/0.2.1 crate://crates.io/strsim/0.11.1 crate://crates.io/syn/2.0.118 crate://crates.io/syn/3.0.9 crate://crates.io/synstructure/0.13.2 crate://crates.io/tar-codec/0.0.18 crate://crates.io/tar-framing/0.0.18 crate://crates.io/temp-env/0.3.6 crate://crates.io/tempfile/3.27.0 crate://crates.io/terminal_size/0.4.4 crate://crates.io/test-case/3.4.0 crate://crates.io/test-case-core/3.4.0 crate://crates.io/test-case-macros/3.4.0 crate://crates.io/textwrap/0.16.4 crate://crates.io/thiserror/2.0.21 crate://crates.io/thiserror-impl/2.0.21 crate://crates.io/thread_local/1.1.9 crate://crates.io/tinystr/0.8.2 crate://crates.io/tinyvec/1.11.0 crate://crates.io/tinyvec_macros/0.1.1 crate://crates.io/tokio/1.54.1 crate://crates.io/tokio-macros/2.7.0 crate://crates.io/tokio-stream/0.1.19 crate://c
 rates.io/toml/1.1.8+spec-1.1.0 crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 crate://crates.io/toml_edit/0.25.17+spec-1.1.0 crate://crates.io/toml_parser/1.1.5+spec-1.1.0 crate://crates.io/toml_writer/1.1.3+spec-1.1.0 crate://crates.io/tracing/0.1.44 crate://crates.io/tracing-attributes/0.1.31 crate://crates.io/tracing-core/0.1.36 crate://crates.io/tracing-log/0.2.0 crate://crates.io/tracing-subscriber/0.3.23 crate://crates.io/tracing-test/0.2.6 crate://crates.io/tracing-test-macro/0.2.6 crate://crates.io/typenum/1.20.1 crate://crates.io/ucd-trie/0.1.7 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/unicode-width/0.2.3 crate://crates.io/unscanny/0.1.0 crate://crates.io/url/2.5.8 crate://crates.io/utf8_iter/1.0.4 crate://crates.io/utf8parse/0.2.2 crate://crates.io/uuid/1.29.0 crate://crates.io/valuable/0.1.1 crate://crates.io/version_check/0.9.5 crate://crates.io/vte/0.14.1 crate://crates.io/walkdir/2.5.0 crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 crate://crates
 .io/wasm-bindgen/0.2.114 crate://crates.io/wasm-bindgen-macro/0.2.114 crate://crates.io/wasm-bindgen-macro-support/0.2.114 crate://crates.io/wasm-bindgen-shared/0.2.114 crate://crates.io/winapi-util/0.1.11 crate://crates.io/windows/0.61.3 crate://crates.io/windows-collections/0.2.0 crate://crates.io/windows-core/0.61.2 crate://crates.io/windows-future/0.2.1 crate://crates.io/windows-implement/0.60.2 crate://crates.io/windows-interface/0.59.3 crate://crates.io/windows-link/0.1.3 crate://crates.io/windows-link/0.2.1 crate://crates.io/windows-numerics/0.2.0 crate://crates.io/windows-result/0.3.4 crate://crates.io/windows-strings/0.4.2 crate://crates.io/windows-sys/0.52.0 crate://crates.io/windows-sys/0.60.2 crate://crates.io/windows-sys/0.61.2 crate://crates.io/windows-targets/0.52.6 crate://crates.io/windows-targets/0.53.5 crate://crates.io/windows-threading/0.1.0 crate://crates.io/windows_aarch64_gnullvm/0.52.6 crate://crates.io/windows_aarch64_gnullvm/0.53.1 crate://crates.io/window
 s_aarch64_msvc/0.52.6 crate://crates.io/windows_aarch64_msvc/0.53.1 crate://crates.io/windows_i686_gnu/0.52.6 crate://crates.io/windows_i686_gnu/0.53.1 crate://crates.io/windows_i686_gnullvm/0.52.6 crate://crates.io/windows_i686_gnullvm/0.53.1 crate://crates.io/windows_i686_msvc/0.52.6 crate://crates.io/windows_i686_msvc/0.53.1 crate://crates.io/windows_x86_64_gnu/0.52.6 crate://crates.io/windows_x86_64_gnu/0.53.1 crate://crates.io/windows_x86_64_gnullvm/0.52.6 crate://crates.io/windows_x86_64_gnullvm/0.53.1 crate://crates.io/windows_x86_64_msvc/0.52.6 crate://crates.io/windows_x86_64_msvc/0.53.1 crate://crates.io/winnow/1.0.3 crate://crates.io/winx/0.36.4 crate://crates.io/writeable/0.6.2 crate://crates.io/yoke/0.8.1 crate://crates.io/yoke-derive/0.8.1 crate://crates.io/zerocopy/0.8.63 crate://crates.io/zerocopy-derive/0.8.63 crate://crates.io/zerofrom/0.1.6 crate://crates.io/zerofrom-derive/0.1.6 crate://crates.io/zerotrie/0.2.3 crate://crates.io/zerovec/0.11.5 crate://crates.io/z
 erovec-derive/0.11.2 crate://crates.io/zlib-rs/0.6.3 crate://crates.io/zmij/1.0.21" to "https://files.pythonhosted.org/packages/source/u/uv_build/uv_build-0.14.0.tar.gz crate://crates.io/adler2/2.0.1 crate://crates.io/aho-corasick/1.1.4 crate://crates.io/ambient-authority/0.0.2 crate://crates.io/anstream/1.0.0 crate://crates.io/anstyle/1.0.14 crate://crates.io/anstyle-parse/1.0.0 crate://crates.io/anstyle-query/1.1.5 crate://crates.io/anstyle-wincon/3.0.11 crate://crates.io/anyhow/1.0.104 crate://crates.io/archive-trait/0.0.21 crate://crates.io/arcstr/1.2.0 crate://crates.io/arrayvec/0.7.8 crate://crates.io/astral-mail-headers/0.0.1 crate://crates.io/astral-version-ranges/0.2.3 crate://crates.io/astral_async_zip/0.0.24 crate://crates.io/async-compression/0.4.50 crate://crates.io/autocfg/1.5.0 crate://crates.io/backon/1.6.0 crate://crates.io/base64/0.22.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/2.13.2 crate://crates.io/block-buffer/0.10.4 crate://crates.io/block-bu
 ffer/0.12.1 crate://crates.io/boxcar/0.2.14 crate://crates.io/bstr/1.12.1 crate://crates.io/bumpalo/3.20.2 crate://crates.io/bytecheck/0.8.3 crate://crates.io/bytecheck_derive/0.8.3 crate://crates.io/bytes/1.12.1 crate://crates.io/cap-primitives/4.0.3 crate://crates.io/cap-std/4.0.3 crate://crates.io/cfg-if/1.0.4 crate://crates.io/clap/4.6.7 crate://crates.io/clap_builder/4.6.7 crate://crates.io/clap_derive/4.6.7 crate://crates.io/clap_lex/1.1.0 crate://crates.io/colorchoice/1.0.5 crate://crates.io/compression-codecs/0.4.45 crate://crates.io/compression-core/0.4.33 crate://crates.io/console/0.16.6 crate://crates.io/cpufeatures/0.2.17 crate://crates.io/cpufeatures/0.3.0 crate://crates.io/crc32fast/1.5.5 crate://crates.io/crypto-common/0.1.7 crate://crates.io/crypto-common/0.2.2 crate://crates.io/csv/1.4.0 crate://crates.io/csv-core/0.1.13 crate://crates.io/digest/0.10.7 crate://crates.io/digest/0.11.3 crate://crates.io/displaydoc/0.2.5 crate://crates.io/dunce/1.0.5 crate://crates.io/
 dyn-clone/1.0.20 crate://crates.io/either/1.19.0 crate://crates.io/encode_unicode/1.0.0 crate://crates.io/encoding_rs/0.8.35 crate://crates.io/encoding_rs_io/0.1.8 crate://crates.io/enumflags2/0.7.12 crate://crates.io/enumflags2_derive/0.7.12 crate://crates.io/equivalent/1.0.2 crate://crates.io/errno/0.3.14 crate://crates.io/fastrand/2.5.0 crate://crates.io/fixedbitset/0.5.7 crate://crates.io/flate2/1.1.11 crate://crates.io/foldhash/0.1.5 crate://crates.io/foldhash/0.2.0 crate://crates.io/form_urlencoded/1.2.2 crate://crates.io/fs-err/3.3.1 crate://crates.io/fs-set-times/0.20.3 crate://crates.io/futures/0.3.34 crate://crates.io/futures-channel/0.3.34 crate://crates.io/futures-core/0.3.34 crate://crates.io/futures-executor/0.3.34 crate://crates.io/futures-io/0.3.34 crate://crates.io/futures-lite/2.6.1 crate://crates.io/futures-macro/0.3.34 crate://crates.io/futures-sink/0.3.34 crate://crates.io/futures-task/0.3.34 crate://crates.io/futures-util/0.3.34 crate://crates.io/generic-array/
 0.14.7 crate://crates.io/getrandom/0.4.3 crate://crates.io/globset/0.4.21 crate://crates.io/hashbrown/0.15.5 crate://crates.io/hashbrown/0.17.1 crate://crates.io/heck/0.5.0 crate://crates.io/hex/0.4.3 crate://crates.io/hybrid-array/0.4.13 crate://crates.io/icu_collections/2.1.1 crate://crates.io/icu_locale_core/2.1.1 crate://crates.io/icu_normalizer/2.1.1 crate://crates.io/icu_normalizer_data/2.1.1 crate://crates.io/icu_properties/2.1.2 crate://crates.io/icu_properties_data/2.1.2 crate://crates.io/icu_provider/2.1.1 crate://crates.io/idna/1.1.0 crate://crates.io/idna_adapter/1.2.1 crate://crates.io/indexmap/2.14.2 crate://crates.io/indoc/2.0.8 crate://crates.io/insta/1.49.0 crate://crates.io/io-extras/0.19.0 crate://crates.io/io-lifetimes/2.0.4 crate://crates.io/io-lifetimes/3.0.1 crate://crates.io/ipnet/2.12.0 crate://crates.io/is_terminal_polyfill/1.70.2 crate://crates.io/itertools/0.14.0 crate://crates.io/itoa/1.0.17 crate://crates.io/jiff/0.2.43 crate://crates.io/jiff-core/0.1.8
  crate://crates.io/jiff-static/0.2.43 crate://crates.io/js-sys/0.3.91 crate://crates.io/junction/2.1.0 crate://crates.io/lazy_static/1.5.0 crate://crates.io/libc/0.2.191 crate://crates.io/linux-raw-sys/0.12.1 crate://crates.io/litemap/0.8.1 crate://crates.io/lock_api/0.4.14 crate://crates.io/log/0.4.29 crate://crates.io/matchers/0.2.0 crate://crates.io/maybe-owned/0.3.4 crate://crates.io/memchr/2.8.3 crate://crates.io/miniz_oxide/0.9.1 crate://crates.io/mio/1.2.0 crate://crates.io/munge/0.4.7 crate://crates.io/munge_macro/0.4.7 crate://crates.io/nu-ansi-term/0.50.3 crate://crates.io/once_cell/1.21.4 crate://crates.io/once_cell_polyfill/1.70.2 crate://crates.io/owo-colors/4.4.0 crate://crates.io/parking/2.2.1 crate://crates.io/parking_lot/0.12.5 crate://crates.io/parking_lot_core/0.9.12 crate://crates.io/path-slash/0.2.1 crate://crates.io/percent-encoding/2.3.2 crate://crates.io/pest/2.8.6 crate://crates.io/pest_derive/2.8.6 crate://crates.io/pest_generator/2.8.6 crate://crates.io/pe
 st_meta/2.8.6 crate://crates.io/petgraph/0.8.3 crate://crates.io/pin-project/1.1.11 crate://crates.io/pin-project-internal/1.1.11 crate://crates.io/pin-project-lite/0.2.17 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/portable-atomic-util/0.2.6 crate://crates.io/potential_utf/0.1.4 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/ptr_meta/0.3.1 crate://crates.io/ptr_meta_derive/0.3.1 crate://crates.io/quote/1.0.47 crate://crates.io/r-efi/6.0.0 crate://crates.io/rancor/0.1.1 crate://crates.io/redox_syscall/0.5.15 crate://crates.io/ref-cast/1.0.27 crate://crates.io/ref-cast-impl/1.0.27 crate://crates.io/reflink-copy/0.1.33 crate://crates.io/regex/1.13.1 crate://crates.io/regex-automata/0.4.18 crate://crates.io/regex-syntax/0.8.11 crate://crates.io/rend/0.5.3 crate://crates.io/rkyv/0.8.18 crate://crates.io/rkyv_derive/0.8.18 crate://crates.io/rustc-hash/2.1.3 crate://crates.io/rustix/1.1.6 crate://crates.io/rustix-linux-procfs/0.1.1 crate://crates.io/rustversion/1.0
 .22 crate://crates.io/ryu/1.0.23 crate://crates.io/same-file/1.0.6 crate://crates.io/schemars/1.2.3 crate://crates.io/schemars_derive/1.2.3 crate://crates.io/scopeguard/1.2.0 crate://crates.io/seahash/4.1.0 crate://crates.io/self-replace/1.5.1 crate://crates.io/serde/1.0.229 crate://crates.io/serde_core/1.0.229 crate://crates.io/serde_derive/1.0.229 crate://crates.io/serde_derive_internals/0.30.0 crate://crates.io/serde_json/1.0.154 crate://crates.io/serde_spanned/1.1.3 crate://crates.io/sha2/0.10.9 crate://crates.io/sha2/0.11.0 crate://crates.io/sharded-slab/0.1.7 crate://crates.io/signal-hook-registry/1.4.8 crate://crates.io/simd-adler32/0.3.8 crate://crates.io/simdutf8/0.1.5 crate://crates.io/similar/2.7.0 crate://crates.io/slab/0.4.12 crate://crates.io/smallvec/1.16.5 crate://crates.io/smawk/0.3.2 crate://crates.io/socket2/0.6.3 crate://crates.io/spdx/0.13.6 crate://crates.io/stable_deref_trait/1.2.1 crate://crates.io/strip-ansi-escapes/0.2.1 crate://crates.io/strsim/0.11.1 crat
 e://crates.io/syn/2.0.118 crate://crates.io/syn/3.0.10 crate://crates.io/synstructure/0.13.2 crate://crates.io/tar-codec/0.0.21 crate://crates.io/tar-framing/0.0.21 crate://crates.io/temp-env/0.3.6 crate://crates.io/tempfile/3.27.0 crate://crates.io/terminal_size/0.4.4 crate://crates.io/test-case/3.4.1 crate://crates.io/test-case-core/3.4.1 crate://crates.io/test-case-macros/3.4.1 crate://crates.io/textwrap/0.16.4 crate://crates.io/thiserror/2.0.21 crate://crates.io/thiserror-impl/2.0.21 crate://crates.io/thread_local/1.1.9 crate://crates.io/tinystr/0.8.2 crate://crates.io/tinyvec/1.11.0 crate://crates.io/tinyvec_macros/0.1.1 crate://crates.io/tokio/1.54.1 crate://crates.io/tokio-macros/2.7.0 crate://crates.io/toml/1.2.1+spec-1.1.0 crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 crate://crates.io/toml_edit/0.25.19+spec-1.1.0 crate://crates.io/toml_parser/1.1.5+spec-1.1.0 crate://crates.io/toml_writer/1.2.0+spec-1.1.0 crate://crates.io/tracing/0.1.44 crate://crates.io/tracing-attrib
 utes/0.1.31 crate://crates.io/tracing-core/0.1.36 crate://crates.io/tracing-log/0.2.0 crate://crates.io/tracing-subscriber/0.3.23 crate://crates.io/tracing-test/0.2.6 crate://crates.io/tracing-test-macro/0.2.6 crate://crates.io/typenum/1.20.1 crate://crates.io/ucd-trie/0.1.7 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/unicode-width/0.2.3 crate://crates.io/unscanny/0.1.0 crate://crates.io/url/2.5.8 crate://crates.io/utf8_iter/1.0.4 crate://crates.io/utf8parse/0.2.2 crate://crates.io/uuid/1.29.2 crate://crates.io/valuable/0.1.1 crate://crates.io/version_check/0.9.5 crate://crates.io/vte/0.14.1 crate://crates.io/walkdir/2.5.0 crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 crate://crates.io/wasm-bindgen/0.2.114 crate://crates.io/wasm-bindgen-macro/0.2.114 crate://crates.io/wasm-bindgen-macro-support/0.2.114 crate://crates.io/wasm-bindgen-shared/0.2.114 crate://crates.io/winapi-util/0.1.11 crate://crates.io/windows/0.61.3 crate://crates.io/windows-collections/0.2.0 cra
 te://crates.io/windows-core/0.61.2 crate://crates.io/windows-future/0.2.1 crate://crates.io/windows-implement/0.60.2 crate://crates.io/windows-interface/0.59.3 crate://crates.io/windows-link/0.1.3 crate://crates.io/windows-link/0.2.1 crate://crates.io/windows-numerics/0.2.0 crate://crates.io/windows-result/0.3.4 crate://crates.io/windows-strings/0.4.2 crate://crates.io/windows-sys/0.52.0 crate://crates.io/windows-sys/0.60.2 crate://crates.io/windows-sys/0.61.2 crate://crates.io/windows-targets/0.52.6 crate://crates.io/windows-targets/0.53.5 crate://crates.io/windows-threading/0.1.0 crate://crates.io/windows_aarch64_gnullvm/0.52.6 crate://crates.io/windows_aarch64_gnullvm/0.53.1 crate://crates.io/windows_aarch64_msvc/0.52.6 crate://crates.io/windows_aarch64_msvc/0.53.1 crate://crates.io/windows_i686_gnu/0.52.6 crate://crates.io/windows_i686_gnu/0.53.1 crate://crates.io/windows_i686_gnullvm/0.52.6 crate://crates.io/windows_i686_gnullvm/0.53.1 crate://crates.io/windows_i686_msvc/0.52.6
  crate://crates.io/windows_i686_msvc/0.53.1 crate://crates.io/windows_x86_64_gnu/0.52.6 crate://crates.io/windows_x86_64_gnu/0.53.1 crate://crates.io/windows_x86_64_gnullvm/0.52.6 crate://crates.io/windows_x86_64_gnullvm/0.53.1 crate://crates.io/windows_x86_64_msvc/0.52.6 crate://crates.io/windows_x86_64_msvc/0.53.1 crate://crates.io/winnow/1.0.3 crate://crates.io/winx/0.36.4 crate://crates.io/writeable/0.6.2 crate://crates.io/yoke/0.8.1 crate://crates.io/yoke-derive/0.8.1 crate://crates.io/zerofrom/0.1.6 crate://crates.io/zerofrom-derive/0.1.6 crate://crates.io/zerotrie/0.2.3 crate://crates.io/zerovec/0.11.5 crate://crates.io/zerovec-derive/0.11.2 crate://crates.io/zlib-rs/0.6.9 crate://crates.io/zmij/1.0.21"
packages/x86-64-v3-poky-linux/python3-uv-build: PKGV changed from 0.13.13 [default] to 0.14.0 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dbg: PV changed from "0.13.13" to "0.14.0"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dbg: PKGV changed from 0.13.13 [default] to 0.14.0 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dev: PV changed from "0.13.13" to "0.14.0"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dev: PKGV changed from 0.13.13 [default] to 0.14.0 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-doc: PV changed from "0.13.13" to "0.14.0"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-doc: PKGV changed from 0.13.13 [default] to 0.14.0 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-locale: PV changed from "0.13.13" to "0.14.0"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-locale: PKGV changed from 0.13.13 [default] to 0.14.0 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-src: PV changed from "0.13.13" to "0.14.0"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-src: PKGV changed from 0.13.13 [default] to 0.14.0 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-staticdev: PV changed from "0.13.13" to "0.14.0"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-staticdev: PKGV changed from 0.13.13 [default] to 0.14.0 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PKGSIZE changed from 3847870 to 3798717 (-1%)
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PV changed from "0.13.13" to "0.14.0"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PKGV changed from 0.13.13 [default] to 0.14.0 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info -> /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses -> /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-uv-build (sysroot):
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info was added
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/licenses/LICENSE-APACHE was added
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/licenses/LICENSE-MIT was added
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/uv_build-0.14.0.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses/LICENSE-APACHE was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses/LICENSE-MIT was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/WHEEL was removed

--===============0591709707115530334==--
