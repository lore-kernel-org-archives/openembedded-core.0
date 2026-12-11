Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6474.1796970920432212546
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 22:35:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Ep5AmE/s;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=3Xkdf6rB;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a263d0369c-5bb6725b-a46f-4163-9cfe-78c7f2c2a176-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796970919;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=j5TdFQuZYkoY69sG5jdMFh/U1YEbw3KBmiUOTKpFDPI=;
	b=Ep5AmE/sael/hdrVWdcxOoWDkvSYu+19qjr2mElNWs9tStFFgml+fXQvmCmlnAYd
	OP4I/xcbI6QWMnJPiXY/9Dg7bhQdez4hBApOwPuLnKyhrlCJ5vrBBhs2z7YuCQksdhm
	4RyqaDNaa2Qmj1pNMT+uaMfCZ3krSzYaIoiIbGMI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796970919;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=j5TdFQuZYkoY69sG5jdMFh/U1YEbw3KBmiUOTKpFDPI=;
	b=3Xkdf6rB1m1PvGb5ZESy4059uJWSR8n3A8RzlLmruEgN5hhwtyePJbcP5iTGzlnX
	LymT+9+Bf9NnQ5RaSsYyWaKrSLUCeaInqyQ8i0Eq0lnDpgjAM2ED3cUbQfwv8SrHIzj
	4bdNJa5VaLBcMm4WdCRjkB3vQKbITIxbzkYM0tPg=
Content-Type: multipart/mixed; boundary="===============4307212206991767105=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-hypothesis: upgrading to 6.170.44 SUCCEEDED
Message-ID: <010101a263d0369c-5bb6725b-a46f-4163-9cfe-78c7f2c2a176-000000@us-west-2.amazonses.com>
Date: Fri, 11 Dec 2026 06:35:19 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:35:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252590

--===============4307212206991767105==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-hypothesis* to *6.170.44* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-hypothesis-upgrade-6.170.33-6.170.44.patch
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
From 31c3e820310912ee40fcb59a5f4ea2d8a305f77c Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 11 Dec 2026 05:38:25 +0000
Subject: [PATCH] python3-hypothesis: upgrade 6.170.33 -> 6.170.44

---
 ...n3-hypothesis_6.170.33.bb => python3-hypothesis_6.170.44.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-hypothesis_6.170.33.bb => python3-hypothesis_6.170.44.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb b/meta/recipes-devtools/python/python3-hypothesis_6.170.44.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb
rename to meta/recipes-devtools/python/python3-hypothesis_6.170.44.bb
index 3c2a6ea508..0a298230b7 100644
--- a/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb
+++ b/meta/recipes-devtools/python/python3-hypothesis_6.170.44.bb
@@ -16,7 +16,7 @@ SRC_URI += " \
     file://test_rle.py \
     "
 
-SRC_URI[sha256sum] = "43c6d93ee12c52099c6399a23dae37be418994fd1dac4549dc53929924ec42da"
+SRC_URI[sha256sum] = "6c15e55e54e3fd9199fd68ecb83b19fab5ce962b31e637f0f2f3d27f0b26ffda"
 
 RDEPENDS:${PN} += " \
     python3-attrs \
-- 
2.47.1


--===============4307212206991767105==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-hypothesis: SRC_URI changed from "https://files.pythonhosted.org/packages/source/h/hypothesis/hypothesis-6.170.33.tar.gz crate://crates.io/cfg-if/1.0.4 crate://crates.io/crunchy/0.2.4 crate://crates.io/getrandom/0.3.4 crate://crates.io/half/2.7.1 crate://crates.io/heck/0.5.0 crate://crates.io/libc/0.2.186 crate://crates.io/once_cell/1.21.4 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/ppv-lite86/0.2.21 crate://crates.io/proc-macro2/1.0.106 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.46 crate://crates.io/r-efi/5.3.0 crate://crates.io/rand/0.9.4 crate://crates.io/rand_chacha/0.9.0 crate://crates.io/rand_core/0.9.5 crate://crates.io/syn/2.0.118 crate://crates.io/syn/3.0.9 crate://crates.io/target-lexicon/0.13.5 crate://crates.io/unicode-ident/1.0.24 crate://crates.io
 /wasip2/1.0.4+wasi-0.2.12 crate://crates.io/wit-bindgen/0.57.1 crate://crates.io/zerocopy/0.8.53 crate://crates.io/zerocopy-derive/0.8.53 file://test_binary_search.py file://test_rle.py" to "https://files.pythonhosted.org/packages/source/h/hypothesis/hypothesis-6.170.44.tar.gz crate://crates.io/cfg-if/1.0.4 crate://crates.io/crunchy/0.2.4 crate://crates.io/getrandom/0.3.4 crate://crates.io/half/2.7.1 crate://crates.io/heck/0.5.0 crate://crates.io/libc/0.2.186 crate://crates.io/once_cell/1.21.4 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/ppv-lite86/0.2.21 crate://crates.io/proc-macro2/1.0.106 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.46 crate://crates.io/r-efi/5.3.0 crate://crates.io/rand/0.9.4 crate://crates.io/rand_chacha/0.9.0 crate://crates.io/rand_core/0.9.5 crate://crates.io/syn/2.0.118 crat
 e://crates.io/syn/3.0.9 crate://crates.io/target-lexicon/0.13.5 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/wasip2/1.0.4+wasi-0.2.12 crate://crates.io/wit-bindgen/0.57.1 crate://crates.io/zerocopy/0.8.53 crate://crates.io/zerocopy-derive/0.8.53 file://test_binary_search.py file://test_rle.py"
packages/x86-64-v3-poky-linux/python3-hypothesis: PKGV changed from 6.170.33 [default] to 6.170.44 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis: PV changed from "6.170.33" to "6.170.44"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dbg: PKGV changed from 6.170.33 [default] to 6.170.44 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dbg: PV changed from "6.170.33" to "6.170.44"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dev: PKGV changed from 6.170.33 [default] to 6.170.44 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dev: PV changed from "6.170.33" to "6.170.44"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-doc: PKGV changed from 6.170.33 [default] to 6.170.44 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-doc: PV changed from "6.170.33" to "6.170.44"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-locale: PKGV changed from 6.170.33 [default] to 6.170.44 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-locale: PV changed from "6.170.33" to "6.170.44"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-ptest: PKGV changed from 6.170.33 [default] to 6.170.44 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-ptest: PV changed from "6.170.33" to "6.170.44"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-src: PKGV changed from 6.170.33 [default] to 6.170.44 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-src: PV changed from "6.170.33" to "6.170.44"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-staticdev: PKGV changed from 6.170.33 [default] to 6.170.44 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-staticdev: PV changed from "6.170.33" to "6.170.44"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PKGSIZE changed from 4741627 to 4798150 (+1%)
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: FILELIST: directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/licenses -> /usr/lib/python3.15/site-packages/hypothesis-6.170.44.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info -> /usr/lib/python3.15/site-packages/hypothesis-6.170.44.dist-info, added "/usr/lib/python3.15/site-packages/hypothesis/internal/invertstring.py /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/invertstring.cpython-315.pyc"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PKGV changed from 6.170.33 [default] to 6.170.44 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PV changed from "6.170.33" to "6.170.44"
Changes to packages/x86-64-v3-poky-linux/python3-hypothesis (sysroot):
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info moved to /usr/lib/python3.15/site-packages/hypothesis-6.170.44.dist-info
  /usr/lib/python3.15/site-packages/hypothesis/internal/invertstring.py was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/invertstring.cpython-315.pyc was added

--===============4307212206991767105==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-hypothesis-upgrade-6.170.33-6.170.44.patch"

RnJvbSAzMWMzZTgyMDMxMDkxMmVlNDBmY2I1OWE1ZjRlYTJkOGEzMDVmNzdjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTEgRGVjIDIwMjYgMDU6Mzg6MjUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLWh5cG90aGVzaXM6IHVwZ3JhZGUgNi4xNzAuMzMgLT4gNi4xNzAuNDQKCi0tLQogLi4u
bjMtaHlwb3RoZXNpc182LjE3MC4zMy5iYiA9PiBweXRob24zLWh5cG90aGVzaXNfNi4xNzAuNDQu
YmJ9IHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0p
CiByZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy1oeXBvdGhlc2lz
XzYuMTcwLjMzLmJiID0+IHB5dGhvbjMtaHlwb3RoZXNpc182LjE3MC40NC5iYn0gKDkxJSkKCmRp
ZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaHlwb3RoZXNp
c182LjE3MC4zMy5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1oeXBv
dGhlc2lzXzYuMTcwLjQ0LmJiCnNpbWlsYXJpdHkgaW5kZXggOTElCnJlbmFtZSBmcm9tIG1ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1oeXBvdGhlc2lzXzYuMTcwLjMzLmJiCnJl
bmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaHlwb3RoZXNpc182
LjE3MC40NC5iYgppbmRleCAzYzJhNmVhNTA4Li4wYTI5ODIzMGI3IDEwMDY0NAotLS0gYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaHlwb3RoZXNpc182LjE3MC4zMy5iYgor
KysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaHlwb3RoZXNpc182LjE3
MC40NC5iYgpAQCAtMTYsNyArMTYsNyBAQCBTUkNfVVJJICs9ICIgXAogICAgIGZpbGU6Ly90ZXN0
X3JsZS5weSBcCiAgICAgIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiNDNjNmQ5M2VlMTJjNTIw
OTljNjM5OWEyM2RhZTM3YmU0MTg5OTRmZDFkYWM0NTQ5ZGM1MzkyOTkyNGVjNDJkYSIKK1NSQ19V
Uklbc2hhMjU2c3VtXSA9ICI2YzE1ZTU1ZTU0ZTNmZDkxOTlmZDY4ZWNiODNiMTlmYWI1Y2U5NjJi
MzFlNjM3ZjBmMmYzZDI3ZjBiMjZmZmRhIgogCiBSREVQRU5EUzoke1BOfSArPSAiIFwKICAgICBw
eXRob24zLWF0dHJzIFwKLS0gCjIuNDcuMQoK

--===============4307212206991767105==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: FILELIST: directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/licenses -> /usr/lib/python3.15/site-packages/hypothesis-6.170.44.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info -> /usr/lib/python3.15/site-packages/hypothesis-6.170.44.dist-info, added "/usr/lib/python3.15/site-packages/hypothesis/internal/invertstring.py /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/invertstring.cpython-315.pyc"
Changes to packages/x86-64-v3-poky-linux/python3-hypothesis (sysroot):
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info moved to /usr/lib/python3.15/site-packages/hypothesis-6.170.44.dist-info
  /usr/lib/python3.15/site-packages/hypothesis/internal/invertstring.py was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/invertstring.cpython-315.pyc was added

--===============4307212206991767105==--
