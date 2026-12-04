Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.555.1796413458351042322
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 11:44:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=aLDLTGqm;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=en8lhCsT;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a242960412-5a375964-3a3e-4071-aa21-11886336e3df-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796413457;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=CdqK081s5ak3KClpZyGo70uXkojDk4xUtlnfTS0ylJ4=;
	b=aLDLTGqm9ooEWDNdDe/MD9fiKqdTdEYVFX9HfPeMX+zoPR3kJgnJ0rRUflAZliNt
	VECwgUkb/Znc7BuBkR8lhgQRtaHraM2c1p1dNe1YWylMc07agbLml2kQR+xneTWyz47
	D2r5bAFvXHezyAb10aPp/tjgz/XGzIeb/ytaOVnY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796413457;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=CdqK081s5ak3KClpZyGo70uXkojDk4xUtlnfTS0ylJ4=;
	b=en8lhCsTSJ1OI4EkaLuUqMt0BiuLsqPCTNNEFNoWdulbyAMaNmeM12OeWaEHL1G6
	qLSlks1GtSIOEv52eX2INjgF6dGVUcIPJ7B19oW4bA0nL0cQWNcdcFbcPvWOofy5AXk
	ZB3mhi0bINYOifUmugd5FTLf14DmIkEUt6dqwlIY=
Content-Type: multipart/mixed; boundary="===============7730871054135958454=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-uv-build: upgrading to 0.13.13 SUCCEEDED
Message-ID: <010101a242960412-5a375964-3a3e-4071-aa21-11886336e3df-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 19:44:17 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 19:44:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252100

--===============7730871054135958454==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-uv-build* to *0.13.13* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-uv-build-upgrade-0.13.8-0.13.13.patch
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
From 1eda6be9c8bc2569a5989b06ad5b98333550510d Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 19:21:13 +0000
Subject: [PATCH] python3-uv-build: upgrade 0.13.8 -> 0.13.13

---
 .../python/python3-uv-build-crates.inc        | 90 ++++++++++---------
 ..._0.13.8.bb => python3-uv-build_0.13.13.bb} | 42 ++++++++-
 2 files changed, 86 insertions(+), 46 deletions(-)
 rename meta/recipes-devtools/python/{python3-uv-build_0.13.8.bb => python3-uv-build_0.13.13.bb} (39%)

diff --git a/meta/recipes-devtools/python/python3-uv-build-crates.inc b/meta/recipes-devtools/python/python3-uv-build-crates.inc
index 5354010b43..705d7c183c 100644
--- a/meta/recipes-devtools/python/python3-uv-build-crates.inc
+++ b/meta/recipes-devtools/python/python3-uv-build-crates.inc
@@ -11,13 +11,13 @@ SRC_URI += " \
     crate://crates.io/anstyle-query/1.1.5 \
     crate://crates.io/anstyle-wincon/3.0.11 \
     crate://crates.io/anyhow/1.0.104 \
-    crate://crates.io/archive-trait/0.0.16 \
+    crate://crates.io/archive-trait/0.0.18 \
     crate://crates.io/arcstr/1.2.0 \
     crate://crates.io/arrayvec/0.7.8 \
     crate://crates.io/astral-mail-headers/0.0.1 \
     crate://crates.io/astral-tokio-tar/0.7.1 \
     crate://crates.io/astral-version-ranges/0.2.3 \
-    crate://crates.io/astral_async_zip/0.0.22 \
+    crate://crates.io/astral_async_zip/0.0.24 \
     crate://crates.io/async-compression/0.4.50 \
     crate://crates.io/autocfg/1.5.0 \
     crate://crates.io/backon/1.6.0 \
@@ -46,7 +46,7 @@ SRC_URI += " \
     crate://crates.io/console/0.16.6 \
     crate://crates.io/cpufeatures/0.2.17 \
     crate://crates.io/cpufeatures/0.3.0 \
-    crate://crates.io/crc32fast/1.5.2 \
+    crate://crates.io/crc32fast/1.5.3 \
     crate://crates.io/crypto-common/0.1.7 \
     crate://crates.io/crypto-common/0.2.2 \
     crate://crates.io/csv/1.4.0 \
@@ -87,7 +87,7 @@ SRC_URI += " \
     crate://crates.io/futures-util/0.3.34 \
     crate://crates.io/generic-array/0.14.7 \
     crate://crates.io/getrandom/0.4.3 \
-    crate://crates.io/globset/0.4.20 \
+    crate://crates.io/globset/0.4.21 \
     crate://crates.io/hashbrown/0.15.5 \
     crate://crates.io/hashbrown/0.17.1 \
     crate://crates.io/heck/0.5.0 \
@@ -118,7 +118,7 @@ SRC_URI += " \
     crate://crates.io/js-sys/0.3.91 \
     crate://crates.io/junction/2.1.0 \
     crate://crates.io/lazy_static/1.5.0 \
-    crate://crates.io/libc/0.2.189 \
+    crate://crates.io/libc/0.2.191 \
     crate://crates.io/linux-raw-sys/0.12.1 \
     crate://crates.io/litemap/0.8.1 \
     crate://crates.io/lock_api/0.4.14 \
@@ -169,22 +169,22 @@ SRC_URI += " \
     crate://crates.io/rkyv/0.8.18 \
     crate://crates.io/rkyv_derive/0.8.18 \
     crate://crates.io/rustc-hash/2.1.3 \
-    crate://crates.io/rustix/1.1.5 \
+    crate://crates.io/rustix/1.1.6 \
     crate://crates.io/rustix-linux-procfs/0.1.1 \
     crate://crates.io/rustversion/1.0.22 \
     crate://crates.io/ryu/1.0.23 \
     crate://crates.io/same-file/1.0.6 \
-    crate://crates.io/schemars/1.2.2 \
-    crate://crates.io/schemars_derive/1.2.2 \
+    crate://crates.io/schemars/1.2.3 \
+    crate://crates.io/schemars_derive/1.2.3 \
     crate://crates.io/scopeguard/1.2.0 \
     crate://crates.io/seahash/4.1.0 \
-    crate://crates.io/self-replace/1.5.0 \
+    crate://crates.io/self-replace/1.5.1 \
     crate://crates.io/serde/1.0.229 \
     crate://crates.io/serde_core/1.0.229 \
     crate://crates.io/serde_derive/1.0.229 \
     crate://crates.io/serde_derive_internals/0.30.0 \
-    crate://crates.io/serde_json/1.0.151 \
-    crate://crates.io/serde_spanned/1.1.1 \
+    crate://crates.io/serde_json/1.0.154 \
+    crate://crates.io/serde_spanned/1.1.3 \
     crate://crates.io/sha2/0.10.9 \
     crate://crates.io/sha2/0.11.0 \
     crate://crates.io/sharded-slab/0.1.7 \
@@ -193,7 +193,7 @@ SRC_URI += " \
     crate://crates.io/simdutf8/0.1.5 \
     crate://crates.io/similar/2.7.0 \
     crate://crates.io/slab/0.4.12 \
-    crate://crates.io/smallvec/1.16.2 \
+    crate://crates.io/smallvec/1.16.4 \
     crate://crates.io/smawk/0.3.2 \
     crate://crates.io/socket2/0.6.3 \
     crate://crates.io/spdx/0.13.6 \
@@ -201,13 +201,16 @@ SRC_URI += " \
     crate://crates.io/strip-ansi-escapes/0.2.1 \
     crate://crates.io/strsim/0.11.1 \
     crate://crates.io/syn/2.0.118 \
-    crate://crates.io/syn/3.0.6 \
+    crate://crates.io/syn/3.0.9 \
     crate://crates.io/synstructure/0.13.2 \
-    crate://crates.io/tar-codec/0.0.16 \
-    crate://crates.io/tar-framing/0.0.16 \
+    crate://crates.io/tar-codec/0.0.18 \
+    crate://crates.io/tar-framing/0.0.18 \
     crate://crates.io/temp-env/0.3.6 \
     crate://crates.io/tempfile/3.27.0 \
     crate://crates.io/terminal_size/0.4.4 \
+    crate://crates.io/test-case/3.4.0 \
+    crate://crates.io/test-case-core/3.4.0 \
+    crate://crates.io/test-case-macros/3.4.0 \
     crate://crates.io/textwrap/0.16.4 \
     crate://crates.io/thiserror/2.0.21 \
     crate://crates.io/thiserror-impl/2.0.21 \
@@ -215,12 +218,12 @@ SRC_URI += " \
     crate://crates.io/tinystr/0.8.2 \
     crate://crates.io/tinyvec/1.11.0 \
     crate://crates.io/tinyvec_macros/0.1.1 \
-    crate://crates.io/tokio/1.53.2 \
+    crate://crates.io/tokio/1.54.1 \
     crate://crates.io/tokio-macros/2.7.0 \
     crate://crates.io/tokio-stream/0.1.19 \
-    crate://crates.io/toml/1.1.6+spec-1.1.0 \
-    crate://crates.io/toml_datetime/1.1.1+spec-1.1.0 \
-    crate://crates.io/toml_edit/0.25.15+spec-1.1.0 \
+    crate://crates.io/toml/1.1.8+spec-1.1.0 \
+    crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 \
+    crate://crates.io/toml_edit/0.25.17+spec-1.1.0 \
     crate://crates.io/toml_parser/1.1.5+spec-1.1.0 \
     crate://crates.io/toml_writer/1.1.3+spec-1.1.0 \
     crate://crates.io/tracing/0.1.44 \
@@ -233,12 +236,12 @@ SRC_URI += " \
     crate://crates.io/typenum/1.20.1 \
     crate://crates.io/ucd-trie/0.1.7 \
     crate://crates.io/unicode-ident/1.0.24 \
-    crate://crates.io/unicode-width/0.2.2 \
+    crate://crates.io/unicode-width/0.2.3 \
     crate://crates.io/unscanny/0.1.0 \
     crate://crates.io/url/2.5.8 \
     crate://crates.io/utf8_iter/1.0.4 \
     crate://crates.io/utf8parse/0.2.2 \
-    crate://crates.io/uuid/1.28.0 \
+    crate://crates.io/uuid/1.29.0 \
     crate://crates.io/valuable/0.1.1 \
     crate://crates.io/version_check/0.9.5 \
     crate://crates.io/vte/0.14.1 \
@@ -307,13 +310,13 @@ SRC_URI[anstyle-parse-1.0.0.sha256sum] = "52ce7f38b242319f7cabaa6813055467063ecd
 SRC_URI[anstyle-query-1.1.5.sha256sum] = "40c48f72fd53cd289104fc64099abca73db4166ad86ea0b4341abe65af83dadc"
 SRC_URI[anstyle-wincon-3.0.11.sha256sum] = "291e6a250ff86cd4a820112fb8898808a366d8f9f58ce16d1f538353ad55747d"
 SRC_URI[anyhow-1.0.104.sha256sum] = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
-SRC_URI[archive-trait-0.0.16.sha256sum] = "0b5040ca935c09888e7dfb04383b4d62fa3571e25bc66b6f345b591e97958524"
+SRC_URI[archive-trait-0.0.18.sha256sum] = "53f50fcbc4079db999da03e10f4f1aa2661d77de78b49e816573107d7d2354ee"
 SRC_URI[arcstr-1.2.0.sha256sum] = "03918c3dbd7701a85c6b9887732e2921175f26c350b4563841d0958c21d57e6d"
 SRC_URI[arrayvec-0.7.8.sha256sum] = "d3fb67a6e08acf24fdeccbac2cb6ac4305825bd1f117462e0e6f2f193345ad56"
 SRC_URI[astral-mail-headers-0.0.1.sha256sum] = "dc019ecca82cfc91ffa31ab4ffe705aaa706399840a7152926b7eee736da410a"
 SRC_URI[astral-tokio-tar-0.7.1.sha256sum] = "821ed36daf7c40d00a7b62759f9833fb279fb7c87dd989ec0a4d626dcd8d1dca"
 SRC_URI[astral-version-ranges-0.2.3.sha256sum] = "b315acc4dc7f0d3ccdd557a01b6a89fa2d896e99a450b98e829fc8152f0b2f98"
-SRC_URI[astral_async_zip-0.0.22.sha256sum] = "0f8508d09c6bc6abd42767d1d43c7702891691484875ce94f7997da1301d95e9"
+SRC_URI[astral_async_zip-0.0.24.sha256sum] = "adefb98234d90e98944c7b952ad0882ccd9009f9a8fe65d086f199fc49a3f19f"
 SRC_URI[async-compression-0.4.50.sha256sum] = "ee19bd99b43e3691acbad4e840420a4881cea6c0b66a208125a824f8fd53f5a1"
 SRC_URI[autocfg-1.5.0.sha256sum] = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
 SRC_URI[backon-1.6.0.sha256sum] = "cffb0e931875b666fc4fcb20fee52e9bbd1ef836fd9e9e04ec21555f9f85f7ef"
@@ -342,7 +345,7 @@ SRC_URI[compression-core-0.4.33.sha256sum] = "6e8ccc4ea9f6acc32d102c0f6d471d11d9
 SRC_URI[console-0.16.6.sha256sum] = "e96a4956774c13c126a8b5af4daa79384f4d826534c95a02d76afb39e2ab64e3"
 SRC_URI[cpufeatures-0.2.17.sha256sum] = "59ed5838eebb26a2bb2e58f6d5b5316989ae9d08bab10e0e6d103e656d1b0280"
 SRC_URI[cpufeatures-0.3.0.sha256sum] = "8b2a41393f66f16b0823bb79094d54ac5fbd34ab292ddafb9a0456ac9f87d201"
-SRC_URI[crc32fast-1.5.2.sha256sum] = "01a7799fd6b852db0e61728dde9a204c423b44d689dbd432522543614b490e78"
+SRC_URI[crc32fast-1.5.3.sha256sum] = "0ba106e844045ddc02c20768ac4b0b7cb45f2cc2ecbd833ac9f5dacb183c2055"
 SRC_URI[crypto-common-0.1.7.sha256sum] = "78c8292055d1c1df0cce5d180393dc8cce0abec0a7102adb6c7b1eef6016d60a"
 SRC_URI[crypto-common-0.2.2.sha256sum] = "ce6e4c961d6cd6c9a86db418387425e8bdeaf05b3c8bc1411e6dca4c252f1453"
 SRC_URI[csv-1.4.0.sha256sum] = "52cd9d68cf7efc6ddfaaee42e7288d3a99d613d4b50f76ce9827ae0c6e14f938"
@@ -383,7 +386,7 @@ SRC_URI[futures-task-0.3.34.sha256sum] = "cd417de3d1d015fc3bfd2b1ea46dfc7bab72ef
 SRC_URI[futures-util-0.3.34.sha256sum] = "0d50a92467f8ba5dd6e3ee5d4bd04d73ab2e4e1c44474a0674821dfce14b79bc"
 SRC_URI[generic-array-0.14.7.sha256sum] = "85649ca51fd72272d7821adaf274ad91c288277713d9c18820d8499a7ff69e9a"
 SRC_URI[getrandom-0.4.3.sha256sum] = "300e883d756b2e4ec94e02791f39b04b522276138852cfc41d9fb7e904106099"
-SRC_URI[globset-0.4.20.sha256sum] = "07c34a9410465b45bd9787443bc7370f37735bad04b0f0cd57ff1a3186c98988"
+SRC_URI[globset-0.4.21.sha256sum] = "f98b0d85522dc0a824cfebbc9594ff4a9b289c568bea0370319dfbdf20ccdd2d"
 SRC_URI[hashbrown-0.15.5.sha256sum] = "9229cfe53dfd69f0609a49f65461bd93001ea1ef889cd5529dd176593f5338a1"
 SRC_URI[hashbrown-0.17.1.sha256sum] = "ed5909b6e89a2db4456e54cd5f673791d7eca6732202bbf2a9cc504fe2f9b84a"
 SRC_URI[heck-0.5.0.sha256sum] = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
@@ -414,7 +417,7 @@ SRC_URI[jiff-static-0.2.38.sha256sum] = "2cc9817253cf7c7ee4684451bd327e88d6f3658
 SRC_URI[js-sys-0.3.91.sha256sum] = "b49715b7073f385ba4bc528e5747d02e66cb39c6146efb66b781f131f0fb399c"
 SRC_URI[junction-2.1.0.sha256sum] = "cde48f36530cbd91b65f050101e6c056d6eb743cea2a8f0f19beef69c6742ff8"
 SRC_URI[lazy_static-1.5.0.sha256sum] = "bbd2bcb4c963f2ddae06a2efc7e9f3591312473c50c6685e1f298068316e66fe"
-SRC_URI[libc-0.2.189.sha256sum] = "3eaf3ede3fee6db1a4c2ee091bf8a8b4dccdc6d17f656fb07896ee72867612f2"
+SRC_URI[libc-0.2.191.sha256sum] = "65cd87c9a6d60536580b316ad985726104730a5151c99845f2490428ef91240a"
 SRC_URI[linux-raw-sys-0.12.1.sha256sum] = "32a66949e030da00e8c7d4434b251670a91556f4144941d37452769c25d58a53"
 SRC_URI[litemap-0.8.1.sha256sum] = "6373607a59f0be73a39b6fe456b8192fcc3585f602af20751600e974dd455e77"
 SRC_URI[lock_api-0.4.14.sha256sum] = "224399e74b87b5f3557511d98dff8b14089b3dadafcab6bb93eab67d3aace965"
@@ -465,22 +468,22 @@ SRC_URI[rend-0.5.3.sha256sum] = "cadadef317c2f20755a64d7fdc48f9e7178ee6b0e1f7fce
 SRC_URI[rkyv-0.8.18.sha256sum] = "d9776093b7ca170454ab1406954f7b7d97a57c51dc6c0642957fb2ef25c2d399"
 SRC_URI[rkyv_derive-0.8.18.sha256sum] = "1c25ef604ac7dd839d44d64648952ea23c97866f124ff671b0ed2cf3ad9bb06e"
 SRC_URI[rustc-hash-2.1.3.sha256sum] = "6b1e7f9a428571be2dc5bc0505c13fb6bf936822b894ec87abf8a08a4e51742d"
-SRC_URI[rustix-1.1.5.sha256sum] = "891efababe418670775f199f0d233d84843c227a0949a883ce15b37c78d6629d"
+SRC_URI[rustix-1.1.6.sha256sum] = "e5e76742e5294153d4dde1207dbec5bdd81eef6fabdc0d2118babadabfd858aa"
 SRC_URI[rustix-linux-procfs-0.1.1.sha256sum] = "2fc84bf7e9aa16c4f2c758f27412dc9841341e16aa682d9c7ac308fe3ee12056"
 SRC_URI[rustversion-1.0.22.sha256sum] = "b39cdef0fa800fc44525c84ccb54a029961a8215f9619753635a9c0d2538d46d"
 SRC_URI[ryu-1.0.23.sha256sum] = "9774ba4a74de5f7b1c1451ed6cd5285a32eddb5cccb8cc655a4e50009e06477f"
 SRC_URI[same-file-1.0.6.sha256sum] = "93fc1dc3aaa9bfed95e02e6eadabb4baf7e3078b0bd1b4d7b6b0b68378900502"
-SRC_URI[schemars-1.2.2.sha256sum] = "687274d293b6cdc6e73e0fee520bf2049650090d7164f87672d212a3c530cf4a"
-SRC_URI[schemars_derive-1.2.2.sha256sum] = "d98c67716b46af2f0b8cf752abc930f6f9aecfbf671ecfb531db8a31dbe4e2ba"
+SRC_URI[schemars-1.2.3.sha256sum] = "ab508826f74a77ca9d5aba6ff19b522583ee3eaf28a19384ff3d0e5835fadf6e"
+SRC_URI[schemars_derive-1.2.3.sha256sum] = "e1c3a92094fa7d61aa124645844facb6b554dfc797136d0f5fd1f890e2bffc69"
 SRC_URI[scopeguard-1.2.0.sha256sum] = "94143f37725109f92c262ed2cf5e59bce7498c01bcc1502d7b9afe439a4e9f49"
 SRC_URI[seahash-4.1.0.sha256sum] = "1c107b6f4780854c8b126e228ea8869f4d7b71260f962fefb57b996b8959ba6b"
-SRC_URI[self-replace-1.5.0.sha256sum] = "03ec815b5eab420ab893f63393878d89c90fdd94c0bcc44c07abb8ad95552fb7"
+SRC_URI[self-replace-1.5.1.sha256sum] = "609c5606d9d357b26e4ee1a7a01beac396628d0fa01ebbade2a09cefb88e65af"
 SRC_URI[serde-1.0.229.sha256sum] = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
 SRC_URI[serde_core-1.0.229.sha256sum] = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
 SRC_URI[serde_derive-1.0.229.sha256sum] = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
 SRC_URI[serde_derive_internals-0.30.0.sha256sum] = "f852137cce035d6a4df67ccce505ff6b3e9fd3a10e3e52b24dc71e650bb1a9bd"
-SRC_URI[serde_json-1.0.151.sha256sum] = "c841b55ecdae098c80dcae9cf767f6f8a0c2cdb3416bbef72181df4d0fe73f14"
-SRC_URI[serde_spanned-1.1.1.sha256sum] = "6662b5879511e06e8999a8a235d848113e942c9124f211511b16466ee2995f26"
+SRC_URI[serde_json-1.0.154.sha256sum] = "e7e9cc8b1b85264074fbcc02a88680c4096b1e47df8f739dceb03bf482f04bd6"
+SRC_URI[serde_spanned-1.1.3.sha256sum] = "9c187e0a369471c550af028cba56d4f4fa2a489ad28151ae95a4d340a2a8b782"
 SRC_URI[sha2-0.10.9.sha256sum] = "a7507d819769d01a365ab707794a4084392c824f54a7a6a7862f8c3d0892b283"
 SRC_URI[sha2-0.11.0.sha256sum] = "446ba717509524cb3f22f17ecc096f10f4822d76ab5c0b9822c5f9c284e825f4"
 SRC_URI[sharded-slab-0.1.7.sha256sum] = "f40ca3c46823713e0d4209592e8d6e826aa57e928f09752619fc696c499637f6"
@@ -489,7 +492,7 @@ SRC_URI[simd-adler32-0.3.8.sha256sum] = "e320a6c5ad31d271ad523dcf3ad13e2767ad8b1
 SRC_URI[simdutf8-0.1.5.sha256sum] = "e3a9fe34e3e7a50316060351f37187a3f546bce95496156754b601a5fa71b76e"
 SRC_URI[similar-2.7.0.sha256sum] = "bbbb5d9659141646ae647b42fe094daf6c6192d1620870b449d9557f748b2daa"
 SRC_URI[slab-0.4.12.sha256sum] = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
-SRC_URI[smallvec-1.16.2.sha256sum] = "f9395f0f0eee849a9b707b2f06bb92a6a422090e2123bb2ef8e87a0e61892a8e"
+SRC_URI[smallvec-1.16.4.sha256sum] = "d0d5d4b1981b8bbbb7aed204cae5726d683d5d6ac7e74ec54122ea28f315e7c8"
 SRC_URI[smawk-0.3.2.sha256sum] = "b7c388c1b5e93756d0c740965c41e8822f866621d41acbdf6336a6a168f8840c"
 SRC_URI[socket2-0.6.3.sha256sum] = "3a766e1110788c36f4fa1c2b71b387a7815aa65f88ce0229841826633d93723e"
 SRC_URI[spdx-0.13.6.sha256sum] = "646c5a367da914e3babcb9cd8e91c37ccaac42325b8f86f036513ad103f2a716"
@@ -497,13 +500,16 @@ SRC_URI[stable_deref_trait-1.2.1.sha256sum] = "6ce2be8dc25455e1f91df71bfa12ad37d
 SRC_URI[strip-ansi-escapes-0.2.1.sha256sum] = "2a8f8038e7e7969abb3f1b7c2a811225e9296da208539e0f79c5251d6cac0025"
 SRC_URI[strsim-0.11.1.sha256sum] = "7da8b5736845d9f2fcb837ea5d9e2628564b3b043a70948a3f0b778838c5fb4f"
 SRC_URI[syn-2.0.118.sha256sum] = "1b9ae57f904213ebb649ce6895b8a66c66f0203b9319718f69a5612a065b1422"
-SRC_URI[syn-3.0.6.sha256sum] = "8593e8e72159ed2257d083c7a454a85cbf854f37a0966d8d483aff8c8a3ebcee"
+SRC_URI[syn-3.0.9.sha256sum] = "d78c8dee4c7bf0e14673097256fed6142ce9d3b85a408189d07482442145823b"
 SRC_URI[synstructure-0.13.2.sha256sum] = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
-SRC_URI[tar-codec-0.0.16.sha256sum] = "6875ba507bbec6022500f46477159a03f07ebdffdb4ea043254974531df1dac2"
-SRC_URI[tar-framing-0.0.16.sha256sum] = "49727b1a300514960d425d0e741a7da3e693170f3db39de3180fdbbc07e542c5"
+SRC_URI[tar-codec-0.0.18.sha256sum] = "57e49f65fba3d570e68ef8130a09ed553e6ab88d2596488e0a6d8e2fb0fc679f"
+SRC_URI[tar-framing-0.0.18.sha256sum] = "33e7456b6adc17327405b2c68a8725b129ce4c540f04cfa56a4ba69a04268566"
 SRC_URI[temp-env-0.3.6.sha256sum] = "96374855068f47402c3121c6eed88d29cb1de8f3ab27090e273e420bdabcf050"
 SRC_URI[tempfile-3.27.0.sha256sum] = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
 SRC_URI[terminal_size-0.4.4.sha256sum] = "230a1b821ccbd75b185820a1f1ff7b14d21da1e442e22c0863ea5f08771a8874"
+SRC_URI[test-case-3.4.0.sha256sum] = "124953e7f67cb0b2fcfb87e899e4ae5a64fb68e2e160767933cc67b646fb0042"
+SRC_URI[test-case-core-3.4.0.sha256sum] = "bd097615b407247e102046ba34426bb594923ab3554cf0f3cdfed050f1a5a3e8"
+SRC_URI[test-case-macros-3.4.0.sha256sum] = "f4ce35ece947bccac166e1ded639133827a953f69a48ba134d17f91108333082"
 SRC_URI[textwrap-0.16.4.sha256sum] = "6ecfad6c3abc80a577f2b91c1e412ee57e7a060d430b553c1b0c940974ebcd49"
 SRC_URI[thiserror-2.0.21.sha256sum] = "09e52cb86a36cede5cb101bf8908837b3e4c6e5e59fe7fd85c23fb56200d189e"
 SRC_URI[thiserror-impl-2.0.21.sha256sum] = "fe5197923287db20a58125f0bc85c062f7f2c892de97b18c356f9efb14b28524"
@@ -511,12 +517,12 @@ SRC_URI[thread_local-1.1.9.sha256sum] = "f60246a4944f24f6e018aa17cdeffb7818b7635
 SRC_URI[tinystr-0.8.2.sha256sum] = "42d3e9c45c09de15d06dd8acf5f4e0e399e85927b7f00711024eb7ae10fa4869"
 SRC_URI[tinyvec-1.11.0.sha256sum] = "3e61e67053d25a4e82c844e8424039d9745781b3fc4f32b8d55ed50f5f667ef3"
 SRC_URI[tinyvec_macros-0.1.1.sha256sum] = "1f3ccbac311fea05f86f61904b462b55fb3df8837a366dfc601a0161d0532f20"
-SRC_URI[tokio-1.53.2.sha256sum] = "e95f91fcc7a621e8b030f6aa23c71fe9838ae2fb4d8118b75602a328f5144044"
+SRC_URI[tokio-1.54.1.sha256sum] = "b52fd3255258d26fac7264ab5a76b53c13367136dc011d3d6ad4f8ed070396a3"
 SRC_URI[tokio-macros-2.7.0.sha256sum] = "385a6cb71ab9ab790c5fe8d67f1645e6c450a7ce006a33de03daa956cf70a496"
 SRC_URI[tokio-stream-0.1.19.sha256sum] = "a3d06f0b082ba57c26b79407372e57cf2a1e28124f78e9479fe80322cf53420b"
-SRC_URI[toml-1.1.6+spec-1.1.0.sha256sum] = "920602543f0911ab71da12c50d59701da54c196d1a2bf5cb4b75667f137a406a"
-SRC_URI[toml_datetime-1.1.1+spec-1.1.0.sha256sum] = "3165f65f62e28e0115a00b2ebdd37eb6f3b641855f9d636d3cd4103767159ad7"
-SRC_URI[toml_edit-0.25.15+spec-1.1.0.sha256sum] = "1340ea94a5856333492c9064b02c778b191dd2c853778d9609debdcdfea3a614"
+SRC_URI[toml-1.1.8+spec-1.1.0.sha256sum] = "20489e00e4d8741d6be680764cc12e270655e375a20d1011e844a9c3379e678d"
+SRC_URI[toml_datetime-1.1.3+spec-1.1.0.sha256sum] = "173f25c883cd2176a2d8212155638c0a60d484a9d84546d270866f40f56b6e49"
+SRC_URI[toml_edit-0.25.17+spec-1.1.0.sha256sum] = "e3641d5bbb5349a79e1020a242d251efbc546ad8048d133958323ce9c40a9c9c"
 SRC_URI[toml_parser-1.1.5+spec-1.1.0.sha256sum] = "baa693a8032d7e1cada7d0041e96126df243179ff061456783ac7f12bda4744c"
 SRC_URI[toml_writer-1.1.3+spec-1.1.0.sha256sum] = "06bdbd8cfc056b8d2e2e85f29b56a3bdbecb527cef81eb39e3e7b98af4652770"
 SRC_URI[tracing-0.1.44.sha256sum] = "63e71662fa4b2a2c3a26f570f037eb95bb1f85397f3cd8076caed2f026a6d100"
@@ -529,12 +535,12 @@ SRC_URI[tracing-test-macro-0.2.6.sha256sum] = "ad06847b7afb65c7866a36664b75c40b8
 SRC_URI[typenum-1.20.1.sha256sum] = "b6f5e870be6c3b371b77fe0ee0bafb859fa4964b4404c27de1d380043c4dda20"
 SRC_URI[ucd-trie-0.1.7.sha256sum] = "2896d95c02a80c6d6a5d6e953d479f5ddf2dfdb6a244441010e373ac0fb88971"
 SRC_URI[unicode-ident-1.0.24.sha256sum] = "e6e4313cd5fcd3dad5cafa179702e2b244f760991f45397d14d4ebf38247da75"
-SRC_URI[unicode-width-0.2.2.sha256sum] = "b4ac048d71ede7ee76d585517add45da530660ef4390e49b098733c6e897f254"
+SRC_URI[unicode-width-0.2.3.sha256sum] = "ca718471876992059f251e33aafc334346ada08042b7661dd1fe313a9bced557"
 SRC_URI[unscanny-0.1.0.sha256sum] = "e9df2af067a7953e9c3831320f35c1cc0600c30d44d9f7a12b01db1cd88d6b47"
 SRC_URI[url-2.5.8.sha256sum] = "ff67a8a4397373c3ef660812acab3268222035010ab8680ec4215f38ba3d0eed"
 SRC_URI[utf8_iter-1.0.4.sha256sum] = "b6c140620e7ffbb22c2dee59cafe6084a59b5ffc27a8859a5f0d494b5d52b6be"
 SRC_URI[utf8parse-0.2.2.sha256sum] = "06abde3611657adf66d383f00b093d7faecc7fa57071cce2578660c9f1010821"
-SRC_URI[uuid-1.28.0.sha256sum] = "7cc1186384beb7dd8eedea376413fd654937285ea6c9cfbb928dc3043ea4b606"
+SRC_URI[uuid-1.29.0.sha256sum] = "4a0e2d11620c50695fe12bbbfde96b3477fe606e7284c22d505c12ce51214514"
 SRC_URI[valuable-0.1.1.sha256sum] = "ba73ea9cf16a25df0c8caa16c51acb937d5712a8429db78a3ee29d5dcacd3a65"
 SRC_URI[version_check-0.9.5.sha256sum] = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
 SRC_URI[vte-0.14.1.sha256sum] = "231fdcd7ef3037e8330d8e17e61011a2c244126acc0a982f4040ac3f9f0bc077"
diff --git a/meta/recipes-devtools/python/python3-uv-build_0.13.8.bb b/meta/recipes-devtools/python/python3-uv-build_0.13.13.bb
similarity index 39%
rename from meta/recipes-devtools/python/python3-uv-build_0.13.8.bb
rename to meta/recipes-devtools/python/python3-uv-build_0.13.13.bb
index 68ad48b1b8..e906e273ee 100644
--- a/meta/recipes-devtools/python/python3-uv-build_0.13.8.bb
+++ b/meta/recipes-devtools/python/python3-uv-build_0.13.13.bb
@@ -1,17 +1,51 @@
+# FIXME: the LIC_FILES_CHKSUM values have been updated by 'devtool upgrade'.
+# The following is the difference between the old and the new license text.
+# Please update the LICENSE value if needed, and summarize the changes in
+# the commit message via 'License-Update:' tag.
+# (example: 'License-Update: copyright years updated.')
+#
+# The changes:
+#
+# --- LICENSE-MIT
+# +++ LICENSE-MIT
+# @@ -1,6 +1,7 @@
+#  MIT License
+#  
+# -Copyright (c) 2025 Astral Software Inc.
+# +Copyright (c) 2025-2026 Astral Software Inc.
+# +Copyright (c) 2026 OpenAI
+#  
+#  Permission is hereby granted, free of charge, to any person obtaining a copy
+#  of this software and associated documentation files (the "Software"), to deal
+# --- crates/uv-build/LICENSE-MIT
+# +++ crates/uv-build/LICENSE-MIT
+# @@ -1,6 +1,7 @@
+#  MIT License
+#  
+# -Copyright (c) 2025 Astral Software Inc.
+# +Copyright (c) 2025-2026 Astral Software Inc.
+# +Copyright (c) 2026 OpenAI
+#  
+#  Permission is hereby granted, free of charge, to any person obtaining a copy
+#  of this software and associated documentation files (the "Software"), to deal
+# 
+#
+
 SUMMARY = "The build backend part of an 'An extremely fast Python package and project manager, written in Rust.'"
 HOMEPAGE = "https://pypi.org/project/uv-build/"
 
 LICENSE = "Apache-2.0 AND BSD-2-Clause AND MIT"
 LIC_FILES_CHKSUM = "file://LICENSE-APACHE;md5=86d3f3a95c324c9479bd8986968f4327 \
-                    file://LICENSE-MIT;md5=45674e482567aa99fe883d3270b11184 \
+                    file://LICENSE-MIT;md5=50cd33bda47dd793f2801b515c703763 \
                     file://crates/uv-build/LICENSE-APACHE;md5=86d3f3a95c324c9479bd8986968f4327 \
-                    file://crates/uv-build/LICENSE-MIT;md5=45674e482567aa99fe883d3270b11184 \
+                    file://crates/uv-build/LICENSE-MIT;md5=50cd33bda47dd793f2801b515c703763 \
                     file://crates/uv-pep440/License-Apache;md5=e23fadd6ceef8c618fc1c65191d846fa \
                     file://crates/uv-pep440/License-BSD;md5=ef7a6027dc4c2389b9afad7e690274c7 \
                     file://crates/uv-pep508/License-Apache;md5=e23fadd6ceef8c618fc1c65191d846fa \
-                    file://crates/uv-pep508/License-BSD;md5=ef7a6027dc4c2389b9afad7e690274c7"
+                    file://crates/uv-pep508/License-BSD;md5=ef7a6027dc4c2389b9afad7e690274c7 \
+                    "
 
-SRC_URI[sha256sum] = "038c16dc60d63c336cb5364000e11068c79dd0142682fbd4ae3e5470c11fddc5"
+SRC_URI[sha256sum] = "4336d47a34f6162f907af241091bbb3b38db7d612436b861de5c931ad9727838"
 
 require ${BPN}-crates.inc
 
-- 
2.47.1


--===============7730871054135958454==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-uv-build-upgrade-0.13.8-0.13.13.patch"

RnJvbSAxZWRhNmJlOWM4YmMyNTY5YTU5ODliMDZhZDViOTgzMzM1NTA1MTBkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxOToyMToxMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtdXYtYnVpbGQ6IHVwZ3JhZGUgMC4xMy44IC0+IDAuMTMuMTMKCi0tLQogLi4uL3B5dGhv
bi9weXRob24zLXV2LWJ1aWxkLWNyYXRlcy5pbmMgICAgICAgIHwgOTAgKysrKysrKysrKy0tLS0t
LS0tLQogLi4uXzAuMTMuOC5iYiA9PiBweXRob24zLXV2LWJ1aWxkXzAuMTMuMTMuYmJ9IHwgNDIg
KysrKysrKystCiAyIGZpbGVzIGNoYW5nZWQsIDg2IGluc2VydGlvbnMoKyksIDQ2IGRlbGV0aW9u
cygtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtdXYtYnVp
bGRfMC4xMy44LmJiID0+IHB5dGhvbjMtdXYtYnVpbGRfMC4xMy4xMy5iYn0gKDM5JSkKCmRpZmYg
LS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGQtY3Jh
dGVzLmluYyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZC1j
cmF0ZXMuaW5jCmluZGV4IDUzNTQwMTBiNDMuLjcwNWQ3YzE4M2MgMTAwNjQ0Ci0tLSBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZC1jcmF0ZXMuaW5jCisrKyBi
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZC1jcmF0ZXMuaW5j
CkBAIC0xMSwxMyArMTEsMTMgQEAgU1JDX1VSSSArPSAiIFwKICAgICBjcmF0ZTovL2NyYXRlcy5p
by9hbnN0eWxlLXF1ZXJ5LzEuMS41IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9hbnN0eWxlLXdp
bmNvbi8zLjAuMTEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2FueWhvdy8xLjAuMTA0IFwKLSAg
ICBjcmF0ZTovL2NyYXRlcy5pby9hcmNoaXZlLXRyYWl0LzAuMC4xNiBcCisgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vYXJjaGl2ZS10cmFpdC8wLjAuMTggXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Fy
Y3N0ci8xLjIuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXJyYXl2ZWMvMC43LjggXAogICAg
IGNyYXRlOi8vY3JhdGVzLmlvL2FzdHJhbC1tYWlsLWhlYWRlcnMvMC4wLjEgXAogICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL2FzdHJhbC10b2tpby10YXIvMC43LjEgXAogICAgIGNyYXRlOi8vY3JhdGVz
LmlvL2FzdHJhbC12ZXJzaW9uLXJhbmdlcy8wLjIuMyBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
YXN0cmFsX2FzeW5jX3ppcC8wLjAuMjIgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2FzdHJhbF9h
c3luY196aXAvMC4wLjI0IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9hc3luYy1jb21wcmVzc2lv
bi8wLjQuNTAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2F1dG9jZmcvMS41LjAgXAogICAgIGNy
YXRlOi8vY3JhdGVzLmlvL2JhY2tvbi8xLjYuMCBcCkBAIC00Niw3ICs0Niw3IEBAIFNSQ19VUkkg
Kz0gIiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY29uc29sZS8wLjE2LjYgXAogICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL2NwdWZlYXR1cmVzLzAuMi4xNyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
Y3B1ZmVhdHVyZXMvMC4zLjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2NyYzMyZmFzdC8xLjUu
MiBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY3JjMzJmYXN0LzEuNS4zIFwKICAgICBjcmF0ZTov
L2NyYXRlcy5pby9jcnlwdG8tY29tbW9uLzAuMS43IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9j
cnlwdG8tY29tbW9uLzAuMi4yIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9jc3YvMS40LjAgXApA
QCAtODcsNyArODcsNyBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Z1
dHVyZXMtdXRpbC8wLjMuMzQgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2dlbmVyaWMtYXJyYXkv
MC4xNC43IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9nZXRyYW5kb20vMC40LjMgXAotICAgIGNy
YXRlOi8vY3JhdGVzLmlvL2dsb2JzZXQvMC40LjIwIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9n
bG9ic2V0LzAuNC4yMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vaGFzaGJyb3duLzAuMTUuNSBc
CiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vaGFzaGJyb3duLzAuMTcuMSBcCiAgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vaGVjay8wLjUuMCBcCkBAIC0xMTgsNyArMTE4LDcgQEAgU1JDX1VSSSArPSAiIFwK
ICAgICBjcmF0ZTovL2NyYXRlcy5pby9qcy1zeXMvMC4zLjkxIFwKICAgICBjcmF0ZTovL2NyYXRl
cy5pby9qdW5jdGlvbi8yLjEuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vbGF6eV9zdGF0aWMv
MS41LjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2xpYmMvMC4yLjE4OSBcCisgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vbGliYy8wLjIuMTkxIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9saW51eC1y
YXctc3lzLzAuMTIuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vbGl0ZW1hcC8wLjguMSBcCiAg
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vbG9ja19hcGkvMC40LjE0IFwKQEAgLTE2OSwyMiArMTY5LDIy
IEBAIFNSQ19VUkkgKz0gIiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcmt5di8wLjguMTggXAog
ICAgIGNyYXRlOi8vY3JhdGVzLmlvL3JreXZfZGVyaXZlLzAuOC4xOCBcCiAgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vcnVzdGMtaGFzaC8yLjEuMyBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcnVzdGl4
LzEuMS41IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9ydXN0aXgvMS4xLjYgXAogICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3J1c3RpeC1saW51eC1wcm9jZnMvMC4xLjEgXAogICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL3J1c3R2ZXJzaW9uLzEuMC4yMiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcnl1LzEu
MC4yMyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2FtZS1maWxlLzEuMC42IFwKLSAgICBjcmF0
ZTovL2NyYXRlcy5pby9zY2hlbWFycy8xLjIuMiBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2No
ZW1hcnNfZGVyaXZlLzEuMi4yIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9zY2hlbWFycy8xLjIu
MyBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2NoZW1hcnNfZGVyaXZlLzEuMi4zIFwKICAgICBj
cmF0ZTovL2NyYXRlcy5pby9zY29wZWd1YXJkLzEuMi4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5p
by9zZWFoYXNoLzQuMS4wIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9zZWxmLXJlcGxhY2UvMS41
LjAgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NlbGYtcmVwbGFjZS8xLjUuMSBcCiAgICAgY3Jh
dGU6Ly9jcmF0ZXMuaW8vc2VyZGUvMS4wLjIyOSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2Vy
ZGVfY29yZS8xLjAuMjI5IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zZXJkZV9kZXJpdmUvMS4w
LjIyOSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2VyZGVfZGVyaXZlX2ludGVybmFscy8wLjMw
LjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NlcmRlX2pzb24vMS4wLjE1MSBcCi0gICAgY3Jh
dGU6Ly9jcmF0ZXMuaW8vc2VyZGVfc3Bhbm5lZC8xLjEuMSBcCisgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vc2VyZGVfanNvbi8xLjAuMTU0IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9zZXJkZV9zcGFu
bmVkLzEuMS4zIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zaGEyLzAuMTAuOSBcCiAgICAgY3Jh
dGU6Ly9jcmF0ZXMuaW8vc2hhMi8wLjExLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NoYXJk
ZWQtc2xhYi8wLjEuNyBcCkBAIC0xOTMsNyArMTkzLDcgQEAgU1JDX1VSSSArPSAiIFwKICAgICBj
cmF0ZTovL2NyYXRlcy5pby9zaW1kdXRmOC8wLjEuNSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
c2ltaWxhci8yLjcuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2xhYi8wLjQuMTIgXAotICAg
IGNyYXRlOi8vY3JhdGVzLmlvL3NtYWxsdmVjLzEuMTYuMiBcCisgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vc21hbGx2ZWMvMS4xNi40IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zbWF3ay8wLjMuMiBc
CiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc29ja2V0Mi8wLjYuMyBcCiAgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vc3BkeC8wLjEzLjYgXApAQCAtMjAxLDEzICsyMDEsMTYgQEAgU1JDX1VSSSArPSAiIFwK
ICAgICBjcmF0ZTovL2NyYXRlcy5pby9zdHJpcC1hbnNpLWVzY2FwZXMvMC4yLjEgXAogICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3N0cnNpbS8wLjExLjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3N5
bi8yLjAuMTE4IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9zeW4vMy4wLjYgXAorICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3N5bi8zLjAuOSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc3luc3RydWN0
dXJlLzAuMTMuMiBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGFyLWNvZGVjLzAuMC4xNiBcCi0g
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGFyLWZyYW1pbmcvMC4wLjE2IFwKKyAgICBjcmF0ZTovL2Ny
YXRlcy5pby90YXItY29kZWMvMC4wLjE4IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby90YXItZnJh
bWluZy8wLjAuMTggXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RlbXAtZW52LzAuMy42IFwKICAg
ICBjcmF0ZTovL2NyYXRlcy5pby90ZW1wZmlsZS8zLjI3LjAgXAogICAgIGNyYXRlOi8vY3JhdGVz
LmlvL3Rlcm1pbmFsX3NpemUvMC40LjQgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rlc3QtY2Fz
ZS8zLjQuMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGVzdC1jYXNlLWNvcmUvMy40LjAgXAor
ICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rlc3QtY2FzZS1tYWNyb3MvMy40LjAgXAogICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3RleHR3cmFwLzAuMTYuNCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGhp
c2Vycm9yLzIuMC4yMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGhpc2Vycm9yLWltcGwvMi4w
LjIxIFwKQEAgLTIxNSwxMiArMjE4LDEyIEBAIFNSQ19VUkkgKz0gIiBcCiAgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vdGlueXN0ci8wLjguMiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGlueXZlYy8x
LjExLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rpbnl2ZWNfbWFjcm9zLzAuMS4xIFwKLSAg
ICBjcmF0ZTovL2NyYXRlcy5pby90b2tpby8xLjUzLjIgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlv
L3Rva2lvLzEuNTQuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9raW8tbWFjcm9zLzIuNy4w
IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby90b2tpby1zdHJlYW0vMC4xLjE5IFwKLSAgICBjcmF0
ZTovL2NyYXRlcy5pby90b21sLzEuMS42K3NwZWMtMS4xLjAgXAotICAgIGNyYXRlOi8vY3JhdGVz
LmlvL3RvbWxfZGF0ZXRpbWUvMS4xLjErc3BlYy0xLjEuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vdG9tbF9lZGl0LzAuMjUuMTUrc3BlYy0xLjEuMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
dG9tbC8xLjEuOCtzcGVjLTEuMS4wIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby90b21sX2RhdGV0
aW1lLzEuMS4zK3NwZWMtMS4xLjAgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RvbWxfZWRpdC8w
LjI1LjE3K3NwZWMtMS4xLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RvbWxfcGFyc2VyLzEu
MS41K3NwZWMtMS4xLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RvbWxfd3JpdGVyLzEuMS4z
K3NwZWMtMS4xLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RyYWNpbmcvMC4xLjQ0IFwKQEAg
LTIzMywxMiArMjM2LDEyIEBAIFNSQ19VUkkgKz0gIiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
dHlwZW51bS8xLjIwLjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3VjZC10cmllLzAuMS43IFwK
ICAgICBjcmF0ZTovL2NyYXRlcy5pby91bmljb2RlLWlkZW50LzEuMC4yNCBcCi0gICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vdW5pY29kZS13aWR0aC8wLjIuMiBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
dW5pY29kZS13aWR0aC8wLjIuMyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdW5zY2FubnkvMC4x
LjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3VybC8yLjUuOCBcCiAgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vdXRmOF9pdGVyLzEuMC40IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby91dGY4cGFyc2Uv
MC4yLjIgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3V1aWQvMS4yOC4wIFwKKyAgICBjcmF0ZTov
L2NyYXRlcy5pby91dWlkLzEuMjkuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdmFsdWFibGUv
MC4xLjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3ZlcnNpb25fY2hlY2svMC45LjUgXAogICAg
IGNyYXRlOi8vY3JhdGVzLmlvL3Z0ZS8wLjE0LjEgXApAQCAtMzA3LDEzICszMTAsMTMgQEAgU1JD
X1VSSVthbnN0eWxlLXBhcnNlLTEuMC4wLnNoYTI1NnN1bV0gPSAiNTJjZTdmMzhiMjQyMzE5Zjdj
YWJhYTY4MTMwNTU0NjcwNjNlY2QKIFNSQ19VUklbYW5zdHlsZS1xdWVyeS0xLjEuNS5zaGEyNTZz
dW1dID0gIjQwYzQ4ZjcyZmQ1M2NkMjg5MTA0ZmM2NDA5OWFiY2E3M2RiNDE2NmFkODZlYTBiNDM0
MWFiZTY1YWY4M2RhZGMiCiBTUkNfVVJJW2Fuc3R5bGUtd2luY29uLTMuMC4xMS5zaGEyNTZzdW1d
ID0gIjI5MWU2YTI1MGZmODZjZDRhODIwMTEyZmI4ODk4ODA4YTM2NmQ4ZjlmNThjZTE2ZDFmNTM4
MzUzYWQ1NTc0N2QiCiBTUkNfVVJJW2FueWhvdy0xLjAuMTA0LnNoYTI1NnN1bV0gPSAiMzMwYTVl
ZDA3ZmE1NGU0NzAyYzlkNmM0MTc0Zjc0NDI3ZmMwZWY2ZTIxNGJiZDY3N2FlNTBhNTA5OTk0NjQ3
MCIKLVNSQ19VUklbYXJjaGl2ZS10cmFpdC0wLjAuMTYuc2hhMjU2c3VtXSA9ICIwYjUwNDBjYTkz
NWMwOTg4OGU3ZGZiMDQzODNiNGQ2MmZhMzU3MWUyNWJjNjZiNmYzNDViNTkxZTk3OTU4NTI0Igor
U1JDX1VSSVthcmNoaXZlLXRyYWl0LTAuMC4xOC5zaGEyNTZzdW1dID0gIjUzZjUwZmNiYzQwNzlk
Yjk5OWRhMDNlMTBmNGYxYWEyNjYxZDc3ZGU3OGI0OWU4MTY1NzMxMDdkN2QyMzU0ZWUiCiBTUkNf
VVJJW2FyY3N0ci0xLjIuMC5zaGEyNTZzdW1dID0gIjAzOTE4YzNkYmQ3NzAxYTg1YzZiOTg4Nzcz
MmUyOTIxMTc1ZjI2YzM1MGI0NTYzODQxZDA5NThjMjFkNTdlNmQiCiBTUkNfVVJJW2FycmF5dmVj
LTAuNy44LnNoYTI1NnN1bV0gPSAiZDNmYjY3YTZlMDhhY2YyNGZkZWNjYmFjMmNiNmFjNDMwNTgy
NWJkMWYxMTc0NjJlMGU2ZjJmMTkzMzQ1YWQ1NiIKIFNSQ19VUklbYXN0cmFsLW1haWwtaGVhZGVy
cy0wLjAuMS5zaGEyNTZzdW1dID0gImRjMDE5ZWNjYTgyY2ZjOTFmZmEzMWFiNGZmZTcwNWFhYTcw
NjM5OTg0MGE3MTUyOTI2YjdlZWU3MzZkYTQxMGEiCiBTUkNfVVJJW2FzdHJhbC10b2tpby10YXIt
MC43LjEuc2hhMjU2c3VtXSA9ICI4MjFlZDM2ZGFmN2M0MGQwMGE3YjYyNzU5Zjk4MzNmYjI3OWZi
N2M4N2RkOTg5ZWMwYTRkNjI2ZGNkOGQxZGNhIgogU1JDX1VSSVthc3RyYWwtdmVyc2lvbi1yYW5n
ZXMtMC4yLjMuc2hhMjU2c3VtXSA9ICJiMzE1YWNjNGRjN2YwZDNjY2RkNTU3YTAxYjZhODlmYTJk
ODk2ZTk5YTQ1MGI5OGU4MjlmYzgxNTJmMGIyZjk4IgotU1JDX1VSSVthc3RyYWxfYXN5bmNfemlw
LTAuMC4yMi5zaGEyNTZzdW1dID0gIjBmODUwOGQwOWM2YmM2YWJkNDI3NjdkMWQ0M2M3NzAyODkx
NjkxNDg0ODc1Y2U5NGY3OTk3ZGExMzAxZDk1ZTkiCitTUkNfVVJJW2FzdHJhbF9hc3luY196aXAt
MC4wLjI0LnNoYTI1NnN1bV0gPSAiYWRlZmI5ODIzNGQ5MGU5ODk0NGM3Yjk1MmFkMDg4MmNjZDkw
MDlmOWE4ZmU2NWQwODZmMTk5ZmM0OWEzZjE5ZiIKIFNSQ19VUklbYXN5bmMtY29tcHJlc3Npb24t
MC40LjUwLnNoYTI1NnN1bV0gPSAiZWUxOWJkOTliNDNlMzY5MWFjYmFkNGU4NDA0MjBhNDg4MWNl
YTZjMGI2NmEyMDgxMjVhODI0ZjhmZDUzZjVhMSIKIFNSQ19VUklbYXV0b2NmZy0xLjUuMC5zaGEy
NTZzdW1dID0gImMwODYwNmY4YzNjYmY0Y2U2ZWM4ZTI4ZmIwMDE0YTJjMDg2NzA4ZmU5NTRlYWE4
ODUzODRhNjE2NTE3MmU3ZTgiCiBTUkNfVVJJW2JhY2tvbi0xLjYuMC5zaGEyNTZzdW1dID0gImNm
ZmIwZTkzMTg3NWI2NjZmYzRmY2IyMGZlZTUyZTliYmQxZWY4MzZmZDllOWUwNGVjMjE1NTVmOWY4
NWY3ZWYiCkBAIC0zNDIsNyArMzQ1LDcgQEAgU1JDX1VSSVtjb21wcmVzc2lvbi1jb3JlLTAuNC4z
My5zaGEyNTZzdW1dID0gIjZlOGNjYzRlYTlmNmFjYzMyZDEwMmMwZjZkNDcxZDExZDkKIFNSQ19V
UklbY29uc29sZS0wLjE2LjYuc2hhMjU2c3VtXSA9ICJlOTZhNDk1Njc3NGMxM2MxMjZhOGI1YWY0
ZGFhNzkzODRmNGQ4MjY1MzRjOTVhMDJkNzZhZmIzOWUyYWI2NGUzIgogU1JDX1VSSVtjcHVmZWF0
dXJlcy0wLjIuMTcuc2hhMjU2c3VtXSA9ICI1OWVkNTgzOGVlYmIyNmEyYmIyZTU4ZjZkNWI1MzE2
OTg5YWU5ZDA4YmFiMTBlMGU2ZDEwM2U2NTZkMWIwMjgwIgogU1JDX1VSSVtjcHVmZWF0dXJlcy0w
LjMuMC5zaGEyNTZzdW1dID0gIjhiMmE0MTM5M2Y2NmYxNmIwODIzYmI3OTA5NGQ1NGFjNWZiZDM0
YWIyOTJkZGFmYjlhMDQ1NmFjOWY4N2QyMDEiCi1TUkNfVVJJW2NyYzMyZmFzdC0xLjUuMi5zaGEy
NTZzdW1dID0gIjAxYTc3OTlmZDZiODUyZGIwZTYxNzI4ZGRlOWEyMDRjNDIzYjQ0ZDY4OWRiZDQz
MjUyMjU0MzYxNGI0OTBlNzgiCitTUkNfVVJJW2NyYzMyZmFzdC0xLjUuMy5zaGEyNTZzdW1dID0g
IjBiYTEwNmU4NDQwNDVkZGMwMmMyMDc2OGFjNGIwYjdjYjQ1ZjJjYzJlY2JkODMzYWM5ZjVkYWNi
MTgzYzIwNTUiCiBTUkNfVVJJW2NyeXB0by1jb21tb24tMC4xLjcuc2hhMjU2c3VtXSA9ICI3OGM4
MjkyMDU1ZDFjMWRmMGNjZTVkMTgwMzkzZGM4Y2NlMGFiZWMwYTcxMDJhZGI2YzdiMWVlZjYwMTZk
NjBhIgogU1JDX1VSSVtjcnlwdG8tY29tbW9uLTAuMi4yLnNoYTI1NnN1bV0gPSAiY2U2ZTRjOTYx
ZDZjZDZjOWE4NmRiNDE4Mzg3NDI1ZThiZGVhZjA1YjNjOGJjMTQxMWU2ZGNhNGMyNTJmMTQ1MyIK
IFNSQ19VUklbY3N2LTEuNC4wLnNoYTI1NnN1bV0gPSAiNTJjZDlkNjhjZjdlZmM2ZGRmYWFlZTQy
ZTcyODhkM2E5OWQ2MTNkNGI1MGY3NmNlOTgyN2FlMGM2ZTE0ZjkzOCIKQEAgLTM4Myw3ICszODYs
NyBAQCBTUkNfVVJJW2Z1dHVyZXMtdGFzay0wLjMuMzQuc2hhMjU2c3VtXSA9ICJjZDQxN2RlM2Qx
ZDAxNWZjM2JmZDJiMWVhNDZkZmM3YmFiNzJlZgogU1JDX1VSSVtmdXR1cmVzLXV0aWwtMC4zLjM0
LnNoYTI1NnN1bV0gPSAiMGQ1MGE5MjQ2N2Y4YmE1ZGQ2ZTNlZTVkNGJkMDRkNzNhYjJlNGUxYzQ0
NDc0YTA2NzQ4MjFkZmNlMTRiNzliYyIKIFNSQ19VUklbZ2VuZXJpYy1hcnJheS0wLjE0Ljcuc2hh
MjU2c3VtXSA9ICI4NTY0OWNhNTFmZDcyMjcyZDc4MjFhZGFmMjc0YWQ5MWMyODgyNzc3MTNkOWMx
ODgyMGQ4NDk5YTdmZjY5ZTlhIgogU1JDX1VSSVtnZXRyYW5kb20tMC40LjMuc2hhMjU2c3VtXSA9
ICIzMDBlODgzZDc1NmIyZTRlYzk0ZTAyNzkxZjM5YjA0YjUyMjI3NjEzODg1MmNmYzQxZDlmYjdl
OTA0MTA2MDk5IgotU1JDX1VSSVtnbG9ic2V0LTAuNC4yMC5zaGEyNTZzdW1dID0gIjA3YzM0YTk0
MTA0NjViNDViZDk3ODc0NDNiYzczNzBmMzc3MzViYWQwNGIwZjBjZDU3ZmYxYTMxODZjOTg5ODgi
CitTUkNfVVJJW2dsb2JzZXQtMC40LjIxLnNoYTI1NnN1bV0gPSAiZjk4YjBkODU1MjJkYzBhODI0
Y2ZlYmJjOTU5NGZmNGE5YjI4OWM1NjhiZWEwMzcwMzE5ZGZiZGYyMGNjZGQyZCIKIFNSQ19VUklb
aGFzaGJyb3duLTAuMTUuNS5zaGEyNTZzdW1dID0gIjkyMjljZmU1M2RmZDY5ZjA2MDlhNDlmNjU0
NjFiZDkzMDAxZWExZWY4ODljZDU1MjlkZDE3NjU5M2Y1MzM4YTEiCiBTUkNfVVJJW2hhc2hicm93
bi0wLjE3LjEuc2hhMjU2c3VtXSA9ICJlZDU5MDliNmU4OWEyZGI0NDU2ZTU0Y2Q1ZjY3Mzc5MWQ3
ZWNhNjczMjIwMmJiZjJhOWNjNTA0ZmUyZjliODRhIgogU1JDX1VSSVtoZWNrLTAuNS4wLnNoYTI1
NnN1bV0gPSAiMjMwNGUwMDk4M2Y4N2ZmYjM4YjU1YjQ0NGI1ZTNiNjBhODg0YjVkMzBjMGZjYTdk
ODJmZTMzNDQ5YmJlNTVlYSIKQEAgLTQxNCw3ICs0MTcsNyBAQCBTUkNfVVJJW2ppZmYtc3RhdGlj
LTAuMi4zOC5zaGEyNTZzdW1dID0gIjJjYzk4MTcyNTNjZjdjN2VlNDY4NDQ1MWJkMzI3ZTg4ZDZm
MzY1OAogU1JDX1VSSVtqcy1zeXMtMC4zLjkxLnNoYTI1NnN1bV0gPSAiYjQ5NzE1YjcwNzNmMzg1
YmE0YmM1MjhlNTc0N2QwMmU2NmNiMzljNjE0NmVmYjY2Yjc4MWYxMzFmMGZiMzk5YyIKIFNSQ19V
UklbanVuY3Rpb24tMi4xLjAuc2hhMjU2c3VtXSA9ICJjZGU0OGYzNjUzMGNiZDkxYjY1ZjA1MDEw
MWU2YzA1NmQ2ZWI3NDNjZWEyYThmMGYxOWJlZWY2OWM2NzQyZmY4IgogU1JDX1VSSVtsYXp5X3N0
YXRpYy0xLjUuMC5zaGEyNTZzdW1dID0gImJiZDJiY2I0Yzk2M2YyZGRhZTA2YTJlZmM3ZTlmMzU5
MTMxMjQ3M2M1MGM2Njg1ZTFmMjk4MDY4MzE2ZTY2ZmUiCi1TUkNfVVJJW2xpYmMtMC4yLjE4OS5z
aGEyNTZzdW1dID0gIjNlYWYzZWRlM2ZlZTZkYjFhNGMyZWUwOTFiZjhhOGI0ZGNjZGM2ZDE3ZjY1
NmZiMDc4OTZlZTcyODY3NjEyZjIiCitTUkNfVVJJW2xpYmMtMC4yLjE5MS5zaGEyNTZzdW1dID0g
IjY1Y2Q4N2M5YTZkNjA1MzY1ODBiMzE2YWQ5ODU3MjYxMDQ3MzBhNTE1MWM5OTg0NWYyNDkwNDI4
ZWY5MTI0MGEiCiBTUkNfVVJJW2xpbnV4LXJhdy1zeXMtMC4xMi4xLnNoYTI1NnN1bV0gPSAiMzJh
NjY5NDllMDMwZGEwMGU4YzdkNDQzNGIyNTE2NzBhOTE1NTZmNDE0NDk0MWQzNzQ1Mjc2OWMyNWQ1
OGE1MyIKIFNSQ19VUklbbGl0ZW1hcC0wLjguMS5zaGEyNTZzdW1dID0gIjYzNzM2MDdhNTlmMGJl
NzNhMzliNmZlNDU2YjgxOTJmY2MzNTg1ZjYwMmFmMjA3NTE2MDBlOTc0ZGQ0NTVlNzciCiBTUkNf
VVJJW2xvY2tfYXBpLTAuNC4xNC5zaGEyNTZzdW1dID0gIjIyNDM5OWU3NGI4N2I1ZjM1NTc1MTFk
OThkZmY4YjE0MDg5YjNkYWRhZmNhYjZiYjkzZWFiNjdkM2FhY2U5NjUiCkBAIC00NjUsMjIgKzQ2
OCwyMiBAQCBTUkNfVVJJW3JlbmQtMC41LjMuc2hhMjU2c3VtXSA9ICJjYWRhZGVmMzE3YzJmMjA3
NTVhNjRkN2ZkYzQ4ZjllNzE3OGVlNmIwZTFmN2ZjZQogU1JDX1VSSVtya3l2LTAuOC4xOC5zaGEy
NTZzdW1dID0gImQ5Nzc2MDkzYjdjYTE3MDQ1NGFiMTQwNjk1NGY3YjdkOTdhNTdjNTFkYzZjMDY0
Mjk1N2ZiMmVmMjVjMmQzOTkiCiBTUkNfVVJJW3JreXZfZGVyaXZlLTAuOC4xOC5zaGEyNTZzdW1d
ID0gIjFjMjVlZjYwNGFjN2RkODM5ZDQ0ZDY0NjQ4OTUyZWEyM2M5Nzg2NmYxMjRmZjY3MWIwZWQy
Y2YzYWQ5YmIwNmUiCiBTUkNfVVJJW3J1c3RjLWhhc2gtMi4xLjMuc2hhMjU2c3VtXSA9ICI2YjFl
N2Y5YTQyODU3MWJlMmRjNWJjMDUwNWMxM2ZiNmJmOTM2ODIyYjg5NGVjODdhYmY4YTA4YTRlNTE3
NDJkIgotU1JDX1VSSVtydXN0aXgtMS4xLjUuc2hhMjU2c3VtXSA9ICI4OTFlZmFiYWJlNDE4Njcw
Nzc1ZjE5OWYwZDIzM2Q4NDg0M2MyMjdhMDk0OWE4ODNjZTE1YjM3Yzc4ZDY2MjlkIgorU1JDX1VS
SVtydXN0aXgtMS4xLjYuc2hhMjU2c3VtXSA9ICJlNWU3Njc0MmU1Mjk0MTUzZDRkZGUxMjA3ZGJl
YzViZGQ4MWVlZjZmYWJkYzBkMjExOGJhYmFkYWJmZDg1OGFhIgogU1JDX1VSSVtydXN0aXgtbGlu
dXgtcHJvY2ZzLTAuMS4xLnNoYTI1NnN1bV0gPSAiMmZjODRiZjdlOWFhMTZjNGYyYzc1OGYyNzQx
MmRjOTg0MTM0MWUxNmFhNjgyZDljN2FjMzA4ZmUzZWUxMjA1NiIKIFNSQ19VUklbcnVzdHZlcnNp
b24tMS4wLjIyLnNoYTI1NnN1bV0gPSAiYjM5Y2RlZjBmYTgwMGZjNDQ1MjVjODRjY2I1NGEwMjk5
NjFhODIxNWY5NjE5NzUzNjM1YTljMGQyNTM4ZDQ2ZCIKIFNSQ19VUklbcnl1LTEuMC4yMy5zaGEy
NTZzdW1dID0gIjk3NzRiYTRhNzRkZTVmN2IxYzE0NTFlZDZjZDUyODVhMzJlZGRiNWNjY2I4Y2M2
NTVhNGU1MDAwOWUwNjQ3N2YiCiBTUkNfVVJJW3NhbWUtZmlsZS0xLjAuNi5zaGEyNTZzdW1dID0g
IjkzZmMxZGMzYWFhOWJmZWQ5NWUwMmU2ZWFkYWJiNGJhZjdlMzA3OGIwYmQxYjRkN2I2YjBiNjgz
Nzg5MDA1MDIiCi1TUkNfVVJJW3NjaGVtYXJzLTEuMi4yLnNoYTI1NnN1bV0gPSAiNjg3Mjc0ZDI5
M2I2Y2RjNmU3M2UwZmVlNTIwYmYyMDQ5NjUwMDkwZDcxNjRmODc2NzJkMjEyYTNjNTMwY2Y0YSIK
LVNSQ19VUklbc2NoZW1hcnNfZGVyaXZlLTEuMi4yLnNoYTI1NnN1bV0gPSAiZDk4YzY3NzE2YjQ2
YWYyZjBiOGNmNzUyYWJjOTMwZjZmOWFlY2ZiZjY3MWVjZmI1MzFkYjhhMzFkYmU0ZTJiYSIKK1NS
Q19VUklbc2NoZW1hcnMtMS4yLjMuc2hhMjU2c3VtXSA9ICJhYjUwODgyNmY3NGE3N2NhOWQ1YWJh
NmZmMTliNTIyNTgzZWUzZWFmMjhhMTkzODRmZjNkMGU1ODM1ZmFkZjZlIgorU1JDX1VSSVtzY2hl
bWFyc19kZXJpdmUtMS4yLjMuc2hhMjU2c3VtXSA9ICJlMWMzYTkyMDk0ZmE3ZDYxYWExMjQ2NDU4
NDRmYWNiNmI1NTRkZmM3OTcxMzZkMGY1ZmQxZjg5MGUyYmZmYzY5IgogU1JDX1VSSVtzY29wZWd1
YXJkLTEuMi4wLnNoYTI1NnN1bV0gPSAiOTQxNDNmMzc3MjUxMDlmOTJjMjYyZWQyY2Y1ZTU5YmNl
NzQ5OGMwMWJjYzE1MDJkN2I5YWZlNDM5YTRlOWY0OSIKIFNSQ19VUklbc2VhaGFzaC00LjEuMC5z
aGEyNTZzdW1dID0gIjFjMTA3YjZmNDc4MDg1NGM4YjEyNmUyMjhlYTg4NjlmNGQ3YjcxMjYwZjk2
MmZlZmI1N2I5OTZiODk1OWJhNmIiCi1TUkNfVVJJW3NlbGYtcmVwbGFjZS0xLjUuMC5zaGEyNTZz
dW1dID0gIjAzZWM4MTViNWVhYjQyMGFiODkzZjYzMzkzODc4ZDg5YzkwZmRkOTRjMGJjYzQ0YzA3
YWJiOGFkOTU1NTJmYjciCitTUkNfVVJJW3NlbGYtcmVwbGFjZS0xLjUuMS5zaGEyNTZzdW1dID0g
IjYwOWM1NjA2ZDlkMzU3YjI2ZTRlZTFhN2EwMWJlYWMzOTY2MjhkMGZhMDFlYmJhZGUyYTA5Y2Vm
Yjg4ZTY1YWYiCiBTUkNfVVJJW3NlcmRlLTEuMC4yMjkuc2hhMjU2c3VtXSA9ICI0MTQ4NTkwYWZl
YmFkYTM4NjY4OGYxODc3M2RhNjE3NzkyYmYyZWYwM2ZmYzFlNGNiZDJiMWQ0NWIwMjNlMGJhIgog
U1JDX1VSSVtzZXJkZV9jb3JlLTEuMC4yMjkuc2hhMjU2c3VtXSA9ICI2N2RjYTJjOWM1MWU1OGE0
NzkxYTRiMWVkNTgzMDhiMzljNjQyMjRkMzQ5YTkzNWFiNTAzOWFhMzYwOTQyYTQ4IgogU1JDX1VS
SVtzZXJkZV9kZXJpdmUtMS4wLjIyOS5zaGEyNTZzdW1dID0gImU3YTVkNzEyNjNhNWE3ZDQ3YjQx
ZjZiM2YwNmJhMjc2ZjEwY2MxOGIwOTMxZjE3OTlmNzEwNTc4ZTIzMDkzNDgiCiBTUkNfVVJJW3Nl
cmRlX2Rlcml2ZV9pbnRlcm5hbHMtMC4zMC4wLnNoYTI1NnN1bV0gPSAiZjg1MjEzN2NjZTAzNWQ2
YTRkZjY3Y2NjZTUwNWZmNmIzZTlmZDNhMTBlM2U1MmIyNGRjNzFlNjUwYmIxYTliZCIKLVNSQ19V
Uklbc2VyZGVfanNvbi0xLjAuMTUxLnNoYTI1NnN1bV0gPSAiYzg0MWI1NWVjZGFlMDk4YzgwZGNh
ZTljZjc2N2Y2ZjhhMGMyY2RiMzQxNmJiZWY3MjE4MWRmNGQwZmU3M2YxNCIKLVNSQ19VUklbc2Vy
ZGVfc3Bhbm5lZC0xLjEuMS5zaGEyNTZzdW1dID0gIjY2NjJiNTg3OTUxMWUwNmU4OTk5YThhMjM1
ZDg0ODExM2U5NDJjOTEyNGYyMTE1MTFiMTY0NjZlZTI5OTVmMjYiCitTUkNfVVJJW3NlcmRlX2pz
b24tMS4wLjE1NC5zaGEyNTZzdW1dID0gImU3ZTljYzhiMWI4NTI2NDA3NGZiY2MwMmE4ODY4MGM0
MDk2YjFlNDdkZjhmNzM5ZGNlYjAzYmY0ODJmMDRiZDYiCitTUkNfVVJJW3NlcmRlX3NwYW5uZWQt
MS4xLjMuc2hhMjU2c3VtXSA9ICI5YzE4N2UwYTM2OTQ3MWM1NTBhZjAyOGNiYTU2ZDRmNGZhMmE0
ODlhZDI4MTUxYWU5NWE0ZDM0MGEyYThiNzgyIgogU1JDX1VSSVtzaGEyLTAuMTAuOS5zaGEyNTZz
dW1dID0gImE3NTA3ZDgxOTc2OWQwMWEzNjVhYjcwNzc5NGE0MDg0MzkyYzgyNGY1NGE3YTZhNzg2
MmY4YzNkMDg5MmIyODMiCiBTUkNfVVJJW3NoYTItMC4xMS4wLnNoYTI1NnN1bV0gPSAiNDQ2YmE3
MTc1MDk1MjRjYjNmMjJmMTdlY2MwOTZmMTBmNDgyMmQ3NmFiNWMwYjk4MjJjNWY5YzI4NGU4MjVm
NCIKIFNSQ19VUklbc2hhcmRlZC1zbGFiLTAuMS43LnNoYTI1NnN1bV0gPSAiZjQwY2EzYzQ2ODIz
NzEzZTBkNDIwOTU5MmU4ZDZlODI2YWE1N2U5MjhmMDk3NTI2MTlmYzY5NmM0OTk2MzdmNiIKQEAg
LTQ4OSw3ICs0OTIsNyBAQCBTUkNfVVJJW3NpbWQtYWRsZXIzMi0wLjMuOC5zaGEyNTZzdW1dID0g
ImUzMjBhNmM1YWQzMWQyNzFhZDUyM2RjZjNhZDEzZTI3NjdhZDhiMQogU1JDX1VSSVtzaW1kdXRm
OC0wLjEuNS5zaGEyNTZzdW1dID0gImUzYTlmZTM0ZTNlN2E1MDMxNjA2MDM1MWYzNzE4N2EzZjU0
NmJjZTk1NDk2MTU2NzU0YjYwMWE1ZmE3MWI3NmUiCiBTUkNfVVJJW3NpbWlsYXItMi43LjAuc2hh
MjU2c3VtXSA9ICJiYmJiNWQ5NjU5MTQxNjQ2YWU2NDdiNDJmZTA5NGRhZjZjNjE5MmQxNjIwODcw
YjQ0OWQ5NTU3Zjc0OGIyZGFhIgogU1JDX1VSSVtzbGFiLTAuNC4xMi5zaGEyNTZzdW1dID0gIjBj
NzkwZGUyMzEyNGY5YWI0NDU0NGQ3YWMwNWQ2MDQ0MGFkYzU4NjQ3OWNlNTAxYzFkNmQ3ZGEzY2Q4
YzljZjUiCi1TUkNfVVJJW3NtYWxsdmVjLTEuMTYuMi5zaGEyNTZzdW1dID0gImY5Mzk1ZjBmMGVl
ZTg0OWE5YjcwN2IyZjA2YmI5MmE2YTQyMjA5MGUyMTIzYmIyZWY4ZTg3YTBlNjE4OTJhOGUiCitT
UkNfVVJJW3NtYWxsdmVjLTEuMTYuNC5zaGEyNTZzdW1dID0gImQwZDVkNGIxOTgxYjhiYmJiN2Fl
ZDIwNGNhZTU3MjZkNjgzZDVkNmFjN2U3NGVjNTQxMjJlYTI4ZjMxNWU3YzgiCiBTUkNfVVJJW3Nt
YXdrLTAuMy4yLnNoYTI1NnN1bV0gPSAiYjdjMzg4YzFiNWU5Mzc1NmQwYzc0MDk2NWM0MWU4ODIy
Zjg2NjYyMWQ0MWFjYmRmNjMzNmE2YTE2OGY4ODQwYyIKIFNSQ19VUklbc29ja2V0Mi0wLjYuMy5z
aGEyNTZzdW1dID0gIjNhNzY2ZTExMTA3ODhjMzZmNGZhMWMyYjcxYjM4N2E3ODE1YWE2NWY4OGNl
MDIyOTg0MTgyNjYzM2Q5MzcyM2UiCiBTUkNfVVJJW3NwZHgtMC4xMy42LnNoYTI1NnN1bV0gPSAi
NjQ2YzVhMzY3ZGE5MTRlM2JhYmNiOWNkOGU5MWMzN2NjYWFjNDIzMjViOGY4NmYwMzY1MTNhZDEw
M2YyYTcxNiIKQEAgLTQ5NywxMyArNTAwLDE2IEBAIFNSQ19VUklbc3RhYmxlX2RlcmVmX3RyYWl0
LTEuMi4xLnNoYTI1NnN1bV0gPSAiNmNlMmJlOGRjMjU0NTVlMWY5MWRmNzFiZmExMmFkMzdkCiBT
UkNfVVJJW3N0cmlwLWFuc2ktZXNjYXBlcy0wLjIuMS5zaGEyNTZzdW1dID0gIjJhOGY4MDM4ZTdl
Nzk2OWFiYjNmMWI3YzJhODExMjI1ZTkyOTZkYTIwODUzOWUwZjc5YzUyNTFkNmNhYzAwMjUiCiBT
UkNfVVJJW3N0cnNpbS0wLjExLjEuc2hhMjU2c3VtXSA9ICI3ZGE4YjU3MzY4NDVkOWYyZmNiODM3
ZWE1ZDllMjYyODU2NGIzYjA0M2E3MDk0OGEzZjBiNzc4ODM4YzVmYjRmIgogU1JDX1VSSVtzeW4t
Mi4wLjExOC5zaGEyNTZzdW1dID0gIjFiOWFlNTdmOTA0MjEzZWJiNjQ5Y2U2ODk1YjhhNjZjNjZm
MDIwM2I5MzE5NzE4ZjY5YTU2MTJhMDY1YjE0MjIiCi1TUkNfVVJJW3N5bi0zLjAuNi5zaGEyNTZz
dW1dID0gIjg1OTNlOGU3MjE1OWVkMjI1N2QwODNjN2E0NTRhODVjYmY4NTRmMzdhMDk2NmQ4ZDQ4
M2FmZjhjOGEzZWJjZWUiCitTUkNfVVJJW3N5bi0zLjAuOS5zaGEyNTZzdW1dID0gImQ3OGM4ZGVl
NGM3YmYwZTE0NjczMDk3MjU2ZmVkNjE0MmNlOWQzYjg1YTQwODE4OWQwNzQ4MjQ0MjE0NTgyM2Ii
CiBTUkNfVVJJW3N5bnN0cnVjdHVyZS0wLjEzLjIuc2hhMjU2c3VtXSA9ICI3MjhhNzBmM2RiYWY1
YmFiN2YwYzRiMWFjOGQ3YWU1ZWE2MGE0YjU1NDljOGE1OTE0MzYxYzk5MTQ3YTcwOWQyIgotU1JD
X1VSSVt0YXItY29kZWMtMC4wLjE2LnNoYTI1NnN1bV0gPSAiNjg3NWJhNTA3YmJlYzYwMjI1MDBm
NDY0NzcxNTlhMDNmMDdlYmRmZmRiNGVhMDQzMjU0OTc0NTMxZGYxZGFjMiIKLVNSQ19VUklbdGFy
LWZyYW1pbmctMC4wLjE2LnNoYTI1NnN1bV0gPSAiNDk3MjdiMWEzMDA1MTQ5NjBkNDI1ZDBlNzQx
YTdkYTNlNjkzMTcwZjNkYjM5ZGUzMTgwZmRiYmMwN2U1NDJjNSIKK1NSQ19VUklbdGFyLWNvZGVj
LTAuMC4xOC5zaGEyNTZzdW1dID0gIjU3ZTQ5ZjY1ZmJhM2Q1NzBlNjhlZjgxMzBhMDllZDU1M2U2
YWI4OGQyNTk2NDg4ZTBhNmQ4ZTJmYjBmYzY3OWYiCitTUkNfVVJJW3Rhci1mcmFtaW5nLTAuMC4x
OC5zaGEyNTZzdW1dID0gIjMzZTc0NTZiNmFkYzE3MzI3NDA1YjJjNjhhODcyNWIxMjljZTRjNTQw
ZjA0Y2ZhNTZhNGJhNjlhMDQyNjg1NjYiCiBTUkNfVVJJW3RlbXAtZW52LTAuMy42LnNoYTI1NnN1
bV0gPSAiOTYzNzQ4NTUwNjhmNDc0MDJjMzEyMWM2ZWVkODhkMjljYjFkZThmM2FiMjcwOTBlMjcz
ZTQyMGJkYWJjZjA1MCIKIFNSQ19VUklbdGVtcGZpbGUtMy4yNy4wLnNoYTI1NnN1bV0gPSAiMzI0
OTdlOWE0YzdiMzg1MzJlZmNkZWJlZWY4Nzk3MDdhYTlmNzk0Mjk2YTRmMDI0NGY2ZjY5ZTliYzg1
NzRiZCIKIFNSQ19VUklbdGVybWluYWxfc2l6ZS0wLjQuNC5zaGEyNTZzdW1dID0gIjIzMGExYjgy
MWNjYmQ3NWIxODU4MjBhMWYxZmY3YjE0ZDIxZGExZTQ0MmUyMmMwODYzZWE1ZjA4NzcxYTg4NzQi
CitTUkNfVVJJW3Rlc3QtY2FzZS0zLjQuMC5zaGEyNTZzdW1dID0gIjEyNDk1M2U3ZjY3Y2IwYjJm
Y2ZiODdlODk5ZTRhZTVhNjRmYjY4ZTJlMTYwNzY3OTMzY2M2N2I2NDZmYjAwNDIiCitTUkNfVVJJ
W3Rlc3QtY2FzZS1jb3JlLTMuNC4wLnNoYTI1NnN1bV0gPSAiYmQwOTc2MTViNDA3MjQ3ZTEwMjA0
NmJhMzQ0MjZiYjU5NDkyM2FiMzU1NGNmMGYzY2RmZWQwNTBmMWE1YTNlOCIKK1NSQ19VUklbdGVz
dC1jYXNlLW1hY3Jvcy0zLjQuMC5zaGEyNTZzdW1dID0gImY0Y2UzNWVjZTk0N2JjY2FjMTY2ZTFk
ZWQ2MzkxMzM4MjdhOTUzZjY5YTQ4YmExMzRkMTdmOTExMDgzMzMwODIiCiBTUkNfVVJJW3RleHR3
cmFwLTAuMTYuNC5zaGEyNTZzdW1dID0gIjZlY2ZhZDZjM2FiYzgwYTU3N2YyYjkxYzFlNDEyZWU1
N2U3YTA2MGQ0MzBiNTUzYzFiMGM5NDA5NzRlYmNkNDkiCiBTUkNfVVJJW3RoaXNlcnJvci0yLjAu
MjEuc2hhMjU2c3VtXSA9ICIwOWU1MmNiODZhMzZjZWRlNWNiMTAxYmY4OTA4ODM3YjNlNGM2ZTVl
NTlmZTdmZDg1YzIzZmI1NjIwMGQxODllIgogU1JDX1VSSVt0aGlzZXJyb3ItaW1wbC0yLjAuMjEu
c2hhMjU2c3VtXSA9ICJmZTUxOTc5MjMyODdkYjIwYTU4MTI1ZjBiYzg1YzA2MmY3ZjJjODkyZGU5
N2IxOGMzNTZmOWVmYjE0YjI4NTI0IgpAQCAtNTExLDEyICs1MTcsMTIgQEAgU1JDX1VSSVt0aHJl
YWRfbG9jYWwtMS4xLjkuc2hhMjU2c3VtXSA9ICJmNjAyNDZhNDk0NGYyNGY2ZTAxOGFhMTdjZGVm
ZmI3ODE4Yjc2MzUKIFNSQ19VUklbdGlueXN0ci0wLjguMi5zaGEyNTZzdW1dID0gIjQyZDNlOWM0
NWMwOWRlMTVkMDZkZDhhY2Y1ZjRlMGUzOTllODU5MjdiN2YwMDcxMTAyNGViN2FlMTBmYTQ4Njki
CiBTUkNfVVJJW3Rpbnl2ZWMtMS4xMS4wLnNoYTI1NnN1bV0gPSAiM2U2MWU2NzA1M2QyNWE0ZTgy
Yzg0NGU4NDI0MDM5ZDk3NDU3ODFiM2ZjNGYzMmI4ZDU1ZWQ1MGY1ZjY2N2VmMyIKIFNSQ19VUklb
dGlueXZlY19tYWNyb3MtMC4xLjEuc2hhMjU2c3VtXSA9ICIxZjNjY2JhYzMxMWZlYTA1Zjg2ZjYx
OTA0YjQ2MmI1NWZiM2RmODgzN2EzNjZkZmM2MDFhMDE2MWQwNTMyZjIwIgotU1JDX1VSSVt0b2tp
by0xLjUzLjIuc2hhMjU2c3VtXSA9ICJlOTVmOTFmY2M3YTYyMWU4YjAzMGY2YWEyM2M3MWZlOTgz
OGFlMmZiNGQ4MTE4Yjc1NjAyYTMyOGY1MTQ0MDQ0IgorU1JDX1VSSVt0b2tpby0xLjU0LjEuc2hh
MjU2c3VtXSA9ICJiNTJmZDMyNTUyNThkMjZmYWM3MjY0YWI1YTc2YjUzYzEzMzY3MTM2ZGMwMTFk
M2Q2YWQ0ZjhlZDA3MDM5NmEzIgogU1JDX1VSSVt0b2tpby1tYWNyb3MtMi43LjAuc2hhMjU2c3Vt
XSA9ICIzODVhNmNiNzFhYjlhYjc5MGM1ZmU4ZDY3ZjE2NDVlNmM0NTBhN2NlMDA2YTMzZGUwM2Rh
YTk1NmNmNzBhNDk2IgogU1JDX1VSSVt0b2tpby1zdHJlYW0tMC4xLjE5LnNoYTI1NnN1bV0gPSAi
YTNkMDZmMGIwODJiYTU3YzI2Yjc5NDA3MzcyZTU3Y2YyYTFlMjgxMjRmNzhlOTQ3OWZlODAzMjJj
ZjUzNDIwYiIKLVNSQ19VUklbdG9tbC0xLjEuNitzcGVjLTEuMS4wLnNoYTI1NnN1bV0gPSAiOTIw
NjAyNTQzZjA5MTFhYjcxZGExMmM1MGQ1OTcwMWRhNTRjMTk2ZDFhMmJmNWNiNGI3NTY2N2YxMzdh
NDA2YSIKLVNSQ19VUklbdG9tbF9kYXRldGltZS0xLjEuMStzcGVjLTEuMS4wLnNoYTI1NnN1bV0g
PSAiMzE2NWY2NWY2MmUyOGUwMTE1YTAwYjJlYmRkMzdlYjZmM2I2NDE4NTVmOWQ2MzZkM2NkNDEw
Mzc2NzE1OWFkNyIKLVNSQ19VUklbdG9tbF9lZGl0LTAuMjUuMTUrc3BlYy0xLjEuMC5zaGEyNTZz
dW1dID0gIjEzNDBlYTk0YTU4NTYzMzM0OTJjOTA2NGIwMmM3NzhiMTkxZGQyYzg1Mzc3OGQ5NjA5
ZGViZGNkZmVhM2E2MTQiCitTUkNfVVJJW3RvbWwtMS4xLjgrc3BlYy0xLjEuMC5zaGEyNTZzdW1d
ID0gIjIwNDg5ZTAwZTRkODc0MWQ2YmU2ODA3NjRjYzEyZTI3MDY1NWUzNzVhMjBkMTAxMWU4NDRh
OWMzMzc5ZTY3OGQiCitTUkNfVVJJW3RvbWxfZGF0ZXRpbWUtMS4xLjMrc3BlYy0xLjEuMC5zaGEy
NTZzdW1dID0gIjE3M2YyNWM4ODNjZDIxNzZhMmQ4MjEyMTU1NjM4YzBhNjBkNDg0YTlkODQ1NDZk
MjcwODY2ZjQwZjU2YjZlNDkiCitTUkNfVVJJW3RvbWxfZWRpdC0wLjI1LjE3K3NwZWMtMS4xLjAu
c2hhMjU2c3VtXSA9ICJlMzY0MWQ1YmJiNTM0OWE3OWUxMDIwYTI0MmQyNTFlZmJjNTQ2YWQ4MDQ4
ZDEzMzk1ODMyM2NlOWM0MGE5YzljIgogU1JDX1VSSVt0b21sX3BhcnNlci0xLjEuNStzcGVjLTEu
MS4wLnNoYTI1NnN1bV0gPSAiYmFhNjkzYTgwMzJkN2UxY2FkYTdkMDA0MWU5NjEyNmRmMjQzMTc5
ZmYwNjE0NTY3ODNhYzdmMTJiZGE0NzQ0YyIKIFNSQ19VUklbdG9tbF93cml0ZXItMS4xLjMrc3Bl
Yy0xLjEuMC5zaGEyNTZzdW1dID0gIjA2YmRiZDhjZmMwNTZiOGQyZTJlODVmMjliNTZhM2JkYmVj
YjUyN2NlZjgxZWIzOWUzZTdiOThhZjQ2NTI3NzAiCiBTUkNfVVJJW3RyYWNpbmctMC4xLjQ0LnNo
YTI1NnN1bV0gPSAiNjNlNzE2NjJmYTRiMmEyYzNhMjZmNTcwZjAzN2ViOTViYjFmODUzOTdmM2Nk
ODA3NmNhZWQyZjAyNmE2ZDEwMCIKQEAgLTUyOSwxMiArNTM1LDEyIEBAIFNSQ19VUklbdHJhY2lu
Zy10ZXN0LW1hY3JvLTAuMi42LnNoYTI1NnN1bV0gPSAiYWQwNjg0N2I3YWZiNjVjNzg2NmEzNjY2
NGI3NWM0MGI4CiBTUkNfVVJJW3R5cGVudW0tMS4yMC4xLnNoYTI1NnN1bV0gPSAiYjZmNWU4NzBi
ZTZjM2IzNzFiNzdmZTBlZTBiYWZiODU5ZmE0OTY0YjQ0MDRjMjdkZTFkMzgwMDQzYzRkZGEyMCIK
IFNSQ19VUklbdWNkLXRyaWUtMC4xLjcuc2hhMjU2c3VtXSA9ICIyODk2ZDk1YzAyYTgwYzZkNmE1
ZDZlOTUzZDQ3OWY1ZGRmMmRmZGI2YTI0NDQ0MTAxMGUzNzNhYzBmYjg4OTcxIgogU1JDX1VSSVt1
bmljb2RlLWlkZW50LTEuMC4yNC5zaGEyNTZzdW1dID0gImU2ZTQzMTNjZDVmY2QzZGFkNWNhZmEx
Nzk3MDJlMmIyNDRmNzYwOTkxZjQ1Mzk3ZDE0ZDRlYmYzODI0N2RhNzUiCi1TUkNfVVJJW3VuaWNv
ZGUtd2lkdGgtMC4yLjIuc2hhMjU2c3VtXSA9ICJiNGFjMDQ4ZDcxZWRlN2VlNzZkNTg1NTE3YWRk
NDVkYTUzMDY2MGVmNDM5MGU0OWIwOTg3MzNjNmU4OTdmMjU0IgorU1JDX1VSSVt1bmljb2RlLXdp
ZHRoLTAuMi4zLnNoYTI1NnN1bV0gPSAiY2E3MTg0NzE4NzY5OTIwNTlmMjUxZTMzYWFmYzMzNDM0
NmFkYTA4MDQyYjc2NjFkZDFmZTMxM2E5YmNlZDU1NyIKIFNSQ19VUklbdW5zY2FubnktMC4xLjAu
c2hhMjU2c3VtXSA9ICJlOWRmMmFmMDY3YTc5NTNlOWMzODMxMzIwZjM1YzFjYzA2MDBjMzBkNDRk
OWY3YTEyYjAxZGIxY2Q4OGQ2YjQ3IgogU1JDX1VSSVt1cmwtMi41Ljguc2hhMjU2c3VtXSA9ICJm
ZjY3YThhNDM5NzM3M2MzZWY2NjA4MTJhY2FiMzI2ODIyMjAzNTAxMGFiODY4MGVjNDIxNWYzOGJh
M2QwZWVkIgogU1JDX1VSSVt1dGY4X2l0ZXItMS4wLjQuc2hhMjU2c3VtXSA9ICJiNmMxNDA2MjBl
N2ZmYmIyMmMyZGVlNTljYWZlNjA4NGE1OWI1ZmZjMjdhODg1OWE1ZjBkNDk0YjVkNTJiNmJlIgog
U1JDX1VSSVt1dGY4cGFyc2UtMC4yLjIuc2hhMjU2c3VtXSA9ICIwNmFiZGUzNjExNjU3YWRmNjZk
MzgzZjAwYjA5M2Q3ZmFlY2M3ZmE1NzA3MWNjZTI1Nzg2NjBjOWYxMDEwODIxIgotU1JDX1VSSVt1
dWlkLTEuMjguMC5zaGEyNTZzdW1dID0gIjdjYzExODYzODRiZWI3ZGQ4ZWVkZWEzNzY0MTNmZDY1
NDkzNzI4NWVhNmM5Y2ZiYjkyOGRjMzA0M2VhNGI2MDYiCitTUkNfVVJJW3V1aWQtMS4yOS4wLnNo
YTI1NnN1bV0gPSAiNGEwZTJkMTE2MjBjNTA2OTVmZTEyYmJiZmRlOTZiMzQ3N2ZlNjA2ZTcyODRj
MjJkNTA1YzEyY2U1MTIxNDUxNCIKIFNSQ19VUklbdmFsdWFibGUtMC4xLjEuc2hhMjU2c3VtXSA9
ICJiYTczZWE5Y2YxNmEyNWRmMGM4Y2FhMTZjNTFhY2I5MzdkNTcxMmE4NDI5ZGI3OGEzZWUyOWQ1
ZGNhY2QzYTY1IgogU1JDX1VSSVt2ZXJzaW9uX2NoZWNrLTAuOS41LnNoYTI1NnN1bV0gPSAiMGI5
MjhmMzNkOTc1ZmM2YWQ5Zjg2YzhmMjgzODUzYWQyNmJkZDViMTBiN2YxNTQyYWEyZmExNWUyMjg5
MTA1YSIKIFNSQ19VUklbdnRlLTAuMTQuMS5zaGEyNTZzdW1dID0gIjIzMWZkY2Q3ZWYzMDM3ZTgz
MzBkOGUxN2U2MTAxMWEyYzI0NDEyNmFjYzBhOTgyZjQwNDBhYzNmOWYwYmMwNzciCmRpZmYgLS1n
aXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGRfMC4xMy44
LmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkXzAuMTMu
MTMuYmIKc2ltaWxhcml0eSBpbmRleCAzOSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkXzAuMTMuOC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkXzAuMTMuMTMuYmIKaW5kZXggNjhh
ZDQ4YjFiOC4uZTkwNmUyNzNlZSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5
dGhvbi9weXRob24zLXV2LWJ1aWxkXzAuMTMuOC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGRfMC4xMy4xMy5iYgpAQCAtMSwxNyArMSw1MSBAQAor
IyBGSVhNRTogdGhlIExJQ19GSUxFU19DSEtTVU0gdmFsdWVzIGhhdmUgYmVlbiB1cGRhdGVkIGJ5
ICdkZXZ0b29sIHVwZ3JhZGUnLgorIyBUaGUgZm9sbG93aW5nIGlzIHRoZSBkaWZmZXJlbmNlIGJl
dHdlZW4gdGhlIG9sZCBhbmQgdGhlIG5ldyBsaWNlbnNlIHRleHQuCisjIFBsZWFzZSB1cGRhdGUg
dGhlIExJQ0VOU0UgdmFsdWUgaWYgbmVlZGVkLCBhbmQgc3VtbWFyaXplIHRoZSBjaGFuZ2VzIGlu
CisjIHRoZSBjb21taXQgbWVzc2FnZSB2aWEgJ0xpY2Vuc2UtVXBkYXRlOicgdGFnLgorIyAoZXhh
bXBsZTogJ0xpY2Vuc2UtVXBkYXRlOiBjb3B5cmlnaHQgeWVhcnMgdXBkYXRlZC4nKQorIworIyBU
aGUgY2hhbmdlczoKKyMKKyMgLS0tIExJQ0VOU0UtTUlUCisjICsrKyBMSUNFTlNFLU1JVAorIyBA
QCAtMSw2ICsxLDcgQEAKKyMgIE1JVCBMaWNlbnNlCisjICAKKyMgLUNvcHlyaWdodCAoYykgMjAy
NSBBc3RyYWwgU29mdHdhcmUgSW5jLgorIyArQ29weXJpZ2h0IChjKSAyMDI1LTIwMjYgQXN0cmFs
IFNvZnR3YXJlIEluYy4KKyMgK0NvcHlyaWdodCAoYykgMjAyNiBPcGVuQUkKKyMgIAorIyAgUGVy
bWlzc2lvbiBpcyBoZXJlYnkgZ3JhbnRlZCwgZnJlZSBvZiBjaGFyZ2UsIHRvIGFueSBwZXJzb24g
b2J0YWluaW5nIGEgY29weQorIyAgb2YgdGhpcyBzb2Z0d2FyZSBhbmQgYXNzb2NpYXRlZCBkb2N1
bWVudGF0aW9uIGZpbGVzICh0aGUgIlNvZnR3YXJlIiksIHRvIGRlYWwKKyMgLS0tIGNyYXRlcy91
di1idWlsZC9MSUNFTlNFLU1JVAorIyArKysgY3JhdGVzL3V2LWJ1aWxkL0xJQ0VOU0UtTUlUCisj
IEBAIC0xLDYgKzEsNyBAQAorIyAgTUlUIExpY2Vuc2UKKyMgIAorIyAtQ29weXJpZ2h0IChjKSAy
MDI1IEFzdHJhbCBTb2Z0d2FyZSBJbmMuCisjICtDb3B5cmlnaHQgKGMpIDIwMjUtMjAyNiBBc3Ry
YWwgU29mdHdhcmUgSW5jLgorIyArQ29weXJpZ2h0IChjKSAyMDI2IE9wZW5BSQorIyAgCisjICBQ
ZXJtaXNzaW9uIGlzIGhlcmVieSBncmFudGVkLCBmcmVlIG9mIGNoYXJnZSwgdG8gYW55IHBlcnNv
biBvYnRhaW5pbmcgYSBjb3B5CisjICBvZiB0aGlzIHNvZnR3YXJlIGFuZCBhc3NvY2lhdGVkIGRv
Y3VtZW50YXRpb24gZmlsZXMgKHRoZSAiU29mdHdhcmUiKSwgdG8gZGVhbAorIyAKKyMKKwogU1VN
TUFSWSA9ICJUaGUgYnVpbGQgYmFja2VuZCBwYXJ0IG9mIGFuICdBbiBleHRyZW1lbHkgZmFzdCBQ
eXRob24gcGFja2FnZSBhbmQgcHJvamVjdCBtYW5hZ2VyLCB3cml0dGVuIGluIFJ1c3QuJyIKIEhP
TUVQQUdFID0gImh0dHBzOi8vcHlwaS5vcmcvcHJvamVjdC91di1idWlsZC8iCiAKIExJQ0VOU0Ug
PSAiQXBhY2hlLTIuMCBBTkQgQlNELTItQ2xhdXNlIEFORCBNSVQiCiBMSUNfRklMRVNfQ0hLU1VN
ID0gImZpbGU6Ly9MSUNFTlNFLUFQQUNIRTttZDU9ODZkM2YzYTk1YzMyNGM5NDc5YmQ4OTg2OTY4
ZjQzMjcgXAotICAgICAgICAgICAgICAgICAgICBmaWxlOi8vTElDRU5TRS1NSVQ7bWQ1PTQ1Njc0
ZTQ4MjU2N2FhOTlmZTg4M2QzMjcwYjExMTg0IFwKKyAgICAgICAgICAgICAgICAgICAgZmlsZTov
L0xJQ0VOU0UtTUlUO21kNT01MGNkMzNiZGE0N2RkNzkzZjI4MDFiNTE1YzcwMzc2MyBcCiAgICAg
ICAgICAgICAgICAgICAgIGZpbGU6Ly9jcmF0ZXMvdXYtYnVpbGQvTElDRU5TRS1BUEFDSEU7bWQ1
PTg2ZDNmM2E5NWMzMjRjOTQ3OWJkODk4Njk2OGY0MzI3IFwKLSAgICAgICAgICAgICAgICAgICAg
ZmlsZTovL2NyYXRlcy91di1idWlsZC9MSUNFTlNFLU1JVDttZDU9NDU2NzRlNDgyNTY3YWE5OWZl
ODgzZDMyNzBiMTExODQgXAorICAgICAgICAgICAgICAgICAgICBmaWxlOi8vY3JhdGVzL3V2LWJ1
aWxkL0xJQ0VOU0UtTUlUO21kNT01MGNkMzNiZGE0N2RkNzkzZjI4MDFiNTE1YzcwMzc2MyBcCiAg
ICAgICAgICAgICAgICAgICAgIGZpbGU6Ly9jcmF0ZXMvdXYtcGVwNDQwL0xpY2Vuc2UtQXBhY2hl
O21kNT1lMjNmYWRkNmNlZWY4YzYxOGZjMWM2NTE5MWQ4NDZmYSBcCiAgICAgICAgICAgICAgICAg
ICAgIGZpbGU6Ly9jcmF0ZXMvdXYtcGVwNDQwL0xpY2Vuc2UtQlNEO21kNT1lZjdhNjAyN2RjNGMy
Mzg5YjlhZmFkN2U2OTAyNzRjNyBcCiAgICAgICAgICAgICAgICAgICAgIGZpbGU6Ly9jcmF0ZXMv
dXYtcGVwNTA4L0xpY2Vuc2UtQXBhY2hlO21kNT1lMjNmYWRkNmNlZWY4YzYxOGZjMWM2NTE5MWQ4
NDZmYSBcCi0gICAgICAgICAgICAgICAgICAgIGZpbGU6Ly9jcmF0ZXMvdXYtcGVwNTA4L0xpY2Vu
c2UtQlNEO21kNT1lZjdhNjAyN2RjNGMyMzg5YjlhZmFkN2U2OTAyNzRjNyIKKyAgICAgICAgICAg
ICAgICAgICAgZmlsZTovL2NyYXRlcy91di1wZXA1MDgvTGljZW5zZS1CU0Q7bWQ1PWVmN2E2MDI3
ZGM0YzIzODliOWFmYWQ3ZTY5MDI3NGM3IFwKKyAgICAgICAgICAgICAgICAgICAgIgogCi1TUkNf
VVJJW3NoYTI1NnN1bV0gPSAiMDM4YzE2ZGM2MGQ2M2MzMzZjYjUzNjQwMDBlMTEwNjhjNzlkZDAx
NDI2ODJmYmQ0YWUzZTU0NzBjMTFmZGRjNSIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICI0MzM2ZDQ3
YTM0ZjYxNjJmOTA3YWYyNDEwOTFiYmIzYjM4ZGI3ZDYxMjQzNmI4NjFkZTVjOTMxYWQ5NzI3ODM4
IgogCiByZXF1aXJlICR7QlBOfS1jcmF0ZXMuaW5jCiAKLS0gCjIuNDcuMQoK

--===============7730871054135958454==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-uv-build: PKGV changed from 0.13.8 [default] to 0.13.13 [default]
packages/x86-64-v3-poky-linux/python3-uv-build: PV changed from "0.13.8" to "0.13.13"
packages/x86-64-v3-poky-linux/python3-uv-build: SRC_URI changed from "https://files.pythonhosted.org/packages/source/u/uv_build/uv_build-0.13.8.tar.gz crate://crates.io/adler2/2.0.1 crate://crates.io/aho-corasick/1.1.4 crate://crates.io/ambient-authority/0.0.2 crate://crates.io/anstream/1.0.0 crate://crates.io/anstyle/1.0.14 crate://crates.io/anstyle-parse/1.0.0 crate://crates.io/anstyle-query/1.1.5 crate://crates.io/anstyle-wincon/3.0.11 crate://crates.io/anyhow/1.0.104 crate://crates.io/archive-trait/0.0.16 crate://crates.io/arcstr/1.2.0 crate://crates.io/arrayvec/0.7.8 crate://crates.io/astral-mail-headers/0.0.1 crate://crates.io/astral-tokio-tar/0.7.1 crate://crates.io/astral-version-ranges/0.2.3 crate://crates.io/astral_async_zip/0.0.22 crate://crates.io/async-compression/0.4.50 crate://crates.io/autocfg/1.5.0 crate://crates.io/backon/1.6.0 crate://crates.io/base64/0.22.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/1.3.2 crate://crates.io/bitflags/2.13.2 crate://c
 rates.io/block-buffer/0.10.4 crate://crates.io/block-buffer/0.12.1 crate://crates.io/boxcar/0.2.14 crate://crates.io/bstr/1.12.1 crate://crates.io/bumpalo/3.20.2 crate://crates.io/bytecheck/0.8.3 crate://crates.io/bytecheck_derive/0.8.3 crate://crates.io/bytes/1.12.1 crate://crates.io/cap-primitives/4.0.3 crate://crates.io/cap-std/4.0.3 crate://crates.io/cfg-if/1.0.4 crate://crates.io/clap/4.6.7 crate://crates.io/clap_builder/4.6.7 crate://crates.io/clap_derive/4.6.7 crate://crates.io/clap_lex/1.1.0 crate://crates.io/colorchoice/1.0.5 crate://crates.io/compression-codecs/0.4.45 crate://crates.io/compression-core/0.4.33 crate://crates.io/console/0.16.6 crate://crates.io/cpufeatures/0.2.17 crate://crates.io/cpufeatures/0.3.0 crate://crates.io/crc32fast/1.5.2 crate://crates.io/crypto-common/0.1.7 crate://crates.io/crypto-common/0.2.2 crate://crates.io/csv/1.4.0 crate://crates.io/csv-core/0.1.13 crate://crates.io/defmt/1.1.0 crate://crates.io/defmt-macros/1.1.0 crate://crates.io/defmt-p
 arser/1.0.0 crate://crates.io/digest/0.10.7 crate://crates.io/digest/0.11.3 crate://crates.io/displaydoc/0.2.5 crate://crates.io/dunce/1.0.5 crate://crates.io/dyn-clone/1.0.20 crate://crates.io/either/1.19.0 crate://crates.io/encode_unicode/1.0.0 crate://crates.io/encoding_rs/0.8.35 crate://crates.io/encoding_rs_io/0.1.8 crate://crates.io/enumflags2/0.7.12 crate://crates.io/enumflags2_derive/0.7.12 crate://crates.io/equivalent/1.0.2 crate://crates.io/errno/0.3.14 crate://crates.io/fastrand/2.5.0 crate://crates.io/fixedbitset/0.5.7 crate://crates.io/flate2/1.1.10 crate://crates.io/foldhash/0.1.5 crate://crates.io/foldhash/0.2.0 crate://crates.io/form_urlencoded/1.2.2 crate://crates.io/fs-err/3.3.1 crate://crates.io/fs-set-times/0.20.3 crate://crates.io/futures/0.3.34 crate://crates.io/futures-channel/0.3.34 crate://crates.io/futures-core/0.3.34 crate://crates.io/futures-executor/0.3.34 crate://crates.io/futures-io/0.3.34 crate://crates.io/futures-lite/2.6.1 crate://crates.io/futures-
 macro/0.3.34 crate://crates.io/futures-sink/0.3.34 crate://crates.io/futures-task/0.3.34 crate://crates.io/futures-util/0.3.34 crate://crates.io/generic-array/0.14.7 crate://crates.io/getrandom/0.4.3 crate://crates.io/globset/0.4.20 crate://crates.io/hashbrown/0.15.5 crate://crates.io/hashbrown/0.17.1 crate://crates.io/heck/0.5.0 crate://crates.io/hex/0.4.3 crate://crates.io/hybrid-array/0.4.13 crate://crates.io/icu_collections/2.1.1 crate://crates.io/icu_locale_core/2.1.1 crate://crates.io/icu_normalizer/2.1.1 crate://crates.io/icu_normalizer_data/2.1.1 crate://crates.io/icu_properties/2.1.2 crate://crates.io/icu_properties_data/2.1.2 crate://crates.io/icu_provider/2.1.1 crate://crates.io/idna/1.1.0 crate://crates.io/idna_adapter/1.2.1 crate://crates.io/indexmap/2.14.2 crate://crates.io/indoc/2.0.8 crate://crates.io/insta/1.49.0 crate://crates.io/io-extras/0.19.0 crate://crates.io/io-lifetimes/2.0.4 crate://crates.io/io-lifetimes/3.0.1 crate://crates.io/ipnet/2.12.0 crate://crates.
 io/is_terminal_polyfill/1.70.2 crate://crates.io/itertools/0.14.0 crate://crates.io/itoa/1.0.17 crate://crates.io/jiff/0.2.38 crate://crates.io/jiff-core/0.1.0 crate://crates.io/jiff-static/0.2.38 crate://crates.io/js-sys/0.3.91 crate://crates.io/junction/2.1.0 crate://crates.io/lazy_static/1.5.0 crate://crates.io/libc/0.2.189 crate://crates.io/linux-raw-sys/0.12.1 crate://crates.io/litemap/0.8.1 crate://crates.io/lock_api/0.4.14 crate://crates.io/log/0.4.29 crate://crates.io/matchers/0.2.0 crate://crates.io/maybe-owned/0.3.4 crate://crates.io/memchr/2.8.3 crate://crates.io/miniz_oxide/0.9.1 crate://crates.io/mio/1.2.0 crate://crates.io/munge/0.4.7 crate://crates.io/munge_macro/0.4.7 crate://crates.io/nu-ansi-term/0.50.3 crate://crates.io/once_cell/1.21.4 crate://crates.io/once_cell_polyfill/1.70.2 crate://crates.io/owo-colors/4.4.0 crate://crates.io/parking/2.2.1 crate://crates.io/parking_lot/0.12.5 crate://crates.io/parking_lot_core/0.9.12 crate://crates.io/path-slash/0.2.1 crate:
 //crates.io/percent-encoding/2.3.2 crate://crates.io/pest/2.8.6 crate://crates.io/pest_derive/2.8.6 crate://crates.io/pest_generator/2.8.6 crate://crates.io/pest_meta/2.8.6 crate://crates.io/petgraph/0.8.3 crate://crates.io/pin-project/1.1.11 crate://crates.io/pin-project-internal/1.1.11 crate://crates.io/pin-project-lite/0.2.17 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/portable-atomic-util/0.2.6 crate://crates.io/potential_utf/0.1.4 crate://crates.io/proc-macro-error-attr2/2.0.0 crate://crates.io/proc-macro-error2/2.0.1 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/ptr_meta/0.3.1 crate://crates.io/ptr_meta_derive/0.3.1 crate://crates.io/quote/1.0.47 crate://crates.io/r-efi/6.0.0 crate://crates.io/rancor/0.1.1 crate://crates.io/redox_syscall/0.5.15 crate://crates.io/ref-cast/1.0.27 crate://crates.io/ref-cast-impl/1.0.27 crate://crates.io/reflink-copy/0.1.30 crate://crates.io/regex/1.13.1 crate://crates.io/regex-automata/0.4.18 crate://crates.io/regex-synta
 x/0.8.11 crate://crates.io/rend/0.5.3 crate://crates.io/rkyv/0.8.18 crate://crates.io/rkyv_derive/0.8.18 crate://crates.io/rustc-hash/2.1.3 crate://crates.io/rustix/1.1.5 crate://crates.io/rustix-linux-procfs/0.1.1 crate://crates.io/rustversion/1.0.22 crate://crates.io/ryu/1.0.23 crate://crates.io/same-file/1.0.6 crate://crates.io/schemars/1.2.2 crate://crates.io/schemars_derive/1.2.2 crate://crates.io/scopeguard/1.2.0 crate://crates.io/seahash/4.1.0 crate://crates.io/self-replace/1.5.0 crate://crates.io/serde/1.0.229 crate://crates.io/serde_core/1.0.229 crate://crates.io/serde_derive/1.0.229 crate://crates.io/serde_derive_internals/0.30.0 crate://crates.io/serde_json/1.0.151 crate://crates.io/serde_spanned/1.1.1 crate://crates.io/sha2/0.10.9 crate://crates.io/sha2/0.11.0 crate://crates.io/sharded-slab/0.1.7 crate://crates.io/signal-hook-registry/1.4.8 crate://crates.io/simd-adler32/0.3.8 crate://crates.io/simdutf8/0.1.5 crate://crates.io/similar/2.7.0 crate://crates.io/slab/0.4.12 
 crate://crates.io/smallvec/1.16.2 crate://crates.io/smawk/0.3.2 crate://crates.io/socket2/0.6.3 crate://crates.io/spdx/0.13.6 crate://crates.io/stable_deref_trait/1.2.1 crate://crates.io/strip-ansi-escapes/0.2.1 crate://crates.io/strsim/0.11.1 crate://crates.io/syn/2.0.118 crate://crates.io/syn/3.0.6 crate://crates.io/synstructure/0.13.2 crate://crates.io/tar-codec/0.0.16 crate://crates.io/tar-framing/0.0.16 crate://crates.io/temp-env/0.3.6 crate://crates.io/tempfile/3.27.0 crate://crates.io/terminal_size/0.4.4 crate://crates.io/textwrap/0.16.4 crate://crates.io/thiserror/2.0.21 crate://crates.io/thiserror-impl/2.0.21 crate://crates.io/thread_local/1.1.9 crate://crates.io/tinystr/0.8.2 crate://crates.io/tinyvec/1.11.0 crate://crates.io/tinyvec_macros/0.1.1 crate://crates.io/tokio/1.53.2 crate://crates.io/tokio-macros/2.7.0 crate://crates.io/tokio-stream/0.1.19 crate://crates.io/toml/1.1.6+spec-1.1.0 crate://crates.io/toml_datetime/1.1.1+spec-1.1.0 crate://crates.io/toml_edit/0.25.15
 +spec-1.1.0 crate://crates.io/toml_parser/1.1.5+spec-1.1.0 crate://crates.io/toml_writer/1.1.3+spec-1.1.0 crate://crates.io/tracing/0.1.44 crate://crates.io/tracing-attributes/0.1.31 crate://crates.io/tracing-core/0.1.36 crate://crates.io/tracing-log/0.2.0 crate://crates.io/tracing-subscriber/0.3.23 crate://crates.io/tracing-test/0.2.6 crate://crates.io/tracing-test-macro/0.2.6 crate://crates.io/typenum/1.20.1 crate://crates.io/ucd-trie/0.1.7 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/unicode-width/0.2.2 crate://crates.io/unscanny/0.1.0 crate://crates.io/url/2.5.8 crate://crates.io/utf8_iter/1.0.4 crate://crates.io/utf8parse/0.2.2 crate://crates.io/uuid/1.28.0 crate://crates.io/valuable/0.1.1 crate://crates.io/version_check/0.9.5 crate://crates.io/vte/0.14.1 crate://crates.io/walkdir/2.5.0 crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 crate://crates.io/wasm-bindgen/0.2.114 crate://crates.io/wasm-bindgen-macro/0.2.114 crate://crates.io/wasm-bindgen-macro-support/
 0.2.114 crate://crates.io/wasm-bindgen-shared/0.2.114 crate://crates.io/winapi-util/0.1.11 crate://crates.io/windows/0.61.3 crate://crates.io/windows-collections/0.2.0 crate://crates.io/windows-core/0.61.2 crate://crates.io/windows-future/0.2.1 crate://crates.io/windows-implement/0.60.2 crate://crates.io/windows-interface/0.59.3 crate://crates.io/windows-link/0.1.3 crate://crates.io/windows-link/0.2.1 crate://crates.io/windows-numerics/0.2.0 crate://crates.io/windows-result/0.3.4 crate://crates.io/windows-strings/0.4.2 crate://crates.io/windows-sys/0.52.0 crate://crates.io/windows-sys/0.60.2 crate://crates.io/windows-sys/0.61.2 crate://crates.io/windows-targets/0.52.6 crate://crates.io/windows-targets/0.53.5 crate://crates.io/windows-threading/0.1.0 crate://crates.io/windows_aarch64_gnullvm/0.52.6 crate://crates.io/windows_aarch64_gnullvm/0.53.1 crate://crates.io/windows_aarch64_msvc/0.52.6 crate://crates.io/windows_aarch64_msvc/0.53.1 crate://crates.io/windows_i686_gnu/0.52.6 crate
 ://crates.io/windows_i686_gnu/0.53.1 crate://crates.io/windows_i686_gnullvm/0.52.6 crate://crates.io/windows_i686_gnullvm/0.53.1 crate://crates.io/windows_i686_msvc/0.52.6 crate://crates.io/windows_i686_msvc/0.53.1 crate://crates.io/windows_x86_64_gnu/0.52.6 crate://crates.io/windows_x86_64_gnu/0.53.1 crate://crates.io/windows_x86_64_gnullvm/0.52.6 crate://crates.io/windows_x86_64_gnullvm/0.53.1 crate://crates.io/windows_x86_64_msvc/0.52.6 crate://crates.io/windows_x86_64_msvc/0.53.1 crate://crates.io/winnow/1.0.3 crate://crates.io/winx/0.36.4 crate://crates.io/writeable/0.6.2 crate://crates.io/yoke/0.8.1 crate://crates.io/yoke-derive/0.8.1 crate://crates.io/zerocopy/0.8.63 crate://crates.io/zerocopy-derive/0.8.63 crate://crates.io/zerofrom/0.1.6 crate://crates.io/zerofrom-derive/0.1.6 crate://crates.io/zerotrie/0.2.3 crate://crates.io/zerovec/0.11.5 crate://crates.io/zerovec-derive/0.11.2 crate://crates.io/zlib-rs/0.6.3 crate://crates.io/zmij/1.0.21" to "https://files.pythonhosted.
 org/packages/source/u/uv_build/uv_build-0.13.13.tar.gz crate://crates.io/adler2/2.0.1 crate://crates.io/aho-corasick/1.1.4 crate://crates.io/ambient-authority/0.0.2 crate://crates.io/anstream/1.0.0 crate://crates.io/anstyle/1.0.14 crate://crates.io/anstyle-parse/1.0.0 crate://crates.io/anstyle-query/1.1.5 crate://crates.io/anstyle-wincon/3.0.11 crate://crates.io/anyhow/1.0.104 crate://crates.io/archive-trait/0.0.18 crate://crates.io/arcstr/1.2.0 crate://crates.io/arrayvec/0.7.8 crate://crates.io/astral-mail-headers/0.0.1 crate://crates.io/astral-tokio-tar/0.7.1 crate://crates.io/astral-version-ranges/0.2.3 crate://crates.io/astral_async_zip/0.0.24 crate://crates.io/async-compression/0.4.50 crate://crates.io/autocfg/1.5.0 crate://crates.io/backon/1.6.0 crate://crates.io/base64/0.22.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/1.3.2 crate://crates.io/bitflags/2.13.2 crate://crates.io/block-buffer/0.10.4 crate://crates.io/block-buffer/0.12.1 crate://crates.io/boxcar/0.2
 .14 crate://crates.io/bstr/1.12.1 crate://crates.io/bumpalo/3.20.2 crate://crates.io/bytecheck/0.8.3 crate://crates.io/bytecheck_derive/0.8.3 crate://crates.io/bytes/1.12.1 crate://crates.io/cap-primitives/4.0.3 crate://crates.io/cap-std/4.0.3 crate://crates.io/cfg-if/1.0.4 crate://crates.io/clap/4.6.7 crate://crates.io/clap_builder/4.6.7 crate://crates.io/clap_derive/4.6.7 crate://crates.io/clap_lex/1.1.0 crate://crates.io/colorchoice/1.0.5 crate://crates.io/compression-codecs/0.4.45 crate://crates.io/compression-core/0.4.33 crate://crates.io/console/0.16.6 crate://crates.io/cpufeatures/0.2.17 crate://crates.io/cpufeatures/0.3.0 crate://crates.io/crc32fast/1.5.3 crate://crates.io/crypto-common/0.1.7 crate://crates.io/crypto-common/0.2.2 crate://crates.io/csv/1.4.0 crate://crates.io/csv-core/0.1.13 crate://crates.io/defmt/1.1.0 crate://crates.io/defmt-macros/1.1.0 crate://crates.io/defmt-parser/1.0.0 crate://crates.io/digest/0.10.7 crate://crates.io/digest/0.11.3 crate://crates.io/d
 isplaydoc/0.2.5 crate://crates.io/dunce/1.0.5 crate://crates.io/dyn-clone/1.0.20 crate://crates.io/either/1.19.0 crate://crates.io/encode_unicode/1.0.0 crate://crates.io/encoding_rs/0.8.35 crate://crates.io/encoding_rs_io/0.1.8 crate://crates.io/enumflags2/0.7.12 crate://crates.io/enumflags2_derive/0.7.12 crate://crates.io/equivalent/1.0.2 crate://crates.io/errno/0.3.14 crate://crates.io/fastrand/2.5.0 crate://crates.io/fixedbitset/0.5.7 crate://crates.io/flate2/1.1.10 crate://crates.io/foldhash/0.1.5 crate://crates.io/foldhash/0.2.0 crate://crates.io/form_urlencoded/1.2.2 crate://crates.io/fs-err/3.3.1 crate://crates.io/fs-set-times/0.20.3 crate://crates.io/futures/0.3.34 crate://crates.io/futures-channel/0.3.34 crate://crates.io/futures-core/0.3.34 crate://crates.io/futures-executor/0.3.34 crate://crates.io/futures-io/0.3.34 crate://crates.io/futures-lite/2.6.1 crate://crates.io/futures-macro/0.3.34 crate://crates.io/futures-sink/0.3.34 crate://crates.io/futures-task/0.3.34 crate:
 //crates.io/futures-util/0.3.34 crate://crates.io/generic-array/0.14.7 crate://crates.io/getrandom/0.4.3 crate://crates.io/globset/0.4.21 crate://crates.io/hashbrown/0.15.5 crate://crates.io/hashbrown/0.17.1 crate://crates.io/heck/0.5.0 crate://crates.io/hex/0.4.3 crate://crates.io/hybrid-array/0.4.13 crate://crates.io/icu_collections/2.1.1 crate://crates.io/icu_locale_core/2.1.1 crate://crates.io/icu_normalizer/2.1.1 crate://crates.io/icu_normalizer_data/2.1.1 crate://crates.io/icu_properties/2.1.2 crate://crates.io/icu_properties_data/2.1.2 crate://crates.io/icu_provider/2.1.1 crate://crates.io/idna/1.1.0 crate://crates.io/idna_adapter/1.2.1 crate://crates.io/indexmap/2.14.2 crate://crates.io/indoc/2.0.8 crate://crates.io/insta/1.49.0 crate://crates.io/io-extras/0.19.0 crate://crates.io/io-lifetimes/2.0.4 crate://crates.io/io-lifetimes/3.0.1 crate://crates.io/ipnet/2.12.0 crate://crates.io/is_terminal_polyfill/1.70.2 crate://crates.io/itertools/0.14.0 crate://crates.io/itoa/1.0.17
  crate://crates.io/jiff/0.2.38 crate://crates.io/jiff-core/0.1.0 crate://crates.io/jiff-static/0.2.38 crate://crates.io/js-sys/0.3.91 crate://crates.io/junction/2.1.0 crate://crates.io/lazy_static/1.5.0 crate://crates.io/libc/0.2.191 crate://crates.io/linux-raw-sys/0.12.1 crate://crates.io/litemap/0.8.1 crate://crates.io/lock_api/0.4.14 crate://crates.io/log/0.4.29 crate://crates.io/matchers/0.2.0 crate://crates.io/maybe-owned/0.3.4 crate://crates.io/memchr/2.8.3 crate://crates.io/miniz_oxide/0.9.1 crate://crates.io/mio/1.2.0 crate://crates.io/munge/0.4.7 crate://crates.io/munge_macro/0.4.7 crate://crates.io/nu-ansi-term/0.50.3 crate://crates.io/once_cell/1.21.4 crate://crates.io/once_cell_polyfill/1.70.2 crate://crates.io/owo-colors/4.4.0 crate://crates.io/parking/2.2.1 crate://crates.io/parking_lot/0.12.5 crate://crates.io/parking_lot_core/0.9.12 crate://crates.io/path-slash/0.2.1 crate://crates.io/percent-encoding/2.3.2 crate://crates.io/pest/2.8.6 crate://crates.io/pest_derive/2
 .8.6 crate://crates.io/pest_generator/2.8.6 crate://crates.io/pest_meta/2.8.6 crate://crates.io/petgraph/0.8.3 crate://crates.io/pin-project/1.1.11 crate://crates.io/pin-project-internal/1.1.11 crate://crates.io/pin-project-lite/0.2.17 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/portable-atomic-util/0.2.6 crate://crates.io/potential_utf/0.1.4 crate://crates.io/proc-macro-error-attr2/2.0.0 crate://crates.io/proc-macro-error2/2.0.1 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/ptr_meta/0.3.1 crate://crates.io/ptr_meta_derive/0.3.1 crate://crates.io/quote/1.0.47 crate://crates.io/r-efi/6.0.0 crate://crates.io/rancor/0.1.1 crate://crates.io/redox_syscall/0.5.15 crate://crates.io/ref-cast/1.0.27 crate://crates.io/ref-cast-impl/1.0.27 crate://crates.io/reflink-copy/0.1.30 crate://crates.io/regex/1.13.1 crate://crates.io/regex-automata/0.4.18 crate://crates.io/regex-syntax/0.8.11 crate://crates.io/rend/0.5.3 crate://crates.io/rkyv/0.8.18 crate://crates.io/rkyv_deri
 ve/0.8.18 crate://crates.io/rustc-hash/2.1.3 crate://crates.io/rustix/1.1.6 crate://crates.io/rustix-linux-procfs/0.1.1 crate://crates.io/rustversion/1.0.22 crate://crates.io/ryu/1.0.23 crate://crates.io/same-file/1.0.6 crate://crates.io/schemars/1.2.3 crate://crates.io/schemars_derive/1.2.3 crate://crates.io/scopeguard/1.2.0 crate://crates.io/seahash/4.1.0 crate://crates.io/self-replace/1.5.1 crate://crates.io/serde/1.0.229 crate://crates.io/serde_core/1.0.229 crate://crates.io/serde_derive/1.0.229 crate://crates.io/serde_derive_internals/0.30.0 crate://crates.io/serde_json/1.0.154 crate://crates.io/serde_spanned/1.1.3 crate://crates.io/sha2/0.10.9 crate://crates.io/sha2/0.11.0 crate://crates.io/sharded-slab/0.1.7 crate://crates.io/signal-hook-registry/1.4.8 crate://crates.io/simd-adler32/0.3.8 crate://crates.io/simdutf8/0.1.5 crate://crates.io/similar/2.7.0 crate://crates.io/slab/0.4.12 crate://crates.io/smallvec/1.16.4 crate://crates.io/smawk/0.3.2 crate://crates.io/socket2/0.6.3
  crate://crates.io/spdx/0.13.6 crate://crates.io/stable_deref_trait/1.2.1 crate://crates.io/strip-ansi-escapes/0.2.1 crate://crates.io/strsim/0.11.1 crate://crates.io/syn/2.0.118 crate://crates.io/syn/3.0.9 crate://crates.io/synstructure/0.13.2 crate://crates.io/tar-codec/0.0.18 crate://crates.io/tar-framing/0.0.18 crate://crates.io/temp-env/0.3.6 crate://crates.io/tempfile/3.27.0 crate://crates.io/terminal_size/0.4.4 crate://crates.io/test-case/3.4.0 crate://crates.io/test-case-core/3.4.0 crate://crates.io/test-case-macros/3.4.0 crate://crates.io/textwrap/0.16.4 crate://crates.io/thiserror/2.0.21 crate://crates.io/thiserror-impl/2.0.21 crate://crates.io/thread_local/1.1.9 crate://crates.io/tinystr/0.8.2 crate://crates.io/tinyvec/1.11.0 crate://crates.io/tinyvec_macros/0.1.1 crate://crates.io/tokio/1.54.1 crate://crates.io/tokio-macros/2.7.0 crate://crates.io/tokio-stream/0.1.19 crate://crates.io/toml/1.1.8+spec-1.1.0 crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 crate://crates.i
 o/toml_edit/0.25.17+spec-1.1.0 crate://crates.io/toml_parser/1.1.5+spec-1.1.0 crate://crates.io/toml_writer/1.1.3+spec-1.1.0 crate://crates.io/tracing/0.1.44 crate://crates.io/tracing-attributes/0.1.31 crate://crates.io/tracing-core/0.1.36 crate://crates.io/tracing-log/0.2.0 crate://crates.io/tracing-subscriber/0.3.23 crate://crates.io/tracing-test/0.2.6 crate://crates.io/tracing-test-macro/0.2.6 crate://crates.io/typenum/1.20.1 crate://crates.io/ucd-trie/0.1.7 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/unicode-width/0.2.3 crate://crates.io/unscanny/0.1.0 crate://crates.io/url/2.5.8 crate://crates.io/utf8_iter/1.0.4 crate://crates.io/utf8parse/0.2.2 crate://crates.io/uuid/1.29.0 crate://crates.io/valuable/0.1.1 crate://crates.io/version_check/0.9.5 crate://crates.io/vte/0.14.1 crate://crates.io/walkdir/2.5.0 crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 crate://crates.io/wasm-bindgen/0.2.114 crate://crates.io/wasm-bindgen-macro/0.2.114 crate://crates.io/wasm-bin
 dgen-macro-support/0.2.114 crate://crates.io/wasm-bindgen-shared/0.2.114 crate://crates.io/winapi-util/0.1.11 crate://crates.io/windows/0.61.3 crate://crates.io/windows-collections/0.2.0 crate://crates.io/windows-core/0.61.2 crate://crates.io/windows-future/0.2.1 crate://crates.io/windows-implement/0.60.2 crate://crates.io/windows-interface/0.59.3 crate://crates.io/windows-link/0.1.3 crate://crates.io/windows-link/0.2.1 crate://crates.io/windows-numerics/0.2.0 crate://crates.io/windows-result/0.3.4 crate://crates.io/windows-strings/0.4.2 crate://crates.io/windows-sys/0.52.0 crate://crates.io/windows-sys/0.60.2 crate://crates.io/windows-sys/0.61.2 crate://crates.io/windows-targets/0.52.6 crate://crates.io/windows-targets/0.53.5 crate://crates.io/windows-threading/0.1.0 crate://crates.io/windows_aarch64_gnullvm/0.52.6 crate://crates.io/windows_aarch64_gnullvm/0.53.1 crate://crates.io/windows_aarch64_msvc/0.52.6 crate://crates.io/windows_aarch64_msvc/0.53.1 crate://crates.io/windows_i6
 86_gnu/0.52.6 crate://crates.io/windows_i686_gnu/0.53.1 crate://crates.io/windows_i686_gnullvm/0.52.6 crate://crates.io/windows_i686_gnullvm/0.53.1 crate://crates.io/windows_i686_msvc/0.52.6 crate://crates.io/windows_i686_msvc/0.53.1 crate://crates.io/windows_x86_64_gnu/0.52.6 crate://crates.io/windows_x86_64_gnu/0.53.1 crate://crates.io/windows_x86_64_gnullvm/0.52.6 crate://crates.io/windows_x86_64_gnullvm/0.53.1 crate://crates.io/windows_x86_64_msvc/0.52.6 crate://crates.io/windows_x86_64_msvc/0.53.1 crate://crates.io/winnow/1.0.3 crate://crates.io/winx/0.36.4 crate://crates.io/writeable/0.6.2 crate://crates.io/yoke/0.8.1 crate://crates.io/yoke-derive/0.8.1 crate://crates.io/zerocopy/0.8.63 crate://crates.io/zerocopy-derive/0.8.63 crate://crates.io/zerofrom/0.1.6 crate://crates.io/zerofrom-derive/0.1.6 crate://crates.io/zerotrie/0.2.3 crate://crates.io/zerovec/0.11.5 crate://crates.io/zerovec-derive/0.11.2 crate://crates.io/zlib-rs/0.6.3 crate://crates.io/zmij/1.0.21"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dbg: PKGV changed from 0.13.8 [default] to 0.13.13 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dbg: PV changed from "0.13.8" to "0.13.13"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dev: PKGV changed from 0.13.8 [default] to 0.13.13 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dev: PV changed from "0.13.8" to "0.13.13"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-doc: PKGV changed from 0.13.8 [default] to 0.13.13 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-doc: PV changed from "0.13.8" to "0.13.13"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-locale: PKGV changed from 0.13.8 [default] to 0.13.13 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-locale: PV changed from "0.13.8" to "0.13.13"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-src: PKGV changed from 0.13.8 [default] to 0.13.13 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-src: PV changed from "0.13.8" to "0.13.13"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-staticdev: PKGV changed from 0.13.8 [default] to 0.13.13 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-staticdev: PV changed from "0.13.8" to "0.13.13"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses -> /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info -> /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PKGV changed from 0.13.8 [default] to 0.13.13 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PKGSIZE changed from 3815026 to 3847870 (+1%)
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PV changed from "0.13.8" to "0.13.13"
Changes to packages/x86-64-v3-poky-linux/python3-uv-build (sysroot):
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses/LICENSE-APACHE was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses/LICENSE-MIT was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses/LICENSE-APACHE was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses/LICENSE-MIT was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/WHEEL was removed

--===============7730871054135958454==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses -> /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info -> /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-uv-build (sysroot):
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses/LICENSE-APACHE was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses/LICENSE-MIT was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses/LICENSE-APACHE was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses/LICENSE-MIT was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/WHEEL was removed

--===============7730871054135958454==--
