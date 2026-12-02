Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31392.1796196164515531267
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 23:22:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=gKUuO1zT;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=WtjSLzbg;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a235a26040-ef1bd75b-eec4-43e5-935f-5e8c373d8501-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796196163;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=m8guzoaSLsg7VVPRicyDGBaqiVuVS1khQW4UauIuwVI=;
	b=gKUuO1zT/doHrVTJC6PujRQIKUIq/2e5Wn0boYSZ2Qfa3fMMLPVCWhpbKK/Wu81j
	Csshf2kkRfslEB/7a8UwVllYx4qTwYQcR1ZzQa+y+AbqkaTMh7qr6Bf/VA+umSFY2Q7
	OCz0NQQtP+o4cW6roAo8KuJjwWh3d+FvthOHy/8M=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796196163;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=m8guzoaSLsg7VVPRicyDGBaqiVuVS1khQW4UauIuwVI=;
	b=WtjSLzbgom17qqk9Fvtb8sV6gfk74tJ+ifsfeQHSFGFkowPVgYbCCstSF/wMJz4m
	WHe8S+tjIM7xnIiGM/+vRKI3SYpBxUiJvG0X0Qf6DROBbqtDocM/zQLjVM3VJpMRCJQ
	6tsb2OhA9rkkTx4GbH84UYWZ4YKZ4jzbdXyF+qGA=
Content-Type: multipart/mixed; boundary="===============0270559889972932278=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-bcrypt: upgrading to 5.1.0 SUCCEEDED
Message-ID: <010101a235a26040-ef1bd75b-eec4-43e5-935f-5e8c373d8501-000000@us-west-2.amazonses.com>
Date: Wed, 2 Dec 2026 07:22:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.02-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 07:22:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251791

--===============0270559889972932278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-bcrypt* to *5.1.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-bcrypt-upgrade-5.0.0-5.1.0.patch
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
From 07bb4da15cba86ef5390fed519f1fff65247fd9d Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 2 Dec 2026 05:55:14 +0000
Subject: [PATCH] python3-bcrypt: upgrade 5.0.0 -> 5.1.0

Changelog
=========

5.1.0
-----

5.0.0
-----

4.3.0
-----

4.2.1
-----

4.2.0
-----

4.1.3
-----

4.1.2
-----

4.1.1
-----

4.1.0
-----

4.0.1
-----

4.0.0
-----

3.2.2
-----

3.2.1
-----

3.2.0
-----

3.1.7
-----

3.1.6
-----

3.1.5
-----

3.1.4
-----

3.1.3
-----

3.1.2
-----

3.1.1
-----

3.1.0
-----

3.0.0
-----

2.0.0
-----
---
 .../python/python3-bcrypt-crates.inc          | 144 ++++++++----------
 ...crypt_5.0.0.bb => python3-bcrypt_5.1.0.bb} |   2 +-
 2 files changed, 67 insertions(+), 79 deletions(-)
 rename meta/recipes-devtools/python/{python3-bcrypt_5.0.0.bb => python3-bcrypt_5.1.0.bb} (87%)

diff --git a/meta/recipes-devtools/python/python3-bcrypt-crates.inc b/meta/recipes-devtools/python/python3-bcrypt-crates.inc
index bf6ee26cbf..abd0936dc9 100644
--- a/meta/recipes-devtools/python/python3-bcrypt-crates.inc
+++ b/meta/recipes-devtools/python/python3-bcrypt-crates.inc
@@ -2,89 +2,77 @@
 
 # from src/_bcrypt/Cargo.lock
 SRC_URI += " \
-    crate://crates.io/autocfg/1.5.0 \
-    crate://crates.io/base64/0.22.1 \
-    crate://crates.io/bcrypt/0.17.1 \
-    crate://crates.io/bcrypt-pbkdf/0.10.0 \
-    crate://crates.io/block-buffer/0.10.4 \
-    crate://crates.io/blowfish/0.9.1 \
+    crate://crates.io/base64/0.23.1 \
+    crate://crates.io/bcrypt/0.19.3 \
+    crate://crates.io/bcrypt-pbkdf/0.11.0 \
+    crate://crates.io/block-buffer/0.12.1 \
+    crate://crates.io/blowfish/0.10.0 \
     crate://crates.io/byteorder/1.5.0 \
-    crate://crates.io/cfg-if/1.0.3 \
-    crate://crates.io/cipher/0.4.4 \
-    crate://crates.io/cpufeatures/0.2.17 \
-    crate://crates.io/crypto-common/0.1.6 \
-    crate://crates.io/digest/0.10.7 \
-    crate://crates.io/generic-array/0.14.7 \
-    crate://crates.io/getrandom/0.3.3 \
+    crate://crates.io/cfg-if/1.0.5 \
+    crate://crates.io/cipher/0.5.2 \
+    crate://crates.io/cmov/0.5.4 \
+    crate://crates.io/cpufeatures/0.3.1 \
+    crate://crates.io/crypto-common/0.2.2 \
+    crate://crates.io/ctutils/0.4.2 \
+    crate://crates.io/digest/0.11.3 \
+    crate://crates.io/getrandom/0.4.3 \
     crate://crates.io/heck/0.5.0 \
-    crate://crates.io/indoc/2.0.6 \
-    crate://crates.io/inout/0.1.4 \
-    crate://crates.io/libc/0.2.176 \
-    crate://crates.io/memoffset/0.9.1 \
-    crate://crates.io/once_cell/1.21.3 \
-    crate://crates.io/pbkdf2/0.12.2 \
-    crate://crates.io/portable-atomic/1.11.1 \
-    crate://crates.io/proc-macro2/1.0.101 \
-    crate://crates.io/pyo3/0.26.0 \
-    crate://crates.io/pyo3-build-config/0.26.0 \
-    crate://crates.io/pyo3-ffi/0.26.0 \
-    crate://crates.io/pyo3-macros/0.26.0 \
-    crate://crates.io/pyo3-macros-backend/0.26.0 \
-    crate://crates.io/quote/1.0.40 \
-    crate://crates.io/r-efi/5.3.0 \
-    crate://crates.io/sha2/0.10.9 \
+    crate://crates.io/hybrid-array/0.4.15 \
+    crate://crates.io/inout/0.2.5 \
+    crate://crates.io/libc/0.2.191 \
+    crate://crates.io/once_cell/1.21.4 \
+    crate://crates.io/pbkdf2/0.13.0 \
+    crate://crates.io/portable-atomic/1.15.0 \
+    crate://crates.io/proc-macro2/1.0.107 \
+    crate://crates.io/pyo3/0.30.1 \
+    crate://crates.io/pyo3-build-config/0.30.1 \
+    crate://crates.io/pyo3-ffi/0.30.1 \
+    crate://crates.io/pyo3-macros/0.30.1 \
+    crate://crates.io/pyo3-macros-backend/0.30.1 \
+    crate://crates.io/quote/1.0.47 \
+    crate://crates.io/r-efi/6.0.0 \
+    crate://crates.io/sha2/0.11.0 \
     crate://crates.io/subtle/2.6.1 \
-    crate://crates.io/syn/2.0.106 \
-    crate://crates.io/target-lexicon/0.13.3 \
-    crate://crates.io/typenum/1.18.0 \
-    crate://crates.io/unicode-ident/1.0.19 \
-    crate://crates.io/unindent/0.2.4 \
-    crate://crates.io/version_check/0.9.5 \
-    crate://crates.io/wasi/0.14.7+wasi-0.2.4 \
-    crate://crates.io/wasip2/1.0.1+wasi-0.2.4 \
-    crate://crates.io/wit-bindgen/0.46.0 \
-    crate://crates.io/zeroize/1.8.1 \
+    crate://crates.io/syn/3.0.9 \
+    crate://crates.io/target-lexicon/0.13.5 \
+    crate://crates.io/typenum/1.20.1 \
+    crate://crates.io/unicode-ident/1.0.27 \
+    crate://crates.io/zeroize/1.9.1 \
 "
 
-SRC_URI[autocfg-1.5.0.sha256sum] = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
-SRC_URI[base64-0.22.1.sha256sum] = "72b3254f16251a8381aa12e40e3c4d2f0199f8c6508fbecb9d91f575e0fbb8c6"
-SRC_URI[bcrypt-0.17.1.sha256sum] = "abaf6da45c74385272ddf00e1ac074c7d8a6c1a1dda376902bd6a427522a8b2c"
-SRC_URI[bcrypt-pbkdf-0.10.0.sha256sum] = "6aeac2e1fe888769f34f05ac343bbef98b14d1ffb292ab69d4608b3abc86f2a2"
-SRC_URI[block-buffer-0.10.4.sha256sum] = "3078c7629b62d3f0439517fa394996acacc5cbc91c5a20d8c658e77abd503a71"
-SRC_URI[blowfish-0.9.1.sha256sum] = "e412e2cd0f2b2d93e02543ceae7917b3c70331573df19ee046bcbc35e45e87d7"
+SRC_URI[base64-0.23.1.sha256sum] = "ac07cdecf99051d9a5238b80f35af32cdeba5b336e55d957b318b50137e18da5"
+SRC_URI[bcrypt-0.19.3.sha256sum] = "a0cd0bd35a28836d528d2b58ad499bc3c5641d59379421b1be9eeb0c2f2b912a"
+SRC_URI[bcrypt-pbkdf-0.11.0.sha256sum] = "144e573728da132683b9488acd528274c790e07fc06ff81ee29f9d8f8b1041e0"
+SRC_URI[block-buffer-0.12.1.sha256sum] = "d2f6c7dbe95a6ed67ad9f18e57daf93a2f034c524b99fd2b76d18fdfeb6660aa"
+SRC_URI[blowfish-0.10.0.sha256sum] = "62ce3946557b35e71d1bbe07ec385073ce9eda05043f95de134eb578fcf1a298"
 SRC_URI[byteorder-1.5.0.sha256sum] = "1fd0f2584146f6f2ef48085050886acf353beff7305ebd1ae69500e27c67f64b"
-SRC_URI[cfg-if-1.0.3.sha256sum] = "2fd1289c04a9ea8cb22300a459a72a385d7c73d3259e2ed7dcb2af674838cfa9"
-SRC_URI[cipher-0.4.4.sha256sum] = "773f3b9af64447d2ce9850330c473515014aa235e6a783b02db81ff39e4a3dad"
-SRC_URI[cpufeatures-0.2.17.sha256sum] = "59ed5838eebb26a2bb2e58f6d5b5316989ae9d08bab10e0e6d103e656d1b0280"
-SRC_URI[crypto-common-0.1.6.sha256sum] = "1bfb12502f3fc46cca1bb51ac28df9d618d813cdc3d2f25b9fe775a34af26bb3"
-SRC_URI[digest-0.10.7.sha256sum] = "9ed9a281f7bc9b7576e61468ba615a66a5c8cfdff42420a70aa82701a3b1e292"
-SRC_URI[generic-array-0.14.7.sha256sum] = "85649ca51fd72272d7821adaf274ad91c288277713d9c18820d8499a7ff69e9a"
-SRC_URI[getrandom-0.3.3.sha256sum] = "26145e563e54f2cadc477553f1ec5ee650b00862f0a58bcd12cbdc5f0ea2d2f4"
+SRC_URI[cfg-if-1.0.5.sha256sum] = "4e7648175b45a9a48536d676f68d918270699102aa8dab5496df06904c914600"
+SRC_URI[cipher-0.5.2.sha256sum] = "e8cf2a2c93cd704877c0858356ed03480ff301ee950b43f1cbe4573b088bfa6c"
+SRC_URI[cmov-0.5.4.sha256sum] = "0c9ea0ac24bc397ab3c98583a3c9ba74fa56b09a4449bbe172b9b1ddb016027a"
+SRC_URI[cpufeatures-0.3.1.sha256sum] = "5ca28b0ae3115b884660db4118d803791fd6756b6e88f39c0f3f7859060d7566"
+SRC_URI[crypto-common-0.2.2.sha256sum] = "ce6e4c961d6cd6c9a86db418387425e8bdeaf05b3c8bc1411e6dca4c252f1453"
+SRC_URI[ctutils-0.4.2.sha256sum] = "7d5515a3834141de9eafb9717ad39eea8247b5674e6066c404e8c4b365d2a29e"
+SRC_URI[digest-0.11.3.sha256sum] = "f1dd6dbb5841937940781866fa1281a1ff7bd3bf827091440879f9994983d5c2"
+SRC_URI[getrandom-0.4.3.sha256sum] = "300e883d756b2e4ec94e02791f39b04b522276138852cfc41d9fb7e904106099"
 SRC_URI[heck-0.5.0.sha256sum] = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
-SRC_URI[indoc-2.0.6.sha256sum] = "f4c7245a08504955605670dbf141fceab975f15ca21570696aebe9d2e71576bd"
-SRC_URI[inout-0.1.4.sha256sum] = "879f10e63c20629ecabbb64a8010319738c66a5cd0c29b02d63d272b03751d01"
-SRC_URI[libc-0.2.176.sha256sum] = "58f929b4d672ea937a23a1ab494143d968337a5f47e56d0815df1e0890ddf174"
-SRC_URI[memoffset-0.9.1.sha256sum] = "488016bfae457b036d996092f6cb448677611ce4449e970ceaf42695203f218a"
-SRC_URI[once_cell-1.21.3.sha256sum] = "42f5e15c9953c5e4ccceeb2e7382a716482c34515315f7b03532b8b4e8393d2d"
-SRC_URI[pbkdf2-0.12.2.sha256sum] = "f8ed6a7761f76e3b9f92dfb0a60a6a6477c61024b775147ff0973a02653abaf2"
-SRC_URI[portable-atomic-1.11.1.sha256sum] = "f84267b20a16ea918e43c6a88433c2d54fa145c92a811b5b047ccbe153674483"
-SRC_URI[proc-macro2-1.0.101.sha256sum] = "89ae43fd86e4158d6db51ad8e2b80f313af9cc74f5c0e03ccb87de09998732de"
-SRC_URI[pyo3-0.26.0.sha256sum] = "7ba0117f4212101ee6544044dae45abe1083d30ce7b29c4b5cbdfa2354e07383"
-SRC_URI[pyo3-build-config-0.26.0.sha256sum] = "4fc6ddaf24947d12a9aa31ac65431fb1b851b8f4365426e182901eabfb87df5f"
-SRC_URI[pyo3-ffi-0.26.0.sha256sum] = "025474d3928738efb38ac36d4744a74a400c901c7596199e20e45d98eb194105"
-SRC_URI[pyo3-macros-0.26.0.sha256sum] = "2e64eb489f22fe1c95911b77c44cc41e7c19f3082fc81cce90f657cdc42ffded"
-SRC_URI[pyo3-macros-backend-0.26.0.sha256sum] = "100246c0ecf400b475341b8455a9213344569af29a3c841d29270e53102e0fcf"
-SRC_URI[quote-1.0.40.sha256sum] = "1885c039570dc00dcb4ff087a89e185fd56bae234ddc7f056a945bf36467248d"
-SRC_URI[r-efi-5.3.0.sha256sum] = "69cdb34c158ceb288df11e18b4bd39de994f6657d83847bdffdbd7f346754b0f"
-SRC_URI[sha2-0.10.9.sha256sum] = "a7507d819769d01a365ab707794a4084392c824f54a7a6a7862f8c3d0892b283"
+SRC_URI[hybrid-array-0.4.15.sha256sum] = "27f864f10dfb56725ce5ce5472bc52252c8f93a4ab86327122cebf62c5f59a17"
+SRC_URI[inout-0.2.5.sha256sum] = "3b5cf4372d022092674a83b8febf5865f7a573cc0c5baec5e49c879b6a20978f"
+SRC_URI[libc-0.2.191.sha256sum] = "65cd87c9a6d60536580b316ad985726104730a5151c99845f2490428ef91240a"
+SRC_URI[once_cell-1.21.4.sha256sum] = "9f7c3e4beb33f85d45ae3e3a1792185706c8e16d043238c593331cc7cd313b50"
+SRC_URI[pbkdf2-0.13.0.sha256sum] = "112d82ceb8c5bf524d9af484d4e4970c9fd5a0cc15ba14ad93dccd28873b0629"
+SRC_URI[portable-atomic-1.15.0.sha256sum] = "05c8b63e8d9609db387f0324918f81d68fe27748f084ef092fb35954d0539a85"
+SRC_URI[proc-macro2-1.0.107.sha256sum] = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
+SRC_URI[pyo3-0.30.1.sha256sum] = "229ca13b8a15bb0d1487b81ab975bfcd97513416499a8312011b6036e42e0de4"
+SRC_URI[pyo3-build-config-0.30.1.sha256sum] = "70130e2b6dd1ee589a8788026a429561ca5c40fa7a2fa7914c2282eddae24700"
+SRC_URI[pyo3-ffi-0.30.1.sha256sum] = "5e7ff73c555c286d212d4ce7e5fbda845a973c4f61bd5f160f5f2c3c2a04d1c4"
+SRC_URI[pyo3-macros-0.30.1.sha256sum] = "c46d2e5862c7bb8207e3b639f713dda3c499933444784154c11d013c5a691b60"
+SRC_URI[pyo3-macros-backend-0.30.1.sha256sum] = "38b89f066f2ae72a2aef52d1537ca2fcd104440ebfadee06e97aa90738a25b9b"
+SRC_URI[quote-1.0.47.sha256sum] = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
+SRC_URI[r-efi-6.0.0.sha256sum] = "f8dcc9c7d52a811697d2151c701e0d08956f92b0e24136cf4cf27b57a6a0d9bf"
+SRC_URI[sha2-0.11.0.sha256sum] = "446ba717509524cb3f22f17ecc096f10f4822d76ab5c0b9822c5f9c284e825f4"
 SRC_URI[subtle-2.6.1.sha256sum] = "13c2bddecc57b384dee18652358fb23172facb8a2c51ccc10d74c157bdea3292"
-SRC_URI[syn-2.0.106.sha256sum] = "ede7c438028d4436d71104916910f5bb611972c5cfd7f89b8300a8186e6fada6"
-SRC_URI[target-lexicon-0.13.3.sha256sum] = "df7f62577c25e07834649fc3b39fafdc597c0a3527dc1c60129201ccfcbaa50c"
-SRC_URI[typenum-1.18.0.sha256sum] = "1dccffe3ce07af9386bfd29e80c0ab1a8205a2fc34e4bcd40364df902cfa8f3f"
-SRC_URI[unicode-ident-1.0.19.sha256sum] = "f63a545481291138910575129486daeaf8ac54aee4387fe7906919f7830c7d9d"
-SRC_URI[unindent-0.2.4.sha256sum] = "7264e107f553ccae879d21fbea1d6724ac785e8c3bfc762137959b5802826ef3"
-SRC_URI[version_check-0.9.5.sha256sum] = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
-SRC_URI[wasi-0.14.7+wasi-0.2.4.sha256sum] = "883478de20367e224c0090af9cf5f9fa85bed63a95c1abf3afc5c083ebc06e8c"
-SRC_URI[wasip2-1.0.1+wasi-0.2.4.sha256sum] = "0562428422c63773dad2c345a1882263bbf4d65cf3f42e90921f787ef5ad58e7"
-SRC_URI[wit-bindgen-0.46.0.sha256sum] = "f17a85883d4e6d00e8a97c586de764dabcc06133f7f1d55dce5cdc070ad7fe59"
-SRC_URI[zeroize-1.8.1.sha256sum] = "ced3678a2879b30306d323f4542626697a464a97c0a07c9aebf7ebca65cd4dde"
+SRC_URI[syn-3.0.9.sha256sum] = "d78c8dee4c7bf0e14673097256fed6142ce9d3b85a408189d07482442145823b"
+SRC_URI[target-lexicon-0.13.5.sha256sum] = "adb6935a6f5c20170eeceb1a3835a49e12e19d792f6dd344ccc76a985ca5a6ca"
+SRC_URI[typenum-1.20.1.sha256sum] = "b6f5e870be6c3b371b77fe0ee0bafb859fa4964b4404c27de1d380043c4dda20"
+SRC_URI[unicode-ident-1.0.27.sha256sum] = "a2c754d6c33795a1c324727428e5a7dedb5b06195f9890bdbcba760d3e246563"
+SRC_URI[zeroize-1.9.1.sha256sum] = "e13084392c5e4bc371903e2935a5eaeed24905a7511356b883835e18a78f6879"
diff --git a/meta/recipes-devtools/python/python3-bcrypt_5.0.0.bb b/meta/recipes-devtools/python/python3-bcrypt_5.1.0.bb
similarity index 87%
rename from meta/recipes-devtools/python/python3-bcrypt_5.0.0.bb
rename to meta/recipes-devtools/python/python3-bcrypt_5.1.0.bb
index 51b7edef8c..ea7db5a281 100644
--- a/meta/recipes-devtools/python/python3-bcrypt_5.0.0.bb
+++ b/meta/recipes-devtools/python/python3-bcrypt_5.1.0.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://pypi.org/project/bcrypt/"
 DEPENDS += "python3-cffi-native python3-wheel-native"
 LDFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'ptest', '-fuse-ld=bfd', '', d)}"
 
-SRC_URI[sha256sum] = "f748f7c2d6fd375cc93d3fba7ef4a9e3a092421b8dbf34d8d4dc06be9492dfdd"
+SRC_URI[sha256sum] = "2af663381d5f8846b05b05b375ec6f86f6d483990f4b902e95cf287ed86a8e77"
 
 inherit pypi python_setuptools3_rust cargo-update-recipe-crates ptest-python-pytest
 
-- 
2.47.1


--===============0270559889972932278==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-bcrypt-upgrade-5.0.0-5.1.0.patch"

RnJvbSAwN2JiNGRhMTVjYmE4NmVmNTM5MGZlZDUxOWYxZmZmNjUyNDdmZDlkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAwNTo1NToxNCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtYmNyeXB0OiB1cGdyYWRlIDUuMC4wIC0+IDUuMS4wCgpDaGFuZ2Vsb2cKPT09PT09PT09
Cgo1LjEuMAotLS0tLQoKNS4wLjAKLS0tLS0KCjQuMy4wCi0tLS0tCgo0LjIuMQotLS0tLQoKNC4y
LjAKLS0tLS0KCjQuMS4zCi0tLS0tCgo0LjEuMgotLS0tLQoKNC4xLjEKLS0tLS0KCjQuMS4wCi0t
LS0tCgo0LjAuMQotLS0tLQoKNC4wLjAKLS0tLS0KCjMuMi4yCi0tLS0tCgozLjIuMQotLS0tLQoK
My4yLjAKLS0tLS0KCjMuMS43Ci0tLS0tCgozLjEuNgotLS0tLQoKMy4xLjUKLS0tLS0KCjMuMS40
Ci0tLS0tCgozLjEuMwotLS0tLQoKMy4xLjIKLS0tLS0KCjMuMS4xCi0tLS0tCgozLjEuMAotLS0t
LQoKMy4wLjAKLS0tLS0KCjIuMC4wCi0tLS0tCi0tLQogLi4uL3B5dGhvbi9weXRob24zLWJjcnlw
dC1jcmF0ZXMuaW5jICAgICAgICAgIHwgMTQ0ICsrKysrKysrLS0tLS0tLS0tLQogLi4uY3J5cHRf
NS4wLjAuYmIgPT4gcHl0aG9uMy1iY3J5cHRfNS4xLjAuYmJ9IHwgICAyICstCiAyIGZpbGVzIGNo
YW5nZWQsIDY3IGluc2VydGlvbnMoKyksIDc5IGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtYmNyeXB0XzUuMC4wLmJiID0+IHB5dGhvbjMt
YmNyeXB0XzUuMS4wLmJifSAoODclKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy1iY3J5cHQtY3JhdGVzLmluYyBiL21ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy1iY3J5cHQtY3JhdGVzLmluYwppbmRleCBiZjZlZTI2Y2JmLi5hYmQw
OTM2ZGM5IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMt
YmNyeXB0LWNyYXRlcy5pbmMKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRo
b24zLWJjcnlwdC1jcmF0ZXMuaW5jCkBAIC0yLDg5ICsyLDc3IEBACiAKICMgZnJvbSBzcmMvX2Jj
cnlwdC9DYXJnby5sb2NrCiBTUkNfVVJJICs9ICIgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2F1
dG9jZmcvMS41LjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Jhc2U2NC8wLjIyLjEgXAotICAg
IGNyYXRlOi8vY3JhdGVzLmlvL2JjcnlwdC8wLjE3LjEgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlv
L2JjcnlwdC1wYmtkZi8wLjEwLjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Jsb2NrLWJ1ZmZl
ci8wLjEwLjQgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Jsb3dmaXNoLzAuOS4xIFwKKyAgICBj
cmF0ZTovL2NyYXRlcy5pby9iYXNlNjQvMC4yMy4xIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9i
Y3J5cHQvMC4xOS4zIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9iY3J5cHQtcGJrZGYvMC4xMS4w
IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9ibG9jay1idWZmZXIvMC4xMi4xIFwKKyAgICBjcmF0
ZTovL2NyYXRlcy5pby9ibG93ZmlzaC8wLjEwLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2J5
dGVvcmRlci8xLjUuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY2ZnLWlmLzEuMC4zIFwKLSAg
ICBjcmF0ZTovL2NyYXRlcy5pby9jaXBoZXIvMC40LjQgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlv
L2NwdWZlYXR1cmVzLzAuMi4xNyBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY3J5cHRvLWNvbW1v
bi8wLjEuNiBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vZGlnZXN0LzAuMTAuNyBcCi0gICAgY3Jh
dGU6Ly9jcmF0ZXMuaW8vZ2VuZXJpYy1hcnJheS8wLjE0LjcgXAotICAgIGNyYXRlOi8vY3JhdGVz
LmlvL2dldHJhbmRvbS8wLjMuMyBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY2ZnLWlmLzEuMC41
IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9jaXBoZXIvMC41LjIgXAorICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL2Ntb3YvMC41LjQgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2NwdWZlYXR1cmVzLzAu
My4xIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9jcnlwdG8tY29tbW9uLzAuMi4yIFwKKyAgICBj
cmF0ZTovL2NyYXRlcy5pby9jdHV0aWxzLzAuNC4yIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9k
aWdlc3QvMC4xMS4zIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9nZXRyYW5kb20vMC40LjMgXAog
ICAgIGNyYXRlOi8vY3JhdGVzLmlvL2hlY2svMC41LjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlv
L2luZG9jLzIuMC42IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9pbm91dC8wLjEuNCBcCi0gICAg
Y3JhdGU6Ly9jcmF0ZXMuaW8vbGliYy8wLjIuMTc2IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9t
ZW1vZmZzZXQvMC45LjEgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL29uY2VfY2VsbC8xLjIxLjMg
XAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Bia2RmMi8wLjEyLjIgXAotICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL3BvcnRhYmxlLWF0b21pYy8xLjExLjEgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3By
b2MtbWFjcm8yLzEuMC4xMDEgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3B5bzMvMC4yNi4wIFwK
LSAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLWJ1aWxkLWNvbmZpZy8wLjI2LjAgXAotICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3B5bzMtZmZpLzAuMjYuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
cHlvMy1tYWNyb3MvMC4yNi4wIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLW1hY3Jvcy1i
YWNrZW5kLzAuMjYuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcXVvdGUvMS4wLjQwIFwKLSAg
ICBjcmF0ZTovL2NyYXRlcy5pby9yLWVmaS81LjMuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
c2hhMi8wLjEwLjkgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2h5YnJpZC1hcnJheS8wLjQuMTUg
XAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2lub3V0LzAuMi41IFwKKyAgICBjcmF0ZTovL2NyYXRl
cy5pby9saWJjLzAuMi4xOTEgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL29uY2VfY2VsbC8xLjIx
LjQgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Bia2RmMi8wLjEzLjAgXAorICAgIGNyYXRlOi8v
Y3JhdGVzLmlvL3BvcnRhYmxlLWF0b21pYy8xLjE1LjAgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlv
L3Byb2MtbWFjcm8yLzEuMC4xMDcgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3B5bzMvMC4zMC4x
IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLWJ1aWxkLWNvbmZpZy8wLjMwLjEgXAorICAg
IGNyYXRlOi8vY3JhdGVzLmlvL3B5bzMtZmZpLzAuMzAuMSBcCisgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vcHlvMy1tYWNyb3MvMC4zMC4xIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLW1hY3Jv
cy1iYWNrZW5kLzAuMzAuMSBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcXVvdGUvMS4wLjQ3IFwK
KyAgICBjcmF0ZTovL2NyYXRlcy5pby9yLWVmaS82LjAuMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vc2hhMi8wLjExLjAgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3N1YnRsZS8yLjYuMSBcCi0g
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc3luLzIuMC4xMDYgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlv
L3RhcmdldC1sZXhpY29uLzAuMTMuMyBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdHlwZW51bS8x
LjE4LjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3VuaWNvZGUtaWRlbnQvMS4wLjE5IFwKLSAg
ICBjcmF0ZTovL2NyYXRlcy5pby91bmluZGVudC8wLjIuNCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vdmVyc2lvbl9jaGVjay8wLjkuNSBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vd2FzaS8wLjE0
Ljcrd2FzaS0wLjIuNCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vd2FzaXAyLzEuMC4xK3dhc2kt
MC4yLjQgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3dpdC1iaW5kZ2VuLzAuNDYuMCBcCi0gICAg
Y3JhdGU6Ly9jcmF0ZXMuaW8vemVyb2l6ZS8xLjguMSBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
c3luLzMuMC45IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby90YXJnZXQtbGV4aWNvbi8wLjEzLjUg
XAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3R5cGVudW0vMS4yMC4xIFwKKyAgICBjcmF0ZTovL2Ny
YXRlcy5pby91bmljb2RlLWlkZW50LzEuMC4yNyBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vemVy
b2l6ZS8xLjkuMSBcCiAiCiAKLVNSQ19VUklbYXV0b2NmZy0xLjUuMC5zaGEyNTZzdW1dID0gImMw
ODYwNmY4YzNjYmY0Y2U2ZWM4ZTI4ZmIwMDE0YTJjMDg2NzA4ZmU5NTRlYWE4ODUzODRhNjE2NTE3
MmU3ZTgiCi1TUkNfVVJJW2Jhc2U2NC0wLjIyLjEuc2hhMjU2c3VtXSA9ICI3MmIzMjU0ZjE2MjUx
YTgzODFhYTEyZTQwZTNjNGQyZjAxOTlmOGM2NTA4ZmJlY2I5ZDkxZjU3NWUwZmJiOGM2IgotU1JD
X1VSSVtiY3J5cHQtMC4xNy4xLnNoYTI1NnN1bV0gPSAiYWJhZjZkYTQ1Yzc0Mzg1MjcyZGRmMDBl
MWFjMDc0YzdkOGE2YzFhMWRkYTM3NjkwMmJkNmE0Mjc1MjJhOGIyYyIKLVNSQ19VUklbYmNyeXB0
LXBia2RmLTAuMTAuMC5zaGEyNTZzdW1dID0gIjZhZWFjMmUxZmU4ODg3NjlmMzRmMDVhYzM0M2Ji
ZWY5OGIxNGQxZmZiMjkyYWI2OWQ0NjA4YjNhYmM4NmYyYTIiCi1TUkNfVVJJW2Jsb2NrLWJ1ZmZl
ci0wLjEwLjQuc2hhMjU2c3VtXSA9ICIzMDc4Yzc2MjliNjJkM2YwNDM5NTE3ZmEzOTQ5OTZhY2Fj
YzVjYmM5MWM1YTIwZDhjNjU4ZTc3YWJkNTAzYTcxIgotU1JDX1VSSVtibG93ZmlzaC0wLjkuMS5z
aGEyNTZzdW1dID0gImU0MTJlMmNkMGYyYjJkOTNlMDI1NDNjZWFlNzkxN2IzYzcwMzMxNTczZGYx
OWVlMDQ2YmNiYzM1ZTQ1ZTg3ZDciCitTUkNfVVJJW2Jhc2U2NC0wLjIzLjEuc2hhMjU2c3VtXSA9
ICJhYzA3Y2RlY2Y5OTA1MWQ5YTUyMzhiODBmMzVhZjMyY2RlYmE1YjMzNmU1NWQ5NTdiMzE4YjUw
MTM3ZTE4ZGE1IgorU1JDX1VSSVtiY3J5cHQtMC4xOS4zLnNoYTI1NnN1bV0gPSAiYTBjZDBiZDM1
YTI4ODM2ZDUyOGQyYjU4YWQ0OTliYzNjNTY0MWQ1OTM3OTQyMWIxYmU5ZWViMGMyZjJiOTEyYSIK
K1NSQ19VUklbYmNyeXB0LXBia2RmLTAuMTEuMC5zaGEyNTZzdW1dID0gIjE0NGU1NzM3MjhkYTEz
MjY4M2I5NDg4YWNkNTI4Mjc0Yzc5MGUwN2ZjMDZmZjgxZWUyOWY5ZDhmOGIxMDQxZTAiCitTUkNf
VVJJW2Jsb2NrLWJ1ZmZlci0wLjEyLjEuc2hhMjU2c3VtXSA9ICJkMmY2YzdkYmU5NWE2ZWQ2N2Fk
OWYxOGU1N2RhZjkzYTJmMDM0YzUyNGI5OWZkMmI3NmQxOGZkZmViNjY2MGFhIgorU1JDX1VSSVti
bG93ZmlzaC0wLjEwLjAuc2hhMjU2c3VtXSA9ICI2MmNlMzk0NjU1N2IzNWU3MWQxYmJlMDdlYzM4
NTA3M2NlOWVkYTA1MDQzZjk1ZGUxMzRlYjU3OGZjZjFhMjk4IgogU1JDX1VSSVtieXRlb3JkZXIt
MS41LjAuc2hhMjU2c3VtXSA9ICIxZmQwZjI1ODQxNDZmNmYyZWY0ODA4NTA1MDg4NmFjZjM1M2Jl
ZmY3MzA1ZWJkMWFlNjk1MDBlMjdjNjdmNjRiIgotU1JDX1VSSVtjZmctaWYtMS4wLjMuc2hhMjU2
c3VtXSA9ICIyZmQxMjg5YzA0YTllYThjYjIyMzAwYTQ1OWE3MmEzODVkN2M3M2QzMjU5ZTJlZDdk
Y2IyYWY2NzQ4MzhjZmE5IgotU1JDX1VSSVtjaXBoZXItMC40LjQuc2hhMjU2c3VtXSA9ICI3NzNm
M2I5YWY2NDQ0N2QyY2U5ODUwMzMwYzQ3MzUxNTAxNGFhMjM1ZTZhNzgzYjAyZGI4MWZmMzllNGEz
ZGFkIgotU1JDX1VSSVtjcHVmZWF0dXJlcy0wLjIuMTcuc2hhMjU2c3VtXSA9ICI1OWVkNTgzOGVl
YmIyNmEyYmIyZTU4ZjZkNWI1MzE2OTg5YWU5ZDA4YmFiMTBlMGU2ZDEwM2U2NTZkMWIwMjgwIgot
U1JDX1VSSVtjcnlwdG8tY29tbW9uLTAuMS42LnNoYTI1NnN1bV0gPSAiMWJmYjEyNTAyZjNmYzQ2
Y2NhMWJiNTFhYzI4ZGY5ZDYxOGQ4MTNjZGMzZDJmMjViOWZlNzc1YTM0YWYyNmJiMyIKLVNSQ19V
UklbZGlnZXN0LTAuMTAuNy5zaGEyNTZzdW1dID0gIjllZDlhMjgxZjdiYzliNzU3NmU2MTQ2OGJh
NjE1YTY2YTVjOGNmZGZmNDI0MjBhNzBhYTgyNzAxYTNiMWUyOTIiCi1TUkNfVVJJW2dlbmVyaWMt
YXJyYXktMC4xNC43LnNoYTI1NnN1bV0gPSAiODU2NDljYTUxZmQ3MjI3MmQ3ODIxYWRhZjI3NGFk
OTFjMjg4Mjc3NzEzZDljMTg4MjBkODQ5OWE3ZmY2OWU5YSIKLVNSQ19VUklbZ2V0cmFuZG9tLTAu
My4zLnNoYTI1NnN1bV0gPSAiMjYxNDVlNTYzZTU0ZjJjYWRjNDc3NTUzZjFlYzVlZTY1MGIwMDg2
MmYwYTU4YmNkMTJjYmRjNWYwZWEyZDJmNCIKK1NSQ19VUklbY2ZnLWlmLTEuMC41LnNoYTI1NnN1
bV0gPSAiNGU3NjQ4MTc1YjQ1YTlhNDg1MzZkNjc2ZjY4ZDkxODI3MDY5OTEwMmFhOGRhYjU0OTZk
ZjA2OTA0YzkxNDYwMCIKK1NSQ19VUklbY2lwaGVyLTAuNS4yLnNoYTI1NnN1bV0gPSAiZThjZjJh
MmM5M2NkNzA0ODc3YzA4NTgzNTZlZDAzNDgwZmYzMDFlZTk1MGI0M2YxY2JlNDU3M2IwODhiZmE2
YyIKK1NSQ19VUklbY21vdi0wLjUuNC5zaGEyNTZzdW1dID0gIjBjOWVhMGFjMjRiYzM5N2FiM2M5
ODU4M2EzYzliYTc0ZmE1NmIwOWE0NDQ5YmJlMTcyYjliMWRkYjAxNjAyN2EiCitTUkNfVVJJW2Nw
dWZlYXR1cmVzLTAuMy4xLnNoYTI1NnN1bV0gPSAiNWNhMjhiMGFlMzExNWI4ODQ2NjBkYjQxMThk
ODAzNzkxZmQ2NzU2YjZlODhmMzljMGYzZjc4NTkwNjBkNzU2NiIKK1NSQ19VUklbY3J5cHRvLWNv
bW1vbi0wLjIuMi5zaGEyNTZzdW1dID0gImNlNmU0Yzk2MWQ2Y2Q2YzlhODZkYjQxODM4NzQyNWU4
YmRlYWYwNWIzYzhiYzE0MTFlNmRjYTRjMjUyZjE0NTMiCitTUkNfVVJJW2N0dXRpbHMtMC40LjIu
c2hhMjU2c3VtXSA9ICI3ZDU1MTVhMzgzNDE0MWRlOWVhZmI5NzE3YWQzOWVlYTgyNDdiNTY3NGU2
MDY2YzQwNGU4YzRiMzY1ZDJhMjllIgorU1JDX1VSSVtkaWdlc3QtMC4xMS4zLnNoYTI1NnN1bV0g
PSAiZjFkZDZkYmI1ODQxOTM3OTQwNzgxODY2ZmExMjgxYTFmZjdiZDNiZjgyNzA5MTQ0MDg3OWY5
OTk0OTgzZDVjMiIKK1NSQ19VUklbZ2V0cmFuZG9tLTAuNC4zLnNoYTI1NnN1bV0gPSAiMzAwZTg4
M2Q3NTZiMmU0ZWM5NGUwMjc5MWYzOWIwNGI1MjIyNzYxMzg4NTJjZmM0MWQ5ZmI3ZTkwNDEwNjA5
OSIKIFNSQ19VUklbaGVjay0wLjUuMC5zaGEyNTZzdW1dID0gIjIzMDRlMDA5ODNmODdmZmIzOGI1
NWI0NDRiNWUzYjYwYTg4NGI1ZDMwYzBmY2E3ZDgyZmUzMzQ0OWJiZTU1ZWEiCi1TUkNfVVJJW2lu
ZG9jLTIuMC42LnNoYTI1NnN1bV0gPSAiZjRjNzI0NWEwODUwNDk1NTYwNTY3MGRiZjE0MWZjZWFi
OTc1ZjE1Y2EyMTU3MDY5NmFlYmU5ZDJlNzE1NzZiZCIKLVNSQ19VUklbaW5vdXQtMC4xLjQuc2hh
MjU2c3VtXSA9ICI4NzlmMTBlNjNjMjA2MjllY2FiYmI2NGE4MDEwMzE5NzM4YzY2YTVjZDBjMjli
MDJkNjNkMjcyYjAzNzUxZDAxIgotU1JDX1VSSVtsaWJjLTAuMi4xNzYuc2hhMjU2c3VtXSA9ICI1
OGY5MjliNGQ2NzJlYTkzN2EyM2ExYWI0OTQxNDNkOTY4MzM3YTVmNDdlNTZkMDgxNWRmMWUwODkw
ZGRmMTc0IgotU1JDX1VSSVttZW1vZmZzZXQtMC45LjEuc2hhMjU2c3VtXSA9ICI0ODgwMTZiZmFl
NDU3YjAzNmQ5OTYwOTJmNmNiNDQ4Njc3NjExY2U0NDQ5ZTk3MGNlYWY0MjY5NTIwM2YyMThhIgot
U1JDX1VSSVtvbmNlX2NlbGwtMS4yMS4zLnNoYTI1NnN1bV0gPSAiNDJmNWUxNWM5OTUzYzVlNGNj
Y2VlYjJlNzM4MmE3MTY0ODJjMzQ1MTUzMTVmN2IwMzUzMmI4YjRlODM5M2QyZCIKLVNSQ19VUklb
cGJrZGYyLTAuMTIuMi5zaGEyNTZzdW1dID0gImY4ZWQ2YTc3NjFmNzZlM2I5ZjkyZGZiMGE2MGE2
YTY0NzdjNjEwMjRiNzc1MTQ3ZmYwOTczYTAyNjUzYWJhZjIiCi1TUkNfVVJJW3BvcnRhYmxlLWF0
b21pYy0xLjExLjEuc2hhMjU2c3VtXSA9ICJmODQyNjdiMjBhMTZlYTkxOGU0M2M2YTg4NDMzYzJk
NTRmYTE0NWM5MmE4MTFiNWIwNDdjY2JlMTUzNjc0NDgzIgotU1JDX1VSSVtwcm9jLW1hY3JvMi0x
LjAuMTAxLnNoYTI1NnN1bV0gPSAiODlhZTQzZmQ4NmU0MTU4ZDZkYjUxYWQ4ZTJiODBmMzEzYWY5
Y2M3NGY1YzBlMDNjY2I4N2RlMDk5OTg3MzJkZSIKLVNSQ19VUklbcHlvMy0wLjI2LjAuc2hhMjU2
c3VtXSA9ICI3YmEwMTE3ZjQyMTIxMDFlZTY1NDQwNDRkYWU0NWFiZTEwODNkMzBjZTdiMjljNGI1
Y2JkZmEyMzU0ZTA3MzgzIgotU1JDX1VSSVtweW8zLWJ1aWxkLWNvbmZpZy0wLjI2LjAuc2hhMjU2
c3VtXSA9ICI0ZmM2ZGRhZjI0OTQ3ZDEyYTlhYTMxYWM2NTQzMWZiMWI4NTFiOGY0MzY1NDI2ZTE4
MjkwMWVhYmZiODdkZjVmIgotU1JDX1VSSVtweW8zLWZmaS0wLjI2LjAuc2hhMjU2c3VtXSA9ICIw
MjU0NzRkMzkyODczOGVmYjM4YWMzNmQ0NzQ0YTc0YTQwMGM5MDFjNzU5NjE5OWUyMGU0NWQ5OGVi
MTk0MTA1IgotU1JDX1VSSVtweW8zLW1hY3Jvcy0wLjI2LjAuc2hhMjU2c3VtXSA9ICIyZTY0ZWI0
ODlmMjJmZTFjOTU5MTFiNzdjNDRjYzQxZTdjMTlmMzA4MmZjODFjY2U5MGY2NTdjZGM0MmZmZGVk
IgotU1JDX1VSSVtweW8zLW1hY3Jvcy1iYWNrZW5kLTAuMjYuMC5zaGEyNTZzdW1dID0gIjEwMDI0
NmMwZWNmNDAwYjQ3NTM0MWI4NDU1YTkyMTMzNDQ1NjlhZjI5YTNjODQxZDI5MjcwZTUzMTAyZTBm
Y2YiCi1TUkNfVVJJW3F1b3RlLTEuMC40MC5zaGEyNTZzdW1dID0gIjE4ODVjMDM5NTcwZGMwMGRj
YjRmZjA4N2E4OWUxODVmZDU2YmFlMjM0ZGRjN2YwNTZhOTQ1YmYzNjQ2NzI0OGQiCi1TUkNfVVJJ
W3ItZWZpLTUuMy4wLnNoYTI1NnN1bV0gPSAiNjljZGIzNGMxNThjZWIyODhkZjExZTE4YjRiZDM5
ZGU5OTRmNjY1N2Q4Mzg0N2JkZmZkYmQ3ZjM0Njc1NGIwZiIKLVNSQ19VUklbc2hhMi0wLjEwLjku
c2hhMjU2c3VtXSA9ICJhNzUwN2Q4MTk3NjlkMDFhMzY1YWI3MDc3OTRhNDA4NDM5MmM4MjRmNTRh
N2E2YTc4NjJmOGMzZDA4OTJiMjgzIgorU1JDX1VSSVtoeWJyaWQtYXJyYXktMC40LjE1LnNoYTI1
NnN1bV0gPSAiMjdmODY0ZjEwZGZiNTY3MjVjZTVjZTU0NzJiYzUyMjUyYzhmOTNhNGFiODYzMjcx
MjJjZWJmNjJjNWY1OWExNyIKK1NSQ19VUklbaW5vdXQtMC4yLjUuc2hhMjU2c3VtXSA9ICIzYjVj
ZjQzNzJkMDIyMDkyNjc0YTgzYjhmZWJmNTg2NWY3YTU3M2NjMGM1YmFlYzVlNDljODc5YjZhMjA5
NzhmIgorU1JDX1VSSVtsaWJjLTAuMi4xOTEuc2hhMjU2c3VtXSA9ICI2NWNkODdjOWE2ZDYwNTM2
NTgwYjMxNmFkOTg1NzI2MTA0NzMwYTUxNTFjOTk4NDVmMjQ5MDQyOGVmOTEyNDBhIgorU1JDX1VS
SVtvbmNlX2NlbGwtMS4yMS40LnNoYTI1NnN1bV0gPSAiOWY3YzNlNGJlYjMzZjg1ZDQ1YWUzZTNh
MTc5MjE4NTcwNmM4ZTE2ZDA0MzIzOGM1OTMzMzFjYzdjZDMxM2I1MCIKK1NSQ19VUklbcGJrZGYy
LTAuMTMuMC5zaGEyNTZzdW1dID0gIjExMmQ4MmNlYjhjNWJmNTI0ZDlhZjQ4NGQ0ZTQ5NzBjOWZk
NWEwY2MxNWJhMTRhZDkzZGNjZDI4ODczYjA2MjkiCitTUkNfVVJJW3BvcnRhYmxlLWF0b21pYy0x
LjE1LjAuc2hhMjU2c3VtXSA9ICIwNWM4YjYzZThkOTYwOWRiMzg3ZjAzMjQ5MThmODFkNjhmZTI3
NzQ4ZjA4NGVmMDkyZmIzNTk1NGQwNTM5YTg1IgorU1JDX1VSSVtwcm9jLW1hY3JvMi0xLjAuMTA3
LnNoYTI1NnN1bV0gPSAiOTg1ZTdlYzliYjc0NWU2Y2U2NTM1YjU0NGQ4NGQ2Y2Q2ZjdhZDhiZDcx
MWMzOTg5MzhhZTk4M2I5MWE3NjZkOSIKK1NSQ19VUklbcHlvMy0wLjMwLjEuc2hhMjU2c3VtXSA9
ICIyMjljYTEzYjhhMTViYjBkMTQ4N2I4MWFiOTc1YmZjZDk3NTEzNDE2NDk5YTgzMTIwMTFiNjAz
NmU0MmUwZGU0IgorU1JDX1VSSVtweW8zLWJ1aWxkLWNvbmZpZy0wLjMwLjEuc2hhMjU2c3VtXSA9
ICI3MDEzMGUyYjZkZDFlZTU4OWE4Nzg4MDI2YTQyOTU2MWNhNWM0MGZhN2EyZmE3OTE0YzIyODJl
ZGRhZTI0NzAwIgorU1JDX1VSSVtweW8zLWZmaS0wLjMwLjEuc2hhMjU2c3VtXSA9ICI1ZTdmZjcz
YzU1NWMyODZkMjEyZDRjZTdlNWZiZGE4NDVhOTczYzRmNjFiZDVmMTYwZjVmMmMzYzJhMDRkMWM0
IgorU1JDX1VSSVtweW8zLW1hY3Jvcy0wLjMwLjEuc2hhMjU2c3VtXSA9ICJjNDZkMmU1ODYyYzdi
YjgyMDdlM2I2MzlmNzEzZGRhM2M0OTk5MzM0NDQ3ODQxNTRjMTFkMDEzYzVhNjkxYjYwIgorU1JD
X1VSSVtweW8zLW1hY3Jvcy1iYWNrZW5kLTAuMzAuMS5zaGEyNTZzdW1dID0gIjM4Yjg5ZjA2NmYy
YWU3MmEyYWVmNTJkMTUzN2NhMmZjZDEwNDQ0MGViZmFkZWUwNmU5N2FhOTA3MzhhMjViOWIiCitT
UkNfVVJJW3F1b3RlLTEuMC40Ny5zaGEyNTZzdW1dID0gIjFmYmY0ZGIxNDJhNDczYThkODBjMjZi
YmYxODQ1NGVkNDU4YmY4ZDI2YzgyMTljMzMxZGFlY2ZkYmQwNzkwMDEiCitTUkNfVVJJW3ItZWZp
LTYuMC4wLnNoYTI1NnN1bV0gPSAiZjhkY2M5YzdkNTJhODExNjk3ZDIxNTFjNzAxZTBkMDg5NTZm
OTJiMGUyNDEzNmNmNGNmMjdiNTdhNmEwZDliZiIKK1NSQ19VUklbc2hhMi0wLjExLjAuc2hhMjU2
c3VtXSA9ICI0NDZiYTcxNzUwOTUyNGNiM2YyMmYxN2VjYzA5NmYxMGY0ODIyZDc2YWI1YzBiOTgy
MmM1ZjljMjg0ZTgyNWY0IgogU1JDX1VSSVtzdWJ0bGUtMi42LjEuc2hhMjU2c3VtXSA9ICIxM2My
YmRkZWNjNTdiMzg0ZGVlMTg2NTIzNThmYjIzMTcyZmFjYjhhMmM1MWNjYzEwZDc0YzE1N2JkZWEz
MjkyIgotU1JDX1VSSVtzeW4tMi4wLjEwNi5zaGEyNTZzdW1dID0gImVkZTdjNDM4MDI4ZDQ0MzZk
NzExMDQ5MTY5MTBmNWJiNjExOTcyYzVjZmQ3Zjg5YjgzMDBhODE4NmU2ZmFkYTYiCi1TUkNfVVJJ
W3RhcmdldC1sZXhpY29uLTAuMTMuMy5zaGEyNTZzdW1dID0gImRmN2Y2MjU3N2MyNWUwNzgzNDY0
OWZjM2IzOWZhZmRjNTk3YzBhMzUyN2RjMWM2MDEyOTIwMWNjZmNiYWE1MGMiCi1TUkNfVVJJW3R5
cGVudW0tMS4xOC4wLnNoYTI1NnN1bV0gPSAiMWRjY2ZmZTNjZTA3YWY5Mzg2YmZkMjllODBjMGFi
MWE4MjA1YTJmYzM0ZTRiY2Q0MDM2NGRmOTAyY2ZhOGYzZiIKLVNSQ19VUklbdW5pY29kZS1pZGVu
dC0xLjAuMTkuc2hhMjU2c3VtXSA9ICJmNjNhNTQ1NDgxMjkxMTM4OTEwNTc1MTI5NDg2ZGFlYWY4
YWM1NGFlZTQzODdmZTc5MDY5MTlmNzgzMGM3ZDlkIgotU1JDX1VSSVt1bmluZGVudC0wLjIuNC5z
aGEyNTZzdW1dID0gIjcyNjRlMTA3ZjU1M2NjYWU4NzlkMjFmYmVhMWQ2NzI0YWM3ODVlOGMzYmZj
NzYyMTM3OTU5YjU4MDI4MjZlZjMiCi1TUkNfVVJJW3ZlcnNpb25fY2hlY2stMC45LjUuc2hhMjU2
c3VtXSA9ICIwYjkyOGYzM2Q5NzVmYzZhZDlmODZjOGYyODM4NTNhZDI2YmRkNWIxMGI3ZjE1NDJh
YTJmYTE1ZTIyODkxMDVhIgotU1JDX1VSSVt3YXNpLTAuMTQuNyt3YXNpLTAuMi40LnNoYTI1NnN1
bV0gPSAiODgzNDc4ZGUyMDM2N2UyMjRjMDA5MGFmOWNmNWY5ZmE4NWJlZDYzYTk1YzFhYmYzYWZj
NWMwODNlYmMwNmU4YyIKLVNSQ19VUklbd2FzaXAyLTEuMC4xK3dhc2ktMC4yLjQuc2hhMjU2c3Vt
XSA9ICIwNTYyNDI4NDIyYzYzNzczZGFkMmMzNDVhMTg4MjI2M2JiZjRkNjVjZjNmNDJlOTA5MjFm
Nzg3ZWY1YWQ1OGU3IgotU1JDX1VSSVt3aXQtYmluZGdlbi0wLjQ2LjAuc2hhMjU2c3VtXSA9ICJm
MTdhODU4ODNkNGU2ZDAwZThhOTdjNTg2ZGU3NjRkYWJjYzA2MTMzZjdmMWQ1NWRjZTVjZGMwNzBh
ZDdmZTU5IgotU1JDX1VSSVt6ZXJvaXplLTEuOC4xLnNoYTI1NnN1bV0gPSAiY2VkMzY3OGEyODc5
YjMwMzA2ZDMyM2Y0NTQyNjI2Njk3YTQ2NGE5N2MwYTA3YzlhZWJmN2ViY2E2NWNkNGRkZSIKK1NS
Q19VUklbc3luLTMuMC45LnNoYTI1NnN1bV0gPSAiZDc4YzhkZWU0YzdiZjBlMTQ2NzMwOTcyNTZm
ZWQ2MTQyY2U5ZDNiODVhNDA4MTg5ZDA3NDgyNDQyMTQ1ODIzYiIKK1NSQ19VUklbdGFyZ2V0LWxl
eGljb24tMC4xMy41LnNoYTI1NnN1bV0gPSAiYWRiNjkzNWE2ZjVjMjAxNzBlZWNlYjFhMzgzNWE0
OWUxMmUxOWQ3OTJmNmRkMzQ0Y2NjNzZhOTg1Y2E1YTZjYSIKK1NSQ19VUklbdHlwZW51bS0xLjIw
LjEuc2hhMjU2c3VtXSA9ICJiNmY1ZTg3MGJlNmMzYjM3MWI3N2ZlMGVlMGJhZmI4NTlmYTQ5NjRi
NDQwNGMyN2RlMWQzODAwNDNjNGRkYTIwIgorU1JDX1VSSVt1bmljb2RlLWlkZW50LTEuMC4yNy5z
aGEyNTZzdW1dID0gImEyYzc1NGQ2YzMzNzk1YTFjMzI0NzI3NDI4ZTVhN2RlZGI1YjA2MTk1Zjk4
OTBiZGJjYmE3NjBkM2UyNDY1NjMiCitTUkNfVVJJW3plcm9pemUtMS45LjEuc2hhMjU2c3VtXSA9
ICJlMTMwODQzOTJjNWU0YmMzNzE5MDNlMjkzNWE1ZWFlZWQyNDkwNWE3NTExMzU2Yjg4MzgzNWUx
OGE3OGY2ODc5IgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRo
b24zLWJjcnlwdF81LjAuMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My1iY3J5cHRfNS4xLjAuYmIKc2ltaWxhcml0eSBpbmRleCA4NyUKcmVuYW1lIGZyb20gbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWJjcnlwdF81LjAuMC5iYgpyZW5hbWUgdG8g
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWJjcnlwdF81LjEuMC5iYgppbmRl
eCA1MWI3ZWRlZjhjLi5lYTdkYjVhMjgxIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtYmNyeXB0XzUuMC4wLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0
b29scy9weXRob24vcHl0aG9uMy1iY3J5cHRfNS4xLjAuYmIKQEAgLTYsNyArNiw3IEBAIEhPTUVQ
QUdFID0gImh0dHBzOi8vcHlwaS5vcmcvcHJvamVjdC9iY3J5cHQvIgogREVQRU5EUyArPSAicHl0
aG9uMy1jZmZpLW5hdGl2ZSBweXRob24zLXdoZWVsLW5hdGl2ZSIKIExERkxBR1MgKz0gIiR7QGJi
LnV0aWxzLmNvbnRhaW5zKCdESVNUUk9fRkVBVFVSRVMnLCAncHRlc3QnLCAnLWZ1c2UtbGQ9YmZk
JywgJycsIGQpfSIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gImY3NDhmN2MyZDZmZDM3NWNjOTNk
M2ZiYTdlZjRhOWUzYTA5MjQyMWI4ZGJmMzRkOGQ0ZGMwNmJlOTQ5MmRmZGQiCitTUkNfVVJJW3No
YTI1NnN1bV0gPSAiMmFmNjYzMzgxZDVmODg0NmIwNWIwNWIzNzVlYzZmODZmNmQ0ODM5OTBmNGI5
MDJlOTVjZjI4N2VkODZhOGU3NyIKIAogaW5oZXJpdCBweXBpIHB5dGhvbl9zZXR1cHRvb2xzM19y
dXN0IGNhcmdvLXVwZGF0ZS1yZWNpcGUtY3JhdGVzIHB0ZXN0LXB5dGhvbi1weXRlc3QKIAotLSAK
Mi40Ny4xCgo=

--===============0270559889972932278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-bcrypt: SRC_URI changed from "https://files.pythonhosted.org/packages/source/b/bcrypt/bcrypt-5.0.0.tar.gz crate://crates.io/autocfg/1.5.0 crate://crates.io/base64/0.22.1 crate://crates.io/bcrypt/0.17.1 crate://crates.io/bcrypt-pbkdf/0.10.0 crate://crates.io/block-buffer/0.10.4 crate://crates.io/blowfish/0.9.1 crate://crates.io/byteorder/1.5.0 crate://crates.io/cfg-if/1.0.3 crate://crates.io/cipher/0.4.4 crate://crates.io/cpufeatures/0.2.17 crate://crates.io/crypto-common/0.1.6 crate://crates.io/digest/0.10.7 crate://crates.io/generic-array/0.14.7 crate://crates.io/getrandom/0.3.3 crate://crates.io/heck/0.5.0 crate://crates.io/indoc/2.0.6 crate://crates.io/inout/0.1.4 crate://crates.io/libc/0.2.176 crate://crates.io/memoffset/0.9.1 crate://crates.io/once_cell/1.21.3 crate://crates.io/pbkdf2/0.12.2 crate://crates.io/portable-atomic/1.11.1 crate://crates.io/proc-macro2/1.0.101 crate://crates.io/pyo3/0.26.0 crate://crates.io/pyo3-build-config/0.26.0 
 crate://crates.io/pyo3-ffi/0.26.0 crate://crates.io/pyo3-macros/0.26.0 crate://crates.io/pyo3-macros-backend/0.26.0 crate://crates.io/quote/1.0.40 crate://crates.io/r-efi/5.3.0 crate://crates.io/sha2/0.10.9 crate://crates.io/subtle/2.6.1 crate://crates.io/syn/2.0.106 crate://crates.io/target-lexicon/0.13.3 crate://crates.io/typenum/1.18.0 crate://crates.io/unicode-ident/1.0.19 crate://crates.io/unindent/0.2.4 crate://crates.io/version_check/0.9.5 crate://crates.io/wasi/0.14.7+wasi-0.2.4 crate://crates.io/wasip2/1.0.1+wasi-0.2.4 crate://crates.io/wit-bindgen/0.46.0 crate://crates.io/zeroize/1.8.1" to "https://files.pythonhosted.org/packages/source/b/bcrypt/bcrypt-5.1.0.tar.gz crate://crates.io/base64/0.23.1 crate://crates.io/bcrypt/0.19.3 crate://crates.io/bcrypt-pbkdf/0.11.0 crate://crates.io/block-buffer/0.12.1 crate://crates.io/blowfish/0.10.0 crate://crates.io/byteorder/1.5.0 crate://crates.io/cfg-if/1.0.5 crate://crates.io/cipher/0.5.2 crate://crates.io/cmov/0.5.4 crate://crates
 .io/cpufeatures/0.3.1 crate://crates.io/crypto-common/0.2.2 crate://crates.io/ctutils/0.4.2 crate://crates.io/digest/0.11.3 crate://crates.io/getrandom/0.4.3 crate://crates.io/heck/0.5.0 crate://crates.io/hybrid-array/0.4.15 crate://crates.io/inout/0.2.5 crate://crates.io/libc/0.2.191 crate://crates.io/once_cell/1.21.4 crate://crates.io/pbkdf2/0.13.0 crate://crates.io/portable-atomic/1.15.0 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.47 crate://crates.io/r-efi/6.0.0 crate://crates.io/sha2/0.11.0 crate://crates.io/subtle/2.6.1 crate://crates.io/syn/3.0.9 crate://crates.io/target-lexicon/0.13.5 crate://crates.io/typenum/1.20.1 crate://crates.io/unicode-ident/1.0.27 crate://crates.io/zeroize/1.9.1"
packages/x86-64-v3-poky-linux/python3-bcrypt: PV changed from "5.0.0" to "5.1.0"
packages/x86-64-v3-poky-linux/python3-bcrypt: PKGV changed from 5.0.0 [default] to 5.1.0 [default]
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-dbg: PV changed from "5.0.0" to "5.1.0"
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-dbg: PKGSIZE changed from 183024 to 176480 (-4%)
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-dbg: PKGV changed from 5.0.0 [default] to 5.1.0 [default]
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-dev: PV changed from "5.0.0" to "5.1.0"
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-dev: PKGV changed from 5.0.0 [default] to 5.1.0 [default]
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-doc: PV changed from "5.0.0" to "5.1.0"
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-doc: PKGV changed from 5.0.0 [default] to 5.1.0 [default]
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-locale: PV changed from "5.0.0" to "5.1.0"
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-locale: PKGV changed from 5.0.0 [default] to 5.1.0 [default]
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-ptest: PV changed from "5.0.0" to "5.1.0"
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-ptest: PKGV changed from 5.0.0 [default] to 5.1.0 [default]
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-src: PV changed from "5.0.0" to "5.1.0"
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-src: PKGV changed from 5.0.0 [default] to 5.1.0 [default]
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-staticdev: PV changed from "5.0.0" to "5.1.0"
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt-staticdev: PKGV changed from 5.0.0 [default] to 5.1.0 [default]
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt: PV changed from "5.0.0" to "5.1.0"
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt: PKGSIZE changed from 511820 to 503739 (-2%)
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt: FILELIST: directory renamed /usr/lib/python3.15/site-packages/bcrypt-5.0.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/bcrypt-5.1.0.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/bcrypt-5.0.0.dist-info -> /usr/lib/python3.15/site-packages/bcrypt-5.1.0.dist-info
packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt: PKGV changed from 5.0.0 [default] to 5.1.0 [default]
Changes to packages/x86-64-v3-poky-linux/python3-bcrypt (sysroot):
  /usr/lib/python3.15/site-packages/bcrypt-5.0.0.dist-info moved to /usr/lib/python3.15/site-packages/bcrypt-5.1.0.dist-info

--===============0270559889972932278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-bcrypt/python3-bcrypt: FILELIST: directory renamed /usr/lib/python3.15/site-packages/bcrypt-5.0.0.dist-info -> /usr/lib/python3.15/site-packages/bcrypt-5.1.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/bcrypt-5.0.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/bcrypt-5.1.0.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-bcrypt (sysroot):
  /usr/lib/python3.15/site-packages/bcrypt-5.0.0.dist-info moved to /usr/lib/python3.15/site-packages/bcrypt-5.1.0.dist-info

--===============0270559889972932278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-bcrypt-changelog.txt"

Changelog
=========

5.1.0
-----

5.0.0
-----

4.3.0
-----

4.2.1
-----

4.2.0
-----

4.1.3
-----

4.1.2
-----

4.1.1
-----

4.1.0
-----

4.0.1
-----

4.0.0
-----

3.2.2
-----

3.2.1
-----

3.2.0
-----

3.1.7
-----

3.1.6
-----

3.1.5
-----

3.1.4
-----

3.1.3
-----

3.1.2
-----

3.1.1
-----

3.1.0
-----

3.0.0
-----

2.0.0
-----

--===============0270559889972932278==--
