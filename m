Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5378.1797404082209978883
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=UBSyZ6L/;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=3pBF7VQz;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a27da1bd4a-ad4f484f-ebcf-4b68-9cc4-c9d8a29d97f0-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404081;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=P8y7Y0wZNy3m7EmtviD7De7VrM99IcwfMHGjj2beM9g=;
	b=UBSyZ6L/2cDYYZ9DoaX3Ca7u4FHWeYCJVsTXbx4g/yNCIPyuQAmkEEfEOAXfoOku
	K4hg1qKRMNjWvmxtOaNdqhMK2oCW7tyb5FpAT0lAgg9XG8VO+o9zjtBvFTXuCUq6u72
	r5Ng8BbY4Tl4HUlqhl5DIKZY6H3OLPM72IbYFFW0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404081;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=P8y7Y0wZNy3m7EmtviD7De7VrM99IcwfMHGjj2beM9g=;
	b=3pBF7VQzUgtkrV9VkR0cSPCUzGq3sP0AWxxgPprKISbhg4ZZmbq3s7Ba0OOMXxH8
	i3CX8+BOtUfvz/cTRYpOqMPZWlyh819O3r7IrLdJi4ht55T7+cAL2b39nR+itTwHvU0
	iVAgVQr0/xrJGhBhnqgy4V9gPnQisJxV+BK4I9Ik=
Content-Type: multipart/mixed; boundary="===============2232129422966538487=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-uv-build: upgrading to 0.13.16 SUCCEEDED
Message-ID: <010101a27da1bd4a-ad4f484f-ebcf-4b68-9cc4-c9d8a29d97f0-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:41 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253045

--===============2232129422966538487==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-uv-build* to *0.13.16* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-uv-build-upgrade-0.13.13-0.13.16.patch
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
From 527e2468d2d4903d1df3a656ac8caf3a854af08b Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 05:43:51 +0000
Subject: [PATCH] python3-uv-build: upgrade 0.13.13 -> 0.13.16

---
 .../python/python3-uv-build-crates.inc        | 88 ++++++++-----------
 ...0.13.13.bb => python3-uv-build_0.13.16.bb} |  2 +-
 2 files changed, 39 insertions(+), 51 deletions(-)
 rename meta/recipes-devtools/python/{python3-uv-build_0.13.13.bb => python3-uv-build_0.13.16.bb} (92%)

diff --git a/meta/recipes-devtools/python/python3-uv-build-crates.inc b/meta/recipes-devtools/python/python3-uv-build-crates.inc
index 705d7c183c..95b286cd1a 100644
--- a/meta/recipes-devtools/python/python3-uv-build-crates.inc
+++ b/meta/recipes-devtools/python/python3-uv-build-crates.inc
@@ -11,7 +11,7 @@ SRC_URI += " \
     crate://crates.io/anstyle-query/1.1.5 \
     crate://crates.io/anstyle-wincon/3.0.11 \
     crate://crates.io/anyhow/1.0.104 \
-    crate://crates.io/archive-trait/0.0.18 \
+    crate://crates.io/archive-trait/0.0.21 \
     crate://crates.io/arcstr/1.2.0 \
     crate://crates.io/arrayvec/0.7.8 \
     crate://crates.io/astral-mail-headers/0.0.1 \
@@ -23,7 +23,6 @@ SRC_URI += " \
     crate://crates.io/backon/1.6.0 \
     crate://crates.io/base64/0.22.1 \
     crate://crates.io/base64/0.23.1 \
-    crate://crates.io/bitflags/1.3.2 \
     crate://crates.io/bitflags/2.13.2 \
     crate://crates.io/block-buffer/0.10.4 \
     crate://crates.io/block-buffer/0.12.1 \
@@ -46,14 +45,11 @@ SRC_URI += " \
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
@@ -69,7 +65,7 @@ SRC_URI += " \
     crate://crates.io/errno/0.3.14 \
     crate://crates.io/fastrand/2.5.0 \
     crate://crates.io/fixedbitset/0.5.7 \
-    crate://crates.io/flate2/1.1.10 \
+    crate://crates.io/flate2/1.1.11 \
     crate://crates.io/foldhash/0.1.5 \
     crate://crates.io/foldhash/0.2.0 \
     crate://crates.io/form_urlencoded/1.2.2 \
@@ -112,9 +108,9 @@ SRC_URI += " \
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
@@ -150,8 +146,6 @@ SRC_URI += " \
     crate://crates.io/portable-atomic/1.13.1 \
     crate://crates.io/portable-atomic-util/0.2.6 \
     crate://crates.io/potential_utf/0.1.4 \
-    crate://crates.io/proc-macro-error-attr2/2.0.0 \
-    crate://crates.io/proc-macro-error2/2.0.1 \
     crate://crates.io/proc-macro2/1.0.107 \
     crate://crates.io/ptr_meta/0.3.1 \
     crate://crates.io/ptr_meta_derive/0.3.1 \
@@ -161,7 +155,7 @@ SRC_URI += " \
     crate://crates.io/redox_syscall/0.5.15 \
     crate://crates.io/ref-cast/1.0.27 \
     crate://crates.io/ref-cast-impl/1.0.27 \
-    crate://crates.io/reflink-copy/0.1.30 \
+    crate://crates.io/reflink-copy/0.1.33 \
     crate://crates.io/regex/1.13.1 \
     crate://crates.io/regex-automata/0.4.18 \
     crate://crates.io/regex-syntax/0.8.11 \
@@ -193,7 +187,7 @@ SRC_URI += " \
     crate://crates.io/simdutf8/0.1.5 \
     crate://crates.io/similar/2.7.0 \
     crate://crates.io/slab/0.4.12 \
-    crate://crates.io/smallvec/1.16.4 \
+    crate://crates.io/smallvec/1.16.5 \
     crate://crates.io/smawk/0.3.2 \
     crate://crates.io/socket2/0.6.3 \
     crate://crates.io/spdx/0.13.6 \
@@ -201,16 +195,16 @@ SRC_URI += " \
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
@@ -221,11 +215,11 @@ SRC_URI += " \
     crate://crates.io/tokio/1.54.1 \
     crate://crates.io/tokio-macros/2.7.0 \
     crate://crates.io/tokio-stream/0.1.19 \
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
@@ -241,7 +235,7 @@ SRC_URI += " \
     crate://crates.io/url/2.5.8 \
     crate://crates.io/utf8_iter/1.0.4 \
     crate://crates.io/utf8parse/0.2.2 \
-    crate://crates.io/uuid/1.29.0 \
+    crate://crates.io/uuid/1.29.2 \
     crate://crates.io/valuable/0.1.1 \
     crate://crates.io/version_check/0.9.5 \
     crate://crates.io/vte/0.14.1 \
@@ -297,7 +291,7 @@ SRC_URI += " \
     crate://crates.io/zerotrie/0.2.3 \
     crate://crates.io/zerovec/0.11.5 \
     crate://crates.io/zerovec-derive/0.11.2 \
-    crate://crates.io/zlib-rs/0.6.3 \
+    crate://crates.io/zlib-rs/0.6.9 \
     crate://crates.io/zmij/1.0.21 \
 "
 
@@ -310,7 +304,7 @@ SRC_URI[anstyle-parse-1.0.0.sha256sum] = "52ce7f38b242319f7cabaa6813055467063ecd
 SRC_URI[anstyle-query-1.1.5.sha256sum] = "40c48f72fd53cd289104fc64099abca73db4166ad86ea0b4341abe65af83dadc"
 SRC_URI[anstyle-wincon-3.0.11.sha256sum] = "291e6a250ff86cd4a820112fb8898808a366d8f9f58ce16d1f538353ad55747d"
 SRC_URI[anyhow-1.0.104.sha256sum] = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
-SRC_URI[archive-trait-0.0.18.sha256sum] = "53f50fcbc4079db999da03e10f4f1aa2661d77de78b49e816573107d7d2354ee"
+SRC_URI[archive-trait-0.0.21.sha256sum] = "b4d684a3ccde726fc7ae74f6a0fcfdc832b6e51d17e250dae1ec2898ea17153c"
 SRC_URI[arcstr-1.2.0.sha256sum] = "03918c3dbd7701a85c6b9887732e2921175f26c350b4563841d0958c21d57e6d"
 SRC_URI[arrayvec-0.7.8.sha256sum] = "d3fb67a6e08acf24fdeccbac2cb6ac4305825bd1f117462e0e6f2f193345ad56"
 SRC_URI[astral-mail-headers-0.0.1.sha256sum] = "dc019ecca82cfc91ffa31ab4ffe705aaa706399840a7152926b7eee736da410a"
@@ -322,7 +316,6 @@ SRC_URI[autocfg-1.5.0.sha256sum] = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954e
 SRC_URI[backon-1.6.0.sha256sum] = "cffb0e931875b666fc4fcb20fee52e9bbd1ef836fd9e9e04ec21555f9f85f7ef"
 SRC_URI[base64-0.22.1.sha256sum] = "72b3254f16251a8381aa12e40e3c4d2f0199f8c6508fbecb9d91f575e0fbb8c6"
 SRC_URI[base64-0.23.1.sha256sum] = "ac07cdecf99051d9a5238b80f35af32cdeba5b336e55d957b318b50137e18da5"
-SRC_URI[bitflags-1.3.2.sha256sum] = "bef38d45163c2f1dde094a7dfd33ccf595c92905c8f8f4fdc18d06fb1037718a"
 SRC_URI[bitflags-2.13.2.sha256sum] = "3ded4057c258ba199e2d26386d3af3780957ecaee6c4ef4041c6b4b8b97c0b06"
 SRC_URI[block-buffer-0.10.4.sha256sum] = "3078c7629b62d3f0439517fa394996acacc5cbc91c5a20d8c658e77abd503a71"
 SRC_URI[block-buffer-0.12.1.sha256sum] = "d2f6c7dbe95a6ed67ad9f18e57daf93a2f034c524b99fd2b76d18fdfeb6660aa"
@@ -345,14 +338,11 @@ SRC_URI[compression-core-0.4.33.sha256sum] = "6e8ccc4ea9f6acc32d102c0f6d471d11d9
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
@@ -368,7 +358,7 @@ SRC_URI[equivalent-1.0.2.sha256sum] = "877a4ace8713b0bcf2a4e7eec82529c029f1d0619
 SRC_URI[errno-0.3.14.sha256sum] = "39cab71617ae0d63f51a36d69f866391735b51691dbda63cf6f96d042b63efeb"
 SRC_URI[fastrand-2.5.0.sha256sum] = "da7c62ceae207dd37ea5b845da6a0696c799f85e97da1ab5b7910be3c1c80223"
 SRC_URI[fixedbitset-0.5.7.sha256sum] = "1d674e81391d1e1ab681a28d99df07927c6d4aa5b027d7da16ba32d1d21ecd99"
-SRC_URI[flate2-1.1.10.sha256sum] = "6e634e2e0ebac1ee034020da1ca582e17ffe4e0f5e985823721e168928136dcb"
+SRC_URI[flate2-1.1.11.sha256sum] = "626d4928326b646e70f65ed36fc7cf9f206bdb68a0019ee7c6b4709da4e084c4"
 SRC_URI[foldhash-0.1.5.sha256sum] = "d9c4f5dac5e15c24eb999c26181a6ca40b39fe946cbe4c263c7209467bc83af2"
 SRC_URI[foldhash-0.2.0.sha256sum] = "77ce24cb58228fbb8aa041425bb1050850ac19177686ea6e0f41a70416f56fdb"
 SRC_URI[form_urlencoded-1.2.2.sha256sum] = "cb4cb245038516f5f85277875cdaa4f7d2c9a0fa0468de06ed190163b1581fcf"
@@ -411,9 +401,9 @@ SRC_URI[ipnet-2.12.0.sha256sum] = "d98f6fed1fde3f8c21bc40a1abb88dd75e67924f9cffc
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
@@ -449,8 +439,6 @@ SRC_URI[pin-project-lite-0.2.17.sha256sum] = "a89322df9ebe1c1578d689c92318e07096
 SRC_URI[portable-atomic-1.13.1.sha256sum] = "c33a9471896f1c69cecef8d20cbe2f7accd12527ce60845ff44c153bb2a21b49"
 SRC_URI[portable-atomic-util-0.2.6.sha256sum] = "091397be61a01d4be58e7841595bd4bfedb15f1cd54977d79b8271e94ed799a3"
 SRC_URI[potential_utf-0.1.4.sha256sum] = "b73949432f5e2a09657003c25bca5e19a0e9c84f8058ca374f49e0ebe605af77"
-SRC_URI[proc-macro-error-attr2-2.0.0.sha256sum] = "96de42df36bb9bba5542fe9f1a054b8cc87e172759a1868aa05c1f3acc89dfc5"
-SRC_URI[proc-macro-error2-2.0.1.sha256sum] = "11ec05c52be0a07b08061f7dd003e7d7092e0472bc731b4af7bb1ef876109802"
 SRC_URI[proc-macro2-1.0.107.sha256sum] = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
 SRC_URI[ptr_meta-0.3.1.sha256sum] = "0b9a0cf95a1196af61d4f1cbdab967179516d9a4a4312af1f31948f8f6224a79"
 SRC_URI[ptr_meta_derive-0.3.1.sha256sum] = "7347867d0a7e1208d93b46767be83e2b8f978c3dad35f775ac8d8847551d6fe1"
@@ -460,7 +448,7 @@ SRC_URI[rancor-0.1.1.sha256sum] = "a063ea72381527c2a0561da9c80000ef822bdd7c3241b
 SRC_URI[redox_syscall-0.5.15.sha256sum] = "7e8af0dde094006011e6a740d4879319439489813bd0bcdc7d821beaeeff48ec"
 SRC_URI[ref-cast-1.0.27.sha256sum] = "7e440fb4e4b4147295338efb76001ab9e4efc0e5839df2c47fc5ac2381d365c3"
 SRC_URI[ref-cast-impl-1.0.27.sha256sum] = "92ecd8964f8453721699a1ed72037b0db49ce2f5a5138486ee89bed6f67cdf3a"
-SRC_URI[reflink-copy-0.1.30.sha256sum] = "d9dd7ab4af0363d5ccfd2838d782a28196cf32a5cc2e4fe3c5dc83f2be588b8b"
+SRC_URI[reflink-copy-0.1.33.sha256sum] = "20d23b61573e4e96a48e3196327eedc4d50e30ba1ea1eae3f08187b44542e642"
 SRC_URI[regex-1.13.1.sha256sum] = "f020237b6c8eed93db2e2cb53c00c60a8e1bc73da7d073199a1180401450218d"
 SRC_URI[regex-automata-0.4.18.sha256sum] = "ad8553b9b26413251cbf30e620595c7a41b3887f03da04579c0e6b0d6a06b4b2"
 SRC_URI[regex-syntax-0.8.11.sha256sum] = "d6f6ff9a378485b298a5286656da665ba74413d36db0979633275d2e708145d4"
@@ -492,7 +480,7 @@ SRC_URI[simd-adler32-0.3.8.sha256sum] = "e320a6c5ad31d271ad523dcf3ad13e2767ad8b1
 SRC_URI[simdutf8-0.1.5.sha256sum] = "e3a9fe34e3e7a50316060351f37187a3f546bce95496156754b601a5fa71b76e"
 SRC_URI[similar-2.7.0.sha256sum] = "bbbb5d9659141646ae647b42fe094daf6c6192d1620870b449d9557f748b2daa"
 SRC_URI[slab-0.4.12.sha256sum] = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
-SRC_URI[smallvec-1.16.4.sha256sum] = "d0d5d4b1981b8bbbb7aed204cae5726d683d5d6ac7e74ec54122ea28f315e7c8"
+SRC_URI[smallvec-1.16.5.sha256sum] = "149309498a5f7334b12ddae0cad8aba81ce785fe91755068867e017cf98fee46"
 SRC_URI[smawk-0.3.2.sha256sum] = "b7c388c1b5e93756d0c740965c41e8822f866621d41acbdf6336a6a168f8840c"
 SRC_URI[socket2-0.6.3.sha256sum] = "3a766e1110788c36f4fa1c2b71b387a7815aa65f88ce0229841826633d93723e"
 SRC_URI[spdx-0.13.6.sha256sum] = "646c5a367da914e3babcb9cd8e91c37ccaac42325b8f86f036513ad103f2a716"
@@ -500,16 +488,16 @@ SRC_URI[stable_deref_trait-1.2.1.sha256sum] = "6ce2be8dc25455e1f91df71bfa12ad37d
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
@@ -520,11 +508,11 @@ SRC_URI[tinyvec_macros-0.1.1.sha256sum] = "1f3ccbac311fea05f86f61904b462b55fb3df
 SRC_URI[tokio-1.54.1.sha256sum] = "b52fd3255258d26fac7264ab5a76b53c13367136dc011d3d6ad4f8ed070396a3"
 SRC_URI[tokio-macros-2.7.0.sha256sum] = "385a6cb71ab9ab790c5fe8d67f1645e6c450a7ce006a33de03daa956cf70a496"
 SRC_URI[tokio-stream-0.1.19.sha256sum] = "a3d06f0b082ba57c26b79407372e57cf2a1e28124f78e9479fe80322cf53420b"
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
@@ -540,7 +528,7 @@ SRC_URI[unscanny-0.1.0.sha256sum] = "e9df2af067a7953e9c3831320f35c1cc0600c30d44d
 SRC_URI[url-2.5.8.sha256sum] = "ff67a8a4397373c3ef660812acab3268222035010ab8680ec4215f38ba3d0eed"
 SRC_URI[utf8_iter-1.0.4.sha256sum] = "b6c140620e7ffbb22c2dee59cafe6084a59b5ffc27a8859a5f0d494b5d52b6be"
 SRC_URI[utf8parse-0.2.2.sha256sum] = "06abde3611657adf66d383f00b093d7faecc7fa57071cce2578660c9f1010821"
-SRC_URI[uuid-1.29.0.sha256sum] = "4a0e2d11620c50695fe12bbbfde96b3477fe606e7284c22d505c12ce51214514"
+SRC_URI[uuid-1.29.2.sha256sum] = "bed99139f7dac9b5cfe5f17be4d66dc7079a34dee1d74bcc77217119240e267c"
 SRC_URI[valuable-0.1.1.sha256sum] = "ba73ea9cf16a25df0c8caa16c51acb937d5712a8429db78a3ee29d5dcacd3a65"
 SRC_URI[version_check-0.9.5.sha256sum] = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
 SRC_URI[vte-0.14.1.sha256sum] = "231fdcd7ef3037e8330d8e17e61011a2c244126acc0a982f4040ac3f9f0bc077"
@@ -596,5 +584,5 @@ SRC_URI[zerofrom-derive-0.1.6.sha256sum] = "d71e5d6e06ab090c67b5e44993ec16b72dcb
 SRC_URI[zerotrie-0.2.3.sha256sum] = "2a59c17a5562d507e4b54960e8569ebee33bee890c70aa3fe7b97e85a9fd7851"
 SRC_URI[zerovec-0.11.5.sha256sum] = "6c28719294829477f525be0186d13efa9a3c602f7ec202ca9e353d310fb9a002"
 SRC_URI[zerovec-derive-0.11.2.sha256sum] = "eadce39539ca5cb3985590102671f2567e659fca9666581ad3411d59207951f3"
-SRC_URI[zlib-rs-0.6.3.sha256sum] = "3be3d40e40a133f9c916ee3f9f4fa2d9d63435b5fbe1bfc6d9dae0aa0ada1513"
+SRC_URI[zlib-rs-0.6.9.sha256sum] = "aa76918995d776d9dd34d371030be228d021137449771493d56e29f77e4148ac"
 SRC_URI[zmij-1.0.21.sha256sum] = "b8848ee67ecc8aedbaf3e4122217aff892639231befc6a1b58d29fff4c2cabaa"
diff --git a/meta/recipes-devtools/python/python3-uv-build_0.13.13.bb b/meta/recipes-devtools/python/python3-uv-build_0.13.16.bb
similarity index 92%
rename from meta/recipes-devtools/python/python3-uv-build_0.13.13.bb
rename to meta/recipes-devtools/python/python3-uv-build_0.13.16.bb
index 787925dbc6..625f745277 100644
--- a/meta/recipes-devtools/python/python3-uv-build_0.13.13.bb
+++ b/meta/recipes-devtools/python/python3-uv-build_0.13.16.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://LICENSE-APACHE;md5=86d3f3a95c324c9479bd8986968f4327 \
                     file://crates/uv-pep508/License-BSD;md5=ef7a6027dc4c2389b9afad7e690274c7 \
                     "
 
-SRC_URI[sha256sum] = "4336d47a34f6162f907af241091bbb3b38db7d612436b861de5c931ad9727838"
+SRC_URI[sha256sum] = "56cc7d3786396b4322e000492af2e6e20bdaca57fbb135f04161bb038891a2f9"
 
 require ${BPN}-crates.inc
 
-- 
2.47.1


--===============2232129422966538487==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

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
 erovec-derive/0.11.2 crate://crates.io/zlib-rs/0.6.3 crate://crates.io/zmij/1.0.21" to "https://files.pythonhosted.org/packages/source/u/uv_build/uv_build-0.13.16.tar.gz crate://crates.io/adler2/2.0.1 crate://crates.io/aho-corasick/1.1.4 crate://crates.io/ambient-authority/0.0.2 crate://crates.io/anstream/1.0.0 crate://crates.io/anstyle/1.0.14 crate://crates.io/anstyle-parse/1.0.0 crate://crates.io/anstyle-query/1.1.5 crate://crates.io/anstyle-wincon/3.0.11 crate://crates.io/anyhow/1.0.104 crate://crates.io/archive-trait/0.0.21 crate://crates.io/arcstr/1.2.0 crate://crates.io/arrayvec/0.7.8 crate://crates.io/astral-mail-headers/0.0.1 crate://crates.io/astral-tokio-tar/0.7.1 crate://crates.io/astral-version-ranges/0.2.3 crate://crates.io/astral_async_zip/0.0.24 crate://crates.io/async-compression/0.4.50 crate://crates.io/autocfg/1.5.0 crate://crates.io/backon/1.6.0 crate://crates.io/base64/0.22.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/2.13.2 crate://crates.io/bloc
 k-buffer/0.10.4 crate://crates.io/block-buffer/0.12.1 crate://crates.io/boxcar/0.2.14 crate://crates.io/bstr/1.12.1 crate://crates.io/bumpalo/3.20.2 crate://crates.io/bytecheck/0.8.3 crate://crates.io/bytecheck_derive/0.8.3 crate://crates.io/bytes/1.12.1 crate://crates.io/cap-primitives/4.0.3 crate://crates.io/cap-std/4.0.3 crate://crates.io/cfg-if/1.0.4 crate://crates.io/clap/4.6.7 crate://crates.io/clap_builder/4.6.7 crate://crates.io/clap_derive/4.6.7 crate://crates.io/clap_lex/1.1.0 crate://crates.io/colorchoice/1.0.5 crate://crates.io/compression-codecs/0.4.45 crate://crates.io/compression-core/0.4.33 crate://crates.io/console/0.16.6 crate://crates.io/cpufeatures/0.2.17 crate://crates.io/cpufeatures/0.3.0 crate://crates.io/crc32fast/1.5.5 crate://crates.io/crypto-common/0.1.7 crate://crates.io/crypto-common/0.2.2 crate://crates.io/csv/1.4.0 crate://crates.io/csv-core/0.1.13 crate://crates.io/digest/0.10.7 crate://crates.io/digest/0.11.3 crate://crates.io/displaydoc/0.2.5 crate:
 //crates.io/dunce/1.0.5 crate://crates.io/dyn-clone/1.0.20 crate://crates.io/either/1.19.0 crate://crates.io/encode_unicode/1.0.0 crate://crates.io/encoding_rs/0.8.35 crate://crates.io/encoding_rs_io/0.1.8 crate://crates.io/enumflags2/0.7.12 crate://crates.io/enumflags2_derive/0.7.12 crate://crates.io/equivalent/1.0.2 crate://crates.io/errno/0.3.14 crate://crates.io/fastrand/2.5.0 crate://crates.io/fixedbitset/0.5.7 crate://crates.io/flate2/1.1.11 crate://crates.io/foldhash/0.1.5 crate://crates.io/foldhash/0.2.0 crate://crates.io/form_urlencoded/1.2.2 crate://crates.io/fs-err/3.3.1 crate://crates.io/fs-set-times/0.20.3 crate://crates.io/futures/0.3.34 crate://crates.io/futures-channel/0.3.34 crate://crates.io/futures-core/0.3.34 crate://crates.io/futures-executor/0.3.34 crate://crates.io/futures-io/0.3.34 crate://crates.io/futures-lite/2.6.1 crate://crates.io/futures-macro/0.3.34 crate://crates.io/futures-sink/0.3.34 crate://crates.io/futures-task/0.3.34 crate://crates.io/futures-ut
 il/0.3.34 crate://crates.io/generic-array/0.14.7 crate://crates.io/getrandom/0.4.3 crate://crates.io/globset/0.4.21 crate://crates.io/hashbrown/0.15.5 crate://crates.io/hashbrown/0.17.1 crate://crates.io/heck/0.5.0 crate://crates.io/hex/0.4.3 crate://crates.io/hybrid-array/0.4.13 crate://crates.io/icu_collections/2.1.1 crate://crates.io/icu_locale_core/2.1.1 crate://crates.io/icu_normalizer/2.1.1 crate://crates.io/icu_normalizer_data/2.1.1 crate://crates.io/icu_properties/2.1.2 crate://crates.io/icu_properties_data/2.1.2 crate://crates.io/icu_provider/2.1.1 crate://crates.io/idna/1.1.0 crate://crates.io/idna_adapter/1.2.1 crate://crates.io/indexmap/2.14.2 crate://crates.io/indoc/2.0.8 crate://crates.io/insta/1.49.0 crate://crates.io/io-extras/0.19.0 crate://crates.io/io-lifetimes/2.0.4 crate://crates.io/io-lifetimes/3.0.1 crate://crates.io/ipnet/2.12.0 crate://crates.io/is_terminal_polyfill/1.70.2 crate://crates.io/itertools/0.14.0 crate://crates.io/itoa/1.0.17 crate://crates.io/jif
 f/0.2.43 crate://crates.io/jiff-core/0.1.8 crate://crates.io/jiff-static/0.2.43 crate://crates.io/js-sys/0.3.91 crate://crates.io/junction/2.1.0 crate://crates.io/lazy_static/1.5.0 crate://crates.io/libc/0.2.191 crate://crates.io/linux-raw-sys/0.12.1 crate://crates.io/litemap/0.8.1 crate://crates.io/lock_api/0.4.14 crate://crates.io/log/0.4.29 crate://crates.io/matchers/0.2.0 crate://crates.io/maybe-owned/0.3.4 crate://crates.io/memchr/2.8.3 crate://crates.io/miniz_oxide/0.9.1 crate://crates.io/mio/1.2.0 crate://crates.io/munge/0.4.7 crate://crates.io/munge_macro/0.4.7 crate://crates.io/nu-ansi-term/0.50.3 crate://crates.io/once_cell/1.21.4 crate://crates.io/once_cell_polyfill/1.70.2 crate://crates.io/owo-colors/4.4.0 crate://crates.io/parking/2.2.1 crate://crates.io/parking_lot/0.12.5 crate://crates.io/parking_lot_core/0.9.12 crate://crates.io/path-slash/0.2.1 crate://crates.io/percent-encoding/2.3.2 crate://crates.io/pest/2.8.6 crate://crates.io/pest_derive/2.8.6 crate://crates.io
 /pest_generator/2.8.6 crate://crates.io/pest_meta/2.8.6 crate://crates.io/petgraph/0.8.3 crate://crates.io/pin-project/1.1.11 crate://crates.io/pin-project-internal/1.1.11 crate://crates.io/pin-project-lite/0.2.17 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/portable-atomic-util/0.2.6 crate://crates.io/potential_utf/0.1.4 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/ptr_meta/0.3.1 crate://crates.io/ptr_meta_derive/0.3.1 crate://crates.io/quote/1.0.47 crate://crates.io/r-efi/6.0.0 crate://crates.io/rancor/0.1.1 crate://crates.io/redox_syscall/0.5.15 crate://crates.io/ref-cast/1.0.27 crate://crates.io/ref-cast-impl/1.0.27 crate://crates.io/reflink-copy/0.1.33 crate://crates.io/regex/1.13.1 crate://crates.io/regex-automata/0.4.18 crate://crates.io/regex-syntax/0.8.11 crate://crates.io/rend/0.5.3 crate://crates.io/rkyv/0.8.18 crate://crates.io/rkyv_derive/0.8.18 crate://crates.io/rustc-hash/2.1.3 crate://crates.io/rustix/1.1.6 crate://crates.io/rustix-linux-proc
 fs/0.1.1 crate://crates.io/rustversion/1.0.22 crate://crates.io/ryu/1.0.23 crate://crates.io/same-file/1.0.6 crate://crates.io/schemars/1.2.3 crate://crates.io/schemars_derive/1.2.3 crate://crates.io/scopeguard/1.2.0 crate://crates.io/seahash/4.1.0 crate://crates.io/self-replace/1.5.1 crate://crates.io/serde/1.0.229 crate://crates.io/serde_core/1.0.229 crate://crates.io/serde_derive/1.0.229 crate://crates.io/serde_derive_internals/0.30.0 crate://crates.io/serde_json/1.0.154 crate://crates.io/serde_spanned/1.1.3 crate://crates.io/sha2/0.10.9 crate://crates.io/sha2/0.11.0 crate://crates.io/sharded-slab/0.1.7 crate://crates.io/signal-hook-registry/1.4.8 crate://crates.io/simd-adler32/0.3.8 crate://crates.io/simdutf8/0.1.5 crate://crates.io/similar/2.7.0 crate://crates.io/slab/0.4.12 crate://crates.io/smallvec/1.16.5 crate://crates.io/smawk/0.3.2 crate://crates.io/socket2/0.6.3 crate://crates.io/spdx/0.13.6 crate://crates.io/stable_deref_trait/1.2.1 crate://crates.io/strip-ansi-escapes/
 0.2.1 crate://crates.io/strsim/0.11.1 crate://crates.io/syn/2.0.118 crate://crates.io/syn/3.0.10 crate://crates.io/synstructure/0.13.2 crate://crates.io/tar-codec/0.0.21 crate://crates.io/tar-framing/0.0.21 crate://crates.io/temp-env/0.3.6 crate://crates.io/tempfile/3.27.0 crate://crates.io/terminal_size/0.4.4 crate://crates.io/test-case/3.4.1 crate://crates.io/test-case-core/3.4.1 crate://crates.io/test-case-macros/3.4.1 crate://crates.io/textwrap/0.16.4 crate://crates.io/thiserror/2.0.21 crate://crates.io/thiserror-impl/2.0.21 crate://crates.io/thread_local/1.1.9 crate://crates.io/tinystr/0.8.2 crate://crates.io/tinyvec/1.11.0 crate://crates.io/tinyvec_macros/0.1.1 crate://crates.io/tokio/1.54.1 crate://crates.io/tokio-macros/2.7.0 crate://crates.io/tokio-stream/0.1.19 crate://crates.io/toml/1.2.1+spec-1.1.0 crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 crate://crates.io/toml_edit/0.25.19+spec-1.1.0 crate://crates.io/toml_parser/1.1.5+spec-1.1.0 crate://crates.io/toml_writer/1.
 2.0+spec-1.1.0 crate://crates.io/tracing/0.1.44 crate://crates.io/tracing-attributes/0.1.31 crate://crates.io/tracing-core/0.1.36 crate://crates.io/tracing-log/0.2.0 crate://crates.io/tracing-subscriber/0.3.23 crate://crates.io/tracing-test/0.2.6 crate://crates.io/tracing-test-macro/0.2.6 crate://crates.io/typenum/1.20.1 crate://crates.io/ucd-trie/0.1.7 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/unicode-width/0.2.3 crate://crates.io/unscanny/0.1.0 crate://crates.io/url/2.5.8 crate://crates.io/utf8_iter/1.0.4 crate://crates.io/utf8parse/0.2.2 crate://crates.io/uuid/1.29.2 crate://crates.io/valuable/0.1.1 crate://crates.io/version_check/0.9.5 crate://crates.io/vte/0.14.1 crate://crates.io/walkdir/2.5.0 crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 crate://crates.io/wasm-bindgen/0.2.114 crate://crates.io/wasm-bindgen-macro/0.2.114 crate://crates.io/wasm-bindgen-macro-support/0.2.114 crate://crates.io/wasm-bindgen-shared/0.2.114 crate://crates.io/winapi-util/0.1.11 
 crate://crates.io/windows/0.61.3 crate://crates.io/windows-collections/0.2.0 crate://crates.io/windows-core/0.61.2 crate://crates.io/windows-future/0.2.1 crate://crates.io/windows-implement/0.60.2 crate://crates.io/windows-interface/0.59.3 crate://crates.io/windows-link/0.1.3 crate://crates.io/windows-link/0.2.1 crate://crates.io/windows-numerics/0.2.0 crate://crates.io/windows-result/0.3.4 crate://crates.io/windows-strings/0.4.2 crate://crates.io/windows-sys/0.52.0 crate://crates.io/windows-sys/0.60.2 crate://crates.io/windows-sys/0.61.2 crate://crates.io/windows-targets/0.52.6 crate://crates.io/windows-targets/0.53.5 crate://crates.io/windows-threading/0.1.0 crate://crates.io/windows_aarch64_gnullvm/0.52.6 crate://crates.io/windows_aarch64_gnullvm/0.53.1 crate://crates.io/windows_aarch64_msvc/0.52.6 crate://crates.io/windows_aarch64_msvc/0.53.1 crate://crates.io/windows_i686_gnu/0.52.6 crate://crates.io/windows_i686_gnu/0.53.1 crate://crates.io/windows_i686_gnullvm/0.52.6 crate://
 crates.io/windows_i686_gnullvm/0.53.1 crate://crates.io/windows_i686_msvc/0.52.6 crate://crates.io/windows_i686_msvc/0.53.1 crate://crates.io/windows_x86_64_gnu/0.52.6 crate://crates.io/windows_x86_64_gnu/0.53.1 crate://crates.io/windows_x86_64_gnullvm/0.52.6 crate://crates.io/windows_x86_64_gnullvm/0.53.1 crate://crates.io/windows_x86_64_msvc/0.52.6 crate://crates.io/windows_x86_64_msvc/0.53.1 crate://crates.io/winnow/1.0.3 crate://crates.io/winx/0.36.4 crate://crates.io/writeable/0.6.2 crate://crates.io/yoke/0.8.1 crate://crates.io/yoke-derive/0.8.1 crate://crates.io/zerocopy/0.8.63 crate://crates.io/zerocopy-derive/0.8.63 crate://crates.io/zerofrom/0.1.6 crate://crates.io/zerofrom-derive/0.1.6 crate://crates.io/zerotrie/0.2.3 crate://crates.io/zerovec/0.11.5 crate://crates.io/zerovec-derive/0.11.2 crate://crates.io/zlib-rs/0.6.9 crate://crates.io/zmij/1.0.21"
packages/x86-64-v3-poky-linux/python3-uv-build: PKGV changed from 0.13.13 [default] to 0.13.16 [default]
packages/x86-64-v3-poky-linux/python3-uv-build: PV changed from "0.13.13" to "0.13.16"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dbg: PKGV changed from 0.13.13 [default] to 0.13.16 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dbg: PV changed from "0.13.13" to "0.13.16"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dev: PKGV changed from 0.13.13 [default] to 0.13.16 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dev: PV changed from "0.13.13" to "0.13.16"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-doc: PKGV changed from 0.13.13 [default] to 0.13.16 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-doc: PV changed from "0.13.13" to "0.13.16"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-locale: PKGV changed from 0.13.13 [default] to 0.13.16 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-locale: PV changed from "0.13.13" to "0.13.16"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-src: PKGV changed from 0.13.13 [default] to 0.13.16 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-src: PV changed from "0.13.13" to "0.13.16"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-staticdev: PKGV changed from 0.13.13 [default] to 0.13.16 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-staticdev: PV changed from "0.13.13" to "0.13.16"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info -> /usr/lib/python3.15/site-packages/uv_build-0.13.16.dist-info, directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses -> /usr/lib/python3.15/site-packages/uv_build-0.13.16.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PKGV changed from 0.13.13 [default] to 0.13.16 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PKGSIZE changed from 3847870 to 3856062 (+0%)
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PV changed from "0.13.13" to "0.13.16"
Changes to packages/x86-64-v3-poky-linux/python3-uv-build (sysroot):
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info moved to /usr/lib/python3.15/site-packages/uv_build-0.13.16.dist-info

--===============2232129422966538487==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-uv-build-upgrade-0.13.13-0.13.16.patch"

RnJvbSA1MjdlMjQ2OGQyZDQ5MDNkMWRmM2E2NTZhYzhjYWYzYTg1NGFmMDhiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDU6NDM6NTEgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXV2LWJ1aWxkOiB1cGdyYWRlIDAuMTMuMTMgLT4gMC4xMy4xNgoKLS0tCiAuLi4vcHl0
aG9uL3B5dGhvbjMtdXYtYnVpbGQtY3JhdGVzLmluYyAgICAgICAgfCA4OCArKysrKysrKy0tLS0t
LS0tLS0tCiAuLi4wLjEzLjEzLmJiID0+IHB5dGhvbjMtdXYtYnVpbGRfMC4xMy4xNi5iYn0gfCAg
MiArLQogMiBmaWxlcyBjaGFuZ2VkLCAzOSBpbnNlcnRpb25zKCspLCA1MSBkZWxldGlvbnMoLSkK
IHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLXV2LWJ1aWxkXzAu
MTMuMTMuYmIgPT4gcHl0aG9uMy11di1idWlsZF8wLjEzLjE2LmJifSAoOTIlKQoKZGlmZiAtLWdp
dCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZC1jcmF0ZXMu
aW5jIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkLWNyYXRl
cy5pbmMKaW5kZXggNzA1ZDdjMTgzYy4uOTViMjg2Y2QxYSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkLWNyYXRlcy5pbmMKKysrIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkLWNyYXRlcy5pbmMKQEAg
LTExLDcgKzExLDcgQEAgU1JDX1VSSSArPSAiIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9hbnN0
eWxlLXF1ZXJ5LzEuMS41IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9hbnN0eWxlLXdpbmNvbi8z
LjAuMTEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2FueWhvdy8xLjAuMTA0IFwKLSAgICBjcmF0
ZTovL2NyYXRlcy5pby9hcmNoaXZlLXRyYWl0LzAuMC4xOCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vYXJjaGl2ZS10cmFpdC8wLjAuMjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2FyY3N0ci8x
LjIuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXJyYXl2ZWMvMC43LjggXAogICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL2FzdHJhbC1tYWlsLWhlYWRlcnMvMC4wLjEgXApAQCAtMjMsNyArMjMsNiBA
QCBTUkNfVVJJICs9ICIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2JhY2tvbi8xLjYuMCBcCiAg
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYmFzZTY0LzAuMjIuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vYmFzZTY0LzAuMjMuMSBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYml0ZmxhZ3MvMS4zLjIg
XAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2JpdGZsYWdzLzIuMTMuMiBcCiAgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vYmxvY2stYnVmZmVyLzAuMTAuNCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYmxv
Y2stYnVmZmVyLzAuMTIuMSBcCkBAIC00NiwxNCArNDUsMTEgQEAgU1JDX1VSSSArPSAiIFwKICAg
ICBjcmF0ZTovL2NyYXRlcy5pby9jb25zb2xlLzAuMTYuNiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vY3B1ZmVhdHVyZXMvMC4yLjE3IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9jcHVmZWF0dXJl
cy8wLjMuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY3JjMzJmYXN0LzEuNS4zIFwKKyAgICBj
cmF0ZTovL2NyYXRlcy5pby9jcmMzMmZhc3QvMS41LjUgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlv
L2NyeXB0by1jb21tb24vMC4xLjcgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2NyeXB0by1jb21t
b24vMC4yLjIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Nzdi8xLjQuMCBcCiAgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vY3N2LWNvcmUvMC4xLjEzIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9kZWZt
dC8xLjEuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vZGVmbXQtbWFjcm9zLzEuMS4wIFwKLSAg
ICBjcmF0ZTovL2NyYXRlcy5pby9kZWZtdC1wYXJzZXIvMS4wLjAgXAogICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL2RpZ2VzdC8wLjEwLjcgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2RpZ2VzdC8wLjEx
LjMgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Rpc3BsYXlkb2MvMC4yLjUgXApAQCAtNjksNyAr
NjUsNyBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Vycm5vLzAuMy4x
NCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vZmFzdHJhbmQvMi41LjAgXAogICAgIGNyYXRlOi8v
Y3JhdGVzLmlvL2ZpeGVkYml0c2V0LzAuNS43IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9mbGF0
ZTIvMS4xLjEwIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9mbGF0ZTIvMS4xLjExIFwKICAgICBj
cmF0ZTovL2NyYXRlcy5pby9mb2xkaGFzaC8wLjEuNSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
Zm9sZGhhc2gvMC4yLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Zvcm1fdXJsZW5jb2RlZC8x
LjIuMiBcCkBAIC0xMTIsOSArMTA4LDkgQEAgU1JDX1VSSSArPSAiIFwKICAgICBjcmF0ZTovL2Ny
YXRlcy5pby9pc190ZXJtaW5hbF9wb2x5ZmlsbC8xLjcwLjIgXAogICAgIGNyYXRlOi8vY3JhdGVz
LmlvL2l0ZXJ0b29scy8wLjE0LjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2l0b2EvMS4wLjE3
IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9qaWZmLzAuMi4zOCBcCi0gICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vamlmZi1jb3JlLzAuMS4wIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9qaWZmLXN0YXRp
Yy8wLjIuMzggXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2ppZmYvMC4yLjQzIFwKKyAgICBjcmF0
ZTovL2NyYXRlcy5pby9qaWZmLWNvcmUvMC4xLjggXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2pp
ZmYtc3RhdGljLzAuMi40MyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vanMtc3lzLzAuMy45MSBc
CiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vanVuY3Rpb24vMi4xLjAgXAogICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL2xhenlfc3RhdGljLzEuNS4wIFwKQEAgLTE1MCw4ICsxNDYsNiBAQCBTUkNfVVJJICs9
ICIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3BvcnRhYmxlLWF0b21pYy8xLjEzLjEgXAogICAg
IGNyYXRlOi8vY3JhdGVzLmlvL3BvcnRhYmxlLWF0b21pYy11dGlsLzAuMi42IFwKICAgICBjcmF0
ZTovL2NyYXRlcy5pby9wb3RlbnRpYWxfdXRmLzAuMS40IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5p
by9wcm9jLW1hY3JvLWVycm9yLWF0dHIyLzIuMC4wIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9w
cm9jLW1hY3JvLWVycm9yMi8yLjAuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHJvYy1tYWNy
bzIvMS4wLjEwNyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHRyX21ldGEvMC4zLjEgXAogICAg
IGNyYXRlOi8vY3JhdGVzLmlvL3B0cl9tZXRhX2Rlcml2ZS8wLjMuMSBcCkBAIC0xNjEsNyArMTU1
LDcgQEAgU1JDX1VSSSArPSAiIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9yZWRveF9zeXNjYWxs
LzAuNS4xNSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcmVmLWNhc3QvMS4wLjI3IFwKICAgICBj
cmF0ZTovL2NyYXRlcy5pby9yZWYtY2FzdC1pbXBsLzEuMC4yNyBcCi0gICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vcmVmbGluay1jb3B5LzAuMS4zMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcmVmbGlu
ay1jb3B5LzAuMS4zMyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcmVnZXgvMS4xMy4xIFwKICAg
ICBjcmF0ZTovL2NyYXRlcy5pby9yZWdleC1hdXRvbWF0YS8wLjQuMTggXAogICAgIGNyYXRlOi8v
Y3JhdGVzLmlvL3JlZ2V4LXN5bnRheC8wLjguMTEgXApAQCAtMTkzLDcgKzE4Nyw3IEBAIFNSQ19V
UkkgKz0gIiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2ltZHV0ZjgvMC4xLjUgXAogICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3NpbWlsYXIvMi43LjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Ns
YWIvMC40LjEyIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9zbWFsbHZlYy8xLjE2LjQgXAorICAg
IGNyYXRlOi8vY3JhdGVzLmlvL3NtYWxsdmVjLzEuMTYuNSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vc21hd2svMC4zLjIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NvY2tldDIvMC42LjMgXAog
ICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NwZHgvMC4xMy42IFwKQEAgLTIwMSwxNiArMTk1LDE2IEBA
IFNSQ19VUkkgKz0gIiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc3RyaXAtYW5zaS1lc2NhcGVz
LzAuMi4xIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zdHJzaW0vMC4xMS4xIFwKICAgICBjcmF0
ZTovL2NyYXRlcy5pby9zeW4vMi4wLjExOCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc3luLzMu
MC45IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9zeW4vMy4wLjEwIFwKICAgICBjcmF0ZTovL2Ny
YXRlcy5pby9zeW5zdHJ1Y3R1cmUvMC4xMy4yIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby90YXIt
Y29kZWMvMC4wLjE4IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby90YXItZnJhbWluZy8wLjAuMTgg
XAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rhci1jb2RlYy8wLjAuMjEgXAorICAgIGNyYXRlOi8v
Y3JhdGVzLmlvL3Rhci1mcmFtaW5nLzAuMC4yMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGVt
cC1lbnYvMC4zLjYgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RlbXBmaWxlLzMuMjcuMCBcCiAg
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGVybWluYWxfc2l6ZS8wLjQuNCBcCi0gICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vdGVzdC1jYXNlLzMuNC4wIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby90ZXN0LWNh
c2UtY29yZS8zLjQuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGVzdC1jYXNlLW1hY3Jvcy8z
LjQuMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGVzdC1jYXNlLzMuNC4xIFwKKyAgICBjcmF0
ZTovL2NyYXRlcy5pby90ZXN0LWNhc2UtY29yZS8zLjQuMSBcCisgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vdGVzdC1jYXNlLW1hY3Jvcy8zLjQuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGV4dHdy
YXAvMC4xNi40IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby90aGlzZXJyb3IvMi4wLjIxIFwKICAg
ICBjcmF0ZTovL2NyYXRlcy5pby90aGlzZXJyb3ItaW1wbC8yLjAuMjEgXApAQCAtMjIxLDExICsy
MTUsMTEgQEAgU1JDX1VSSSArPSAiIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby90b2tpby8xLjU0
LjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rva2lvLW1hY3Jvcy8yLjcuMCBcCiAgICAgY3Jh
dGU6Ly9jcmF0ZXMuaW8vdG9raW8tc3RyZWFtLzAuMS4xOSBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vdG9tbC8xLjEuOCtzcGVjLTEuMS4wIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby90b21sLzEu
Mi4xK3NwZWMtMS4xLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RvbWxfZGF0ZXRpbWUvMS4x
LjMrc3BlYy0xLjEuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9tbF9lZGl0LzAuMjUuMTcr
c3BlYy0xLjEuMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9tbF9lZGl0LzAuMjUuMTkrc3Bl
Yy0xLjEuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9tbF9wYXJzZXIvMS4xLjUrc3BlYy0x
LjEuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9tbF93cml0ZXIvMS4xLjMrc3BlYy0xLjEu
MCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9tbF93cml0ZXIvMS4yLjArc3BlYy0xLjEuMCBc
CiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdHJhY2luZy8wLjEuNDQgXAogICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL3RyYWNpbmctYXR0cmlidXRlcy8wLjEuMzEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlv
L3RyYWNpbmctY29yZS8wLjEuMzYgXApAQCAtMjQxLDcgKzIzNSw3IEBAIFNSQ19VUkkgKz0gIiBc
CiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdXJsLzIuNS44IFwKICAgICBjcmF0ZTovL2NyYXRlcy5p
by91dGY4X2l0ZXIvMS4wLjQgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3V0ZjhwYXJzZS8wLjIu
MiBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdXVpZC8xLjI5LjAgXAorICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL3V1aWQvMS4yOS4yIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby92YWx1YWJsZS8wLjEu
MSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdmVyc2lvbl9jaGVjay8wLjkuNSBcCiAgICAgY3Jh
dGU6Ly9jcmF0ZXMuaW8vdnRlLzAuMTQuMSBcCkBAIC0yOTcsNyArMjkxLDcgQEAgU1JDX1VSSSAr
PSAiIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby96ZXJvdHJpZS8wLjIuMyBcCiAgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vemVyb3ZlYy8wLjExLjUgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3plcm92
ZWMtZGVyaXZlLzAuMTEuMiBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vemxpYi1ycy8wLjYuMyBc
CisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vemxpYi1ycy8wLjYuOSBcCiAgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vem1pai8xLjAuMjEgXAogIgogCkBAIC0zMTAsNyArMzA0LDcgQEAgU1JDX1VSSVthbnN0
eWxlLXBhcnNlLTEuMC4wLnNoYTI1NnN1bV0gPSAiNTJjZTdmMzhiMjQyMzE5ZjdjYWJhYTY4MTMw
NTU0NjcwNjNlY2QKIFNSQ19VUklbYW5zdHlsZS1xdWVyeS0xLjEuNS5zaGEyNTZzdW1dID0gIjQw
YzQ4ZjcyZmQ1M2NkMjg5MTA0ZmM2NDA5OWFiY2E3M2RiNDE2NmFkODZlYTBiNDM0MWFiZTY1YWY4
M2RhZGMiCiBTUkNfVVJJW2Fuc3R5bGUtd2luY29uLTMuMC4xMS5zaGEyNTZzdW1dID0gIjI5MWU2
YTI1MGZmODZjZDRhODIwMTEyZmI4ODk4ODA4YTM2NmQ4ZjlmNThjZTE2ZDFmNTM4MzUzYWQ1NTc0
N2QiCiBTUkNfVVJJW2FueWhvdy0xLjAuMTA0LnNoYTI1NnN1bV0gPSAiMzMwYTVlZDA3ZmE1NGU0
NzAyYzlkNmM0MTc0Zjc0NDI3ZmMwZWY2ZTIxNGJiZDY3N2FlNTBhNTA5OTk0NjQ3MCIKLVNSQ19V
UklbYXJjaGl2ZS10cmFpdC0wLjAuMTguc2hhMjU2c3VtXSA9ICI1M2Y1MGZjYmM0MDc5ZGI5OTlk
YTAzZTEwZjRmMWFhMjY2MWQ3N2RlNzhiNDllODE2NTczMTA3ZDdkMjM1NGVlIgorU1JDX1VSSVth
cmNoaXZlLXRyYWl0LTAuMC4yMS5zaGEyNTZzdW1dID0gImI0ZDY4NGEzY2NkZTcyNmZjN2FlNzRm
NmEwZmNmZGM4MzJiNmU1MWQxN2UyNTBkYWUxZWMyODk4ZWExNzE1M2MiCiBTUkNfVVJJW2FyY3N0
ci0xLjIuMC5zaGEyNTZzdW1dID0gIjAzOTE4YzNkYmQ3NzAxYTg1YzZiOTg4NzczMmUyOTIxMTc1
ZjI2YzM1MGI0NTYzODQxZDA5NThjMjFkNTdlNmQiCiBTUkNfVVJJW2FycmF5dmVjLTAuNy44LnNo
YTI1NnN1bV0gPSAiZDNmYjY3YTZlMDhhY2YyNGZkZWNjYmFjMmNiNmFjNDMwNTgyNWJkMWYxMTc0
NjJlMGU2ZjJmMTkzMzQ1YWQ1NiIKIFNSQ19VUklbYXN0cmFsLW1haWwtaGVhZGVycy0wLjAuMS5z
aGEyNTZzdW1dID0gImRjMDE5ZWNjYTgyY2ZjOTFmZmEzMWFiNGZmZTcwNWFhYTcwNjM5OTg0MGE3
MTUyOTI2YjdlZWU3MzZkYTQxMGEiCkBAIC0zMjIsNyArMzE2LDYgQEAgU1JDX1VSSVthdXRvY2Zn
LTEuNS4wLnNoYTI1NnN1bV0gPSAiYzA4NjA2ZjhjM2NiZjRjZTZlYzhlMjhmYjAwMTRhMmMwODY3
MDhmZTk1NGUKIFNSQ19VUklbYmFja29uLTEuNi4wLnNoYTI1NnN1bV0gPSAiY2ZmYjBlOTMxODc1
YjY2NmZjNGZjYjIwZmVlNTJlOWJiZDFlZjgzNmZkOWU5ZTA0ZWMyMTU1NWY5Zjg1ZjdlZiIKIFNS
Q19VUklbYmFzZTY0LTAuMjIuMS5zaGEyNTZzdW1dID0gIjcyYjMyNTRmMTYyNTFhODM4MWFhMTJl
NDBlM2M0ZDJmMDE5OWY4YzY1MDhmYmVjYjlkOTFmNTc1ZTBmYmI4YzYiCiBTUkNfVVJJW2Jhc2U2
NC0wLjIzLjEuc2hhMjU2c3VtXSA9ICJhYzA3Y2RlY2Y5OTA1MWQ5YTUyMzhiODBmMzVhZjMyY2Rl
YmE1YjMzNmU1NWQ5NTdiMzE4YjUwMTM3ZTE4ZGE1IgotU1JDX1VSSVtiaXRmbGFncy0xLjMuMi5z
aGEyNTZzdW1dID0gImJlZjM4ZDQ1MTYzYzJmMWRkZTA5NGE3ZGZkMzNjY2Y1OTVjOTI5MDVjOGY4
ZjRmZGMxOGQwNmZiMTAzNzcxOGEiCiBTUkNfVVJJW2JpdGZsYWdzLTIuMTMuMi5zaGEyNTZzdW1d
ID0gIjNkZWQ0MDU3YzI1OGJhMTk5ZTJkMjYzODZkM2FmMzc4MDk1N2VjYWVlNmM0ZWY0MDQxYzZi
NGI4Yjk3YzBiMDYiCiBTUkNfVVJJW2Jsb2NrLWJ1ZmZlci0wLjEwLjQuc2hhMjU2c3VtXSA9ICIz
MDc4Yzc2MjliNjJkM2YwNDM5NTE3ZmEzOTQ5OTZhY2FjYzVjYmM5MWM1YTIwZDhjNjU4ZTc3YWJk
NTAzYTcxIgogU1JDX1VSSVtibG9jay1idWZmZXItMC4xMi4xLnNoYTI1NnN1bV0gPSAiZDJmNmM3
ZGJlOTVhNmVkNjdhZDlmMThlNTdkYWY5M2EyZjAzNGM1MjRiOTlmZDJiNzZkMThmZGZlYjY2NjBh
YSIKQEAgLTM0NSwxNCArMzM4LDExIEBAIFNSQ19VUklbY29tcHJlc3Npb24tY29yZS0wLjQuMzMu
c2hhMjU2c3VtXSA9ICI2ZThjY2M0ZWE5ZjZhY2MzMmQxMDJjMGY2ZDQ3MWQxMWQ5CiBTUkNfVVJJ
W2NvbnNvbGUtMC4xNi42LnNoYTI1NnN1bV0gPSAiZTk2YTQ5NTY3NzRjMTNjMTI2YThiNWFmNGRh
YTc5Mzg0ZjRkODI2NTM0Yzk1YTAyZDc2YWZiMzllMmFiNjRlMyIKIFNSQ19VUklbY3B1ZmVhdHVy
ZXMtMC4yLjE3LnNoYTI1NnN1bV0gPSAiNTllZDU4MzhlZWJiMjZhMmJiMmU1OGY2ZDViNTMxNjk4
OWFlOWQwOGJhYjEwZTBlNmQxMDNlNjU2ZDFiMDI4MCIKIFNSQ19VUklbY3B1ZmVhdHVyZXMtMC4z
LjAuc2hhMjU2c3VtXSA9ICI4YjJhNDEzOTNmNjZmMTZiMDgyM2JiNzkwOTRkNTRhYzVmYmQzNGFi
MjkyZGRhZmI5YTA0NTZhYzlmODdkMjAxIgotU1JDX1VSSVtjcmMzMmZhc3QtMS41LjMuc2hhMjU2
c3VtXSA9ICIwYmExMDZlODQ0MDQ1ZGRjMDJjMjA3NjhhYzRiMGI3Y2I0NWYyY2MyZWNiZDgzM2Fj
OWY1ZGFjYjE4M2MyMDU1IgorU1JDX1VSSVtjcmMzMmZhc3QtMS41LjUuc2hhMjU2c3VtXSA9ICIy
YjkyOWRkMmExMzU3NzFmNDBhZmFiZDEwNzNmODVlZWQ1OWM4MDBiN2M2MTkwMWU1YzI1NDI3MDQ5
N2RhZDY0IgogU1JDX1VSSVtjcnlwdG8tY29tbW9uLTAuMS43LnNoYTI1NnN1bV0gPSAiNzhjODI5
MjA1NWQxYzFkZjBjY2U1ZDE4MDM5M2RjOGNjZTBhYmVjMGE3MTAyYWRiNmM3YjFlZWY2MDE2ZDYw
YSIKIFNSQ19VUklbY3J5cHRvLWNvbW1vbi0wLjIuMi5zaGEyNTZzdW1dID0gImNlNmU0Yzk2MWQ2
Y2Q2YzlhODZkYjQxODM4NzQyNWU4YmRlYWYwNWIzYzhiYzE0MTFlNmRjYTRjMjUyZjE0NTMiCiBT
UkNfVVJJW2Nzdi0xLjQuMC5zaGEyNTZzdW1dID0gIjUyY2Q5ZDY4Y2Y3ZWZjNmRkZmFhZWU0MmU3
Mjg4ZDNhOTlkNjEzZDRiNTBmNzZjZTk4MjdhZTBjNmUxNGY5MzgiCiBTUkNfVVJJW2Nzdi1jb3Jl
LTAuMS4xMy5zaGEyNTZzdW1dID0gIjcwNGEzYzI2OTk2YTgwNDcxMTg5MjY1ODE0ZGJjMmMyNTc1
OThiOTZiOGE3ZmVhZTJkMzFhY2U2NDZiYjk3ODIiCi1TUkNfVVJJW2RlZm10LTEuMS4wLnNoYTI1
NnN1bV0gPSAiYTZlNTI0NTA2NDkwYTE5NTNkMjM3Y2I4N2IxY2ZjMWU0NmY4OGMxOGYxMGEyMmRm
ZTBmNTA3ZGM2YmZjN2Y3ZiIKLVNSQ19VUklbZGVmbXQtbWFjcm9zLTEuMS4wLnNoYTI1NnN1bV0g
PSAiZjBhMjc3NzBlOWM4ZjcxOWE3OWQ4YjYzODI4MWY0ZDgyOGY3N2Q4ZmQ2MWUwYmQ5NDQ1MWI5
Yjg1ZTU3NmEwYiIKLVNSQ19VUklbZGVmbXQtcGFyc2VyLTEuMC4wLnNoYTI1NnN1bV0gPSAiMTBk
NjAzMzRiM2IyZTdjOWQ5MWVmODE1MGFiZmI2ZmE0YzFjMzllYmJjZjRhODFjMmUzNDZhYWQ5Mzlm
ZWUzZSIKIFNSQ19VUklbZGlnZXN0LTAuMTAuNy5zaGEyNTZzdW1dID0gIjllZDlhMjgxZjdiYzli
NzU3NmU2MTQ2OGJhNjE1YTY2YTVjOGNmZGZmNDI0MjBhNzBhYTgyNzAxYTNiMWUyOTIiCiBTUkNf
VVJJW2RpZ2VzdC0wLjExLjMuc2hhMjU2c3VtXSA9ICJmMWRkNmRiYjU4NDE5Mzc5NDA3ODE4NjZm
YTEyODFhMWZmN2JkM2JmODI3MDkxNDQwODc5Zjk5OTQ5ODNkNWMyIgogU1JDX1VSSVtkaXNwbGF5
ZG9jLTAuMi41LnNoYTI1NnN1bV0gPSAiOTczNjljYmJjMDQxYmMzNjY5NDliYzc0ZDM0NjU4ZDZj
ZGE1NjIxMDM5NzMxYzYzMTA1MjE4OTJhM2EyMGFlMCIKQEAgLTM2OCw3ICszNTgsNyBAQCBTUkNf
VVJJW2VxdWl2YWxlbnQtMS4wLjIuc2hhMjU2c3VtXSA9ICI4NzdhNGFjZTg3MTNiMGJjZjJhNGU3
ZWVjODI1MjljMDI5ZjFkMDYxOQogU1JDX1VSSVtlcnJuby0wLjMuMTQuc2hhMjU2c3VtXSA9ICIz
OWNhYjcxNjE3YWUwZDYzZjUxYTM2ZDY5Zjg2NjM5MTczNWI1MTY5MWRiZGE2M2NmNmY5NmQwNDJi
NjNlZmViIgogU1JDX1VSSVtmYXN0cmFuZC0yLjUuMC5zaGEyNTZzdW1dID0gImRhN2M2MmNlYWUy
MDdkZDM3ZWE1Yjg0NWRhNmEwNjk2Yzc5OWY4NWU5N2RhMWFiNWI3OTEwYmUzYzFjODAyMjMiCiBT
UkNfVVJJW2ZpeGVkYml0c2V0LTAuNS43LnNoYTI1NnN1bV0gPSAiMWQ2NzRlODEzOTFkMWUxYWI2
ODFhMjhkOTlkZjA3OTI3YzZkNGFhNWIwMjdkN2RhMTZiYTMyZDFkMjFlY2Q5OSIKLVNSQ19VUklb
ZmxhdGUyLTEuMS4xMC5zaGEyNTZzdW1dID0gIjZlNjM0ZTJlMGViYWMxZWUwMzQwMjBkYTFjYTU4
MmUxN2ZmZTRlMGY1ZTk4NTgyMzcyMWUxNjg5MjgxMzZkY2IiCitTUkNfVVJJW2ZsYXRlMi0xLjEu
MTEuc2hhMjU2c3VtXSA9ICI2MjZkNDkyODMyNmI2NDZlNzBmNjVlZDM2ZmM3Y2Y5ZjIwNmJkYjY4
YTAwMTllZTdjNmI0NzA5ZGE0ZTA4NGM0IgogU1JDX1VSSVtmb2xkaGFzaC0wLjEuNS5zaGEyNTZz
dW1dID0gImQ5YzRmNWRhYzVlMTVjMjRlYjk5OWMyNjE4MWE2Y2E0MGIzOWZlOTQ2Y2JlNGMyNjNj
NzIwOTQ2N2JjODNhZjIiCiBTUkNfVVJJW2ZvbGRoYXNoLTAuMi4wLnNoYTI1NnN1bV0gPSAiNzdj
ZTI0Y2I1ODIyOGZiYjhhYTA0MTQyNWJiMTA1MDg1MGFjMTkxNzc2ODZlYTZlMGY0MWE3MDQxNmY1
NmZkYiIKIFNSQ19VUklbZm9ybV91cmxlbmNvZGVkLTEuMi4yLnNoYTI1NnN1bV0gPSAiY2I0Y2Iy
NDUwMzg1MTZmNWY4NTI3Nzg3NWNkYWE0ZjdkMmM5YTBmYTA0NjhkZTA2ZWQxOTAxNjNiMTU4MWZj
ZiIKQEAgLTQxMSw5ICs0MDEsOSBAQCBTUkNfVVJJW2lwbmV0LTIuMTIuMC5zaGEyNTZzdW1dID0g
ImQ5OGY2ZmVkMWZkZTNmOGMyMWJjNDBhMWFiYjg4ZGQ3NWU2NzkyNGY5Y2ZmYwogU1JDX1VSSVtp
c190ZXJtaW5hbF9wb2x5ZmlsbC0xLjcwLjIuc2hhMjU2c3VtXSA9ICJhNmNiMTM4YmI3OWExNDZj
MWJkNDYwMDA1NjIzZTE0MmVmMDE4MWUzZDAyMTljYjQ5M2UwMmY3ZDA4YTM1Njk1IgogU1JDX1VS
SVtpdGVydG9vbHMtMC4xNC4wLnNoYTI1NnN1bV0gPSAiMmIxOTJjNzgyMDM3ZmFkZDljZmE3NTU0
ODMxMDQ4OGFhYmRiZjNkMmRhNzM4ODViMzFiZDBhYmQwMzM1MTI4NSIKIFNSQ19VUklbaXRvYS0x
LjAuMTcuc2hhMjU2c3VtXSA9ICI5MmVjYzY2MTgxODFkZWYwNDU3MzkyY2NkMGVlNTExOThlMDY1
ZTAxNmQxZDUyN2E3YWMxYjZkYzdjMWYwOWQyIgotU1JDX1VSSVtqaWZmLTAuMi4zOC5zaGEyNTZz
dW1dID0gImIyYjAwNTcxNWRjYmViMDA4OWEzYzBkYWI5OWYyZmYxY2MzYjI1MjUzMjM1NTI3MDNk
NjQ4NTg1ZDM0MmEzODMiCi1TUkNfVVJJW2ppZmYtY29yZS0wLjEuMC5zaGEyNTZzdW1dID0gIjdm
ZWNhODg0MzllZmU1M2RhMzc1NDUwMGMxODUxZGVkZjNjYjM2YzUyNGRkNWNmODIyNWNjMDc5NGRl
OTVkMDkiCi1TUkNfVVJJW2ppZmYtc3RhdGljLTAuMi4zOC5zaGEyNTZzdW1dID0gIjJjYzk4MTcy
NTNjZjdjN2VlNDY4NDQ1MWJkMzI3ZTg4ZDZmMzY1ODAxNGU1NGEyOTE5ODYyNTU5MDY1MDY5NWMi
CitTUkNfVVJJW2ppZmYtMC4yLjQzLnNoYTI1NnN1bV0gPSAiMjY2OTk5MDVjYzc5NWEyM2UzOTQ5
NTg1Y2M3YmEzZWU4YWRlMDkwODcyYTI3ZTQzMTYzMDRhNzc3Mjk3ODk0YSIKK1NSQ19VUklbamlm
Zi1jb3JlLTAuMS44LnNoYTI1NnN1bV0gPSAiZTU5OWI4MDI5MmU1OTcwMTliOGIzZTM5MmRlM2Y0
YmVhMjk1OWRkZmI4YzdkZmY2MGUwMzVlOWUzMTFhMmMxYiIKK1NSQ19VUklbamlmZi1zdGF0aWMt
MC4yLjQzLnNoYTI1NnN1bV0gPSAiNGI0ZmY0OWIyODg3MTkwYzc2MGI4NjIwN2I1NWNkY2FhYmJk
ZWNhZjdhMDY2MGQ2OGFhMmVkNmY2NTJhYmYwYSIKIFNSQ19VUklbanMtc3lzLTAuMy45MS5zaGEy
NTZzdW1dID0gImI0OTcxNWI3MDczZjM4NWJhNGJjNTI4ZTU3NDdkMDJlNjZjYjM5YzYxNDZlZmI2
NmI3ODFmMTMxZjBmYjM5OWMiCiBTUkNfVVJJW2p1bmN0aW9uLTIuMS4wLnNoYTI1NnN1bV0gPSAi
Y2RlNDhmMzY1MzBjYmQ5MWI2NWYwNTAxMDFlNmMwNTZkNmViNzQzY2VhMmE4ZjBmMTliZWVmNjlj
Njc0MmZmOCIKIFNSQ19VUklbbGF6eV9zdGF0aWMtMS41LjAuc2hhMjU2c3VtXSA9ICJiYmQyYmNi
NGM5NjNmMmRkYWUwNmEyZWZjN2U5ZjM1OTEzMTI0NzNjNTBjNjY4NWUxZjI5ODA2ODMxNmU2NmZl
IgpAQCAtNDQ5LDggKzQzOSw2IEBAIFNSQ19VUklbcGluLXByb2plY3QtbGl0ZS0wLjIuMTcuc2hh
MjU2c3VtXSA9ICJhODkzMjJkZjllYmUxYzE1NzhkNjg5YzkyMzE4ZTA3MDk2CiBTUkNfVVJJW3Bv
cnRhYmxlLWF0b21pYy0xLjEzLjEuc2hhMjU2c3VtXSA9ICJjMzNhOTQ3MTg5NmYxYzY5Y2VjZWY4
ZDIwY2JlMmY3YWNjZDEyNTI3Y2U2MDg0NWZmNDRjMTUzYmIyYTIxYjQ5IgogU1JDX1VSSVtwb3J0
YWJsZS1hdG9taWMtdXRpbC0wLjIuNi5zaGEyNTZzdW1dID0gIjA5MTM5N2JlNjFhMDFkNGJlNThl
Nzg0MTU5NWJkNGJmZWRiMTVmMWNkNTQ5NzdkNzliODI3MWU5NGVkNzk5YTMiCiBTUkNfVVJJW3Bv
dGVudGlhbF91dGYtMC4xLjQuc2hhMjU2c3VtXSA9ICJiNzM5NDk0MzJmNWUyYTA5NjU3MDAzYzI1
YmNhNWUxOWEwZTljODRmODA1OGNhMzc0ZjQ5ZTBlYmU2MDVhZjc3IgotU1JDX1VSSVtwcm9jLW1h
Y3JvLWVycm9yLWF0dHIyLTIuMC4wLnNoYTI1NnN1bV0gPSAiOTZkZTQyZGYzNmJiOWJiYTU1NDJm
ZTlmMWEwNTRiOGNjODdlMTcyNzU5YTE4NjhhYTA1YzFmM2FjYzg5ZGZjNSIKLVNSQ19VUklbcHJv
Yy1tYWNyby1lcnJvcjItMi4wLjEuc2hhMjU2c3VtXSA9ICIxMWVjMDVjNTJiZTBhMDdiMDgwNjFm
N2RkMDAzZTdkNzA5MmUwNDcyYmM3MzFiNGFmN2JiMWVmODc2MTA5ODAyIgogU1JDX1VSSVtwcm9j
LW1hY3JvMi0xLjAuMTA3LnNoYTI1NnN1bV0gPSAiOTg1ZTdlYzliYjc0NWU2Y2U2NTM1YjU0NGQ4
NGQ2Y2Q2ZjdhZDhiZDcxMWMzOTg5MzhhZTk4M2I5MWE3NjZkOSIKIFNSQ19VUklbcHRyX21ldGEt
MC4zLjEuc2hhMjU2c3VtXSA9ICIwYjlhMGNmOTVhMTE5NmFmNjFkNGYxY2JkYWI5NjcxNzk1MTZk
OWE0YTQzMTJhZjFmMzE5NDhmOGY2MjI0YTc5IgogU1JDX1VSSVtwdHJfbWV0YV9kZXJpdmUtMC4z
LjEuc2hhMjU2c3VtXSA9ICI3MzQ3ODY3ZDBhN2UxMjA4ZDkzYjQ2NzY3YmU4M2UyYjhmOTc4YzNk
YWQzNWY3NzVhYzhkODg0NzU1MWQ2ZmUxIgpAQCAtNDYwLDcgKzQ0OCw3IEBAIFNSQ19VUklbcmFu
Y29yLTAuMS4xLnNoYTI1NnN1bV0gPSAiYTA2M2VhNzIzODE1MjdjMmEwNTYxZGE5YzgwMDAwZWY4
MjJiZGQ3YzMyNDFiCiBTUkNfVVJJW3JlZG94X3N5c2NhbGwtMC41LjE1LnNoYTI1NnN1bV0gPSAi
N2U4YWYwZGRlMDk0MDA2MDExZTZhNzQwZDQ4NzkzMTk0Mzk0ODk4MTNiZDBiY2RjN2Q4MjFiZWFl
ZWZmNDhlYyIKIFNSQ19VUklbcmVmLWNhc3QtMS4wLjI3LnNoYTI1NnN1bV0gPSAiN2U0NDBmYjRl
NGI0MTQ3Mjk1MzM4ZWZiNzYwMDFhYjllNGVmYzBlNTgzOWRmMmM0N2ZjNWFjMjM4MWQzNjVjMyIK
IFNSQ19VUklbcmVmLWNhc3QtaW1wbC0xLjAuMjcuc2hhMjU2c3VtXSA9ICI5MmVjZDg5NjRmODQ1
MzcyMTY5OWExZWQ3MjAzN2IwZGI0OWNlMmY1YTUxMzg0ODZlZTg5YmVkNmY2N2NkZjNhIgotU1JD
X1VSSVtyZWZsaW5rLWNvcHktMC4xLjMwLnNoYTI1NnN1bV0gPSAiZDlkZDdhYjRhZjAzNjNkNWNj
ZmQyODM4ZDc4MmEyODE5NmNmMzJhNWNjMmU0ZmUzYzVkYzgzZjJiZTU4OGI4YiIKK1NSQ19VUklb
cmVmbGluay1jb3B5LTAuMS4zMy5zaGEyNTZzdW1dID0gIjIwZDIzYjYxNTczZTRlOTZhNDhlMzE5
NjMyN2VlZGM0ZDUwZTMwYmExZWExZWFlM2YwODE4N2I0NDU0MmU2NDIiCiBTUkNfVVJJW3JlZ2V4
LTEuMTMuMS5zaGEyNTZzdW1dID0gImYwMjAyMzdiNmM4ZWVkOTNkYjJlMmNiNTNjMDBjNjBhOGUx
YmM3M2RhN2QwNzMxOTlhMTE4MDQwMTQ1MDIxOGQiCiBTUkNfVVJJW3JlZ2V4LWF1dG9tYXRhLTAu
NC4xOC5zaGEyNTZzdW1dID0gImFkODU1M2I5YjI2NDEzMjUxY2JmMzBlNjIwNTk1YzdhNDFiMzg4
N2YwM2RhMDQ1NzljMGU2YjBkNmEwNmI0YjIiCiBTUkNfVVJJW3JlZ2V4LXN5bnRheC0wLjguMTEu
c2hhMjU2c3VtXSA9ICJkNmY2ZmY5YTM3ODQ4NWIyOThhNTI4NjY1NmRhNjY1YmE3NDQxM2QzNmRi
MDk3OTYzMzI3NWQyZTcwODE0NWQ0IgpAQCAtNDkyLDcgKzQ4MCw3IEBAIFNSQ19VUklbc2ltZC1h
ZGxlcjMyLTAuMy44LnNoYTI1NnN1bV0gPSAiZTMyMGE2YzVhZDMxZDI3MWFkNTIzZGNmM2FkMTNl
Mjc2N2FkOGIxCiBTUkNfVVJJW3NpbWR1dGY4LTAuMS41LnNoYTI1NnN1bV0gPSAiZTNhOWZlMzRl
M2U3YTUwMzE2MDYwMzUxZjM3MTg3YTNmNTQ2YmNlOTU0OTYxNTY3NTRiNjAxYTVmYTcxYjc2ZSIK
IFNSQ19VUklbc2ltaWxhci0yLjcuMC5zaGEyNTZzdW1dID0gImJiYmI1ZDk2NTkxNDE2NDZhZTY0
N2I0MmZlMDk0ZGFmNmM2MTkyZDE2MjA4NzBiNDQ5ZDk1NTdmNzQ4YjJkYWEiCiBTUkNfVVJJW3Ns
YWItMC40LjEyLnNoYTI1NnN1bV0gPSAiMGM3OTBkZTIzMTI0ZjlhYjQ0NTQ0ZDdhYzA1ZDYwNDQw
YWRjNTg2NDc5Y2U1MDFjMWQ2ZDdkYTNjZDhjOWNmNSIKLVNSQ19VUklbc21hbGx2ZWMtMS4xNi40
LnNoYTI1NnN1bV0gPSAiZDBkNWQ0YjE5ODFiOGJiYmI3YWVkMjA0Y2FlNTcyNmQ2ODNkNWQ2YWM3
ZTc0ZWM1NDEyMmVhMjhmMzE1ZTdjOCIKK1NSQ19VUklbc21hbGx2ZWMtMS4xNi41LnNoYTI1NnN1
bV0gPSAiMTQ5MzA5NDk4YTVmNzMzNGIxMmRkYWUwY2FkOGFiYTgxY2U3ODVmZTkxNzU1MDY4ODY3
ZTAxN2NmOThmZWU0NiIKIFNSQ19VUklbc21hd2stMC4zLjIuc2hhMjU2c3VtXSA9ICJiN2MzODhj
MWI1ZTkzNzU2ZDBjNzQwOTY1YzQxZTg4MjJmODY2NjIxZDQxYWNiZGY2MzM2YTZhMTY4Zjg4NDBj
IgogU1JDX1VSSVtzb2NrZXQyLTAuNi4zLnNoYTI1NnN1bV0gPSAiM2E3NjZlMTExMDc4OGMzNmY0
ZmExYzJiNzFiMzg3YTc4MTVhYTY1Zjg4Y2UwMjI5ODQxODI2NjMzZDkzNzIzZSIKIFNSQ19VUklb
c3BkeC0wLjEzLjYuc2hhMjU2c3VtXSA9ICI2NDZjNWEzNjdkYTkxNGUzYmFiY2I5Y2Q4ZTkxYzM3
Y2NhYWM0MjMyNWI4Zjg2ZjAzNjUxM2FkMTAzZjJhNzE2IgpAQCAtNTAwLDE2ICs0ODgsMTYgQEAg
U1JDX1VSSVtzdGFibGVfZGVyZWZfdHJhaXQtMS4yLjEuc2hhMjU2c3VtXSA9ICI2Y2UyYmU4ZGMy
NTQ1NWUxZjkxZGY3MWJmYTEyYWQzN2QKIFNSQ19VUklbc3RyaXAtYW5zaS1lc2NhcGVzLTAuMi4x
LnNoYTI1NnN1bV0gPSAiMmE4ZjgwMzhlN2U3OTY5YWJiM2YxYjdjMmE4MTEyMjVlOTI5NmRhMjA4
NTM5ZTBmNzljNTI1MWQ2Y2FjMDAyNSIKIFNSQ19VUklbc3Ryc2ltLTAuMTEuMS5zaGEyNTZzdW1d
ID0gIjdkYThiNTczNjg0NWQ5ZjJmY2I4MzdlYTVkOWUyNjI4NTY0YjNiMDQzYTcwOTQ4YTNmMGI3
Nzg4MzhjNWZiNGYiCiBTUkNfVVJJW3N5bi0yLjAuMTE4LnNoYTI1NnN1bV0gPSAiMWI5YWU1N2Y5
MDQyMTNlYmI2NDljZTY4OTViOGE2NmM2NmYwMjAzYjkzMTk3MThmNjlhNTYxMmEwNjViMTQyMiIK
LVNSQ19VUklbc3luLTMuMC45LnNoYTI1NnN1bV0gPSAiZDc4YzhkZWU0YzdiZjBlMTQ2NzMwOTcy
NTZmZWQ2MTQyY2U5ZDNiODVhNDA4MTg5ZDA3NDgyNDQyMTQ1ODIzYiIKK1NSQ19VUklbc3luLTMu
MC4xMC5zaGEyNTZzdW1dID0gIjRhZTljY2JlYTNhN2IwYjA5NDQzMDM2NDkwYzhmMzRhOGIxYjc2
MGZkMzQ1ZTVjMGRhZTBhYWM3MThmYWVhNzkiCiBTUkNfVVJJW3N5bnN0cnVjdHVyZS0wLjEzLjIu
c2hhMjU2c3VtXSA9ICI3MjhhNzBmM2RiYWY1YmFiN2YwYzRiMWFjOGQ3YWU1ZWE2MGE0YjU1NDlj
OGE1OTE0MzYxYzk5MTQ3YTcwOWQyIgotU1JDX1VSSVt0YXItY29kZWMtMC4wLjE4LnNoYTI1NnN1
bV0gPSAiNTdlNDlmNjVmYmEzZDU3MGU2OGVmODEzMGEwOWVkNTUzZTZhYjg4ZDI1OTY0ODhlMGE2
ZDhlMmZiMGZjNjc5ZiIKLVNSQ19VUklbdGFyLWZyYW1pbmctMC4wLjE4LnNoYTI1NnN1bV0gPSAi
MzNlNzQ1NmI2YWRjMTczMjc0MDViMmM2OGE4NzI1YjEyOWNlNGM1NDBmMDRjZmE1NmE0YmE2OWEw
NDI2ODU2NiIKK1NSQ19VUklbdGFyLWNvZGVjLTAuMC4yMS5zaGEyNTZzdW1dID0gIjgzOTUxNjA4
MzRjMTdiOTNhZjdhNDdhNDBjYmMwNzhhNmQxNjA0M2U0NjQ5ZDYwOTJmMTQ4NjM5M2M2NWQ1MzUi
CitTUkNfVVJJW3Rhci1mcmFtaW5nLTAuMC4yMS5zaGEyNTZzdW1dID0gIjc1N2U3MWYzZmRmZWM4
YjhlNDBkNGVlN2MxNzliMjJkYmZhY2M2ZWIxYTViNWIyZjYxODYxMzQ1N2UxMDVkYWMiCiBTUkNf
VVJJW3RlbXAtZW52LTAuMy42LnNoYTI1NnN1bV0gPSAiOTYzNzQ4NTUwNjhmNDc0MDJjMzEyMWM2
ZWVkODhkMjljYjFkZThmM2FiMjcwOTBlMjczZTQyMGJkYWJjZjA1MCIKIFNSQ19VUklbdGVtcGZp
bGUtMy4yNy4wLnNoYTI1NnN1bV0gPSAiMzI0OTdlOWE0YzdiMzg1MzJlZmNkZWJlZWY4Nzk3MDdh
YTlmNzk0Mjk2YTRmMDI0NGY2ZjY5ZTliYzg1NzRiZCIKIFNSQ19VUklbdGVybWluYWxfc2l6ZS0w
LjQuNC5zaGEyNTZzdW1dID0gIjIzMGExYjgyMWNjYmQ3NWIxODU4MjBhMWYxZmY3YjE0ZDIxZGEx
ZTQ0MmUyMmMwODYzZWE1ZjA4NzcxYTg4NzQiCi1TUkNfVVJJW3Rlc3QtY2FzZS0zLjQuMC5zaGEy
NTZzdW1dID0gIjEyNDk1M2U3ZjY3Y2IwYjJmY2ZiODdlODk5ZTRhZTVhNjRmYjY4ZTJlMTYwNzY3
OTMzY2M2N2I2NDZmYjAwNDIiCi1TUkNfVVJJW3Rlc3QtY2FzZS1jb3JlLTMuNC4wLnNoYTI1NnN1
bV0gPSAiYmQwOTc2MTViNDA3MjQ3ZTEwMjA0NmJhMzQ0MjZiYjU5NDkyM2FiMzU1NGNmMGYzY2Rm
ZWQwNTBmMWE1YTNlOCIKLVNSQ19VUklbdGVzdC1jYXNlLW1hY3Jvcy0zLjQuMC5zaGEyNTZzdW1d
ID0gImY0Y2UzNWVjZTk0N2JjY2FjMTY2ZTFkZWQ2MzkxMzM4MjdhOTUzZjY5YTQ4YmExMzRkMTdm
OTExMDgzMzMwODIiCitTUkNfVVJJW3Rlc3QtY2FzZS0zLjQuMS5zaGEyNTZzdW1dID0gImFlNmU4
MDYwOGQyMDM3MTczZDdkNTlhMDkwODlkMjQ5ZTQzMzUyYzE4MmY2ZGRlNmIwMGQxMzhiY2I3Y2Zk
YmUiCitTUkNfVVJJW3Rlc3QtY2FzZS1jb3JlLTMuNC4xLnNoYTI1NnN1bV0gPSAiMjliOGUxZjY1
ODE5MDAxOTI3YjhjZGNiYjU1NjBmMjQyODIxMmYyZTVhYjU2ODRlM2M2ODE1YTRkODBlNzJkYiIK
K1NSQ19VUklbdGVzdC1jYXNlLW1hY3Jvcy0zLjQuMS5zaGEyNTZzdW1dID0gIjgwMmQ2MTY1YTE0
ZGYxNTk4YjcyOTBhOGM1NDZkZjQwMjk0MGQzY2ZiZTgyZDE1YzBmZDM1ZGUxNzY3NzE2OTMiCiBT
UkNfVVJJW3RleHR3cmFwLTAuMTYuNC5zaGEyNTZzdW1dID0gIjZlY2ZhZDZjM2FiYzgwYTU3N2Yy
YjkxYzFlNDEyZWU1N2U3YTA2MGQ0MzBiNTUzYzFiMGM5NDA5NzRlYmNkNDkiCiBTUkNfVVJJW3Ro
aXNlcnJvci0yLjAuMjEuc2hhMjU2c3VtXSA9ICIwOWU1MmNiODZhMzZjZWRlNWNiMTAxYmY4OTA4
ODM3YjNlNGM2ZTVlNTlmZTdmZDg1YzIzZmI1NjIwMGQxODllIgogU1JDX1VSSVt0aGlzZXJyb3It
aW1wbC0yLjAuMjEuc2hhMjU2c3VtXSA9ICJmZTUxOTc5MjMyODdkYjIwYTU4MTI1ZjBiYzg1YzA2
MmY3ZjJjODkyZGU5N2IxOGMzNTZmOWVmYjE0YjI4NTI0IgpAQCAtNTIwLDExICs1MDgsMTEgQEAg
U1JDX1VSSVt0aW55dmVjX21hY3Jvcy0wLjEuMS5zaGEyNTZzdW1dID0gIjFmM2NjYmFjMzExZmVh
MDVmODZmNjE5MDRiNDYyYjU1ZmIzZGYKIFNSQ19VUklbdG9raW8tMS41NC4xLnNoYTI1NnN1bV0g
PSAiYjUyZmQzMjU1MjU4ZDI2ZmFjNzI2NGFiNWE3NmI1M2MxMzM2NzEzNmRjMDExZDNkNmFkNGY4
ZWQwNzAzOTZhMyIKIFNSQ19VUklbdG9raW8tbWFjcm9zLTIuNy4wLnNoYTI1NnN1bV0gPSAiMzg1
YTZjYjcxYWI5YWI3OTBjNWZlOGQ2N2YxNjQ1ZTZjNDUwYTdjZTAwNmEzM2RlMDNkYWE5NTZjZjcw
YTQ5NiIKIFNSQ19VUklbdG9raW8tc3RyZWFtLTAuMS4xOS5zaGEyNTZzdW1dID0gImEzZDA2ZjBi
MDgyYmE1N2MyNmI3OTQwNzM3MmU1N2NmMmExZTI4MTI0Zjc4ZTk0NzlmZTgwMzIyY2Y1MzQyMGIi
Ci1TUkNfVVJJW3RvbWwtMS4xLjgrc3BlYy0xLjEuMC5zaGEyNTZzdW1dID0gIjIwNDg5ZTAwZTRk
ODc0MWQ2YmU2ODA3NjRjYzEyZTI3MDY1NWUzNzVhMjBkMTAxMWU4NDRhOWMzMzc5ZTY3OGQiCitT
UkNfVVJJW3RvbWwtMS4yLjErc3BlYy0xLjEuMC5zaGEyNTZzdW1dID0gImQ1NzU1YzUxODYzY2Rh
YzcxMWYxOTU2YmFmOGViOTU4OGUwNjA3NTVmN2QzYzRjOTc5ZTcwZWExZTFmMzJjZDciCiBTUkNf
VVJJW3RvbWxfZGF0ZXRpbWUtMS4xLjMrc3BlYy0xLjEuMC5zaGEyNTZzdW1dID0gIjE3M2YyNWM4
ODNjZDIxNzZhMmQ4MjEyMTU1NjM4YzBhNjBkNDg0YTlkODQ1NDZkMjcwODY2ZjQwZjU2YjZlNDki
Ci1TUkNfVVJJW3RvbWxfZWRpdC0wLjI1LjE3K3NwZWMtMS4xLjAuc2hhMjU2c3VtXSA9ICJlMzY0
MWQ1YmJiNTM0OWE3OWUxMDIwYTI0MmQyNTFlZmJjNTQ2YWQ4MDQ4ZDEzMzk1ODMyM2NlOWM0MGE5
YzljIgorU1JDX1VSSVt0b21sX2VkaXQtMC4yNS4xOStzcGVjLTEuMS4wLnNoYTI1NnN1bV0gPSAi
ZGQ0MzY4OGM0ODU4ZDcyNjRhZTFjZjlhOWY4NzRhNjdjM2ZlYjc0YTg4M2IxY2Q3YmViZDZhNGVh
ODMwNzIxOCIKIFNSQ19VUklbdG9tbF9wYXJzZXItMS4xLjUrc3BlYy0xLjEuMC5zaGEyNTZzdW1d
ID0gImJhYTY5M2E4MDMyZDdlMWNhZGE3ZDAwNDFlOTYxMjZkZjI0MzE3OWZmMDYxNDU2NzgzYWM3
ZjEyYmRhNDc0NGMiCi1TUkNfVVJJW3RvbWxfd3JpdGVyLTEuMS4zK3NwZWMtMS4xLjAuc2hhMjU2
c3VtXSA9ICIwNmJkYmQ4Y2ZjMDU2YjhkMmUyZTg1ZjI5YjU2YTNiZGJlY2I1MjdjZWY4MWViMzll
M2U3Yjk4YWY0NjUyNzcwIgorU1JDX1VSSVt0b21sX3dyaXRlci0xLjIuMCtzcGVjLTEuMS4wLnNo
YTI1NnN1bV0gPSAiMDA5ZGJiNzcwMGYxMWM1NWVmODNhZWJiZTRjMGU5Y2YxZjFhYzA4NDRiZDhk
NmYwMGRjMzhmMzAyMDI2ZTEzYSIKIFNSQ19VUklbdHJhY2luZy0wLjEuNDQuc2hhMjU2c3VtXSA9
ICI2M2U3MTY2MmZhNGIyYTJjM2EyNmY1NzBmMDM3ZWI5NWJiMWY4NTM5N2YzY2Q4MDc2Y2FlZDJm
MDI2YTZkMTAwIgogU1JDX1VSSVt0cmFjaW5nLWF0dHJpYnV0ZXMtMC4xLjMxLnNoYTI1NnN1bV0g
PSAiNzQ5MGNmYTVlYzk2Mzc0NjU2ODc0MDY1MWFjNjc4MWY3MDFjOWM1ZWEyNTdjNThlMDU3ZjNi
YThjZjY5ZThkYSIKIFNSQ19VUklbdHJhY2luZy1jb3JlLTAuMS4zNi5zaGEyNTZzdW1dID0gImRi
OTdjYWY5ZDkwNmZiZGU1NTVkZDYyZmE5NWRkYmE5ZWVjZmQxNGNiMzg4ZTRmNDkxYTY2ZDc0Y2Q1
ZmI3OWEiCkBAIC01NDAsNyArNTI4LDcgQEAgU1JDX1VSSVt1bnNjYW5ueS0wLjEuMC5zaGEyNTZz
dW1dID0gImU5ZGYyYWYwNjdhNzk1M2U5YzM4MzEzMjBmMzVjMWNjMDYwMGMzMGQ0NGQKIFNSQ19V
UklbdXJsLTIuNS44LnNoYTI1NnN1bV0gPSAiZmY2N2E4YTQzOTczNzNjM2VmNjYwODEyYWNhYjMy
NjgyMjIwMzUwMTBhYjg2ODBlYzQyMTVmMzhiYTNkMGVlZCIKIFNSQ19VUklbdXRmOF9pdGVyLTEu
MC40LnNoYTI1NnN1bV0gPSAiYjZjMTQwNjIwZTdmZmJiMjJjMmRlZTU5Y2FmZTYwODRhNTliNWZm
YzI3YTg4NTlhNWYwZDQ5NGI1ZDUyYjZiZSIKIFNSQ19VUklbdXRmOHBhcnNlLTAuMi4yLnNoYTI1
NnN1bV0gPSAiMDZhYmRlMzYxMTY1N2FkZjY2ZDM4M2YwMGIwOTNkN2ZhZWNjN2ZhNTcwNzFjY2Uy
NTc4NjYwYzlmMTAxMDgyMSIKLVNSQ19VUklbdXVpZC0xLjI5LjAuc2hhMjU2c3VtXSA9ICI0YTBl
MmQxMTYyMGM1MDY5NWZlMTJiYmJmZGU5NmIzNDc3ZmU2MDZlNzI4NGMyMmQ1MDVjMTJjZTUxMjE0
NTE0IgorU1JDX1VSSVt1dWlkLTEuMjkuMi5zaGEyNTZzdW1dID0gImJlZDk5MTM5ZjdkYWM5YjVj
ZmU1ZjE3YmU0ZDY2ZGM3MDc5YTM0ZGVlMWQ3NGJjYzc3MjE3MTE5MjQwZTI2N2MiCiBTUkNfVVJJ
W3ZhbHVhYmxlLTAuMS4xLnNoYTI1NnN1bV0gPSAiYmE3M2VhOWNmMTZhMjVkZjBjOGNhYTE2YzUx
YWNiOTM3ZDU3MTJhODQyOWRiNzhhM2VlMjlkNWRjYWNkM2E2NSIKIFNSQ19VUklbdmVyc2lvbl9j
aGVjay0wLjkuNS5zaGEyNTZzdW1dID0gIjBiOTI4ZjMzZDk3NWZjNmFkOWY4NmM4ZjI4Mzg1M2Fk
MjZiZGQ1YjEwYjdmMTU0MmFhMmZhMTVlMjI4OTEwNWEiCiBTUkNfVVJJW3Z0ZS0wLjE0LjEuc2hh
MjU2c3VtXSA9ICIyMzFmZGNkN2VmMzAzN2U4MzMwZDhlMTdlNjEwMTFhMmMyNDQxMjZhY2MwYTk4
MmY0MDQwYWMzZjlmMGJjMDc3IgpAQCAtNTk2LDUgKzU4NCw1IEBAIFNSQ19VUklbemVyb2Zyb20t
ZGVyaXZlLTAuMS42LnNoYTI1NnN1bV0gPSAiZDcxZTVkNmUwNmFiMDkwYzY3YjVlNDQ5OTNlYzE2
YjcyZGNiCiBTUkNfVVJJW3plcm90cmllLTAuMi4zLnNoYTI1NnN1bV0gPSAiMmE1OWMxN2E1NTYy
ZDUwN2U0YjU0OTYwZTg1NjllYmVlMzNiZWU4OTBjNzBhYTNmZTdiOTdlODVhOWZkNzg1MSIKIFNS
Q19VUklbemVyb3ZlYy0wLjExLjUuc2hhMjU2c3VtXSA9ICI2YzI4NzE5Mjk0ODI5NDc3ZjUyNWJl
MDE4NmQxM2VmYTlhM2M2MDJmN2VjMjAyY2E5ZTM1M2QzMTBmYjlhMDAyIgogU1JDX1VSSVt6ZXJv
dmVjLWRlcml2ZS0wLjExLjIuc2hhMjU2c3VtXSA9ICJlYWRjZTM5NTM5Y2E1Y2IzOTg1NTkwMTAy
NjcxZjI1NjdlNjU5ZmNhOTY2NjU4MWFkMzQxMWQ1OTIwNzk1MWYzIgotU1JDX1VSSVt6bGliLXJz
LTAuNi4zLnNoYTI1NnN1bV0gPSAiM2JlM2Q0MGU0MGExMzNmOWM5MTZlZTNmOWY0ZmEyZDlkNjM0
MzViNWZiZTFiZmM2ZDlkYWUwYWEwYWRhMTUxMyIKK1NSQ19VUklbemxpYi1ycy0wLjYuOS5zaGEy
NTZzdW1dID0gImFhNzY5MTg5OTVkNzc2ZDlkZDM0ZDM3MTAzMGJlMjI4ZDAyMTEzNzQ0OTc3MTQ5
M2Q1NmUyOWY3N2U0MTQ4YWMiCiBTUkNfVVJJW3ptaWotMS4wLjIxLnNoYTI1NnN1bV0gPSAiYjg4
NDhlZTY3ZWNjOGFlZGJhZjNlNDEyMjIxN2FmZjg5MjYzOTIzMWJlZmM2YTFiNThkMjlmZmY0YzJj
YWJhYSIKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11
di1idWlsZF8wLjEzLjEzLmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LXV2LWJ1aWxkXzAuMTMuMTYuYmIKc2ltaWxhcml0eSBpbmRleCA5MiUKcmVuYW1lIGZyb20gbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkXzAuMTMuMTMuYmIKcmVu
YW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZF8wLjEz
LjE2LmJiCmluZGV4IDc4NzkyNWRiYzYuLjYyNWY3NDUyNzcgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZF8wLjEzLjEzLmJiCisrKyBiL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZF8wLjEzLjE2LmJiCkBA
IC0xMiw3ICsxMiw3IEBAIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJQ0VOU0UtQVBBQ0hF
O21kNT04NmQzZjNhOTVjMzI0Yzk0NzliZDg5ODY5NjhmNDMyNyBcCiAgICAgICAgICAgICAgICAg
ICAgIGZpbGU6Ly9jcmF0ZXMvdXYtcGVwNTA4L0xpY2Vuc2UtQlNEO21kNT1lZjdhNjAyN2RjNGMy
Mzg5YjlhZmFkN2U2OTAyNzRjNyBcCiAgICAgICAgICAgICAgICAgICAgICIKIAotU1JDX1VSSVtz
aGEyNTZzdW1dID0gIjQzMzZkNDdhMzRmNjE2MmY5MDdhZjI0MTA5MWJiYjNiMzhkYjdkNjEyNDM2
Yjg2MWRlNWM5MzFhZDk3Mjc4MzgiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiNTZjYzdkMzc4NjM5
NmI0MzIyZTAwMDQ5MmFmMmU2ZTIwYmRhY2E1N2ZiYjEzNWYwNDE2MWJiMDM4ODkxYTJmOSIKIAog
cmVxdWlyZSAke0JQTn0tY3JhdGVzLmluYwogCi0tIAoyLjQ3LjEKCg==

--===============2232129422966538487==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info -> /usr/lib/python3.15/site-packages/uv_build-0.13.16.dist-info, directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses -> /usr/lib/python3.15/site-packages/uv_build-0.13.16.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-uv-build (sysroot):
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info moved to /usr/lib/python3.15/site-packages/uv_build-0.13.16.dist-info

--===============2232129422966538487==--
