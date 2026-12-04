Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3187.1796407246891670902
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=WXcgjhzt;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=zMPiNc6Z;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a2423748fa-f326f1d0-9112-4bff-9ed0-7a2ddab6c30d-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407249;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=nRkYuUgPHcW650avl1tx7ZbdNvXXgQl7vhmTYqTIc7s=;
	b=WXcgjhztZ+VHIVvTMEMVZNr2j5SGvXuRduTNOMfQiCXFai1M1kpwkMX09lOmpUCc
	o07ziXhtXjTBn0XNJ+tu+Rf6VJ5lZjnBZTqOhZUKBGe2jzjDThPXWMOb6PSSqvedLaQ
	38detOZIZAE07AuO6sd9+LtGYfwy9WPO5wIKZSbQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407249;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=nRkYuUgPHcW650avl1tx7ZbdNvXXgQl7vhmTYqTIc7s=;
	b=zMPiNc6ZvUkTTpmMspr6auKOqGuVtgNNvK32o/iQcYsqTJaEMdJn73FpWgW6K1qC
	cvsu0H/TDFZZ4Q6N0scfZ7YiaLnHTd4zM1IpPI9W82LV48oMBOZ02dXcYAjkjR0RxdF
	UVCPv6JrLYGks0N0Cd6lAFlylLQuN/iLOemlt5nY=
Content-Type: multipart/mixed; boundary="===============5902851273820386800=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-uv-build: upgrading to 0.13.12 SUCCEEDED
Message-ID: <010101a2423748fa-f326f1d0-9112-4bff-9ed0-7a2ddab6c30d-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:49 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252062

--===============5902851273820386800==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-uv-build* to *0.13.12* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-uv-build-upgrade-0.13.8-0.13.12.patch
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
From dd9819b496ffd9d3c7abe5c258c11d322528369b Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 14:55:23 +0000
Subject: [PATCH] python3-uv-build: upgrade 0.13.8 -> 0.13.12

---
 .../python/python3-uv-build-crates.inc        | 84 +++++++++----------
 ..._0.13.8.bb => python3-uv-build_0.13.12.bb} |  2 +-
 2 files changed, 43 insertions(+), 43 deletions(-)
 rename meta/recipes-devtools/python/{python3-uv-build_0.13.8.bb => python3-uv-build_0.13.12.bb} (92%)

diff --git a/meta/recipes-devtools/python/python3-uv-build-crates.inc b/meta/recipes-devtools/python/python3-uv-build-crates.inc
index 5354010b43..2e3829bfc5 100644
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
@@ -201,10 +201,10 @@ SRC_URI += " \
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
@@ -215,12 +215,12 @@ SRC_URI += " \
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
@@ -233,12 +233,12 @@ SRC_URI += " \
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
@@ -307,13 +307,13 @@ SRC_URI[anstyle-parse-1.0.0.sha256sum] = "52ce7f38b242319f7cabaa6813055467063ecd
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
@@ -342,7 +342,7 @@ SRC_URI[compression-core-0.4.33.sha256sum] = "6e8ccc4ea9f6acc32d102c0f6d471d11d9
 SRC_URI[console-0.16.6.sha256sum] = "e96a4956774c13c126a8b5af4daa79384f4d826534c95a02d76afb39e2ab64e3"
 SRC_URI[cpufeatures-0.2.17.sha256sum] = "59ed5838eebb26a2bb2e58f6d5b5316989ae9d08bab10e0e6d103e656d1b0280"
 SRC_URI[cpufeatures-0.3.0.sha256sum] = "8b2a41393f66f16b0823bb79094d54ac5fbd34ab292ddafb9a0456ac9f87d201"
-SRC_URI[crc32fast-1.5.2.sha256sum] = "01a7799fd6b852db0e61728dde9a204c423b44d689dbd432522543614b490e78"
+SRC_URI[crc32fast-1.5.3.sha256sum] = "0ba106e844045ddc02c20768ac4b0b7cb45f2cc2ecbd833ac9f5dacb183c2055"
 SRC_URI[crypto-common-0.1.7.sha256sum] = "78c8292055d1c1df0cce5d180393dc8cce0abec0a7102adb6c7b1eef6016d60a"
 SRC_URI[crypto-common-0.2.2.sha256sum] = "ce6e4c961d6cd6c9a86db418387425e8bdeaf05b3c8bc1411e6dca4c252f1453"
 SRC_URI[csv-1.4.0.sha256sum] = "52cd9d68cf7efc6ddfaaee42e7288d3a99d613d4b50f76ce9827ae0c6e14f938"
@@ -383,7 +383,7 @@ SRC_URI[futures-task-0.3.34.sha256sum] = "cd417de3d1d015fc3bfd2b1ea46dfc7bab72ef
 SRC_URI[futures-util-0.3.34.sha256sum] = "0d50a92467f8ba5dd6e3ee5d4bd04d73ab2e4e1c44474a0674821dfce14b79bc"
 SRC_URI[generic-array-0.14.7.sha256sum] = "85649ca51fd72272d7821adaf274ad91c288277713d9c18820d8499a7ff69e9a"
 SRC_URI[getrandom-0.4.3.sha256sum] = "300e883d756b2e4ec94e02791f39b04b522276138852cfc41d9fb7e904106099"
-SRC_URI[globset-0.4.20.sha256sum] = "07c34a9410465b45bd9787443bc7370f37735bad04b0f0cd57ff1a3186c98988"
+SRC_URI[globset-0.4.21.sha256sum] = "f98b0d85522dc0a824cfebbc9594ff4a9b289c568bea0370319dfbdf20ccdd2d"
 SRC_URI[hashbrown-0.15.5.sha256sum] = "9229cfe53dfd69f0609a49f65461bd93001ea1ef889cd5529dd176593f5338a1"
 SRC_URI[hashbrown-0.17.1.sha256sum] = "ed5909b6e89a2db4456e54cd5f673791d7eca6732202bbf2a9cc504fe2f9b84a"
 SRC_URI[heck-0.5.0.sha256sum] = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
@@ -414,7 +414,7 @@ SRC_URI[jiff-static-0.2.38.sha256sum] = "2cc9817253cf7c7ee4684451bd327e88d6f3658
 SRC_URI[js-sys-0.3.91.sha256sum] = "b49715b7073f385ba4bc528e5747d02e66cb39c6146efb66b781f131f0fb399c"
 SRC_URI[junction-2.1.0.sha256sum] = "cde48f36530cbd91b65f050101e6c056d6eb743cea2a8f0f19beef69c6742ff8"
 SRC_URI[lazy_static-1.5.0.sha256sum] = "bbd2bcb4c963f2ddae06a2efc7e9f3591312473c50c6685e1f298068316e66fe"
-SRC_URI[libc-0.2.189.sha256sum] = "3eaf3ede3fee6db1a4c2ee091bf8a8b4dccdc6d17f656fb07896ee72867612f2"
+SRC_URI[libc-0.2.191.sha256sum] = "65cd87c9a6d60536580b316ad985726104730a5151c99845f2490428ef91240a"
 SRC_URI[linux-raw-sys-0.12.1.sha256sum] = "32a66949e030da00e8c7d4434b251670a91556f4144941d37452769c25d58a53"
 SRC_URI[litemap-0.8.1.sha256sum] = "6373607a59f0be73a39b6fe456b8192fcc3585f602af20751600e974dd455e77"
 SRC_URI[lock_api-0.4.14.sha256sum] = "224399e74b87b5f3557511d98dff8b14089b3dadafcab6bb93eab67d3aace965"
@@ -465,22 +465,22 @@ SRC_URI[rend-0.5.3.sha256sum] = "cadadef317c2f20755a64d7fdc48f9e7178ee6b0e1f7fce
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
@@ -489,7 +489,7 @@ SRC_URI[simd-adler32-0.3.8.sha256sum] = "e320a6c5ad31d271ad523dcf3ad13e2767ad8b1
 SRC_URI[simdutf8-0.1.5.sha256sum] = "e3a9fe34e3e7a50316060351f37187a3f546bce95496156754b601a5fa71b76e"
 SRC_URI[similar-2.7.0.sha256sum] = "bbbb5d9659141646ae647b42fe094daf6c6192d1620870b449d9557f748b2daa"
 SRC_URI[slab-0.4.12.sha256sum] = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
-SRC_URI[smallvec-1.16.2.sha256sum] = "f9395f0f0eee849a9b707b2f06bb92a6a422090e2123bb2ef8e87a0e61892a8e"
+SRC_URI[smallvec-1.16.4.sha256sum] = "d0d5d4b1981b8bbbb7aed204cae5726d683d5d6ac7e74ec54122ea28f315e7c8"
 SRC_URI[smawk-0.3.2.sha256sum] = "b7c388c1b5e93756d0c740965c41e8822f866621d41acbdf6336a6a168f8840c"
 SRC_URI[socket2-0.6.3.sha256sum] = "3a766e1110788c36f4fa1c2b71b387a7815aa65f88ce0229841826633d93723e"
 SRC_URI[spdx-0.13.6.sha256sum] = "646c5a367da914e3babcb9cd8e91c37ccaac42325b8f86f036513ad103f2a716"
@@ -497,10 +497,10 @@ SRC_URI[stable_deref_trait-1.2.1.sha256sum] = "6ce2be8dc25455e1f91df71bfa12ad37d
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
@@ -511,12 +511,12 @@ SRC_URI[thread_local-1.1.9.sha256sum] = "f60246a4944f24f6e018aa17cdeffb7818b7635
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
@@ -529,12 +529,12 @@ SRC_URI[tracing-test-macro-0.2.6.sha256sum] = "ad06847b7afb65c7866a36664b75c40b8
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
diff --git a/meta/recipes-devtools/python/python3-uv-build_0.13.8.bb b/meta/recipes-devtools/python/python3-uv-build_0.13.12.bb
similarity index 92%
rename from meta/recipes-devtools/python/python3-uv-build_0.13.8.bb
rename to meta/recipes-devtools/python/python3-uv-build_0.13.12.bb
index 68ad48b1b8..4c1a7db03b 100644
--- a/meta/recipes-devtools/python/python3-uv-build_0.13.8.bb
+++ b/meta/recipes-devtools/python/python3-uv-build_0.13.12.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://LICENSE-APACHE;md5=86d3f3a95c324c9479bd8986968f4327 \
                     file://crates/uv-pep508/License-Apache;md5=e23fadd6ceef8c618fc1c65191d846fa \
                     file://crates/uv-pep508/License-BSD;md5=ef7a6027dc4c2389b9afad7e690274c7"
 
-SRC_URI[sha256sum] = "038c16dc60d63c336cb5364000e11068c79dd0142682fbd4ae3e5470c11fddc5"
+SRC_URI[sha256sum] = "e49c62d40e3294c23e26ba88311d961c1043a5437cd8bf55a152f2c2925bf0ab"
 
 require ${BPN}-crates.inc
 
-- 
2.47.1


--===============5902851273820386800==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-uv-build-upgrade-0.13.8-0.13.12.patch"

RnJvbSBkZDk4MTliNDk2ZmZkOWQzYzdhYmU1YzI1OGMxMWQzMjI1MjgzNjliIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNDo1NToyMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtdXYtYnVpbGQ6IHVwZ3JhZGUgMC4xMy44IC0+IDAuMTMuMTIKCi0tLQogLi4uL3B5dGhv
bi9weXRob24zLXV2LWJ1aWxkLWNyYXRlcy5pbmMgICAgICAgIHwgODQgKysrKysrKysrLS0tLS0t
LS0tLQogLi4uXzAuMTMuOC5iYiA9PiBweXRob24zLXV2LWJ1aWxkXzAuMTMuMTIuYmJ9IHwgIDIg
Ky0KIDIgZmlsZXMgY2hhbmdlZCwgNDMgaW5zZXJ0aW9ucygrKSwgNDMgZGVsZXRpb25zKC0pCiBy
ZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy11di1idWlsZF8wLjEz
LjguYmIgPT4gcHl0aG9uMy11di1idWlsZF8wLjEzLjEyLmJifSAoOTIlKQoKZGlmZiAtLWdpdCBh
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11di1idWlsZC1jcmF0ZXMuaW5j
IGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkLWNyYXRlcy5p
bmMKaW5kZXggNTM1NDAxMGI0My4uMmUzODI5YmZjNSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkLWNyYXRlcy5pbmMKKysrIGIvbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkLWNyYXRlcy5pbmMKQEAgLTEx
LDEzICsxMSwxMyBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Fuc3R5
bGUtcXVlcnkvMS4xLjUgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Fuc3R5bGUtd2luY29uLzMu
MC4xMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYW55aG93LzEuMC4xMDQgXAotICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL2FyY2hpdmUtdHJhaXQvMC4wLjE2IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5p
by9hcmNoaXZlLXRyYWl0LzAuMC4xOCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXJjc3RyLzEu
Mi4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9hcnJheXZlYy8wLjcuOCBcCiAgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vYXN0cmFsLW1haWwtaGVhZGVycy8wLjAuMSBcCiAgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vYXN0cmFsLXRva2lvLXRhci8wLjcuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXN0
cmFsLXZlcnNpb24tcmFuZ2VzLzAuMi4zIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9hc3RyYWxf
YXN5bmNfemlwLzAuMC4yMiBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXN0cmFsX2FzeW5jX3pp
cC8wLjAuMjQgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2FzeW5jLWNvbXByZXNzaW9uLzAuNC41
MCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXV0b2NmZy8xLjUuMCBcCiAgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vYmFja29uLzEuNi4wIFwKQEAgLTQ2LDcgKzQ2LDcgQEAgU1JDX1VSSSArPSAiIFwK
ICAgICBjcmF0ZTovL2NyYXRlcy5pby9jb25zb2xlLzAuMTYuNiBcCiAgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vY3B1ZmVhdHVyZXMvMC4yLjE3IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9jcHVmZWF0
dXJlcy8wLjMuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY3JjMzJmYXN0LzEuNS4yIFwKKyAg
ICBjcmF0ZTovL2NyYXRlcy5pby9jcmMzMmZhc3QvMS41LjMgXAogICAgIGNyYXRlOi8vY3JhdGVz
LmlvL2NyeXB0by1jb21tb24vMC4xLjcgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2NyeXB0by1j
b21tb24vMC4yLjIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Nzdi8xLjQuMCBcCkBAIC04Nyw3
ICs4Nyw3IEBAIFNSQ19VUkkgKz0gIiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vZnV0dXJlcy11
dGlsLzAuMy4zNCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vZ2VuZXJpYy1hcnJheS8wLjE0Ljcg
XAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2dldHJhbmRvbS8wLjQuMyBcCi0gICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vZ2xvYnNldC8wLjQuMjAgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2dsb2JzZXQv
MC40LjIxIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9oYXNoYnJvd24vMC4xNS41IFwKICAgICBj
cmF0ZTovL2NyYXRlcy5pby9oYXNoYnJvd24vMC4xNy4xIFwKICAgICBjcmF0ZTovL2NyYXRlcy5p
by9oZWNrLzAuNS4wIFwKQEAgLTExOCw3ICsxMTgsNyBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNy
YXRlOi8vY3JhdGVzLmlvL2pzLXN5cy8wLjMuOTEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2p1
bmN0aW9uLzIuMS4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9sYXp5X3N0YXRpYy8xLjUuMCBc
Ci0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vbGliYy8wLjIuMTg5IFwKKyAgICBjcmF0ZTovL2NyYXRl
cy5pby9saWJjLzAuMi4xOTEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2xpbnV4LXJhdy1zeXMv
MC4xMi4xIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9saXRlbWFwLzAuOC4xIFwKICAgICBjcmF0
ZTovL2NyYXRlcy5pby9sb2NrX2FwaS8wLjQuMTQgXApAQCAtMTY5LDIyICsxNjksMjIgQEAgU1JD
X1VSSSArPSAiIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9ya3l2LzAuOC4xOCBcCiAgICAgY3Jh
dGU6Ly9jcmF0ZXMuaW8vcmt5dl9kZXJpdmUvMC44LjE4IFwKICAgICBjcmF0ZTovL2NyYXRlcy5p
by9ydXN0Yy1oYXNoLzIuMS4zIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9ydXN0aXgvMS4xLjUg
XAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3J1c3RpeC8xLjEuNiBcCiAgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vcnVzdGl4LWxpbnV4LXByb2Nmcy8wLjEuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
cnVzdHZlcnNpb24vMS4wLjIyIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9yeXUvMS4wLjIzIFwK
ICAgICBjcmF0ZTovL2NyYXRlcy5pby9zYW1lLWZpbGUvMS4wLjYgXAotICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL3NjaGVtYXJzLzEuMi4yIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9zY2hlbWFyc19k
ZXJpdmUvMS4yLjIgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NjaGVtYXJzLzEuMi4zIFwKKyAg
ICBjcmF0ZTovL2NyYXRlcy5pby9zY2hlbWFyc19kZXJpdmUvMS4yLjMgXAogICAgIGNyYXRlOi8v
Y3JhdGVzLmlvL3Njb3BlZ3VhcmQvMS4yLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NlYWhh
c2gvNC4xLjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NlbGYtcmVwbGFjZS8xLjUuMCBcCisg
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2VsZi1yZXBsYWNlLzEuNS4xIFwKICAgICBjcmF0ZTovL2Ny
YXRlcy5pby9zZXJkZS8xLjAuMjI5IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zZXJkZV9jb3Jl
LzEuMC4yMjkgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NlcmRlX2Rlcml2ZS8xLjAuMjI5IFwK
ICAgICBjcmF0ZTovL2NyYXRlcy5pby9zZXJkZV9kZXJpdmVfaW50ZXJuYWxzLzAuMzAuMCBcCi0g
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2VyZGVfanNvbi8xLjAuMTUxIFwKLSAgICBjcmF0ZTovL2Ny
YXRlcy5pby9zZXJkZV9zcGFubmVkLzEuMS4xIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9zZXJk
ZV9qc29uLzEuMC4xNTQgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NlcmRlX3NwYW5uZWQvMS4x
LjMgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NoYTIvMC4xMC45IFwKICAgICBjcmF0ZTovL2Ny
YXRlcy5pby9zaGEyLzAuMTEuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2hhcmRlZC1zbGFi
LzAuMS43IFwKQEAgLTE5Myw3ICsxOTMsNyBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNyYXRlOi8v
Y3JhdGVzLmlvL3NpbWR1dGY4LzAuMS41IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zaW1pbGFy
LzIuNy4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zbGFiLzAuNC4xMiBcCi0gICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vc21hbGx2ZWMvMS4xNi4yIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9zbWFs
bHZlYy8xLjE2LjQgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NtYXdrLzAuMy4yIFwKICAgICBj
cmF0ZTovL2NyYXRlcy5pby9zb2NrZXQyLzAuNi4zIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9z
cGR4LzAuMTMuNiBcCkBAIC0yMDEsMTAgKzIwMSwxMCBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3N0cmlwLWFuc2ktZXNjYXBlcy8wLjIuMSBcCiAgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vc3Ryc2ltLzAuMTEuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc3luLzIuMC4x
MTggXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3N5bi8zLjAuNiBcCisgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vc3luLzMuMC45IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zeW5zdHJ1Y3R1cmUvMC4x
My4yIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby90YXItY29kZWMvMC4wLjE2IFwKLSAgICBjcmF0
ZTovL2NyYXRlcy5pby90YXItZnJhbWluZy8wLjAuMTYgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlv
L3Rhci1jb2RlYy8wLjAuMTggXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rhci1mcmFtaW5nLzAu
MC4xOCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGVtcC1lbnYvMC4zLjYgXAogICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3RlbXBmaWxlLzMuMjcuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGVy
bWluYWxfc2l6ZS8wLjQuNCBcCkBAIC0yMTUsMTIgKzIxNSwxMiBAQCBTUkNfVVJJICs9ICIgXAog
ICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RpbnlzdHIvMC44LjIgXAogICAgIGNyYXRlOi8vY3JhdGVz
LmlvL3Rpbnl2ZWMvMS4xMS4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby90aW55dmVjX21hY3Jv
cy8wLjEuMSBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9raW8vMS41My4yIFwKKyAgICBjcmF0
ZTovL2NyYXRlcy5pby90b2tpby8xLjU0LjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rva2lv
LW1hY3Jvcy8yLjcuMCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9raW8tc3RyZWFtLzAuMS4x
OSBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdG9tbC8xLjEuNitzcGVjLTEuMS4wIFwKLSAgICBj
cmF0ZTovL2NyYXRlcy5pby90b21sX2RhdGV0aW1lLzEuMS4xK3NwZWMtMS4xLjAgXAotICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3RvbWxfZWRpdC8wLjI1LjE1K3NwZWMtMS4xLjAgXAorICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3RvbWwvMS4xLjgrc3BlYy0xLjEuMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vdG9tbF9kYXRldGltZS8xLjEuMytzcGVjLTEuMS4wIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5p
by90b21sX2VkaXQvMC4yNS4xNytzcGVjLTEuMS4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby90
b21sX3BhcnNlci8xLjEuNStzcGVjLTEuMS4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby90b21s
X3dyaXRlci8xLjEuMytzcGVjLTEuMS4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby90cmFjaW5n
LzAuMS40NCBcCkBAIC0yMzMsMTIgKzIzMywxMiBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3R5cGVudW0vMS4yMC4xIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby91Y2Qt
dHJpZS8wLjEuNyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdW5pY29kZS1pZGVudC8xLjAuMjQg
XAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3VuaWNvZGUtd2lkdGgvMC4yLjIgXAorICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3VuaWNvZGUtd2lkdGgvMC4yLjMgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlv
L3Vuc2Nhbm55LzAuMS4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby91cmwvMi41LjggXAogICAg
IGNyYXRlOi8vY3JhdGVzLmlvL3V0ZjhfaXRlci8xLjAuNCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vdXRmOHBhcnNlLzAuMi4yIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby91dWlkLzEuMjguMCBc
CisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdXVpZC8xLjI5LjAgXAogICAgIGNyYXRlOi8vY3JhdGVz
LmlvL3ZhbHVhYmxlLzAuMS4xIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby92ZXJzaW9uX2NoZWNr
LzAuOS41IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby92dGUvMC4xNC4xIFwKQEAgLTMwNywxMyAr
MzA3LDEzIEBAIFNSQ19VUklbYW5zdHlsZS1wYXJzZS0xLjAuMC5zaGEyNTZzdW1dID0gIjUyY2U3
ZjM4YjI0MjMxOWY3Y2FiYWE2ODEzMDU1NDY3MDYzZWNkCiBTUkNfVVJJW2Fuc3R5bGUtcXVlcnkt
MS4xLjUuc2hhMjU2c3VtXSA9ICI0MGM0OGY3MmZkNTNjZDI4OTEwNGZjNjQwOTlhYmNhNzNkYjQx
NjZhZDg2ZWEwYjQzNDFhYmU2NWFmODNkYWRjIgogU1JDX1VSSVthbnN0eWxlLXdpbmNvbi0zLjAu
MTEuc2hhMjU2c3VtXSA9ICIyOTFlNmEyNTBmZjg2Y2Q0YTgyMDExMmZiODg5ODgwOGEzNjZkOGY5
ZjU4Y2UxNmQxZjUzODM1M2FkNTU3NDdkIgogU1JDX1VSSVthbnlob3ctMS4wLjEwNC5zaGEyNTZz
dW1dID0gIjMzMGE1ZWQwN2ZhNTRlNDcwMmM5ZDZjNDE3NGY3NDQyN2ZjMGVmNmUyMTRiYmQ2Nzdh
ZTUwYTUwOTk5NDY0NzAiCi1TUkNfVVJJW2FyY2hpdmUtdHJhaXQtMC4wLjE2LnNoYTI1NnN1bV0g
PSAiMGI1MDQwY2E5MzVjMDk4ODhlN2RmYjA0MzgzYjRkNjJmYTM1NzFlMjViYzY2YjZmMzQ1YjU5
MWU5Nzk1ODUyNCIKK1NSQ19VUklbYXJjaGl2ZS10cmFpdC0wLjAuMTguc2hhMjU2c3VtXSA9ICI1
M2Y1MGZjYmM0MDc5ZGI5OTlkYTAzZTEwZjRmMWFhMjY2MWQ3N2RlNzhiNDllODE2NTczMTA3ZDdk
MjM1NGVlIgogU1JDX1VSSVthcmNzdHItMS4yLjAuc2hhMjU2c3VtXSA9ICIwMzkxOGMzZGJkNzcw
MWE4NWM2Yjk4ODc3MzJlMjkyMTE3NWYyNmMzNTBiNDU2Mzg0MWQwOTU4YzIxZDU3ZTZkIgogU1JD
X1VSSVthcnJheXZlYy0wLjcuOC5zaGEyNTZzdW1dID0gImQzZmI2N2E2ZTA4YWNmMjRmZGVjY2Jh
YzJjYjZhYzQzMDU4MjViZDFmMTE3NDYyZTBlNmYyZjE5MzM0NWFkNTYiCiBTUkNfVVJJW2FzdHJh
bC1tYWlsLWhlYWRlcnMtMC4wLjEuc2hhMjU2c3VtXSA9ICJkYzAxOWVjY2E4MmNmYzkxZmZhMzFh
YjRmZmU3MDVhYWE3MDYzOTk4NDBhNzE1MjkyNmI3ZWVlNzM2ZGE0MTBhIgogU1JDX1VSSVthc3Ry
YWwtdG9raW8tdGFyLTAuNy4xLnNoYTI1NnN1bV0gPSAiODIxZWQzNmRhZjdjNDBkMDBhN2I2Mjc1
OWY5ODMzZmIyNzlmYjdjODdkZDk4OWVjMGE0ZDYyNmRjZDhkMWRjYSIKIFNSQ19VUklbYXN0cmFs
LXZlcnNpb24tcmFuZ2VzLTAuMi4zLnNoYTI1NnN1bV0gPSAiYjMxNWFjYzRkYzdmMGQzY2NkZDU1
N2EwMWI2YTg5ZmEyZDg5NmU5OWE0NTBiOThlODI5ZmM4MTUyZjBiMmY5OCIKLVNSQ19VUklbYXN0
cmFsX2FzeW5jX3ppcC0wLjAuMjIuc2hhMjU2c3VtXSA9ICIwZjg1MDhkMDljNmJjNmFiZDQyNzY3
ZDFkNDNjNzcwMjg5MTY5MTQ4NDg3NWNlOTRmNzk5N2RhMTMwMWQ5NWU5IgorU1JDX1VSSVthc3Ry
YWxfYXN5bmNfemlwLTAuMC4yNC5zaGEyNTZzdW1dID0gImFkZWZiOTgyMzRkOTBlOTg5NDRjN2I5
NTJhZDA4ODJjY2Q5MDA5ZjlhOGZlNjVkMDg2ZjE5OWZjNDlhM2YxOWYiCiBTUkNfVVJJW2FzeW5j
LWNvbXByZXNzaW9uLTAuNC41MC5zaGEyNTZzdW1dID0gImVlMTliZDk5YjQzZTM2OTFhY2JhZDRl
ODQwNDIwYTQ4ODFjZWE2YzBiNjZhMjA4MTI1YTgyNGY4ZmQ1M2Y1YTEiCiBTUkNfVVJJW2F1dG9j
ZmctMS41LjAuc2hhMjU2c3VtXSA9ICJjMDg2MDZmOGMzY2JmNGNlNmVjOGUyOGZiMDAxNGEyYzA4
NjcwOGZlOTU0ZWFhODg1Mzg0YTYxNjUxNzJlN2U4IgogU1JDX1VSSVtiYWNrb24tMS42LjAuc2hh
MjU2c3VtXSA9ICJjZmZiMGU5MzE4NzViNjY2ZmM0ZmNiMjBmZWU1MmU5YmJkMWVmODM2ZmQ5ZTll
MDRlYzIxNTU1ZjlmODVmN2VmIgpAQCAtMzQyLDcgKzM0Miw3IEBAIFNSQ19VUklbY29tcHJlc3Np
b24tY29yZS0wLjQuMzMuc2hhMjU2c3VtXSA9ICI2ZThjY2M0ZWE5ZjZhY2MzMmQxMDJjMGY2ZDQ3
MWQxMWQ5CiBTUkNfVVJJW2NvbnNvbGUtMC4xNi42LnNoYTI1NnN1bV0gPSAiZTk2YTQ5NTY3NzRj
MTNjMTI2YThiNWFmNGRhYTc5Mzg0ZjRkODI2NTM0Yzk1YTAyZDc2YWZiMzllMmFiNjRlMyIKIFNS
Q19VUklbY3B1ZmVhdHVyZXMtMC4yLjE3LnNoYTI1NnN1bV0gPSAiNTllZDU4MzhlZWJiMjZhMmJi
MmU1OGY2ZDViNTMxNjk4OWFlOWQwOGJhYjEwZTBlNmQxMDNlNjU2ZDFiMDI4MCIKIFNSQ19VUklb
Y3B1ZmVhdHVyZXMtMC4zLjAuc2hhMjU2c3VtXSA9ICI4YjJhNDEzOTNmNjZmMTZiMDgyM2JiNzkw
OTRkNTRhYzVmYmQzNGFiMjkyZGRhZmI5YTA0NTZhYzlmODdkMjAxIgotU1JDX1VSSVtjcmMzMmZh
c3QtMS41LjIuc2hhMjU2c3VtXSA9ICIwMWE3Nzk5ZmQ2Yjg1MmRiMGU2MTcyOGRkZTlhMjA0YzQy
M2I0NGQ2ODlkYmQ0MzI1MjI1NDM2MTRiNDkwZTc4IgorU1JDX1VSSVtjcmMzMmZhc3QtMS41LjMu
c2hhMjU2c3VtXSA9ICIwYmExMDZlODQ0MDQ1ZGRjMDJjMjA3NjhhYzRiMGI3Y2I0NWYyY2MyZWNi
ZDgzM2FjOWY1ZGFjYjE4M2MyMDU1IgogU1JDX1VSSVtjcnlwdG8tY29tbW9uLTAuMS43LnNoYTI1
NnN1bV0gPSAiNzhjODI5MjA1NWQxYzFkZjBjY2U1ZDE4MDM5M2RjOGNjZTBhYmVjMGE3MTAyYWRi
NmM3YjFlZWY2MDE2ZDYwYSIKIFNSQ19VUklbY3J5cHRvLWNvbW1vbi0wLjIuMi5zaGEyNTZzdW1d
ID0gImNlNmU0Yzk2MWQ2Y2Q2YzlhODZkYjQxODM4NzQyNWU4YmRlYWYwNWIzYzhiYzE0MTFlNmRj
YTRjMjUyZjE0NTMiCiBTUkNfVVJJW2Nzdi0xLjQuMC5zaGEyNTZzdW1dID0gIjUyY2Q5ZDY4Y2Y3
ZWZjNmRkZmFhZWU0MmU3Mjg4ZDNhOTlkNjEzZDRiNTBmNzZjZTk4MjdhZTBjNmUxNGY5MzgiCkBA
IC0zODMsNyArMzgzLDcgQEAgU1JDX1VSSVtmdXR1cmVzLXRhc2stMC4zLjM0LnNoYTI1NnN1bV0g
PSAiY2Q0MTdkZTNkMWQwMTVmYzNiZmQyYjFlYTQ2ZGZjN2JhYjcyZWYKIFNSQ19VUklbZnV0dXJl
cy11dGlsLTAuMy4zNC5zaGEyNTZzdW1dID0gIjBkNTBhOTI0NjdmOGJhNWRkNmUzZWU1ZDRiZDA0
ZDczYWIyZTRlMWM0NDQ3NGEwNjc0ODIxZGZjZTE0Yjc5YmMiCiBTUkNfVVJJW2dlbmVyaWMtYXJy
YXktMC4xNC43LnNoYTI1NnN1bV0gPSAiODU2NDljYTUxZmQ3MjI3MmQ3ODIxYWRhZjI3NGFkOTFj
Mjg4Mjc3NzEzZDljMTg4MjBkODQ5OWE3ZmY2OWU5YSIKIFNSQ19VUklbZ2V0cmFuZG9tLTAuNC4z
LnNoYTI1NnN1bV0gPSAiMzAwZTg4M2Q3NTZiMmU0ZWM5NGUwMjc5MWYzOWIwNGI1MjIyNzYxMzg4
NTJjZmM0MWQ5ZmI3ZTkwNDEwNjA5OSIKLVNSQ19VUklbZ2xvYnNldC0wLjQuMjAuc2hhMjU2c3Vt
XSA9ICIwN2MzNGE5NDEwNDY1YjQ1YmQ5Nzg3NDQzYmM3MzcwZjM3NzM1YmFkMDRiMGYwY2Q1N2Zm
MWEzMTg2Yzk4OTg4IgorU1JDX1VSSVtnbG9ic2V0LTAuNC4yMS5zaGEyNTZzdW1dID0gImY5OGIw
ZDg1NTIyZGMwYTgyNGNmZWJiYzk1OTRmZjRhOWIyODljNTY4YmVhMDM3MDMxOWRmYmRmMjBjY2Rk
MmQiCiBTUkNfVVJJW2hhc2hicm93bi0wLjE1LjUuc2hhMjU2c3VtXSA9ICI5MjI5Y2ZlNTNkZmQ2
OWYwNjA5YTQ5ZjY1NDYxYmQ5MzAwMWVhMWVmODg5Y2Q1NTI5ZGQxNzY1OTNmNTMzOGExIgogU1JD
X1VSSVtoYXNoYnJvd24tMC4xNy4xLnNoYTI1NnN1bV0gPSAiZWQ1OTA5YjZlODlhMmRiNDQ1NmU1
NGNkNWY2NzM3OTFkN2VjYTY3MzIyMDJiYmYyYTljYzUwNGZlMmY5Yjg0YSIKIFNSQ19VUklbaGVj
ay0wLjUuMC5zaGEyNTZzdW1dID0gIjIzMDRlMDA5ODNmODdmZmIzOGI1NWI0NDRiNWUzYjYwYTg4
NGI1ZDMwYzBmY2E3ZDgyZmUzMzQ0OWJiZTU1ZWEiCkBAIC00MTQsNyArNDE0LDcgQEAgU1JDX1VS
SVtqaWZmLXN0YXRpYy0wLjIuMzguc2hhMjU2c3VtXSA9ICIyY2M5ODE3MjUzY2Y3YzdlZTQ2ODQ0
NTFiZDMyN2U4OGQ2ZjM2NTgKIFNSQ19VUklbanMtc3lzLTAuMy45MS5zaGEyNTZzdW1dID0gImI0
OTcxNWI3MDczZjM4NWJhNGJjNTI4ZTU3NDdkMDJlNjZjYjM5YzYxNDZlZmI2NmI3ODFmMTMxZjBm
YjM5OWMiCiBTUkNfVVJJW2p1bmN0aW9uLTIuMS4wLnNoYTI1NnN1bV0gPSAiY2RlNDhmMzY1MzBj
YmQ5MWI2NWYwNTAxMDFlNmMwNTZkNmViNzQzY2VhMmE4ZjBmMTliZWVmNjljNjc0MmZmOCIKIFNS
Q19VUklbbGF6eV9zdGF0aWMtMS41LjAuc2hhMjU2c3VtXSA9ICJiYmQyYmNiNGM5NjNmMmRkYWUw
NmEyZWZjN2U5ZjM1OTEzMTI0NzNjNTBjNjY4NWUxZjI5ODA2ODMxNmU2NmZlIgotU1JDX1VSSVts
aWJjLTAuMi4xODkuc2hhMjU2c3VtXSA9ICIzZWFmM2VkZTNmZWU2ZGIxYTRjMmVlMDkxYmY4YThi
NGRjY2RjNmQxN2Y2NTZmYjA3ODk2ZWU3Mjg2NzYxMmYyIgorU1JDX1VSSVtsaWJjLTAuMi4xOTEu
c2hhMjU2c3VtXSA9ICI2NWNkODdjOWE2ZDYwNTM2NTgwYjMxNmFkOTg1NzI2MTA0NzMwYTUxNTFj
OTk4NDVmMjQ5MDQyOGVmOTEyNDBhIgogU1JDX1VSSVtsaW51eC1yYXctc3lzLTAuMTIuMS5zaGEy
NTZzdW1dID0gIjMyYTY2OTQ5ZTAzMGRhMDBlOGM3ZDQ0MzRiMjUxNjcwYTkxNTU2ZjQxNDQ5NDFk
Mzc0NTI3NjljMjVkNThhNTMiCiBTUkNfVVJJW2xpdGVtYXAtMC44LjEuc2hhMjU2c3VtXSA9ICI2
MzczNjA3YTU5ZjBiZTczYTM5YjZmZTQ1NmI4MTkyZmNjMzU4NWY2MDJhZjIwNzUxNjAwZTk3NGRk
NDU1ZTc3IgogU1JDX1VSSVtsb2NrX2FwaS0wLjQuMTQuc2hhMjU2c3VtXSA9ICIyMjQzOTllNzRi
ODdiNWYzNTU3NTExZDk4ZGZmOGIxNDA4OWIzZGFkYWZjYWI2YmI5M2VhYjY3ZDNhYWNlOTY1IgpA
QCAtNDY1LDIyICs0NjUsMjIgQEAgU1JDX1VSSVtyZW5kLTAuNS4zLnNoYTI1NnN1bV0gPSAiY2Fk
YWRlZjMxN2MyZjIwNzU1YTY0ZDdmZGM0OGY5ZTcxNzhlZTZiMGUxZjdmY2UKIFNSQ19VUklbcmt5
di0wLjguMTguc2hhMjU2c3VtXSA9ICJkOTc3NjA5M2I3Y2ExNzA0NTRhYjE0MDY5NTRmN2I3ZDk3
YTU3YzUxZGM2YzA2NDI5NTdmYjJlZjI1YzJkMzk5IgogU1JDX1VSSVtya3l2X2Rlcml2ZS0wLjgu
MTguc2hhMjU2c3VtXSA9ICIxYzI1ZWY2MDRhYzdkZDgzOWQ0NGQ2NDY0ODk1MmVhMjNjOTc4NjZm
MTI0ZmY2NzFiMGVkMmNmM2FkOWJiMDZlIgogU1JDX1VSSVtydXN0Yy1oYXNoLTIuMS4zLnNoYTI1
NnN1bV0gPSAiNmIxZTdmOWE0Mjg1NzFiZTJkYzViYzA1MDVjMTNmYjZiZjkzNjgyMmI4OTRlYzg3
YWJmOGEwOGE0ZTUxNzQyZCIKLVNSQ19VUklbcnVzdGl4LTEuMS41LnNoYTI1NnN1bV0gPSAiODkx
ZWZhYmFiZTQxODY3MDc3NWYxOTlmMGQyMzNkODQ4NDNjMjI3YTA5NDlhODgzY2UxNWIzN2M3OGQ2
NjI5ZCIKK1NSQ19VUklbcnVzdGl4LTEuMS42LnNoYTI1NnN1bV0gPSAiZTVlNzY3NDJlNTI5NDE1
M2Q0ZGRlMTIwN2RiZWM1YmRkODFlZWY2ZmFiZGMwZDIxMThiYWJhZGFiZmQ4NThhYSIKIFNSQ19V
UklbcnVzdGl4LWxpbnV4LXByb2Nmcy0wLjEuMS5zaGEyNTZzdW1dID0gIjJmYzg0YmY3ZTlhYTE2
YzRmMmM3NThmMjc0MTJkYzk4NDEzNDFlMTZhYTY4MmQ5YzdhYzMwOGZlM2VlMTIwNTYiCiBTUkNf
VVJJW3J1c3R2ZXJzaW9uLTEuMC4yMi5zaGEyNTZzdW1dID0gImIzOWNkZWYwZmE4MDBmYzQ0NTI1
Yzg0Y2NiNTRhMDI5OTYxYTgyMTVmOTYxOTc1MzYzNWE5YzBkMjUzOGQ0NmQiCiBTUkNfVVJJW3J5
dS0xLjAuMjMuc2hhMjU2c3VtXSA9ICI5Nzc0YmE0YTc0ZGU1ZjdiMWMxNDUxZWQ2Y2Q1Mjg1YTMy
ZWRkYjVjY2NiOGNjNjU1YTRlNTAwMDllMDY0NzdmIgogU1JDX1VSSVtzYW1lLWZpbGUtMS4wLjYu
c2hhMjU2c3VtXSA9ICI5M2ZjMWRjM2FhYTliZmVkOTVlMDJlNmVhZGFiYjRiYWY3ZTMwNzhiMGJk
MWI0ZDdiNmIwYjY4Mzc4OTAwNTAyIgotU1JDX1VSSVtzY2hlbWFycy0xLjIuMi5zaGEyNTZzdW1d
ID0gIjY4NzI3NGQyOTNiNmNkYzZlNzNlMGZlZTUyMGJmMjA0OTY1MDA5MGQ3MTY0Zjg3NjcyZDIx
MmEzYzUzMGNmNGEiCi1TUkNfVVJJW3NjaGVtYXJzX2Rlcml2ZS0xLjIuMi5zaGEyNTZzdW1dID0g
ImQ5OGM2NzcxNmI0NmFmMmYwYjhjZjc1MmFiYzkzMGY2ZjlhZWNmYmY2NzFlY2ZiNTMxZGI4YTMx
ZGJlNGUyYmEiCitTUkNfVVJJW3NjaGVtYXJzLTEuMi4zLnNoYTI1NnN1bV0gPSAiYWI1MDg4MjZm
NzRhNzdjYTlkNWFiYTZmZjE5YjUyMjU4M2VlM2VhZjI4YTE5Mzg0ZmYzZDBlNTgzNWZhZGY2ZSIK
K1NSQ19VUklbc2NoZW1hcnNfZGVyaXZlLTEuMi4zLnNoYTI1NnN1bV0gPSAiZTFjM2E5MjA5NGZh
N2Q2MWFhMTI0NjQ1ODQ0ZmFjYjZiNTU0ZGZjNzk3MTM2ZDBmNWZkMWY4OTBlMmJmZmM2OSIKIFNS
Q19VUklbc2NvcGVndWFyZC0xLjIuMC5zaGEyNTZzdW1dID0gIjk0MTQzZjM3NzI1MTA5ZjkyYzI2
MmVkMmNmNWU1OWJjZTc0OThjMDFiY2MxNTAyZDdiOWFmZTQzOWE0ZTlmNDkiCiBTUkNfVVJJW3Nl
YWhhc2gtNC4xLjAuc2hhMjU2c3VtXSA9ICIxYzEwN2I2ZjQ3ODA4NTRjOGIxMjZlMjI4ZWE4ODY5
ZjRkN2I3MTI2MGY5NjJmZWZiNTdiOTk2Yjg5NTliYTZiIgotU1JDX1VSSVtzZWxmLXJlcGxhY2Ut
MS41LjAuc2hhMjU2c3VtXSA9ICIwM2VjODE1YjVlYWI0MjBhYjg5M2Y2MzM5Mzg3OGQ4OWM5MGZk
ZDk0YzBiY2M0NGMwN2FiYjhhZDk1NTUyZmI3IgorU1JDX1VSSVtzZWxmLXJlcGxhY2UtMS41LjEu
c2hhMjU2c3VtXSA9ICI2MDljNTYwNmQ5ZDM1N2IyNmU0ZWUxYTdhMDFiZWFjMzk2NjI4ZDBmYTAx
ZWJiYWRlMmEwOWNlZmI4OGU2NWFmIgogU1JDX1VSSVtzZXJkZS0xLjAuMjI5LnNoYTI1NnN1bV0g
PSAiNDE0ODU5MGFmZWJhZGEzODY2ODhmMTg3NzNkYTYxNzc5MmJmMmVmMDNmZmMxZTRjYmQyYjFk
NDViMDIzZTBiYSIKIFNSQ19VUklbc2VyZGVfY29yZS0xLjAuMjI5LnNoYTI1NnN1bV0gPSAiNjdk
Y2EyYzljNTFlNThhNDc5MWE0YjFlZDU4MzA4YjM5YzY0MjI0ZDM0OWE5MzVhYjUwMzlhYTM2MDk0
MmE0OCIKIFNSQ19VUklbc2VyZGVfZGVyaXZlLTEuMC4yMjkuc2hhMjU2c3VtXSA9ICJlN2E1ZDcx
MjYzYTVhN2Q0N2I0MWY2YjNmMDZiYTI3NmYxMGNjMThiMDkzMWYxNzk5ZjcxMDU3OGUyMzA5MzQ4
IgogU1JDX1VSSVtzZXJkZV9kZXJpdmVfaW50ZXJuYWxzLTAuMzAuMC5zaGEyNTZzdW1dID0gImY4
NTIxMzdjY2UwMzVkNmE0ZGY2N2NjY2U1MDVmZjZiM2U5ZmQzYTEwZTNlNTJiMjRkYzcxZTY1MGJi
MWE5YmQiCi1TUkNfVVJJW3NlcmRlX2pzb24tMS4wLjE1MS5zaGEyNTZzdW1dID0gImM4NDFiNTVl
Y2RhZTA5OGM4MGRjYWU5Y2Y3NjdmNmY4YTBjMmNkYjM0MTZiYmVmNzIxODFkZjRkMGZlNzNmMTQi
Ci1TUkNfVVJJW3NlcmRlX3NwYW5uZWQtMS4xLjEuc2hhMjU2c3VtXSA9ICI2NjYyYjU4Nzk1MTFl
MDZlODk5OWE4YTIzNWQ4NDgxMTNlOTQyYzkxMjRmMjExNTExYjE2NDY2ZWUyOTk1ZjI2IgorU1JD
X1VSSVtzZXJkZV9qc29uLTEuMC4xNTQuc2hhMjU2c3VtXSA9ICJlN2U5Y2M4YjFiODUyNjQwNzRm
YmNjMDJhODg2ODBjNDA5NmIxZTQ3ZGY4ZjczOWRjZWIwM2JmNDgyZjA0YmQ2IgorU1JDX1VSSVtz
ZXJkZV9zcGFubmVkLTEuMS4zLnNoYTI1NnN1bV0gPSAiOWMxODdlMGEzNjk0NzFjNTUwYWYwMjhj
YmE1NmQ0ZjRmYTJhNDg5YWQyODE1MWFlOTVhNGQzNDBhMmE4Yjc4MiIKIFNSQ19VUklbc2hhMi0w
LjEwLjkuc2hhMjU2c3VtXSA9ICJhNzUwN2Q4MTk3NjlkMDFhMzY1YWI3MDc3OTRhNDA4NDM5MmM4
MjRmNTRhN2E2YTc4NjJmOGMzZDA4OTJiMjgzIgogU1JDX1VSSVtzaGEyLTAuMTEuMC5zaGEyNTZz
dW1dID0gIjQ0NmJhNzE3NTA5NTI0Y2IzZjIyZjE3ZWNjMDk2ZjEwZjQ4MjJkNzZhYjVjMGI5ODIy
YzVmOWMyODRlODI1ZjQiCiBTUkNfVVJJW3NoYXJkZWQtc2xhYi0wLjEuNy5zaGEyNTZzdW1dID0g
ImY0MGNhM2M0NjgyMzcxM2UwZDQyMDk1OTJlOGQ2ZTgyNmFhNTdlOTI4ZjA5NzUyNjE5ZmM2OTZj
NDk5NjM3ZjYiCkBAIC00ODksNyArNDg5LDcgQEAgU1JDX1VSSVtzaW1kLWFkbGVyMzItMC4zLjgu
c2hhMjU2c3VtXSA9ICJlMzIwYTZjNWFkMzFkMjcxYWQ1MjNkY2YzYWQxM2UyNzY3YWQ4YjEKIFNS
Q19VUklbc2ltZHV0ZjgtMC4xLjUuc2hhMjU2c3VtXSA9ICJlM2E5ZmUzNGUzZTdhNTAzMTYwNjAz
NTFmMzcxODdhM2Y1NDZiY2U5NTQ5NjE1Njc1NGI2MDFhNWZhNzFiNzZlIgogU1JDX1VSSVtzaW1p
bGFyLTIuNy4wLnNoYTI1NnN1bV0gPSAiYmJiYjVkOTY1OTE0MTY0NmFlNjQ3YjQyZmUwOTRkYWY2
YzYxOTJkMTYyMDg3MGI0NDlkOTU1N2Y3NDhiMmRhYSIKIFNSQ19VUklbc2xhYi0wLjQuMTIuc2hh
MjU2c3VtXSA9ICIwYzc5MGRlMjMxMjRmOWFiNDQ1NDRkN2FjMDVkNjA0NDBhZGM1ODY0NzljZTUw
MWMxZDZkN2RhM2NkOGM5Y2Y1IgotU1JDX1VSSVtzbWFsbHZlYy0xLjE2LjIuc2hhMjU2c3VtXSA9
ICJmOTM5NWYwZjBlZWU4NDlhOWI3MDdiMmYwNmJiOTJhNmE0MjIwOTBlMjEyM2JiMmVmOGU4N2Ew
ZTYxODkyYThlIgorU1JDX1VSSVtzbWFsbHZlYy0xLjE2LjQuc2hhMjU2c3VtXSA9ICJkMGQ1ZDRi
MTk4MWI4YmJiYjdhZWQyMDRjYWU1NzI2ZDY4M2Q1ZDZhYzdlNzRlYzU0MTIyZWEyOGYzMTVlN2M4
IgogU1JDX1VSSVtzbWF3ay0wLjMuMi5zaGEyNTZzdW1dID0gImI3YzM4OGMxYjVlOTM3NTZkMGM3
NDA5NjVjNDFlODgyMmY4NjY2MjFkNDFhY2JkZjYzMzZhNmExNjhmODg0MGMiCiBTUkNfVVJJW3Nv
Y2tldDItMC42LjMuc2hhMjU2c3VtXSA9ICIzYTc2NmUxMTEwNzg4YzM2ZjRmYTFjMmI3MWIzODdh
NzgxNWFhNjVmODhjZTAyMjk4NDE4MjY2MzNkOTM3MjNlIgogU1JDX1VSSVtzcGR4LTAuMTMuNi5z
aGEyNTZzdW1dID0gIjY0NmM1YTM2N2RhOTE0ZTNiYWJjYjljZDhlOTFjMzdjY2FhYzQyMzI1Yjhm
ODZmMDM2NTEzYWQxMDNmMmE3MTYiCkBAIC00OTcsMTAgKzQ5NywxMCBAQCBTUkNfVVJJW3N0YWJs
ZV9kZXJlZl90cmFpdC0xLjIuMS5zaGEyNTZzdW1dID0gIjZjZTJiZThkYzI1NDU1ZTFmOTFkZjcx
YmZhMTJhZDM3ZAogU1JDX1VSSVtzdHJpcC1hbnNpLWVzY2FwZXMtMC4yLjEuc2hhMjU2c3VtXSA9
ICIyYThmODAzOGU3ZTc5NjlhYmIzZjFiN2MyYTgxMTIyNWU5Mjk2ZGEyMDg1MzllMGY3OWM1MjUx
ZDZjYWMwMDI1IgogU1JDX1VSSVtzdHJzaW0tMC4xMS4xLnNoYTI1NnN1bV0gPSAiN2RhOGI1NzM2
ODQ1ZDlmMmZjYjgzN2VhNWQ5ZTI2Mjg1NjRiM2IwNDNhNzA5NDhhM2YwYjc3ODgzOGM1ZmI0ZiIK
IFNSQ19VUklbc3luLTIuMC4xMTguc2hhMjU2c3VtXSA9ICIxYjlhZTU3ZjkwNDIxM2ViYjY0OWNl
Njg5NWI4YTY2YzY2ZjAyMDNiOTMxOTcxOGY2OWE1NjEyYTA2NWIxNDIyIgotU1JDX1VSSVtzeW4t
My4wLjYuc2hhMjU2c3VtXSA9ICI4NTkzZThlNzIxNTllZDIyNTdkMDgzYzdhNDU0YTg1Y2JmODU0
ZjM3YTA5NjZkOGQ0ODNhZmY4YzhhM2ViY2VlIgorU1JDX1VSSVtzeW4tMy4wLjkuc2hhMjU2c3Vt
XSA9ICJkNzhjOGRlZTRjN2JmMGUxNDY3MzA5NzI1NmZlZDYxNDJjZTlkM2I4NWE0MDgxODlkMDc0
ODI0NDIxNDU4MjNiIgogU1JDX1VSSVtzeW5zdHJ1Y3R1cmUtMC4xMy4yLnNoYTI1NnN1bV0gPSAi
NzI4YTcwZjNkYmFmNWJhYjdmMGM0YjFhYzhkN2FlNWVhNjBhNGI1NTQ5YzhhNTkxNDM2MWM5OTE0
N2E3MDlkMiIKLVNSQ19VUklbdGFyLWNvZGVjLTAuMC4xNi5zaGEyNTZzdW1dID0gIjY4NzViYTUw
N2JiZWM2MDIyNTAwZjQ2NDc3MTU5YTAzZjA3ZWJkZmZkYjRlYTA0MzI1NDk3NDUzMWRmMWRhYzIi
Ci1TUkNfVVJJW3Rhci1mcmFtaW5nLTAuMC4xNi5zaGEyNTZzdW1dID0gIjQ5NzI3YjFhMzAwNTE0
OTYwZDQyNWQwZTc0MWE3ZGEzZTY5MzE3MGYzZGIzOWRlMzE4MGZkYmJjMDdlNTQyYzUiCitTUkNf
VVJJW3Rhci1jb2RlYy0wLjAuMTguc2hhMjU2c3VtXSA9ICI1N2U0OWY2NWZiYTNkNTcwZTY4ZWY4
MTMwYTA5ZWQ1NTNlNmFiODhkMjU5NjQ4OGUwYTZkOGUyZmIwZmM2NzlmIgorU1JDX1VSSVt0YXIt
ZnJhbWluZy0wLjAuMTguc2hhMjU2c3VtXSA9ICIzM2U3NDU2YjZhZGMxNzMyNzQwNWIyYzY4YTg3
MjViMTI5Y2U0YzU0MGYwNGNmYTU2YTRiYTY5YTA0MjY4NTY2IgogU1JDX1VSSVt0ZW1wLWVudi0w
LjMuNi5zaGEyNTZzdW1dID0gIjk2Mzc0ODU1MDY4ZjQ3NDAyYzMxMjFjNmVlZDg4ZDI5Y2IxZGU4
ZjNhYjI3MDkwZTI3M2U0MjBiZGFiY2YwNTAiCiBTUkNfVVJJW3RlbXBmaWxlLTMuMjcuMC5zaGEy
NTZzdW1dID0gIjMyNDk3ZTlhNGM3YjM4NTMyZWZjZGViZWVmODc5NzA3YWE5Zjc5NDI5NmE0ZjAy
NDRmNmY2OWU5YmM4NTc0YmQiCiBTUkNfVVJJW3Rlcm1pbmFsX3NpemUtMC40LjQuc2hhMjU2c3Vt
XSA9ICIyMzBhMWI4MjFjY2JkNzViMTg1ODIwYTFmMWZmN2IxNGQyMWRhMWU0NDJlMjJjMDg2M2Vh
NWYwODc3MWE4ODc0IgpAQCAtNTExLDEyICs1MTEsMTIgQEAgU1JDX1VSSVt0aHJlYWRfbG9jYWwt
MS4xLjkuc2hhMjU2c3VtXSA9ICJmNjAyNDZhNDk0NGYyNGY2ZTAxOGFhMTdjZGVmZmI3ODE4Yjc2
MzUKIFNSQ19VUklbdGlueXN0ci0wLjguMi5zaGEyNTZzdW1dID0gIjQyZDNlOWM0NWMwOWRlMTVk
MDZkZDhhY2Y1ZjRlMGUzOTllODU5MjdiN2YwMDcxMTAyNGViN2FlMTBmYTQ4NjkiCiBTUkNfVVJJ
W3Rpbnl2ZWMtMS4xMS4wLnNoYTI1NnN1bV0gPSAiM2U2MWU2NzA1M2QyNWE0ZTgyYzg0NGU4NDI0
MDM5ZDk3NDU3ODFiM2ZjNGYzMmI4ZDU1ZWQ1MGY1ZjY2N2VmMyIKIFNSQ19VUklbdGlueXZlY19t
YWNyb3MtMC4xLjEuc2hhMjU2c3VtXSA9ICIxZjNjY2JhYzMxMWZlYTA1Zjg2ZjYxOTA0YjQ2MmI1
NWZiM2RmODgzN2EzNjZkZmM2MDFhMDE2MWQwNTMyZjIwIgotU1JDX1VSSVt0b2tpby0xLjUzLjIu
c2hhMjU2c3VtXSA9ICJlOTVmOTFmY2M3YTYyMWU4YjAzMGY2YWEyM2M3MWZlOTgzOGFlMmZiNGQ4
MTE4Yjc1NjAyYTMyOGY1MTQ0MDQ0IgorU1JDX1VSSVt0b2tpby0xLjU0LjEuc2hhMjU2c3VtXSA9
ICJiNTJmZDMyNTUyNThkMjZmYWM3MjY0YWI1YTc2YjUzYzEzMzY3MTM2ZGMwMTFkM2Q2YWQ0Zjhl
ZDA3MDM5NmEzIgogU1JDX1VSSVt0b2tpby1tYWNyb3MtMi43LjAuc2hhMjU2c3VtXSA9ICIzODVh
NmNiNzFhYjlhYjc5MGM1ZmU4ZDY3ZjE2NDVlNmM0NTBhN2NlMDA2YTMzZGUwM2RhYTk1NmNmNzBh
NDk2IgogU1JDX1VSSVt0b2tpby1zdHJlYW0tMC4xLjE5LnNoYTI1NnN1bV0gPSAiYTNkMDZmMGIw
ODJiYTU3YzI2Yjc5NDA3MzcyZTU3Y2YyYTFlMjgxMjRmNzhlOTQ3OWZlODAzMjJjZjUzNDIwYiIK
LVNSQ19VUklbdG9tbC0xLjEuNitzcGVjLTEuMS4wLnNoYTI1NnN1bV0gPSAiOTIwNjAyNTQzZjA5
MTFhYjcxZGExMmM1MGQ1OTcwMWRhNTRjMTk2ZDFhMmJmNWNiNGI3NTY2N2YxMzdhNDA2YSIKLVNS
Q19VUklbdG9tbF9kYXRldGltZS0xLjEuMStzcGVjLTEuMS4wLnNoYTI1NnN1bV0gPSAiMzE2NWY2
NWY2MmUyOGUwMTE1YTAwYjJlYmRkMzdlYjZmM2I2NDE4NTVmOWQ2MzZkM2NkNDEwMzc2NzE1OWFk
NyIKLVNSQ19VUklbdG9tbF9lZGl0LTAuMjUuMTUrc3BlYy0xLjEuMC5zaGEyNTZzdW1dID0gIjEz
NDBlYTk0YTU4NTYzMzM0OTJjOTA2NGIwMmM3NzhiMTkxZGQyYzg1Mzc3OGQ5NjA5ZGViZGNkZmVh
M2E2MTQiCitTUkNfVVJJW3RvbWwtMS4xLjgrc3BlYy0xLjEuMC5zaGEyNTZzdW1dID0gIjIwNDg5
ZTAwZTRkODc0MWQ2YmU2ODA3NjRjYzEyZTI3MDY1NWUzNzVhMjBkMTAxMWU4NDRhOWMzMzc5ZTY3
OGQiCitTUkNfVVJJW3RvbWxfZGF0ZXRpbWUtMS4xLjMrc3BlYy0xLjEuMC5zaGEyNTZzdW1dID0g
IjE3M2YyNWM4ODNjZDIxNzZhMmQ4MjEyMTU1NjM4YzBhNjBkNDg0YTlkODQ1NDZkMjcwODY2ZjQw
ZjU2YjZlNDkiCitTUkNfVVJJW3RvbWxfZWRpdC0wLjI1LjE3K3NwZWMtMS4xLjAuc2hhMjU2c3Vt
XSA9ICJlMzY0MWQ1YmJiNTM0OWE3OWUxMDIwYTI0MmQyNTFlZmJjNTQ2YWQ4MDQ4ZDEzMzk1ODMy
M2NlOWM0MGE5YzljIgogU1JDX1VSSVt0b21sX3BhcnNlci0xLjEuNStzcGVjLTEuMS4wLnNoYTI1
NnN1bV0gPSAiYmFhNjkzYTgwMzJkN2UxY2FkYTdkMDA0MWU5NjEyNmRmMjQzMTc5ZmYwNjE0NTY3
ODNhYzdmMTJiZGE0NzQ0YyIKIFNSQ19VUklbdG9tbF93cml0ZXItMS4xLjMrc3BlYy0xLjEuMC5z
aGEyNTZzdW1dID0gIjA2YmRiZDhjZmMwNTZiOGQyZTJlODVmMjliNTZhM2JkYmVjYjUyN2NlZjgx
ZWIzOWUzZTdiOThhZjQ2NTI3NzAiCiBTUkNfVVJJW3RyYWNpbmctMC4xLjQ0LnNoYTI1NnN1bV0g
PSAiNjNlNzE2NjJmYTRiMmEyYzNhMjZmNTcwZjAzN2ViOTViYjFmODUzOTdmM2NkODA3NmNhZWQy
ZjAyNmE2ZDEwMCIKQEAgLTUyOSwxMiArNTI5LDEyIEBAIFNSQ19VUklbdHJhY2luZy10ZXN0LW1h
Y3JvLTAuMi42LnNoYTI1NnN1bV0gPSAiYWQwNjg0N2I3YWZiNjVjNzg2NmEzNjY2NGI3NWM0MGI4
CiBTUkNfVVJJW3R5cGVudW0tMS4yMC4xLnNoYTI1NnN1bV0gPSAiYjZmNWU4NzBiZTZjM2IzNzFi
NzdmZTBlZTBiYWZiODU5ZmE0OTY0YjQ0MDRjMjdkZTFkMzgwMDQzYzRkZGEyMCIKIFNSQ19VUklb
dWNkLXRyaWUtMC4xLjcuc2hhMjU2c3VtXSA9ICIyODk2ZDk1YzAyYTgwYzZkNmE1ZDZlOTUzZDQ3
OWY1ZGRmMmRmZGI2YTI0NDQ0MTAxMGUzNzNhYzBmYjg4OTcxIgogU1JDX1VSSVt1bmljb2RlLWlk
ZW50LTEuMC4yNC5zaGEyNTZzdW1dID0gImU2ZTQzMTNjZDVmY2QzZGFkNWNhZmExNzk3MDJlMmIy
NDRmNzYwOTkxZjQ1Mzk3ZDE0ZDRlYmYzODI0N2RhNzUiCi1TUkNfVVJJW3VuaWNvZGUtd2lkdGgt
MC4yLjIuc2hhMjU2c3VtXSA9ICJiNGFjMDQ4ZDcxZWRlN2VlNzZkNTg1NTE3YWRkNDVkYTUzMDY2
MGVmNDM5MGU0OWIwOTg3MzNjNmU4OTdmMjU0IgorU1JDX1VSSVt1bmljb2RlLXdpZHRoLTAuMi4z
LnNoYTI1NnN1bV0gPSAiY2E3MTg0NzE4NzY5OTIwNTlmMjUxZTMzYWFmYzMzNDM0NmFkYTA4MDQy
Yjc2NjFkZDFmZTMxM2E5YmNlZDU1NyIKIFNSQ19VUklbdW5zY2FubnktMC4xLjAuc2hhMjU2c3Vt
XSA9ICJlOWRmMmFmMDY3YTc5NTNlOWMzODMxMzIwZjM1YzFjYzA2MDBjMzBkNDRkOWY3YTEyYjAx
ZGIxY2Q4OGQ2YjQ3IgogU1JDX1VSSVt1cmwtMi41Ljguc2hhMjU2c3VtXSA9ICJmZjY3YThhNDM5
NzM3M2MzZWY2NjA4MTJhY2FiMzI2ODIyMjAzNTAxMGFiODY4MGVjNDIxNWYzOGJhM2QwZWVkIgog
U1JDX1VSSVt1dGY4X2l0ZXItMS4wLjQuc2hhMjU2c3VtXSA9ICJiNmMxNDA2MjBlN2ZmYmIyMmMy
ZGVlNTljYWZlNjA4NGE1OWI1ZmZjMjdhODg1OWE1ZjBkNDk0YjVkNTJiNmJlIgogU1JDX1VSSVt1
dGY4cGFyc2UtMC4yLjIuc2hhMjU2c3VtXSA9ICIwNmFiZGUzNjExNjU3YWRmNjZkMzgzZjAwYjA5
M2Q3ZmFlY2M3ZmE1NzA3MWNjZTI1Nzg2NjBjOWYxMDEwODIxIgotU1JDX1VSSVt1dWlkLTEuMjgu
MC5zaGEyNTZzdW1dID0gIjdjYzExODYzODRiZWI3ZGQ4ZWVkZWEzNzY0MTNmZDY1NDkzNzI4NWVh
NmM5Y2ZiYjkyOGRjMzA0M2VhNGI2MDYiCitTUkNfVVJJW3V1aWQtMS4yOS4wLnNoYTI1NnN1bV0g
PSAiNGEwZTJkMTE2MjBjNTA2OTVmZTEyYmJiZmRlOTZiMzQ3N2ZlNjA2ZTcyODRjMjJkNTA1YzEy
Y2U1MTIxNDUxNCIKIFNSQ19VUklbdmFsdWFibGUtMC4xLjEuc2hhMjU2c3VtXSA9ICJiYTczZWE5
Y2YxNmEyNWRmMGM4Y2FhMTZjNTFhY2I5MzdkNTcxMmE4NDI5ZGI3OGEzZWUyOWQ1ZGNhY2QzYTY1
IgogU1JDX1VSSVt2ZXJzaW9uX2NoZWNrLTAuOS41LnNoYTI1NnN1bV0gPSAiMGI5MjhmMzNkOTc1
ZmM2YWQ5Zjg2YzhmMjgzODUzYWQyNmJkZDViMTBiN2YxNTQyYWEyZmExNWUyMjg5MTA1YSIKIFNS
Q19VUklbdnRlLTAuMTQuMS5zaGEyNTZzdW1dID0gIjIzMWZkY2Q3ZWYzMDM3ZTgzMzBkOGUxN2U2
MTAxMWEyYzI0NDEyNmFjYzBhOTgyZjQwNDBhYzNmOWYwYmMwNzciCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGRfMC4xMy44LmJiIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkXzAuMTMuMTIuYmIKc2lt
aWxhcml0eSBpbmRleCA5MiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhv
bi9weXRob24zLXV2LWJ1aWxkXzAuMTMuOC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkXzAuMTMuMTIuYmIKaW5kZXggNjhhZDQ4YjFiOC4u
NGMxYTdkYjAzYiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRo
b24zLXV2LWJ1aWxkXzAuMTMuOC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMtdXYtYnVpbGRfMC4xMy4xMi5iYgpAQCAtMTEsNyArMTEsNyBAQCBMSUNfRklMRVNf
Q0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFLUFQQUNIRTttZDU9ODZkM2YzYTk1YzMyNGM5NDc5YmQ4
OTg2OTY4ZjQzMjcgXAogICAgICAgICAgICAgICAgICAgICBmaWxlOi8vY3JhdGVzL3V2LXBlcDUw
OC9MaWNlbnNlLUFwYWNoZTttZDU9ZTIzZmFkZDZjZWVmOGM2MThmYzFjNjUxOTFkODQ2ZmEgXAog
ICAgICAgICAgICAgICAgICAgICBmaWxlOi8vY3JhdGVzL3V2LXBlcDUwOC9MaWNlbnNlLUJTRDtt
ZDU9ZWY3YTYwMjdkYzRjMjM4OWI5YWZhZDdlNjkwMjc0YzciCiAKLVNSQ19VUklbc2hhMjU2c3Vt
XSA9ICIwMzhjMTZkYzYwZDYzYzMzNmNiNTM2NDAwMGUxMTA2OGM3OWRkMDE0MjY4MmZiZDRhZTNl
NTQ3MGMxMWZkZGM1IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gImU0OWM2MmQ0MGUzMjk0YzIzZTI2
YmE4ODMxMWQ5NjFjMTA0M2E1NDM3Y2Q4YmY1NWExNTJmMmMyOTI1YmYwYWIiCiAKIHJlcXVpcmUg
JHtCUE59LWNyYXRlcy5pbmMKIAotLSAKMi40Ny4xCgo=

--===============5902851273820386800==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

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
 org/packages/source/u/uv_build/uv_build-0.13.12.tar.gz crate://crates.io/adler2/2.0.1 crate://crates.io/aho-corasick/1.1.4 crate://crates.io/ambient-authority/0.0.2 crate://crates.io/anstream/1.0.0 crate://crates.io/anstyle/1.0.14 crate://crates.io/anstyle-parse/1.0.0 crate://crates.io/anstyle-query/1.1.5 crate://crates.io/anstyle-wincon/3.0.11 crate://crates.io/anyhow/1.0.104 crate://crates.io/archive-trait/0.0.18 crate://crates.io/arcstr/1.2.0 crate://crates.io/arrayvec/0.7.8 crate://crates.io/astral-mail-headers/0.0.1 crate://crates.io/astral-tokio-tar/0.7.1 crate://crates.io/astral-version-ranges/0.2.3 crate://crates.io/astral_async_zip/0.0.24 crate://crates.io/async-compression/0.4.50 crate://crates.io/autocfg/1.5.0 crate://crates.io/backon/1.6.0 crate://crates.io/base64/0.22.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/1.3.2 crate://crates.io/bitflags/2.13.2 crate://crates.io/block-buffer/0.10.4 crate://crates.io/block-buffer/0.12.1 crate://crates.io/boxcar/0.2
 .14 crate://crates.io/bstr/1.12.1 crate://crates.io/bumpalo/3.20.2 crate://crates.io/bytecheck/0.8.3 crate://crates.io/bytecheck_derive/0.8.3 crate://crates.io/bytes/1.12.1 crate://crates.io/cap-primitives/4.0.3 crate://crates.io/cap-std/4.0.3 crate://crates.io/cfg-if/1.0.4 crate://crates.io/clap/4.6.7 crate://crates.io/clap_builder/4.6.7 crate://crates.io/clap_derive/4.6.7 crate://crates.io/clap_lex/1.1.0 crate://crates.io/colorchoice/1.0.5 crate://crates.io/compression-codecs/0.4.45 crate://crates.io/compression-core/0.4.33 crate://crates.io/console/0.16.6 crate://crates.io/cpufeatures/0.2.17 crate://crates.io/cpufeatures/0.3.0 crate://crates.io/crc32fast/1.5.3 crate://crates.io/crypto-common/0.1.7 crate://crates.io/crypto-common/0.2.2 crate://crates.io/csv/1.4.0 crate://crates.io/csv-core/0.1.13 crate://crates.io/defmt/1.1.0 crate://crates.io/defmt-macros/1.1.0 crate://crates.io/defmt-parser/1.0.0 crate://crates.io/digest/0.10.7 crate://crates.io/digest/0.11.3 crate://crates.io/d
 isplaydoc/0.2.5 crate://crates.io/dunce/1.0.5 crate://crates.io/dyn-clone/1.0.20 crate://crates.io/either/1.19.0 crate://crates.io/encode_unicode/1.0.0 crate://crates.io/encoding_rs/0.8.35 crate://crates.io/encoding_rs_io/0.1.8 crate://crates.io/enumflags2/0.7.12 crate://crates.io/enumflags2_derive/0.7.12 crate://crates.io/equivalent/1.0.2 crate://crates.io/errno/0.3.14 crate://crates.io/fastrand/2.5.0 crate://crates.io/fixedbitset/0.5.7 crate://crates.io/flate2/1.1.10 crate://crates.io/foldhash/0.1.5 crate://crates.io/foldhash/0.2.0 crate://crates.io/form_urlencoded/1.2.2 crate://crates.io/fs-err/3.3.1 crate://crates.io/fs-set-times/0.20.3 crate://crates.io/futures/0.3.34 crate://crates.io/futures-channel/0.3.34 crate://crates.io/futures-core/0.3.34 crate://crates.io/futures-executor/0.3.34 crate://crates.io/futures-io/0.3.34 crate://crates.io/futures-lite/2.6.1 crate://crates.io/futures-macro/0.3.34 crate://crates.io/futures-sink/0.3.34 crate://crates.io/futures-task/0.3.34 crate:
 //crates.io/futures-util/0.3.34 crate://crates.io/generic-array/0.14.7 crate://crates.io/getrandom/0.4.3 crate://crates.io/globset/0.4.21 crate://crates.io/hashbrown/0.15.5 crate://crates.io/hashbrown/0.17.1 crate://crates.io/heck/0.5.0 crate://crates.io/hex/0.4.3 crate://crates.io/hybrid-array/0.4.13 crate://crates.io/icu_collections/2.1.1 crate://crates.io/icu_locale_core/2.1.1 crate://crates.io/icu_normalizer/2.1.1 crate://crates.io/icu_normalizer_data/2.1.1 crate://crates.io/icu_properties/2.1.2 crate://crates.io/icu_properties_data/2.1.2 crate://crates.io/icu_provider/2.1.1 crate://crates.io/idna/1.1.0 crate://crates.io/idna_adapter/1.2.1 crate://crates.io/indexmap/2.14.2 crate://crates.io/indoc/2.0.8 crate://crates.io/insta/1.49.0 crate://crates.io/io-extras/0.19.0 crate://crates.io/io-lifetimes/2.0.4 crate://crates.io/io-lifetimes/3.0.1 crate://crates.io/ipnet/2.12.0 crate://crates.io/is_terminal_polyfill/1.70.2 crate://crates.io/itertools/0.14.0 crate://crates.io/itoa/1.0.17
  crate://crates.io/jiff/0.2.38 crate://crates.io/jiff-core/0.1.0 crate://crates.io/jiff-static/0.2.38 crate://crates.io/js-sys/0.3.91 crate://crates.io/junction/2.1.0 crate://crates.io/lazy_static/1.5.0 crate://crates.io/libc/0.2.191 crate://crates.io/linux-raw-sys/0.12.1 crate://crates.io/litemap/0.8.1 crate://crates.io/lock_api/0.4.14 crate://crates.io/log/0.4.29 crate://crates.io/matchers/0.2.0 crate://crates.io/maybe-owned/0.3.4 crate://crates.io/memchr/2.8.3 crate://crates.io/miniz_oxide/0.9.1 crate://crates.io/mio/1.2.0 crate://crates.io/munge/0.4.7 crate://crates.io/munge_macro/0.4.7 crate://crates.io/nu-ansi-term/0.50.3 crate://crates.io/once_cell/1.21.4 crate://crates.io/once_cell_polyfill/1.70.2 crate://crates.io/owo-colors/4.4.0 crate://crates.io/parking/2.2.1 crate://crates.io/parking_lot/0.12.5 crate://crates.io/parking_lot_core/0.9.12 crate://crates.io/path-slash/0.2.1 crate://crates.io/percent-encoding/2.3.2 crate://crates.io/pest/2.8.6 crate://crates.io/pest_derive/2
 .8.6 crate://crates.io/pest_generator/2.8.6 crate://crates.io/pest_meta/2.8.6 crate://crates.io/petgraph/0.8.3 crate://crates.io/pin-project/1.1.11 crate://crates.io/pin-project-internal/1.1.11 crate://crates.io/pin-project-lite/0.2.17 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/portable-atomic-util/0.2.6 crate://crates.io/potential_utf/0.1.4 crate://crates.io/proc-macro-error-attr2/2.0.0 crate://crates.io/proc-macro-error2/2.0.1 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/ptr_meta/0.3.1 crate://crates.io/ptr_meta_derive/0.3.1 crate://crates.io/quote/1.0.47 crate://crates.io/r-efi/6.0.0 crate://crates.io/rancor/0.1.1 crate://crates.io/redox_syscall/0.5.15 crate://crates.io/ref-cast/1.0.27 crate://crates.io/ref-cast-impl/1.0.27 crate://crates.io/reflink-copy/0.1.30 crate://crates.io/regex/1.13.1 crate://crates.io/regex-automata/0.4.18 crate://crates.io/regex-syntax/0.8.11 crate://crates.io/rend/0.5.3 crate://crates.io/rkyv/0.8.18 crate://crates.io/rkyv_deri
 ve/0.8.18 crate://crates.io/rustc-hash/2.1.3 crate://crates.io/rustix/1.1.6 crate://crates.io/rustix-linux-procfs/0.1.1 crate://crates.io/rustversion/1.0.22 crate://crates.io/ryu/1.0.23 crate://crates.io/same-file/1.0.6 crate://crates.io/schemars/1.2.3 crate://crates.io/schemars_derive/1.2.3 crate://crates.io/scopeguard/1.2.0 crate://crates.io/seahash/4.1.0 crate://crates.io/self-replace/1.5.1 crate://crates.io/serde/1.0.229 crate://crates.io/serde_core/1.0.229 crate://crates.io/serde_derive/1.0.229 crate://crates.io/serde_derive_internals/0.30.0 crate://crates.io/serde_json/1.0.154 crate://crates.io/serde_spanned/1.1.3 crate://crates.io/sha2/0.10.9 crate://crates.io/sha2/0.11.0 crate://crates.io/sharded-slab/0.1.7 crate://crates.io/signal-hook-registry/1.4.8 crate://crates.io/simd-adler32/0.3.8 crate://crates.io/simdutf8/0.1.5 crate://crates.io/similar/2.7.0 crate://crates.io/slab/0.4.12 crate://crates.io/smallvec/1.16.4 crate://crates.io/smawk/0.3.2 crate://crates.io/socket2/0.6.3
  crate://crates.io/spdx/0.13.6 crate://crates.io/stable_deref_trait/1.2.1 crate://crates.io/strip-ansi-escapes/0.2.1 crate://crates.io/strsim/0.11.1 crate://crates.io/syn/2.0.118 crate://crates.io/syn/3.0.9 crate://crates.io/synstructure/0.13.2 crate://crates.io/tar-codec/0.0.18 crate://crates.io/tar-framing/0.0.18 crate://crates.io/temp-env/0.3.6 crate://crates.io/tempfile/3.27.0 crate://crates.io/terminal_size/0.4.4 crate://crates.io/textwrap/0.16.4 crate://crates.io/thiserror/2.0.21 crate://crates.io/thiserror-impl/2.0.21 crate://crates.io/thread_local/1.1.9 crate://crates.io/tinystr/0.8.2 crate://crates.io/tinyvec/1.11.0 crate://crates.io/tinyvec_macros/0.1.1 crate://crates.io/tokio/1.54.1 crate://crates.io/tokio-macros/2.7.0 crate://crates.io/tokio-stream/0.1.19 crate://crates.io/toml/1.1.8+spec-1.1.0 crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 crate://crates.io/toml_edit/0.25.17+spec-1.1.0 crate://crates.io/toml_parser/1.1.5+spec-1.1.0 crate://crates.io/toml_writer/1.1.3+
 spec-1.1.0 crate://crates.io/tracing/0.1.44 crate://crates.io/tracing-attributes/0.1.31 crate://crates.io/tracing-core/0.1.36 crate://crates.io/tracing-log/0.2.0 crate://crates.io/tracing-subscriber/0.3.23 crate://crates.io/tracing-test/0.2.6 crate://crates.io/tracing-test-macro/0.2.6 crate://crates.io/typenum/1.20.1 crate://crates.io/ucd-trie/0.1.7 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/unicode-width/0.2.3 crate://crates.io/unscanny/0.1.0 crate://crates.io/url/2.5.8 crate://crates.io/utf8_iter/1.0.4 crate://crates.io/utf8parse/0.2.2 crate://crates.io/uuid/1.29.0 crate://crates.io/valuable/0.1.1 crate://crates.io/version_check/0.9.5 crate://crates.io/vte/0.14.1 crate://crates.io/walkdir/2.5.0 crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 crate://crates.io/wasm-bindgen/0.2.114 crate://crates.io/wasm-bindgen-macro/0.2.114 crate://crates.io/wasm-bindgen-macro-support/0.2.114 crate://crates.io/wasm-bindgen-shared/0.2.114 crate://crates.io/winapi-util/0.1.11 crat
 e://crates.io/windows/0.61.3 crate://crates.io/windows-collections/0.2.0 crate://crates.io/windows-core/0.61.2 crate://crates.io/windows-future/0.2.1 crate://crates.io/windows-implement/0.60.2 crate://crates.io/windows-interface/0.59.3 crate://crates.io/windows-link/0.1.3 crate://crates.io/windows-link/0.2.1 crate://crates.io/windows-numerics/0.2.0 crate://crates.io/windows-result/0.3.4 crate://crates.io/windows-strings/0.4.2 crate://crates.io/windows-sys/0.52.0 crate://crates.io/windows-sys/0.60.2 crate://crates.io/windows-sys/0.61.2 crate://crates.io/windows-targets/0.52.6 crate://crates.io/windows-targets/0.53.5 crate://crates.io/windows-threading/0.1.0 crate://crates.io/windows_aarch64_gnullvm/0.52.6 crate://crates.io/windows_aarch64_gnullvm/0.53.1 crate://crates.io/windows_aarch64_msvc/0.52.6 crate://crates.io/windows_aarch64_msvc/0.53.1 crate://crates.io/windows_i686_gnu/0.52.6 crate://crates.io/windows_i686_gnu/0.53.1 crate://crates.io/windows_i686_gnullvm/0.52.6 crate://crat
 es.io/windows_i686_gnullvm/0.53.1 crate://crates.io/windows_i686_msvc/0.52.6 crate://crates.io/windows_i686_msvc/0.53.1 crate://crates.io/windows_x86_64_gnu/0.52.6 crate://crates.io/windows_x86_64_gnu/0.53.1 crate://crates.io/windows_x86_64_gnullvm/0.52.6 crate://crates.io/windows_x86_64_gnullvm/0.53.1 crate://crates.io/windows_x86_64_msvc/0.52.6 crate://crates.io/windows_x86_64_msvc/0.53.1 crate://crates.io/winnow/1.0.3 crate://crates.io/winx/0.36.4 crate://crates.io/writeable/0.6.2 crate://crates.io/yoke/0.8.1 crate://crates.io/yoke-derive/0.8.1 crate://crates.io/zerocopy/0.8.63 crate://crates.io/zerocopy-derive/0.8.63 crate://crates.io/zerofrom/0.1.6 crate://crates.io/zerofrom-derive/0.1.6 crate://crates.io/zerotrie/0.2.3 crate://crates.io/zerovec/0.11.5 crate://crates.io/zerovec-derive/0.11.2 crate://crates.io/zlib-rs/0.6.3 crate://crates.io/zmij/1.0.21"
packages/x86-64-v3-poky-linux/python3-uv-build: PKGV changed from 0.13.8 [default] to 0.13.12 [default]
packages/x86-64-v3-poky-linux/python3-uv-build: PV changed from "0.13.8" to "0.13.12"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dbg: PV changed from "0.13.8" to "0.13.12"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dbg: PKGV changed from 0.13.8 [default] to 0.13.12 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dev: PV changed from "0.13.8" to "0.13.12"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dev: PKGV changed from 0.13.8 [default] to 0.13.12 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-doc: PV changed from "0.13.8" to "0.13.12"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-doc: PKGV changed from 0.13.8 [default] to 0.13.12 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-locale: PV changed from "0.13.8" to "0.13.12"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-locale: PKGV changed from 0.13.8 [default] to 0.13.12 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-src: PV changed from "0.13.8" to "0.13.12"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-src: PKGV changed from 0.13.8 [default] to 0.13.12 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-staticdev: PV changed from "0.13.8" to "0.13.12"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-staticdev: PKGV changed from 0.13.8 [default] to 0.13.12 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PKGSIZE changed from 3815026 to 3847827 (+1%)
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PV changed from "0.13.8" to "0.13.12"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PKGV changed from 0.13.8 [default] to 0.13.12 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info -> /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info, directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses -> /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-uv-build (sysroot):
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/licenses/LICENSE-APACHE was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/licenses/LICENSE-MIT was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses/LICENSE-APACHE was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses/LICENSE-MIT was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/WHEEL was removed

--===============5902851273820386800==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses -> /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info -> /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-uv-build (sysroot):
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/licenses/LICENSE-APACHE was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/licenses/LICENSE-MIT was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.12.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses/LICENSE-APACHE was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/licenses/LICENSE-MIT was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/uv_build-0.13.8.dist-info/WHEEL was removed

--===============5902851273820386800==--
