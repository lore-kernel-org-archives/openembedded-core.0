Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4139.1798540831634790446
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 02:40:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=NJNeMnoJ;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=3YxHTWwt;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a2c16328b6-b1f86f79-6ec7-4525-9c36-391cde78e3f9-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798540831;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=yY0qCv8KpYx3v1j6ZyGNfkD+7kMpdauD3dazPc64Fyo=;
	b=NJNeMnoJ1HBNw6IVZpyg3K3UWxWirKlx+6geCs21l0auU69d+8gi6E2S3lMoiyo1
	bo8EuxgAIvuZnBG2Yc2kcUqwWm7FJhrJT9WB7UIGYgGXK3djEWDOjubj+JjDdZiPbDG
	f6ecMtJd1y1WveKfeQ3vziSQVAz7G/oW54Vhh0hk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798540831;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=yY0qCv8KpYx3v1j6ZyGNfkD+7kMpdauD3dazPc64Fyo=;
	b=3YxHTWwtDgmYHRUpOxF9bJn39Q/Wkir8y2wZXy3AMZruGlm2QckKEBD3jrHX+1Iy
	d29LxtG93CAdJc6jMCrJOayGD0mekYl+e7/UESzRQJgDXZSqbiP/XXbLdgrQGwu2Y8O
	cNV8x8yiGa4dtX8XN94VNTffo9IFJ97P+yrFqfT0=
Content-Type: multipart/mixed; boundary="===============8403743228094809070=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-maturin: upgrading to 1.17.3 SUCCEEDED
Message-ID: <010101a2c16328b6-b1f86f79-6ec7-4525-9c36-391cde78e3f9-000000@us-west-2.amazonses.com>
Date: Tue, 29 Dec 2026 10:40:30 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 10:40:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253791

--===============8403743228094809070==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-maturin* to *1.17.3* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-maturin-upgrade-1.17.1-1.17.3.patch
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
From c419c7a601f6b4492fe62801a61265cf395bf531 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 29 Dec 2026 10:22:00 +0000
Subject: [PATCH] python3-maturin: upgrade 1.17.1 -> 1.17.3

## 1.17.3
## 1.17.2
---
 .../{python3-maturin_1.17.1.bb => python3-maturin_1.17.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-maturin_1.17.1.bb => python3-maturin_1.17.3.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-maturin_1.17.1.bb b/meta/recipes-devtools/python/python3-maturin_1.17.3.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-maturin_1.17.1.bb
rename to meta/recipes-devtools/python/python3-maturin_1.17.3.bb
index a950f5bee4..4a4a19d690 100644
--- a/meta/recipes-devtools/python/python3-maturin_1.17.1.bb
+++ b/meta/recipes-devtools/python/python3-maturin_1.17.3.bb
@@ -4,7 +4,7 @@ LICENSE = "Apache-2.0 OR MIT"
 LIC_FILES_CHKSUM = "file://license-apache;md5=1836efb2eb779966696f473ee8540542 \
                     file://license-mit;md5=85fd3b67069cff784d98ebfc7d5c0797"
 
-SRC_URI[sha256sum] = "329324a2607b5d17a45c10642e8df224e0ba1821f55d3aa4f5cc4cd596a64c51"
+SRC_URI[sha256sum] = "0c3eb43b2bdabbb9b2038730b7c0a6ceb1f476c396a9321aa96efa5e41067669"
 
 CFLAGS += "-ffile-prefix-map=${CARGO_HOME}=${TARGET_DBGSRC_DIR}/cargo_home"
 
-- 
2.47.1


--===============8403743228094809070==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-maturin-changelog.txt"

## 1.17.3
## 1.17.2

--===============8403743228094809070==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-maturin-upgrade-1.17.1-1.17.3.patch"

RnJvbSBjNDE5YzdhNjAxZjZiNDQ5MmZlNjI4MDFhNjEyNjVjZjM5NWJmNTMxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMjkgRGVjIDIwMjYgMTA6MjI6MDAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLW1hdHVyaW46IHVwZ3JhZGUgMS4xNy4xIC0+IDEuMTcuMwoKIyMgMS4xNy4zCiMjIDEu
MTcuMgotLS0KIC4uLi97cHl0aG9uMy1tYXR1cmluXzEuMTcuMS5iYiA9PiBweXRob24zLW1hdHVy
aW5fMS4xNy4zLmJifSAgICB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwg
MSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhv
bjMtbWF0dXJpbl8xLjE3LjEuYmIgPT4gcHl0aG9uMy1tYXR1cmluXzEuMTcuMy5iYn0gKDkxJSkK
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtbWF0dXJp
bl8xLjE3LjEuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtbWF0dXJp
bl8xLjE3LjMuYmIKc2ltaWxhcml0eSBpbmRleCA5MSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLW1hdHVyaW5fMS4xNy4xLmJiCnJlbmFtZSB0byBtZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtbWF0dXJpbl8xLjE3LjMuYmIKaW5kZXgg
YTk1MGY1YmVlNC4uNGE0YTE5ZDY5MCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3B5dGhvbi9weXRob24zLW1hdHVyaW5fMS4xNy4xLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0
b29scy9weXRob24vcHl0aG9uMy1tYXR1cmluXzEuMTcuMy5iYgpAQCAtNCw3ICs0LDcgQEAgTElD
RU5TRSA9ICJBcGFjaGUtMi4wIE9SIE1JVCIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL2xp
Y2Vuc2UtYXBhY2hlO21kNT0xODM2ZWZiMmViNzc5OTY2Njk2ZjQ3M2VlODU0MDU0MiBcCiAgICAg
ICAgICAgICAgICAgICAgIGZpbGU6Ly9saWNlbnNlLW1pdDttZDU9ODVmZDNiNjcwNjljZmY3ODRk
OThlYmZjN2Q1YzA3OTciCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICIzMjkzMjRhMjYwN2I1ZDE3
YTQ1YzEwNjQyZThkZjIyNGUwYmExODIxZjU1ZDNhYTRmNWNjNGNkNTk2YTY0YzUxIgorU1JDX1VS
SVtzaGEyNTZzdW1dID0gIjBjM2ViNDNiMmJkYWJiYjliMjAzODczMGI3YzBhNmNlYjFmNDc2YzM5
NmE5MzIxYWE5NmVmYTVlNDEwNjc2NjkiCiAKIENGTEFHUyArPSAiLWZmaWxlLXByZWZpeC1tYXA9
JHtDQVJHT19IT01FfT0ke1RBUkdFVF9EQkdTUkNfRElSfS9jYXJnb19ob21lIgogCi0tIAoyLjQ3
LjEKCg==

--===============8403743228094809070==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-maturin: SRC_URI changed from "https://files.pythonhosted.org/packages/source/m/maturin/maturin-1.17.1.tar.gz crate://crates.io/adler2/2.0.1 crate://crates.io/aho-corasick/1.1.5 crate://crates.io/allocator-api2/0.2.22 crate://crates.io/anstream/1.0.1 crate://crates.io/anstyle/1.0.15 crate://crates.io/anstyle-parse/1.0.1 crate://crates.io/anstyle-query/1.1.6 crate://crates.io/anstyle-wincon/3.0.12 crate://crates.io/anyhow/1.0.105 crate://crates.io/apple-native-keyring-store/1.0.3 crate://crates.io/ar_archive_writer/0.5.5 crate://crates.io/arwen/0.0.5 crate://crates.io/arwen-codesign/0.0.1-alpha.1 crate://crates.io/autocfg/1.5.1 crate://crates.io/aws-lc-rs/1.20.0 crate://crates.io/aws-lc-sys/0.48.0 crate://crates.io/base64/0.22.1 crate://crates.io/base64/0.23.1 crate://crates.io/base64ct/1.8.3 crate://crates.io/bitflags/2.13.2 crate://crates.io/block-buffer/0.10.4 crate://crates.io/block-buffer/0.12.2 crate://crates.io/borrow-or-share/0.2.4 crate:/
 /crates.io/boxcar/0.2.14 crate://crates.io/bstr/1.14.0 crate://crates.io/bumpalo/3.20.4 crate://crates.io/byteorder/1.5.1 crate://crates.io/bytes/1.12.2 crate://crates.io/bytesize/2.9.0 crate://crates.io/bzip2/0.6.1 crate://crates.io/cab/0.6.0 crate://crates.io/camino/1.2.6 crate://crates.io/cargo-config2/0.1.49 crate://crates.io/cargo-cyclonedx/0.5.10 crate://crates.io/cargo-lock/11.1.0 crate://crates.io/cargo-options/0.8.1 crate://crates.io/cargo-platform/0.3.2 crate://crates.io/cargo-xwin/0.25.0 crate://crates.io/cargo-zigbuild/0.25.0 crate://crates.io/cargo_metadata/0.23.1 crate://crates.io/cbindgen/0.29.4 crate://crates.io/cc/1.14.0 crate://crates.io/cfb/0.16.0 crate://crates.io/cfg-if/1.0.5 crate://crates.io/cfg_aliases/0.2.2 crate://crates.io/charset/0.1.5 crate://crates.io/chumsky/0.13.0 crate://crates.io/clap/4.6.10 crate://crates.io/clap_builder/4.6.10 crate://crates.io/clap_complete/4.6.12 crate://crates.io/clap_complete_command/0.6.1 crate://crates.io/clap_complete_nushe
 ll/4.6.3 crate://crates.io/clap_derive/4.6.9 crate://crates.io/clap_lex/1.1.2 crate://crates.io/cmake/0.1.58 crate://crates.io/colorchoice/1.0.6 crate://crates.io/combine/4.6.10 crate://crates.io/configparser/3.3.0 crate://crates.io/console/0.16.8 crate://crates.io/const-oid/0.10.3 crate://crates.io/constant_time_eq/0.6.2 crate://crates.io/content_inspector/0.2.4 crate://crates.io/cookie/0.18.4 crate://crates.io/cookie_store/0.22.1 crate://crates.io/core-foundation/0.10.1 crate://crates.io/core-foundation-sys/0.8.7 crate://crates.io/core_detect/1.0.0 crate://crates.io/cpufeatures/0.2.17 crate://crates.io/cpufeatures/0.3.2 crate://crates.io/crc/3.4.0 crate://crates.io/crc-catalog/2.5.0 crate://crates.io/crc32fast/1.5.6 crate://crates.io/crossbeam-deque/0.8.8 crate://crates.io/crossbeam-epoch/0.9.21 crate://crates.io/crossbeam-utils/0.8.23 crate://crates.io/crypto-common/0.1.7 crate://crates.io/crypto-common/0.2.2 crate://crates.io/cyclonedx-bom/0.9.0 crate://crates.io/cyclonedx-bom-m
 acros/0.1.0 crate://crates.io/data-encoding/2.11.1 crate://crates.io/der/0.8.3 crate://crates.io/deranged/0.5.9 crate://crates.io/dialoguer/0.12.1 crate://crates.io/diff/0.1.13 crate://crates.io/digest/0.10.7 crate://crates.io/digest/0.11.3 crate://crates.io/dirs/7.0.0 crate://crates.io/dirs-sys/0.5.0 crate://crates.io/displaydoc/0.2.7 crate://crates.io/dissimilar/1.0.11 crate://crates.io/document-features/0.2.12 crate://crates.io/dunce/1.0.5 crate://crates.io/dyn-clone/1.0.20 crate://crates.io/either/1.19.0 crate://crates.io/encode_unicode/1.0.0 crate://crates.io/encoding_rs/0.8.44 crate://crates.io/env_filter/2.1.0 crate://crates.io/env_logger/0.11.13 crate://crates.io/equivalent/1.0.3 crate://crates.io/errno/0.3.15 crate://crates.io/expect-test/1.5.1 crate://crates.io/fastrand/2.5.0 crate://crates.io/fat-macho/0.4.12 crate://crates.io/filetime/0.2.30 crate://crates.io/find-msvc-tools/0.1.18 crate://crates.io/flate2/1.1.11 crate://crates.io/fluent-uri/0.4.1 crate://crates.io/fnv/1
 .0.7 crate://crates.io/foldhash/0.1.5 crate://crates.io/foldhash/0.2.0 crate://crates.io/foreign-types/0.3.2 crate://crates.io/foreign-types-shared/0.1.1 crate://crates.io/form_urlencoded/1.2.3 crate://crates.io/fs-err/3.3.2 crate://crates.io/futures-core/0.3.34 crate://crates.io/futures-task/0.3.34 crate://crates.io/futures-timer/3.0.4 crate://crates.io/futures-util/0.3.34 crate://crates.io/generic-array/0.14.7 crate://crates.io/getrandom/0.2.17 crate://crates.io/getrandom/0.4.4 crate://crates.io/glob/0.3.4 crate://crates.io/globset/0.4.22 crate://crates.io/goblin/0.10.7 crate://crates.io/hashbrown/0.15.5 crate://crates.io/hashbrown/0.16.1 crate://crates.io/hashbrown/0.17.2 crate://crates.io/heck/0.5.0 crate://crates.io/hex/0.4.3 crate://crates.io/http/1.6.0 crate://crates.io/httparse/1.10.1 crate://crates.io/humantime/2.4.0 crate://crates.io/humantime-serde/1.1.1 crate://crates.io/hybrid-array/0.4.16 crate://crates.io/icu_collections/2.4.0 crate://crates.io/icu_locale_core/2.4.0 c
 rate://crates.io/icu_locale_fallback/2.4.0 crate://crates.io/icu_locale_fallback_data/2.4.0 crate://crates.io/icu_normalizer/2.4.0 crate://crates.io/icu_normalizer_data/2.4.0 crate://crates.io/icu_properties/2.4.0 crate://crates.io/icu_properties_data/2.4.0 crate://crates.io/icu_provider/2.4.0 crate://crates.io/icu_segmenter/2.4.0 crate://crates.io/icu_segmenter_data/2.4.0 crate://crates.io/idna/1.1.0 crate://crates.io/idna_adapter/1.2.2 crate://crates.io/ignore/0.4.35 crate://crates.io/indexmap/2.15.0 crate://crates.io/indicatif/0.18.6 crate://crates.io/indoc/2.0.8 crate://crates.io/insta/1.49.0 crate://crates.io/is_terminal_polyfill/1.70.2 crate://crates.io/itertools/0.13.0 crate://crates.io/itertools/0.15.0 crate://crates.io/itoa/1.0.19 crate://crates.io/jiff/1.1.1 crate://crates.io/jiff-core/1.1.1 crate://crates.io/jiff-static/1.1.1 crate://crates.io/jni/0.22.4 crate://crates.io/jni-macros/0.22.4 crate://crates.io/jni-sys/0.4.1 crate://crates.io/jni-sys-macros/0.4.1 crate://crat
 es.io/jobserver/0.1.35 crate://crates.io/js-sys/0.3.107 crate://crates.io/keyring-core/1.1.0 crate://crates.io/lazy_static/1.5.1 crate://crates.io/lddtree/0.5.1 crate://crates.io/libbz2-rs-sys/0.2.7 crate://crates.io/libc/0.2.191 crate://crates.io/libredox/0.1.25 crate://crates.io/linux-keyutils/0.2.6 crate://crates.io/linux-keyutils-keyring-store/1.0.0 crate://crates.io/linux-raw-sys/0.12.1 crate://crates.io/litemap/0.8.3 crate://crates.io/litrs/1.1.0 crate://crates.io/lock_api/0.4.14 crate://crates.io/log/0.4.35 crate://crates.io/lzma-rust2/0.25.0 crate://crates.io/lzma-sys/0.1.20 crate://crates.io/lzxd/0.2.7 crate://crates.io/mailparse/0.18.0 crate://crates.io/matchers/0.2.0 crate://crates.io/memchr/2.8.4 crate://crates.io/memmap2/0.9.12 crate://crates.io/mime/0.3.18 crate://crates.io/mime_guess/2.0.5 crate://crates.io/minijinja/3.1.0 crate://crates.io/miniz_oxide/0.9.1 crate://crates.io/msi/0.11.1 crate://crates.io/multiversion_no_op/1.0.0 crate://crates.io/native-tls/0.2.18 cra
 te://crates.io/nix/0.32.0 crate://crates.io/normalize-line-endings/0.3.0 crate://crates.io/normpath/1.5.2 crate://crates.io/nu-ansi-term/0.50.3 crate://crates.io/num-conv/0.2.2 crate://crates.io/num-traits/0.2.19 crate://crates.io/object/0.38.1 crate://crates.io/object/0.39.1 crate://crates.io/once_cell/1.21.4 crate://crates.io/once_cell_polyfill/1.70.2 crate://crates.io/openssl/0.10.82 crate://crates.io/openssl-macros/0.1.2 crate://crates.io/openssl-probe/0.2.2 crate://crates.io/openssl-sys/0.9.118 crate://crates.io/option-ext/0.2.0 crate://crates.io/ordered-float/5.4.0 crate://crates.io/os_pipe/1.2.4 crate://crates.io/parking_lot/0.12.5 crate://crates.io/parking_lot_core/0.9.12 crate://crates.io/paste/1.0.15 crate://crates.io/path-slash/0.2.1 crate://crates.io/pathdiff/0.2.3 crate://crates.io/pem-rfc7468/1.0.0 crate://crates.io/pep440_rs/0.7.3 crate://crates.io/pep508_rs/0.9.2 crate://crates.io/percent-encoding/2.3.2 crate://crates.io/phf/0.11.3 crate://crates.io/phf_generator/0.1
 1.3 crate://crates.io/phf_macros/0.11.3 crate://crates.io/phf_shared/0.11.3 crate://crates.io/pin-project-lite/0.2.19 crate://crates.io/pkg-config/0.3.34 crate://crates.io/plain/0.2.3 crate://crates.io/platform-info/2.2.1 crate://crates.io/portable-atomic/1.15.0 crate://crates.io/portable-atomic-util/0.2.8 crate://crates.io/potential_utf/0.1.6 crate://crates.io/powerfmt/0.2.1 crate://crates.io/pretty_assertions/1.4.1 crate://crates.io/proc-macro-crate/3.5.0 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/psm/0.1.32 crate://crates.io/purl/0.1.6 crate://crates.io/pyo3-introspection/0.30.1 crate://crates.io/pyproject-toml/0.14.0 crate://crates.io/python-pkginfo/0.7.0 crate://crates.io/quote/1.0.47 crate://crates.io/quoted_printable/0.5.2 crate://crates.io/r-efi/7.2.0 crate://crates.io/rand/0.8.8 crate://crates.io/rand_core/0.6.4 crate://crates.io/rayon/1.12.0 crate://crates.io/rayon-core/1.13.0 crate://crates.io/redox_syscall/0.5.18 crate://crates.io/redox_users/0.5.3 crate://c
 rates.io/ref-cast/1.0.27 crate://crates.io/ref-cast-impl/1.0.27 crate://crates.io/reflink-copy/0.1.34 crate://crates.io/regex/1.13.2 crate://crates.io/regex-automata/0.4.19 crate://crates.io/regex-syntax/0.8.12 crate://crates.io/relative-path/1.9.3 crate://crates.io/rfc2047-decoder/1.1.3 crate://crates.io/ring/0.17.14 crate://crates.io/rstest/0.29.1 crate://crates.io/rstest_macros/0.29.1 crate://crates.io/rustc-hash/2.1.4 crate://crates.io/rustc_version/0.4.1 crate://crates.io/rustflags/0.1.7 crate://crates.io/rustix/1.1.6 crate://crates.io/rustls/0.23.49 crate://crates.io/rustls-native-certs/0.8.5 crate://crates.io/rustls-pki-types/1.16.0 crate://crates.io/rustls-platform-verifier/0.7.1 crate://crates.io/rustls-platform-verifier-android/0.2.0 crate://crates.io/rustls-webpki/0.103.17 crate://crates.io/rustversion/1.0.23 crate://crates.io/ruzstd/0.8.3 crate://crates.io/same-file/1.0.6 crate://crates.io/schannel/0.1.31 crate://crates.io/schemars/1.2.3 crate://crates.io/schemars_derive
 /1.2.3 crate://crates.io/scopeguard/1.2.0 crate://crates.io/scroll/0.13.0 crate://crates.io/scroll_derive/0.13.2 crate://crates.io/security-framework/3.7.0 crate://crates.io/security-framework-sys/2.17.0 crate://crates.io/semver/1.0.28 crate://crates.io/serde/1.0.230 crate://crates.io/serde_core/1.0.230 crate://crates.io/serde_derive/1.0.230 crate://crates.io/serde_derive_internals/0.30.0 crate://crates.io/serde_json/1.0.157 crate://crates.io/serde_spanned/1.1.3 crate://crates.io/serial_test/4.0.1 crate://crates.io/serial_test_derive/4.0.1 crate://crates.io/sha2/0.10.9 crate://crates.io/sha2/0.11.3 crate://crates.io/sharded-slab/0.1.7 crate://crates.io/shell-words/1.1.1 crate://crates.io/shlex/1.3.0 crate://crates.io/shlex/2.0.1 crate://crates.io/simd-adler32/0.3.10 crate://crates.io/simd_cesu8/1.2.1 crate://crates.io/simdutf8/0.1.5 crate://crates.io/similar/2.7.0 crate://crates.io/similar/3.3.0 crate://crates.io/siphasher/1.0.5 crate://crates.io/slab/0.4.12 crate://crates.io/smallv
 ec/1.16.6 crate://crates.io/smawk/0.3.3 crate://crates.io/snapbox/1.2.2 crate://crates.io/snapbox-macros/1.1.0 crate://crates.io/spdx/0.13.8 crate://crates.io/stable_deref_trait/1.2.1 crate://crates.io/stacker/0.1.25 crate://crates.io/strsim/0.11.1 crate://crates.io/strum/0.28.0 crate://crates.io/strum_macros/0.28.0 crate://crates.io/subtle/2.6.1 crate://crates.io/syn/2.0.119 crate://crates.io/syn/3.0.10 crate://crates.io/synstructure/0.14.0 crate://crates.io/tar/0.4.46 crate://crates.io/target-lexicon/0.13.6 crate://crates.io/tempfile/3.27.0 crate://crates.io/terminal_size/0.4.4 crate://crates.io/textwrap/0.16.4 crate://crates.io/thiserror/1.0.69 crate://crates.io/thiserror/2.0.21 crate://crates.io/thiserror-impl/1.0.69 crate://crates.io/thiserror-impl/2.0.21 crate://crates.io/thread_local/1.1.10 crate://crates.io/time/0.3.55 crate://crates.io/time-core/0.1.9 crate://crates.io/time-macros/0.2.32 crate://crates.io/tinystr/0.8.5 crate://crates.io/toml/0.9.12+spec-1.1.0 crate://crates
 .io/toml/1.2.3+spec-1.1.0 crate://crates.io/toml_datetime/0.7.5+spec-1.1.0 crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 crate://crates.io/toml_edit/0.25.21+spec-1.1.0 crate://crates.io/toml_parser/1.1.7+spec-1.1.0 crate://crates.io/toml_writer/1.2.0+spec-1.1.0 crate://crates.io/tracing/0.1.44 crate://crates.io/tracing-attributes/0.1.32 crate://crates.io/tracing-core/0.1.37 crate://crates.io/tracing-log/0.2.0 crate://crates.io/tracing-subscriber/0.3.23 crate://crates.io/trycmd/1.2.1 crate://crates.io/twox-hash/2.1.5 crate://crates.io/typed-path/0.13.0 crate://crates.io/typenum/1.20.1 crate://crates.io/unicase/2.10.0 crate://crates.io/unicode-ident/1.0.27 crate://crates.io/unicode-segmentation/1.14.0 crate://crates.io/unicode-width/0.2.3 crate://crates.io/unicode-xid/0.2.6 crate://crates.io/unit-prefix/0.5.2 crate://crates.io/unscanny/0.1.0 crate://crates.io/untrusted/0.9.0 crate://crates.io/ureq/3.6.0 crate://crates.io/ureq-proto/0.7.2 crate://crates.io/url/2.5.9 crate://crates.i
 o/urlencoding/2.1.3 crate://crates.io/utf8-zero/0.8.1 crate://crates.io/utf8_iter/1.1.0 crate://crates.io/utf8parse/0.2.2 crate://crates.io/utf_types/1.0.0 crate://crates.io/uuid/1.29.3 crate://crates.io/validator/0.20.0 crate://crates.io/valuable/0.1.1 crate://crates.io/vcpkg/0.2.15 crate://crates.io/version-ranges/0.1.3 crate://crates.io/version_check/0.9.5 crate://crates.io/wait-timeout/0.2.1 crate://crates.io/walkdir/2.5.1 crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 crate://crates.io/wasm-bindgen/0.2.130 crate://crates.io/wasm-bindgen-macro/0.2.130 crate://crates.io/wasm-bindgen-macro-support/0.2.130 crate://crates.io/wasm-bindgen-shared/0.2.130 crate://crates.io/web-time/1.1.0 crate://crates.io/webpki-root-certs/1.0.12 crate://crates.io/webpki-roots/1.0.12 crate://crates.io/which/8.0.7 crate://crates.io/wild/2.2.1 crate://crates.io/winapi-util/0.1.11 crate://crates.io/windows-link/0.2.1 crate://crates.io/windows-link/0.101.0 crate://crates.io/windows-native-keyring-sto
 re/1.1.0 crate://crates.io/windows-sys/0.52.0 crate://crates.io/windows-sys/0.61.2 crate://crates.io/windows-sys/0.101.0 crate://crates.io/windows-targets/0.52.6 crate://crates.io/windows_aarch64_gnullvm/0.52.6 crate://crates.io/windows_aarch64_msvc/0.52.6 crate://crates.io/windows_i686_gnu/0.52.6 crate://crates.io/windows_i686_gnullvm/0.52.6 crate://crates.io/windows_i686_msvc/0.52.6 crate://crates.io/windows_x86_64_gnu/0.52.6 crate://crates.io/windows_x86_64_gnullvm/0.52.6 crate://crates.io/windows_x86_64_msvc/0.52.6 crate://crates.io/winnow/0.7.15 crate://crates.io/winnow/1.0.5 crate://crates.io/writeable/0.6.4 crate://crates.io/xattr/1.7.0 crate://crates.io/xml-rs/0.8.29 crate://crates.io/xz2/0.1.7 crate://crates.io/yansi/1.0.1 crate://crates.io/yoke/0.8.4 crate://crates.io/yoke-derive/0.8.4 crate://crates.io/zerofrom/0.1.8 crate://crates.io/zerofrom-derive/0.1.8 crate://crates.io/zeroize/1.9.2 crate://crates.io/zeroize_derive/1.5.0 crate://crates.io/zerotrie/0.2.5 crate://crate
 s.io/zerovec/0.11.9 crate://crates.io/zerovec-derive/0.11.7 crate://crates.io/zip/9.9.0 crate://crates.io/zlib-rs/0.6.9 crate://crates.io/zmij/1.0.23 crate://crates.io/zopfli/0.8.4 crate://crates.io/zstd/0.14.5 crate://crates.io/zstd-safe/8.4.0 crate://crates.io/zstd-sys/2.2.0+zstd.1.6.0" to "https://files.pythonhosted.org/packages/source/m/maturin/maturin-1.17.3.tar.gz crate://crates.io/adler2/2.0.1 crate://crates.io/aho-corasick/1.1.5 crate://crates.io/allocator-api2/0.2.22 crate://crates.io/anstream/1.0.1 crate://crates.io/anstyle/1.0.15 crate://crates.io/anstyle-parse/1.0.1 crate://crates.io/anstyle-query/1.1.6 crate://crates.io/anstyle-wincon/3.0.12 crate://crates.io/anyhow/1.0.105 crate://crates.io/apple-native-keyring-store/1.0.3 crate://crates.io/ar_archive_writer/0.5.5 crate://crates.io/arwen/0.0.5 crate://crates.io/arwen-codesign/0.0.1-alpha.1 crate://crates.io/autocfg/1.5.1 crate://crates.io/aws-lc-rs/1.20.0 crate://crates.io/aws-lc-sys/0.48.0 crate://crates.io/base64/0.2
 2.1 crate://crates.io/base64/0.23.1 crate://crates.io/base64ct/1.8.3 crate://crates.io/bitflags/2.13.2 crate://crates.io/block-buffer/0.10.4 crate://crates.io/block-buffer/0.12.2 crate://crates.io/borrow-or-share/0.2.4 crate://crates.io/boxcar/0.2.14 crate://crates.io/bstr/1.14.0 crate://crates.io/bumpalo/3.20.4 crate://crates.io/byteorder/1.5.1 crate://crates.io/bytes/1.12.2 crate://crates.io/bytesize/2.9.0 crate://crates.io/bzip2/0.6.1 crate://crates.io/cab/0.6.0 crate://crates.io/camino/1.2.6 crate://crates.io/cargo-config2/0.1.49 crate://crates.io/cargo-cyclonedx/0.5.10 crate://crates.io/cargo-lock/11.1.0 crate://crates.io/cargo-options/0.8.1 crate://crates.io/cargo-platform/0.3.2 crate://crates.io/cargo-xwin/0.25.0 crate://crates.io/cargo-zigbuild/0.25.0 crate://crates.io/cargo_metadata/0.23.1 crate://crates.io/cbindgen/0.29.4 crate://crates.io/cc/1.14.0 crate://crates.io/cfb/0.16.0 crate://crates.io/cfg-if/1.0.5 crate://crates.io/cfg_aliases/0.2.2 crate://crates.io/charset/0.1
 .5 crate://crates.io/chumsky/0.13.0 crate://crates.io/clap/4.6.10 crate://crates.io/clap_builder/4.6.10 crate://crates.io/clap_complete/4.6.12 crate://crates.io/clap_complete_command/0.6.1 crate://crates.io/clap_complete_nushell/4.6.3 crate://crates.io/clap_derive/4.6.9 crate://crates.io/clap_lex/1.1.2 crate://crates.io/cmake/0.1.58 crate://crates.io/colorchoice/1.0.6 crate://crates.io/combine/4.6.10 crate://crates.io/configparser/3.3.0 crate://crates.io/console/0.16.8 crate://crates.io/const-oid/0.10.3 crate://crates.io/constant_time_eq/0.6.2 crate://crates.io/content_inspector/0.2.4 crate://crates.io/cookie/0.18.4 crate://crates.io/cookie_store/0.22.1 crate://crates.io/core-foundation/0.10.1 crate://crates.io/core-foundation-sys/0.8.7 crate://crates.io/core_detect/1.0.0 crate://crates.io/cpufeatures/0.2.17 crate://crates.io/cpufeatures/0.3.2 crate://crates.io/crc/3.4.0 crate://crates.io/crc-catalog/2.5.0 crate://crates.io/crc32fast/1.5.6 crate://crates.io/crossbeam-deque/0.8.8 cra
 te://crates.io/crossbeam-epoch/0.9.21 crate://crates.io/crossbeam-utils/0.8.23 crate://crates.io/crypto-common/0.1.7 crate://crates.io/crypto-common/0.2.2 crate://crates.io/cyclonedx-bom/0.9.0 crate://crates.io/cyclonedx-bom-macros/0.1.0 crate://crates.io/data-encoding/2.11.1 crate://crates.io/der/0.8.3 crate://crates.io/deranged/0.5.9 crate://crates.io/dialoguer/0.12.1 crate://crates.io/diff/0.1.13 crate://crates.io/digest/0.10.7 crate://crates.io/digest/0.11.3 crate://crates.io/dirs/7.0.0 crate://crates.io/dirs-sys/0.5.0 crate://crates.io/displaydoc/0.2.7 crate://crates.io/dissimilar/1.0.11 crate://crates.io/document-features/0.2.12 crate://crates.io/dunce/1.0.5 crate://crates.io/dyn-clone/1.0.20 crate://crates.io/either/1.19.0 crate://crates.io/encode_unicode/1.0.0 crate://crates.io/encoding_rs/0.8.44 crate://crates.io/env_filter/2.1.0 crate://crates.io/env_logger/0.11.13 crate://crates.io/equivalent/1.0.3 crate://crates.io/errno/0.3.15 crate://crates.io/expect-test/1.5.1 crate:/
 /crates.io/fastrand/2.5.0 crate://crates.io/fat-macho/0.4.12 crate://crates.io/filetime/0.2.30 crate://crates.io/find-msvc-tools/0.1.18 crate://crates.io/flate2/1.1.11 crate://crates.io/fluent-uri/0.4.1 crate://crates.io/fnv/1.0.7 crate://crates.io/foldhash/0.1.5 crate://crates.io/foldhash/0.2.0 crate://crates.io/foreign-types/0.3.2 crate://crates.io/foreign-types-shared/0.1.1 crate://crates.io/form_urlencoded/1.2.3 crate://crates.io/fs-err/3.3.2 crate://crates.io/futures-core/0.3.34 crate://crates.io/futures-task/0.3.34 crate://crates.io/futures-timer/3.0.4 crate://crates.io/futures-util/0.3.34 crate://crates.io/generic-array/0.14.7 crate://crates.io/getrandom/0.2.17 crate://crates.io/getrandom/0.4.4 crate://crates.io/glob/0.3.4 crate://crates.io/globset/0.4.22 crate://crates.io/goblin/0.10.7 crate://crates.io/hashbrown/0.15.5 crate://crates.io/hashbrown/0.16.1 crate://crates.io/hashbrown/0.17.2 crate://crates.io/heck/0.5.0 crate://crates.io/hex/0.4.3 crate://crates.io/http/1.6.0 c
 rate://crates.io/httparse/1.10.1 crate://crates.io/humantime/2.4.0 crate://crates.io/humantime-serde/1.1.1 crate://crates.io/hybrid-array/0.4.16 crate://crates.io/icu_collections/2.4.0 crate://crates.io/icu_locale_core/2.4.0 crate://crates.io/icu_locale_fallback/2.4.0 crate://crates.io/icu_locale_fallback_data/2.4.0 crate://crates.io/icu_normalizer/2.4.0 crate://crates.io/icu_normalizer_data/2.4.0 crate://crates.io/icu_properties/2.4.0 crate://crates.io/icu_properties_data/2.4.0 crate://crates.io/icu_provider/2.4.0 crate://crates.io/icu_segmenter/2.4.0 crate://crates.io/icu_segmenter_data/2.4.0 crate://crates.io/idna/1.1.0 crate://crates.io/idna_adapter/1.2.2 crate://crates.io/ignore/0.4.35 crate://crates.io/indexmap/2.15.0 crate://crates.io/indicatif/0.18.6 crate://crates.io/indoc/2.0.8 crate://crates.io/insta/1.49.0 crate://crates.io/is_terminal_polyfill/1.70.2 crate://crates.io/itertools/0.13.0 crate://crates.io/itertools/0.15.0 crate://crates.io/itoa/1.0.19 crate://crates.io/jif
 f/1.1.1 crate://crates.io/jiff-core/1.1.1 crate://crates.io/jiff-static/1.1.1 crate://crates.io/jni/0.22.4 crate://crates.io/jni-macros/0.22.4 crate://crates.io/jni-sys/0.4.1 crate://crates.io/jni-sys-macros/0.4.1 crate://crates.io/jobserver/0.1.35 crate://crates.io/js-sys/0.3.107 crate://crates.io/keyring-core/1.1.0 crate://crates.io/lazy_static/1.5.1 crate://crates.io/lddtree/0.5.1 crate://crates.io/libbz2-rs-sys/0.2.7 crate://crates.io/libc/0.2.191 crate://crates.io/libredox/0.1.25 crate://crates.io/linux-keyutils/0.2.6 crate://crates.io/linux-keyutils-keyring-store/1.0.0 crate://crates.io/linux-raw-sys/0.12.1 crate://crates.io/litemap/0.8.3 crate://crates.io/litrs/1.1.0 crate://crates.io/lock_api/0.4.14 crate://crates.io/log/0.4.35 crate://crates.io/lzma-rust2/0.25.0 crate://crates.io/lzma-sys/0.1.20 crate://crates.io/lzxd/0.2.7 crate://crates.io/mailparse/0.18.0 crate://crates.io/matchers/0.2.0 crate://crates.io/memchr/2.8.4 crate://crates.io/memmap2/0.9.12 crate://crates.io/mi
 me/0.3.18 crate://crates.io/mime_guess/2.0.5 crate://crates.io/minijinja/3.1.0 crate://crates.io/miniz_oxide/0.9.1 crate://crates.io/msi/0.11.1 crate://crates.io/multiversion_no_op/1.0.0 crate://crates.io/native-tls/0.2.18 crate://crates.io/nix/0.32.0 crate://crates.io/normalize-line-endings/0.3.0 crate://crates.io/normpath/1.5.2 crate://crates.io/nu-ansi-term/0.50.3 crate://crates.io/num-conv/0.2.2 crate://crates.io/num-traits/0.2.19 crate://crates.io/object/0.38.1 crate://crates.io/object/0.39.1 crate://crates.io/once_cell/1.21.4 crate://crates.io/once_cell_polyfill/1.70.2 crate://crates.io/openssl/0.10.82 crate://crates.io/openssl-macros/0.1.2 crate://crates.io/openssl-probe/0.2.2 crate://crates.io/openssl-sys/0.9.118 crate://crates.io/option-ext/0.2.0 crate://crates.io/ordered-float/5.4.0 crate://crates.io/os_pipe/1.2.4 crate://crates.io/parking_lot/0.12.5 crate://crates.io/parking_lot_core/0.9.12 crate://crates.io/paste/1.0.15 crate://crates.io/path-slash/0.2.1 crate://crates.i
 o/pathdiff/0.2.3 crate://crates.io/pem-rfc7468/1.0.0 crate://crates.io/pep440_rs/0.7.3 crate://crates.io/pep508_rs/0.9.2 crate://crates.io/percent-encoding/2.3.2 crate://crates.io/phf/0.11.3 crate://crates.io/phf_generator/0.11.3 crate://crates.io/phf_macros/0.11.3 crate://crates.io/phf_shared/0.11.3 crate://crates.io/pin-project-lite/0.2.19 crate://crates.io/pkg-config/0.3.34 crate://crates.io/plain/0.2.3 crate://crates.io/platform-info/2.2.1 crate://crates.io/portable-atomic/1.15.0 crate://crates.io/portable-atomic-util/0.2.8 crate://crates.io/potential_utf/0.1.6 crate://crates.io/powerfmt/0.2.1 crate://crates.io/pretty_assertions/1.4.1 crate://crates.io/proc-macro-crate/3.5.0 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/psm/0.1.32 crate://crates.io/purl/0.1.6 crate://crates.io/pyo3-introspection/0.30.1 crate://crates.io/pyproject-toml/0.14.0 crate://crates.io/python-pkginfo/0.7.0 crate://crates.io/quote/1.0.47 crate://crates.io/quoted_printable/0.5.2 crate://crates.io/
 r-efi/7.2.0 crate://crates.io/rand/0.8.8 crate://crates.io/rand_core/0.6.4 crate://crates.io/rayon/1.12.0 crate://crates.io/rayon-core/1.13.0 crate://crates.io/redox_syscall/0.5.18 crate://crates.io/redox_users/0.5.3 crate://crates.io/ref-cast/1.0.27 crate://crates.io/ref-cast-impl/1.0.27 crate://crates.io/reflink-copy/0.1.34 crate://crates.io/regex/1.13.2 crate://crates.io/regex-automata/0.4.19 crate://crates.io/regex-syntax/0.8.12 crate://crates.io/relative-path/1.9.3 crate://crates.io/rfc2047-decoder/1.1.3 crate://crates.io/ring/0.17.14 crate://crates.io/rstest/0.29.1 crate://crates.io/rstest_macros/0.29.1 crate://crates.io/rustc-hash/2.1.4 crate://crates.io/rustc_version/0.4.1 crate://crates.io/rustflags/0.1.7 crate://crates.io/rustix/1.1.6 crate://crates.io/rustls/0.23.49 crate://crates.io/rustls-native-certs/0.8.5 crate://crates.io/rustls-pki-types/1.16.0 crate://crates.io/rustls-platform-verifier/0.7.1 crate://crates.io/rustls-platform-verifier-android/0.2.0 crate://crates.io
 /rustls-webpki/0.103.17 crate://crates.io/rustversion/1.0.23 crate://crates.io/ruzstd/0.8.3 crate://crates.io/same-file/1.0.6 crate://crates.io/schannel/0.1.31 crate://crates.io/schemars/1.2.3 crate://crates.io/schemars_derive/1.2.3 crate://crates.io/scopeguard/1.2.0 crate://crates.io/scroll/0.13.0 crate://crates.io/scroll_derive/0.13.2 crate://crates.io/security-framework/3.7.0 crate://crates.io/security-framework-sys/2.17.0 crate://crates.io/semver/1.0.28 crate://crates.io/serde/1.0.230 crate://crates.io/serde_core/1.0.230 crate://crates.io/serde_derive/1.0.230 crate://crates.io/serde_derive_internals/0.30.0 crate://crates.io/serde_json/1.0.157 crate://crates.io/serde_spanned/1.1.3 crate://crates.io/serial_test/4.0.1 crate://crates.io/serial_test_derive/4.0.1 crate://crates.io/sha2/0.10.9 crate://crates.io/sha2/0.11.3 crate://crates.io/sharded-slab/0.1.7 crate://crates.io/shell-words/1.1.1 crate://crates.io/shlex/1.3.0 crate://crates.io/shlex/2.0.1 crate://crates.io/simd-adler32/0
 .3.10 crate://crates.io/simd_cesu8/1.2.1 crate://crates.io/simdutf8/0.1.5 crate://crates.io/similar/2.7.0 crate://crates.io/similar/3.3.0 crate://crates.io/siphasher/1.0.5 crate://crates.io/slab/0.4.12 crate://crates.io/smallvec/1.16.6 crate://crates.io/smawk/0.3.3 crate://crates.io/snapbox/1.2.2 crate://crates.io/snapbox-macros/1.1.0 crate://crates.io/spdx/0.13.8 crate://crates.io/stable_deref_trait/1.2.1 crate://crates.io/stacker/0.1.25 crate://crates.io/strsim/0.11.1 crate://crates.io/strum/0.28.0 crate://crates.io/strum_macros/0.28.0 crate://crates.io/subtle/2.6.1 crate://crates.io/syn/2.0.119 crate://crates.io/syn/3.0.10 crate://crates.io/synstructure/0.14.0 crate://crates.io/tar/0.4.46 crate://crates.io/target-lexicon/0.13.6 crate://crates.io/tempfile/3.27.0 crate://crates.io/terminal_size/0.4.4 crate://crates.io/textwrap/0.16.4 crate://crates.io/thiserror/1.0.69 crate://crates.io/thiserror/2.0.21 crate://crates.io/thiserror-impl/1.0.69 crate://crates.io/thiserror-impl/2.0.21 
 crate://crates.io/thread_local/1.1.10 crate://crates.io/time/0.3.55 crate://crates.io/time-core/0.1.9 crate://crates.io/time-macros/0.2.32 crate://crates.io/tinystr/0.8.5 crate://crates.io/toml/0.9.12+spec-1.1.0 crate://crates.io/toml/1.2.3+spec-1.1.0 crate://crates.io/toml_datetime/0.7.5+spec-1.1.0 crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 crate://crates.io/toml_edit/0.25.21+spec-1.1.0 crate://crates.io/toml_parser/1.1.7+spec-1.1.0 crate://crates.io/toml_writer/1.2.0+spec-1.1.0 crate://crates.io/tracing/0.1.44 crate://crates.io/tracing-attributes/0.1.32 crate://crates.io/tracing-core/0.1.37 crate://crates.io/tracing-log/0.2.0 crate://crates.io/tracing-subscriber/0.3.23 crate://crates.io/trycmd/1.2.1 crate://crates.io/twox-hash/2.1.5 crate://crates.io/typed-path/0.13.0 crate://crates.io/typenum/1.20.1 crate://crates.io/unicase/2.10.0 crate://crates.io/unicode-ident/1.0.27 crate://crates.io/unicode-segmentation/1.14.0 crate://crates.io/unicode-width/0.2.3 crate://crates.io/uni
 code-xid/0.2.6 crate://crates.io/unit-prefix/0.5.2 crate://crates.io/unscanny/0.1.0 crate://crates.io/untrusted/0.9.0 crate://crates.io/ureq/3.6.0 crate://crates.io/ureq-proto/0.7.2 crate://crates.io/url/2.5.9 crate://crates.io/urlencoding/2.1.3 crate://crates.io/utf8-zero/0.8.1 crate://crates.io/utf8_iter/1.1.0 crate://crates.io/utf8parse/0.2.2 crate://crates.io/utf_types/1.0.0 crate://crates.io/uuid/1.29.3 crate://crates.io/validator/0.20.0 crate://crates.io/valuable/0.1.1 crate://crates.io/vcpkg/0.2.15 crate://crates.io/version-ranges/0.1.3 crate://crates.io/version_check/0.9.5 crate://crates.io/wait-timeout/0.2.1 crate://crates.io/walkdir/2.5.1 crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 crate://crates.io/wasm-bindgen/0.2.130 crate://crates.io/wasm-bindgen-macro/0.2.130 crate://crates.io/wasm-bindgen-macro-support/0.2.130 crate://crates.io/wasm-bindgen-shared/0.2.130 crate://crates.io/web-time/1.1.0 crate://crates.io/webpki-root-certs/1.0.12 crate://crates.io/webpki-roo
 ts/1.0.12 crate://crates.io/which/8.0.7 crate://crates.io/wild/2.2.1 crate://crates.io/winapi-util/0.1.11 crate://crates.io/windows-link/0.2.1 crate://crates.io/windows-link/0.101.0 crate://crates.io/windows-native-keyring-store/1.1.0 crate://crates.io/windows-sys/0.52.0 crate://crates.io/windows-sys/0.61.2 crate://crates.io/windows-sys/0.101.0 crate://crates.io/windows-targets/0.52.6 crate://crates.io/windows_aarch64_gnullvm/0.52.6 crate://crates.io/windows_aarch64_msvc/0.52.6 crate://crates.io/windows_i686_gnu/0.52.6 crate://crates.io/windows_i686_gnullvm/0.52.6 crate://crates.io/windows_i686_msvc/0.52.6 crate://crates.io/windows_x86_64_gnu/0.52.6 crate://crates.io/windows_x86_64_gnullvm/0.52.6 crate://crates.io/windows_x86_64_msvc/0.52.6 crate://crates.io/winnow/0.7.15 crate://crates.io/winnow/1.0.5 crate://crates.io/writeable/0.6.4 crate://crates.io/xattr/1.7.0 crate://crates.io/xml-rs/0.8.29 crate://crates.io/xz2/0.1.7 crate://crates.io/yansi/1.0.1 crate://crates.io/yoke/0.8.4 
 crate://crates.io/yoke-derive/0.8.4 crate://crates.io/zerofrom/0.1.8 crate://crates.io/zerofrom-derive/0.1.8 crate://crates.io/zeroize/1.9.2 crate://crates.io/zeroize_derive/1.5.0 crate://crates.io/zerotrie/0.2.5 crate://crates.io/zerovec/0.11.9 crate://crates.io/zerovec-derive/0.11.7 crate://crates.io/zip/9.9.0 crate://crates.io/zlib-rs/0.6.9 crate://crates.io/zmij/1.0.23 crate://crates.io/zopfli/0.8.4 crate://crates.io/zstd/0.14.5 crate://crates.io/zstd-safe/8.4.0 crate://crates.io/zstd-sys/2.2.0+zstd.1.6.0"
packages/x86-64-v3-poky-linux/python3-maturin: PV changed from "1.17.1" to "1.17.3"
packages/x86-64-v3-poky-linux/python3-maturin: PKGV changed from 1.17.1 [default] to 1.17.3 [default]
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-dbg: PV changed from "1.17.1" to "1.17.3"
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-dbg: PKGSIZE changed from 7699696 to 7704696 (+0%)
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-dbg: PKGV changed from 1.17.1 [default] to 1.17.3 [default]
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-dev: PV changed from "1.17.1" to "1.17.3"
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-dev: PKGV changed from 1.17.1 [default] to 1.17.3 [default]
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-doc: PV changed from "1.17.1" to "1.17.3"
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-doc: PKGV changed from 1.17.1 [default] to 1.17.3 [default]
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-locale: PV changed from "1.17.1" to "1.17.3"
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-locale: PKGV changed from 1.17.1 [default] to 1.17.3 [default]
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-src: PV changed from "1.17.1" to "1.17.3"
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-src: PKGV changed from 1.17.1 [default] to 1.17.3 [default]
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-staticdev: PV changed from "1.17.1" to "1.17.3"
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin-staticdev: PKGV changed from 1.17.1 [default] to 1.17.3 [default]
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin: PV changed from "1.17.1" to "1.17.3"
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin: PKGSIZE changed from 15833685 to 15829505 (-0%)
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin: PKGV changed from 1.17.1 [default] to 1.17.3 [default]
packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin: FILELIST: directory renamed /usr/lib/python3.15/site-packages/maturin-1.17.1.dist-info -> /usr/lib/python3.15/site-packages/maturin-1.17.3.dist-info, directory renamed /usr/lib/python3.15/site-packages/maturin-1.17.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/maturin-1.17.3.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-maturin (sysroot):
  /usr/lib/python3.15/site-packages/maturin-1.17.1.dist-info moved to /usr/lib/python3.15/site-packages/maturin-1.17.3.dist-info

--===============8403743228094809070==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-maturin/python3-maturin: FILELIST: directory renamed /usr/lib/python3.15/site-packages/maturin-1.17.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/maturin-1.17.3.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/maturin-1.17.1.dist-info -> /usr/lib/python3.15/site-packages/maturin-1.17.3.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-maturin (sysroot):
  /usr/lib/python3.15/site-packages/maturin-1.17.1.dist-info moved to /usr/lib/python3.15/site-packages/maturin-1.17.3.dist-info

--===============8403743228094809070==--
