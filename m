Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.95000.1797317274706361914
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 22:47:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=TbeqouD7;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=rSuTpTrg;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a2787528e1-b1f9e4c4-29d9-4686-8c22-be995ba00cdb-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797317274;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=WwnrBUOwtq6gvtgnLQlrTYBPF8T3Ueva1DiL7tjcqAQ=;
	b=TbeqouD75frqbUQJdJqVjxMxkVQQF3AAqkJ9xanu+lNG/M9vwMPXRIdEboOcOsht
	Yo5KAQl0UFUQvYI8AlGShZktHUGYlea8yKXzVSOCYmA2HQJG67A1kStM3F3AZ8UBSnu
	+skJPYwAwr+8wW1+4id/cYTXwP7rciE0aG0ZXtaY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797317274;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=WwnrBUOwtq6gvtgnLQlrTYBPF8T3Ueva1DiL7tjcqAQ=;
	b=rSuTpTrgBPQUOh2knW56idOh6oKsPvVlFVgp8Hn671TfLUWAxjYMh8ng5GQv4pIb
	zN2FjBEgHGzEy3ofoIumvPpm45b/d0ySnRmQM8W+vr5vdk6kUFxs3Z0ciIFG16FCIvP
	7T6nZS7ENfPUYlluAUNhQqdmIgm6rfz+4RHDY9I0=
Content-Type: multipart/mixed; boundary="===============5600415814763898096=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-uv-build: upgrading to 0.13.15 SUCCEEDED
Message-ID: <010101a2787528e1-b1f9e4c4-29d9-4686-8c22-be995ba00cdb-000000@us-west-2.amazonses.com>
Date: Tue, 15 Dec 2026 06:47:53 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.15-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 06:48:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252866

--===============5600415814763898096==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-uv-build* to *0.13.15* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-uv-build-upgrade-0.13.13-0.13.15.patch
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
From e2e86f97394e24fc851c1fd837b4de87bcf417d0 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 15 Dec 2026 05:54:21 +0000
Subject: [PATCH] python3-uv-build: upgrade 0.13.13 -> 0.13.15

---
 .../python/python3-uv-build-crates.inc               | 12 ++++++------
 ...-build_0.13.13.bb => python3-uv-build_0.13.15.bb} |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)
 rename meta/recipes-devtools/python/{python3-uv-build_0.13.13.bb => python3-uv-build_0.13.15.bb} (92%)

diff --git a/meta/recipes-devtools/python/python3-uv-build-crates.inc b/meta/recipes-devtools/python/python3-uv-build-crates.inc
index 705d7c183c..b67a2626fc 100644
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
@@ -203,8 +203,8 @@ SRC_URI += " \
     crate://crates.io/syn/2.0.118 \
     crate://crates.io/syn/3.0.9 \
     crate://crates.io/synstructure/0.13.2 \
-    crate://crates.io/tar-codec/0.0.18 \
-    crate://crates.io/tar-framing/0.0.18 \
+    crate://crates.io/tar-codec/0.0.21 \
+    crate://crates.io/tar-framing/0.0.21 \
     crate://crates.io/temp-env/0.3.6 \
     crate://crates.io/tempfile/3.27.0 \
     crate://crates.io/terminal_size/0.4.4 \
@@ -310,7 +310,7 @@ SRC_URI[anstyle-parse-1.0.0.sha256sum] = "52ce7f38b242319f7cabaa6813055467063ecd
 SRC_URI[anstyle-query-1.1.5.sha256sum] = "40c48f72fd53cd289104fc64099abca73db4166ad86ea0b4341abe65af83dadc"
 SRC_URI[anstyle-wincon-3.0.11.sha256sum] = "291e6a250ff86cd4a820112fb8898808a366d8f9f58ce16d1f538353ad55747d"
 SRC_URI[anyhow-1.0.104.sha256sum] = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
-SRC_URI[archive-trait-0.0.18.sha256sum] = "53f50fcbc4079db999da03e10f4f1aa2661d77de78b49e816573107d7d2354ee"
+SRC_URI[archive-trait-0.0.21.sha256sum] = "b4d684a3ccde726fc7ae74f6a0fcfdc832b6e51d17e250dae1ec2898ea17153c"
 SRC_URI[arcstr-1.2.0.sha256sum] = "03918c3dbd7701a85c6b9887732e2921175f26c350b4563841d0958c21d57e6d"
 SRC_URI[arrayvec-0.7.8.sha256sum] = "d3fb67a6e08acf24fdeccbac2cb6ac4305825bd1f117462e0e6f2f193345ad56"
 SRC_URI[astral-mail-headers-0.0.1.sha256sum] = "dc019ecca82cfc91ffa31ab4ffe705aaa706399840a7152926b7eee736da410a"
@@ -502,8 +502,8 @@ SRC_URI[strsim-0.11.1.sha256sum] = "7da8b5736845d9f2fcb837ea5d9e2628564b3b043a70
 SRC_URI[syn-2.0.118.sha256sum] = "1b9ae57f904213ebb649ce6895b8a66c66f0203b9319718f69a5612a065b1422"
 SRC_URI[syn-3.0.9.sha256sum] = "d78c8dee4c7bf0e14673097256fed6142ce9d3b85a408189d07482442145823b"
 SRC_URI[synstructure-0.13.2.sha256sum] = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
-SRC_URI[tar-codec-0.0.18.sha256sum] = "57e49f65fba3d570e68ef8130a09ed553e6ab88d2596488e0a6d8e2fb0fc679f"
-SRC_URI[tar-framing-0.0.18.sha256sum] = "33e7456b6adc17327405b2c68a8725b129ce4c540f04cfa56a4ba69a04268566"
+SRC_URI[tar-codec-0.0.21.sha256sum] = "8395160834c17b93af7a47a40cbc078a6d16043e4649d6092f1486393c65d535"
+SRC_URI[tar-framing-0.0.21.sha256sum] = "757e71f3fdfec8b8e40d4ee7c179b22dbfacc6eb1a5b5b2f618613457e105dac"
 SRC_URI[temp-env-0.3.6.sha256sum] = "96374855068f47402c3121c6eed88d29cb1de8f3ab27090e273e420bdabcf050"
 SRC_URI[tempfile-3.27.0.sha256sum] = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
 SRC_URI[terminal_size-0.4.4.sha256sum] = "230a1b821ccbd75b185820a1f1ff7b14d21da1e442e22c0863ea5f08771a8874"
diff --git a/meta/recipes-devtools/python/python3-uv-build_0.13.13.bb b/meta/recipes-devtools/python/python3-uv-build_0.13.15.bb
similarity index 92%
rename from meta/recipes-devtools/python/python3-uv-build_0.13.13.bb
rename to meta/recipes-devtools/python/python3-uv-build_0.13.15.bb
index 787925dbc6..db41fde17d 100644
--- a/meta/recipes-devtools/python/python3-uv-build_0.13.13.bb
+++ b/meta/recipes-devtools/python/python3-uv-build_0.13.15.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://LICENSE-APACHE;md5=86d3f3a95c324c9479bd8986968f4327 \
                     file://crates/uv-pep508/License-BSD;md5=ef7a6027dc4c2389b9afad7e690274c7 \
                     "
 
-SRC_URI[sha256sum] = "4336d47a34f6162f907af241091bbb3b38db7d612436b861de5c931ad9727838"
+SRC_URI[sha256sum] = "b847b769e79dc313110a8256a01eec134cab90bac1d96be6932a8a8077ed26d5"
 
 require ${BPN}-crates.inc
 
-- 
2.47.1


--===============5600415814763898096==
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
 erovec-derive/0.11.2 crate://crates.io/zlib-rs/0.6.3 crate://crates.io/zmij/1.0.21" to "https://files.pythonhosted.org/packages/source/u/uv_build/uv_build-0.13.15.tar.gz crate://crates.io/adler2/2.0.1 crate://crates.io/aho-corasick/1.1.4 crate://crates.io/ambient-authority/0.0.2 crate://crates.io/anstream/1.0.0 crate://crates.io/anstyle/1.0.14 crate://crates.io/anstyle-parse/1.0.0 crate://crates.io/anstyle-query/1.1.5 crate://crates.io/anstyle-wincon/3.0.11 crate://crates.io/anyhow/1.0.104 crate://crates.io/archive-trait/0.0.21 crate://crates.io/arcstr/1.2.0 crate://crates.io/arrayvec/0.7.8 crate://crates.io/astral-mail-headers/0.0.1 crate://crates.io/astral-tokio-tar/0.7.1 crate://crates.io/astral-version-ranges/0.2.3 crate://crates.io/astral_async_zip/0.0.24 crate://crates.io/async-compression/0.4.50 crate://crates.io/autocfg/1.5.0 crate://crates.io/backon/1.6.0 crate://crates.io/base64/0.22.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/1.3.2 crate://crates.io/bitfl
 ags/2.13.2 crate://crates.io/block-buffer/0.10.4 crate://crates.io/block-buffer/0.12.1 crate://crates.io/boxcar/0.2.14 crate://crates.io/bstr/1.12.1 crate://crates.io/bumpalo/3.20.2 crate://crates.io/bytecheck/0.8.3 crate://crates.io/bytecheck_derive/0.8.3 crate://crates.io/bytes/1.12.1 crate://crates.io/cap-primitives/4.0.3 crate://crates.io/cap-std/4.0.3 crate://crates.io/cfg-if/1.0.4 crate://crates.io/clap/4.6.7 crate://crates.io/clap_builder/4.6.7 crate://crates.io/clap_derive/4.6.7 crate://crates.io/clap_lex/1.1.0 crate://crates.io/colorchoice/1.0.5 crate://crates.io/compression-codecs/0.4.45 crate://crates.io/compression-core/0.4.33 crate://crates.io/console/0.16.6 crate://crates.io/cpufeatures/0.2.17 crate://crates.io/cpufeatures/0.3.0 crate://crates.io/crc32fast/1.5.3 crate://crates.io/crypto-common/0.1.7 crate://crates.io/crypto-common/0.2.2 crate://crates.io/csv/1.4.0 crate://crates.io/csv-core/0.1.13 crate://crates.io/defmt/1.1.0 crate://crates.io/defmt-macros/1.1.0 crate
 ://crates.io/defmt-parser/1.0.0 crate://crates.io/digest/0.10.7 crate://crates.io/digest/0.11.3 crate://crates.io/displaydoc/0.2.5 crate://crates.io/dunce/1.0.5 crate://crates.io/dyn-clone/1.0.20 crate://crates.io/either/1.19.0 crate://crates.io/encode_unicode/1.0.0 crate://crates.io/encoding_rs/0.8.35 crate://crates.io/encoding_rs_io/0.1.8 crate://crates.io/enumflags2/0.7.12 crate://crates.io/enumflags2_derive/0.7.12 crate://crates.io/equivalent/1.0.2 crate://crates.io/errno/0.3.14 crate://crates.io/fastrand/2.5.0 crate://crates.io/fixedbitset/0.5.7 crate://crates.io/flate2/1.1.10 crate://crates.io/foldhash/0.1.5 crate://crates.io/foldhash/0.2.0 crate://crates.io/form_urlencoded/1.2.2 crate://crates.io/fs-err/3.3.1 crate://crates.io/fs-set-times/0.20.3 crate://crates.io/futures/0.3.34 crate://crates.io/futures-channel/0.3.34 crate://crates.io/futures-core/0.3.34 crate://crates.io/futures-executor/0.3.34 crate://crates.io/futures-io/0.3.34 crate://crates.io/futures-lite/2.6.1 crate:
 //crates.io/futures-macro/0.3.34 crate://crates.io/futures-sink/0.3.34 crate://crates.io/futures-task/0.3.34 crate://crates.io/futures-util/0.3.34 crate://crates.io/generic-array/0.14.7 crate://crates.io/getrandom/0.4.3 crate://crates.io/globset/0.4.21 crate://crates.io/hashbrown/0.15.5 crate://crates.io/hashbrown/0.17.1 crate://crates.io/heck/0.5.0 crate://crates.io/hex/0.4.3 crate://crates.io/hybrid-array/0.4.13 crate://crates.io/icu_collections/2.1.1 crate://crates.io/icu_locale_core/2.1.1 crate://crates.io/icu_normalizer/2.1.1 crate://crates.io/icu_normalizer_data/2.1.1 crate://crates.io/icu_properties/2.1.2 crate://crates.io/icu_properties_data/2.1.2 crate://crates.io/icu_provider/2.1.1 crate://crates.io/idna/1.1.0 crate://crates.io/idna_adapter/1.2.1 crate://crates.io/indexmap/2.14.2 crate://crates.io/indoc/2.0.8 crate://crates.io/insta/1.49.0 crate://crates.io/io-extras/0.19.0 crate://crates.io/io-lifetimes/2.0.4 crate://crates.io/io-lifetimes/3.0.1 crate://crates.io/ipnet/2.
 12.0 crate://crates.io/is_terminal_polyfill/1.70.2 crate://crates.io/itertools/0.14.0 crate://crates.io/itoa/1.0.17 crate://crates.io/jiff/0.2.38 crate://crates.io/jiff-core/0.1.0 crate://crates.io/jiff-static/0.2.38 crate://crates.io/js-sys/0.3.91 crate://crates.io/junction/2.1.0 crate://crates.io/lazy_static/1.5.0 crate://crates.io/libc/0.2.191 crate://crates.io/linux-raw-sys/0.12.1 crate://crates.io/litemap/0.8.1 crate://crates.io/lock_api/0.4.14 crate://crates.io/log/0.4.29 crate://crates.io/matchers/0.2.0 crate://crates.io/maybe-owned/0.3.4 crate://crates.io/memchr/2.8.3 crate://crates.io/miniz_oxide/0.9.1 crate://crates.io/mio/1.2.0 crate://crates.io/munge/0.4.7 crate://crates.io/munge_macro/0.4.7 crate://crates.io/nu-ansi-term/0.50.3 crate://crates.io/once_cell/1.21.4 crate://crates.io/once_cell_polyfill/1.70.2 crate://crates.io/owo-colors/4.4.0 crate://crates.io/parking/2.2.1 crate://crates.io/parking_lot/0.12.5 crate://crates.io/parking_lot_core/0.9.12 crate://crates.io/pat
 h-slash/0.2.1 crate://crates.io/percent-encoding/2.3.2 crate://crates.io/pest/2.8.6 crate://crates.io/pest_derive/2.8.6 crate://crates.io/pest_generator/2.8.6 crate://crates.io/pest_meta/2.8.6 crate://crates.io/petgraph/0.8.3 crate://crates.io/pin-project/1.1.11 crate://crates.io/pin-project-internal/1.1.11 crate://crates.io/pin-project-lite/0.2.17 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/portable-atomic-util/0.2.6 crate://crates.io/potential_utf/0.1.4 crate://crates.io/proc-macro-error-attr2/2.0.0 crate://crates.io/proc-macro-error2/2.0.1 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/ptr_meta/0.3.1 crate://crates.io/ptr_meta_derive/0.3.1 crate://crates.io/quote/1.0.47 crate://crates.io/r-efi/6.0.0 crate://crates.io/rancor/0.1.1 crate://crates.io/redox_syscall/0.5.15 crate://crates.io/ref-cast/1.0.27 crate://crates.io/ref-cast-impl/1.0.27 crate://crates.io/reflink-copy/0.1.30 crate://crates.io/regex/1.13.1 crate://crates.io/regex-automata/0.4.18 crate://c
 rates.io/regex-syntax/0.8.11 crate://crates.io/rend/0.5.3 crate://crates.io/rkyv/0.8.18 crate://crates.io/rkyv_derive/0.8.18 crate://crates.io/rustc-hash/2.1.3 crate://crates.io/rustix/1.1.6 crate://crates.io/rustix-linux-procfs/0.1.1 crate://crates.io/rustversion/1.0.22 crate://crates.io/ryu/1.0.23 crate://crates.io/same-file/1.0.6 crate://crates.io/schemars/1.2.3 crate://crates.io/schemars_derive/1.2.3 crate://crates.io/scopeguard/1.2.0 crate://crates.io/seahash/4.1.0 crate://crates.io/self-replace/1.5.1 crate://crates.io/serde/1.0.229 crate://crates.io/serde_core/1.0.229 crate://crates.io/serde_derive/1.0.229 crate://crates.io/serde_derive_internals/0.30.0 crate://crates.io/serde_json/1.0.154 crate://crates.io/serde_spanned/1.1.3 crate://crates.io/sha2/0.10.9 crate://crates.io/sha2/0.11.0 crate://crates.io/sharded-slab/0.1.7 crate://crates.io/signal-hook-registry/1.4.8 crate://crates.io/simd-adler32/0.3.8 crate://crates.io/simdutf8/0.1.5 crate://crates.io/similar/2.7.0 crate://cr
 ates.io/slab/0.4.12 crate://crates.io/smallvec/1.16.4 crate://crates.io/smawk/0.3.2 crate://crates.io/socket2/0.6.3 crate://crates.io/spdx/0.13.6 crate://crates.io/stable_deref_trait/1.2.1 crate://crates.io/strip-ansi-escapes/0.2.1 crate://crates.io/strsim/0.11.1 crate://crates.io/syn/2.0.118 crate://crates.io/syn/3.0.9 crate://crates.io/synstructure/0.13.2 crate://crates.io/tar-codec/0.0.21 crate://crates.io/tar-framing/0.0.21 crate://crates.io/temp-env/0.3.6 crate://crates.io/tempfile/3.27.0 crate://crates.io/terminal_size/0.4.4 crate://crates.io/test-case/3.4.0 crate://crates.io/test-case-core/3.4.0 crate://crates.io/test-case-macros/3.4.0 crate://crates.io/textwrap/0.16.4 crate://crates.io/thiserror/2.0.21 crate://crates.io/thiserror-impl/2.0.21 crate://crates.io/thread_local/1.1.9 crate://crates.io/tinystr/0.8.2 crate://crates.io/tinyvec/1.11.0 crate://crates.io/tinyvec_macros/0.1.1 crate://crates.io/tokio/1.54.1 crate://crates.io/tokio-macros/2.7.0 crate://crates.io/tokio-stre
 am/0.1.19 crate://crates.io/toml/1.1.8+spec-1.1.0 crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 crate://crates.io/toml_edit/0.25.17+spec-1.1.0 crate://crates.io/toml_parser/1.1.5+spec-1.1.0 crate://crates.io/toml_writer/1.1.3+spec-1.1.0 crate://crates.io/tracing/0.1.44 crate://crates.io/tracing-attributes/0.1.31 crate://crates.io/tracing-core/0.1.36 crate://crates.io/tracing-log/0.2.0 crate://crates.io/tracing-subscriber/0.3.23 crate://crates.io/tracing-test/0.2.6 crate://crates.io/tracing-test-macro/0.2.6 crate://crates.io/typenum/1.20.1 crate://crates.io/ucd-trie/0.1.7 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/unicode-width/0.2.3 crate://crates.io/unscanny/0.1.0 crate://crates.io/url/2.5.8 crate://crates.io/utf8_iter/1.0.4 crate://crates.io/utf8parse/0.2.2 crate://crates.io/uuid/1.29.0 crate://crates.io/valuable/0.1.1 crate://crates.io/version_check/0.9.5 crate://crates.io/vte/0.14.1 crate://crates.io/walkdir/2.5.0 crate://crates.io/wasi/0.11.1+wasi-snapshot-prev
 iew1 crate://crates.io/wasm-bindgen/0.2.114 crate://crates.io/wasm-bindgen-macro/0.2.114 crate://crates.io/wasm-bindgen-macro-support/0.2.114 crate://crates.io/wasm-bindgen-shared/0.2.114 crate://crates.io/winapi-util/0.1.11 crate://crates.io/windows/0.61.3 crate://crates.io/windows-collections/0.2.0 crate://crates.io/windows-core/0.61.2 crate://crates.io/windows-future/0.2.1 crate://crates.io/windows-implement/0.60.2 crate://crates.io/windows-interface/0.59.3 crate://crates.io/windows-link/0.1.3 crate://crates.io/windows-link/0.2.1 crate://crates.io/windows-numerics/0.2.0 crate://crates.io/windows-result/0.3.4 crate://crates.io/windows-strings/0.4.2 crate://crates.io/windows-sys/0.52.0 crate://crates.io/windows-sys/0.60.2 crate://crates.io/windows-sys/0.61.2 crate://crates.io/windows-targets/0.52.6 crate://crates.io/windows-targets/0.53.5 crate://crates.io/windows-threading/0.1.0 crate://crates.io/windows_aarch64_gnullvm/0.52.6 crate://crates.io/windows_aarch64_gnullvm/0.53.1 crate
 ://crates.io/windows_aarch64_msvc/0.52.6 crate://crates.io/windows_aarch64_msvc/0.53.1 crate://crates.io/windows_i686_gnu/0.52.6 crate://crates.io/windows_i686_gnu/0.53.1 crate://crates.io/windows_i686_gnullvm/0.52.6 crate://crates.io/windows_i686_gnullvm/0.53.1 crate://crates.io/windows_i686_msvc/0.52.6 crate://crates.io/windows_i686_msvc/0.53.1 crate://crates.io/windows_x86_64_gnu/0.52.6 crate://crates.io/windows_x86_64_gnu/0.53.1 crate://crates.io/windows_x86_64_gnullvm/0.52.6 crate://crates.io/windows_x86_64_gnullvm/0.53.1 crate://crates.io/windows_x86_64_msvc/0.52.6 crate://crates.io/windows_x86_64_msvc/0.53.1 crate://crates.io/winnow/1.0.3 crate://crates.io/winx/0.36.4 crate://crates.io/writeable/0.6.2 crate://crates.io/yoke/0.8.1 crate://crates.io/yoke-derive/0.8.1 crate://crates.io/zerocopy/0.8.63 crate://crates.io/zerocopy-derive/0.8.63 crate://crates.io/zerofrom/0.1.6 crate://crates.io/zerofrom-derive/0.1.6 crate://crates.io/zerotrie/0.2.3 crate://crates.io/zerovec/0.11.5 
 crate://crates.io/zerovec-derive/0.11.2 crate://crates.io/zlib-rs/0.6.3 crate://crates.io/zmij/1.0.21"
packages/x86-64-v3-poky-linux/python3-uv-build: PKGV changed from 0.13.13 [default] to 0.13.15 [default]
packages/x86-64-v3-poky-linux/python3-uv-build: PV changed from "0.13.13" to "0.13.15"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dbg: PKGV changed from 0.13.13 [default] to 0.13.15 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dbg: PV changed from "0.13.13" to "0.13.15"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dev: PKGV changed from 0.13.13 [default] to 0.13.15 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-dev: PV changed from "0.13.13" to "0.13.15"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-doc: PKGV changed from 0.13.13 [default] to 0.13.15 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-doc: PV changed from "0.13.13" to "0.13.15"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-locale: PKGV changed from 0.13.13 [default] to 0.13.15 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-locale: PV changed from "0.13.13" to "0.13.15"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-src: PKGV changed from 0.13.13 [default] to 0.13.15 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-src: PV changed from "0.13.13" to "0.13.15"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-staticdev: PKGV changed from 0.13.13 [default] to 0.13.15 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build-staticdev: PV changed from "0.13.13" to "0.13.15"
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses -> /usr/lib/python3.15/site-packages/uv_build-0.13.15.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info -> /usr/lib/python3.15/site-packages/uv_build-0.13.15.dist-info
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PKGV changed from 0.13.13 [default] to 0.13.15 [default]
packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: PV changed from "0.13.13" to "0.13.15"
Changes to packages/x86-64-v3-poky-linux/python3-uv-build (sysroot):
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info moved to /usr/lib/python3.15/site-packages/uv_build-0.13.15.dist-info

--===============5600415814763898096==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-uv-build-upgrade-0.13.13-0.13.15.patch"

RnJvbSBlMmU4NmY5NzM5NGUyNGZjODUxYzFmZDgzN2I0ZGU4N2JjZjQxN2QwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMTUgRGVjIDIwMjYgMDU6NTQ6MjEgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXV2LWJ1aWxkOiB1cGdyYWRlIDAuMTMuMTMgLT4gMC4xMy4xNQoKLS0tCiAuLi4vcHl0
aG9uL3B5dGhvbjMtdXYtYnVpbGQtY3JhdGVzLmluYyAgICAgICAgICAgICAgIHwgMTIgKysrKysr
LS0tLS0tCiAuLi4tYnVpbGRfMC4xMy4xMy5iYiA9PiBweXRob24zLXV2LWJ1aWxkXzAuMTMuMTUu
YmJ9IHwgIDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9u
cygtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtdXYtYnVp
bGRfMC4xMy4xMy5iYiA9PiBweXRob24zLXV2LWJ1aWxkXzAuMTMuMTUuYmJ9ICg5MiUpCgpkaWZm
IC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkLWNy
YXRlcy5pbmMgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGQt
Y3JhdGVzLmluYwppbmRleCA3MDVkN2MxODNjLi5iNjdhMjYyNmZjIDEwMDY0NAotLS0gYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGQtY3JhdGVzLmluYworKysg
Yi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGQtY3JhdGVzLmlu
YwpAQCAtMTEsNyArMTEsNyBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlv
L2Fuc3R5bGUtcXVlcnkvMS4xLjUgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Fuc3R5bGUtd2lu
Y29uLzMuMC4xMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYW55aG93LzEuMC4xMDQgXAotICAg
IGNyYXRlOi8vY3JhdGVzLmlvL2FyY2hpdmUtdHJhaXQvMC4wLjE4IFwKKyAgICBjcmF0ZTovL2Ny
YXRlcy5pby9hcmNoaXZlLXRyYWl0LzAuMC4yMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXJj
c3RyLzEuMi4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9hcnJheXZlYy8wLjcuOCBcCiAgICAg
Y3JhdGU6Ly9jcmF0ZXMuaW8vYXN0cmFsLW1haWwtaGVhZGVycy8wLjAuMSBcCkBAIC0yMDMsOCAr
MjAzLDggQEAgU1JDX1VSSSArPSAiIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zeW4vMi4wLjEx
OCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc3luLzMuMC45IFwKICAgICBjcmF0ZTovL2NyYXRl
cy5pby9zeW5zdHJ1Y3R1cmUvMC4xMy4yIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby90YXItY29k
ZWMvMC4wLjE4IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby90YXItZnJhbWluZy8wLjAuMTggXAor
ICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Rhci1jb2RlYy8wLjAuMjEgXAorICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL3Rhci1mcmFtaW5nLzAuMC4yMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGVtcC1l
bnYvMC4zLjYgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RlbXBmaWxlLzMuMjcuMCBcCiAgICAg
Y3JhdGU6Ly9jcmF0ZXMuaW8vdGVybWluYWxfc2l6ZS8wLjQuNCBcCkBAIC0zMTAsNyArMzEwLDcg
QEAgU1JDX1VSSVthbnN0eWxlLXBhcnNlLTEuMC4wLnNoYTI1NnN1bV0gPSAiNTJjZTdmMzhiMjQy
MzE5ZjdjYWJhYTY4MTMwNTU0NjcwNjNlY2QKIFNSQ19VUklbYW5zdHlsZS1xdWVyeS0xLjEuNS5z
aGEyNTZzdW1dID0gIjQwYzQ4ZjcyZmQ1M2NkMjg5MTA0ZmM2NDA5OWFiY2E3M2RiNDE2NmFkODZl
YTBiNDM0MWFiZTY1YWY4M2RhZGMiCiBTUkNfVVJJW2Fuc3R5bGUtd2luY29uLTMuMC4xMS5zaGEy
NTZzdW1dID0gIjI5MWU2YTI1MGZmODZjZDRhODIwMTEyZmI4ODk4ODA4YTM2NmQ4ZjlmNThjZTE2
ZDFmNTM4MzUzYWQ1NTc0N2QiCiBTUkNfVVJJW2FueWhvdy0xLjAuMTA0LnNoYTI1NnN1bV0gPSAi
MzMwYTVlZDA3ZmE1NGU0NzAyYzlkNmM0MTc0Zjc0NDI3ZmMwZWY2ZTIxNGJiZDY3N2FlNTBhNTA5
OTk0NjQ3MCIKLVNSQ19VUklbYXJjaGl2ZS10cmFpdC0wLjAuMTguc2hhMjU2c3VtXSA9ICI1M2Y1
MGZjYmM0MDc5ZGI5OTlkYTAzZTEwZjRmMWFhMjY2MWQ3N2RlNzhiNDllODE2NTczMTA3ZDdkMjM1
NGVlIgorU1JDX1VSSVthcmNoaXZlLXRyYWl0LTAuMC4yMS5zaGEyNTZzdW1dID0gImI0ZDY4NGEz
Y2NkZTcyNmZjN2FlNzRmNmEwZmNmZGM4MzJiNmU1MWQxN2UyNTBkYWUxZWMyODk4ZWExNzE1M2Mi
CiBTUkNfVVJJW2FyY3N0ci0xLjIuMC5zaGEyNTZzdW1dID0gIjAzOTE4YzNkYmQ3NzAxYTg1YzZi
OTg4NzczMmUyOTIxMTc1ZjI2YzM1MGI0NTYzODQxZDA5NThjMjFkNTdlNmQiCiBTUkNfVVJJW2Fy
cmF5dmVjLTAuNy44LnNoYTI1NnN1bV0gPSAiZDNmYjY3YTZlMDhhY2YyNGZkZWNjYmFjMmNiNmFj
NDMwNTgyNWJkMWYxMTc0NjJlMGU2ZjJmMTkzMzQ1YWQ1NiIKIFNSQ19VUklbYXN0cmFsLW1haWwt
aGVhZGVycy0wLjAuMS5zaGEyNTZzdW1dID0gImRjMDE5ZWNjYTgyY2ZjOTFmZmEzMWFiNGZmZTcw
NWFhYTcwNjM5OTg0MGE3MTUyOTI2YjdlZWU3MzZkYTQxMGEiCkBAIC01MDIsOCArNTAyLDggQEAg
U1JDX1VSSVtzdHJzaW0tMC4xMS4xLnNoYTI1NnN1bV0gPSAiN2RhOGI1NzM2ODQ1ZDlmMmZjYjgz
N2VhNWQ5ZTI2Mjg1NjRiM2IwNDNhNzAKIFNSQ19VUklbc3luLTIuMC4xMTguc2hhMjU2c3VtXSA9
ICIxYjlhZTU3ZjkwNDIxM2ViYjY0OWNlNjg5NWI4YTY2YzY2ZjAyMDNiOTMxOTcxOGY2OWE1NjEy
YTA2NWIxNDIyIgogU1JDX1VSSVtzeW4tMy4wLjkuc2hhMjU2c3VtXSA9ICJkNzhjOGRlZTRjN2Jm
MGUxNDY3MzA5NzI1NmZlZDYxNDJjZTlkM2I4NWE0MDgxODlkMDc0ODI0NDIxNDU4MjNiIgogU1JD
X1VSSVtzeW5zdHJ1Y3R1cmUtMC4xMy4yLnNoYTI1NnN1bV0gPSAiNzI4YTcwZjNkYmFmNWJhYjdm
MGM0YjFhYzhkN2FlNWVhNjBhNGI1NTQ5YzhhNTkxNDM2MWM5OTE0N2E3MDlkMiIKLVNSQ19VUklb
dGFyLWNvZGVjLTAuMC4xOC5zaGEyNTZzdW1dID0gIjU3ZTQ5ZjY1ZmJhM2Q1NzBlNjhlZjgxMzBh
MDllZDU1M2U2YWI4OGQyNTk2NDg4ZTBhNmQ4ZTJmYjBmYzY3OWYiCi1TUkNfVVJJW3Rhci1mcmFt
aW5nLTAuMC4xOC5zaGEyNTZzdW1dID0gIjMzZTc0NTZiNmFkYzE3MzI3NDA1YjJjNjhhODcyNWIx
MjljZTRjNTQwZjA0Y2ZhNTZhNGJhNjlhMDQyNjg1NjYiCitTUkNfVVJJW3Rhci1jb2RlYy0wLjAu
MjEuc2hhMjU2c3VtXSA9ICI4Mzk1MTYwODM0YzE3YjkzYWY3YTQ3YTQwY2JjMDc4YTZkMTYwNDNl
NDY0OWQ2MDkyZjE0ODYzOTNjNjVkNTM1IgorU1JDX1VSSVt0YXItZnJhbWluZy0wLjAuMjEuc2hh
MjU2c3VtXSA9ICI3NTdlNzFmM2ZkZmVjOGI4ZTQwZDRlZTdjMTc5YjIyZGJmYWNjNmViMWE1YjVi
MmY2MTg2MTM0NTdlMTA1ZGFjIgogU1JDX1VSSVt0ZW1wLWVudi0wLjMuNi5zaGEyNTZzdW1dID0g
Ijk2Mzc0ODU1MDY4ZjQ3NDAyYzMxMjFjNmVlZDg4ZDI5Y2IxZGU4ZjNhYjI3MDkwZTI3M2U0MjBi
ZGFiY2YwNTAiCiBTUkNfVVJJW3RlbXBmaWxlLTMuMjcuMC5zaGEyNTZzdW1dID0gIjMyNDk3ZTlh
NGM3YjM4NTMyZWZjZGViZWVmODc5NzA3YWE5Zjc5NDI5NmE0ZjAyNDRmNmY2OWU5YmM4NTc0YmQi
CiBTUkNfVVJJW3Rlcm1pbmFsX3NpemUtMC40LjQuc2hhMjU2c3VtXSA9ICIyMzBhMWI4MjFjY2Jk
NzViMTg1ODIwYTFmMWZmN2IxNGQyMWRhMWU0NDJlMjJjMDg2M2VhNWYwODc3MWE4ODc0IgpkaWZm
IC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkXzAu
MTMuMTMuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGRf
MC4xMy4xNS5iYgpzaW1pbGFyaXR5IGluZGV4IDkyJQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXYtYnVpbGRfMC4xMy4xMy5iYgpyZW5hbWUgdG8gbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkXzAuMTMuMTUuYmIKaW5k
ZXggNzg3OTI1ZGJjNi4uZGI0MWZkZTE3ZCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkXzAuMTMuMTMuYmIKKysrIGIvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLXV2LWJ1aWxkXzAuMTMuMTUuYmIKQEAgLTEyLDcgKzEy
LDcgQEAgTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRS1BUEFDSEU7bWQ1PTg2ZDNm
M2E5NWMzMjRjOTQ3OWJkODk4Njk2OGY0MzI3IFwKICAgICAgICAgICAgICAgICAgICAgZmlsZTov
L2NyYXRlcy91di1wZXA1MDgvTGljZW5zZS1CU0Q7bWQ1PWVmN2E2MDI3ZGM0YzIzODliOWFmYWQ3
ZTY5MDI3NGM3IFwKICAgICAgICAgICAgICAgICAgICAgIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0g
PSAiNDMzNmQ0N2EzNGY2MTYyZjkwN2FmMjQxMDkxYmJiM2IzOGRiN2Q2MTI0MzZiODYxZGU1Yzkz
MWFkOTcyNzgzOCIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICJiODQ3Yjc2OWU3OWRjMzEzMTEwYTgy
NTZhMDFlZWMxMzRjYWI5MGJhYzFkOTZiZTY5MzJhOGE4MDc3ZWQyNmQ1IgogCiByZXF1aXJlICR7
QlBOfS1jcmF0ZXMuaW5jCiAKLS0gCjIuNDcuMQoK

--===============5600415814763898096==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-uv-build/python3-uv-build: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info -> /usr/lib/python3.15/site-packages/uv_build-0.13.15.dist-info, directory renamed /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info/licenses -> /usr/lib/python3.15/site-packages/uv_build-0.13.15.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-uv-build (sysroot):
  /usr/lib/python3.15/site-packages/uv_build-0.13.13.dist-info moved to /usr/lib/python3.15/site-packages/uv_build-0.13.15.dist-info

--===============5600415814763898096==--
