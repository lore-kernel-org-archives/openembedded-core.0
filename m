Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3068.1796407249010847994
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Nmk9rzJA;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=HmGYLIIC;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a2423746c9-64a1d66b-6352-42ba-a8ba-ba05c2b580b2-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407248;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=7NsTB70m2hgGht7BKAxc0qkvD7Fy2NfgdXaYa3jeRH4=;
	b=Nmk9rzJAWEL88ms/t2ZIfWagWZQGedsNi31EdG6HqQcAOpKQboGxgdL9Gz7Myv61
	YnoO/MIMpEUBm8qDNPQjxcTkzQth5RUiCpw7Qt8sZPsoa2WyXHPNc43S12PvFV/vVUi
	mdtP72vEb/CTwPROUaVjibL3DwZ0W+YshePbVLdc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407248;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=7NsTB70m2hgGht7BKAxc0qkvD7Fy2NfgdXaYa3jeRH4=;
	b=HmGYLIICKSnIPFYupV7FPKHX1Ohi4soCwnFwNBPFAFBmJSZ5TeHUdmx4g6Dsc32I
	vT4WVPr75/PZuR2FoxakN/t6nU3wLAro9u1tuvQMmGLWuD6WmM7cgN5DtlCL6VfTEx3
	AJ8A19J2T0VEvkAi/dtz64p5z7hf5IpwutOmXu9Y=
Content-Type: multipart/mixed; boundary="===============0076552823373246564=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Marta Rybczynska <marta.rybczynska@ygreky.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-uritools: upgrading to 7.0.1 SUCCEEDED
Message-ID: <010101a2423746c9-64a1d66b-6352-42ba-a8ba-ba05c2b580b2-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:48 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252059

--===============0076552823373246564==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-uritools* to *7.0.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-uritools-upgrade-7.0.0-7.0.1.patch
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
From 0d570dca53f59bce84e9c7ea7a6ea0c1b8fd69a5 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 14:49:47 +0000
Subject: [PATCH] python3-uritools: upgrade 7.0.0 -> 7.0.1

v7.0.1 (2026-11-19)
===================

- Remove percent-encoded dot-segments in ``SplitResult.getpath()``.
- Minor performance improvements.
- Update build environment.

- Add URI classification methods and functions.
  objects from ``SplitResult.gethost()`` instead.
- Add ``SplitResult.getquerylist()`` and
  ``SplitResult.getquerydict()``.
---
 .../{python3-uritools_7.0.0.bb => python3-uritools_7.0.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-uritools_7.0.0.bb => python3-uritools_7.0.1.bb} (79%)

diff --git a/meta/recipes-devtools/python/python3-uritools_7.0.0.bb b/meta/recipes-devtools/python/python3-uritools_7.0.1.bb
similarity index 79%
rename from meta/recipes-devtools/python/python3-uritools_7.0.0.bb
rename to meta/recipes-devtools/python/python3-uritools_7.0.1.bb
index a19949c721..bbec6607a3 100644
--- a/meta/recipes-devtools/python/python3-uritools_7.0.0.bb
+++ b/meta/recipes-devtools/python/python3-uritools_7.0.1.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/tkem/uritools/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=079933dfba36eb60b5e3512ca0ab61ae"
 
-SRC_URI[sha256sum] = "110b773e3f8fbaebcdcbe1377d04e418b1985adf69deeca4ed569f3e328cbf48"
+SRC_URI[sha256sum] = "abf09f899b925fad05407d7f39061318c6be62cce065db727a024daadf96eebf"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-- 
2.47.1


--===============0076552823373246564==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-uritools-upgrade-7.0.0-7.0.1.patch"

RnJvbSAwZDU3MGRjYTUzZjU5YmNlODRlOWM3ZWE3YTZlYTBjMWI4ZmQ2OWE1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNDo0OTo0NyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtdXJpdG9vbHM6IHVwZ3JhZGUgNy4wLjAgLT4gNy4wLjEKCnY3LjAuMSAoMjAyNi0xMS0x
OSkKPT09PT09PT09PT09PT09PT09PQoKLSBSZW1vdmUgcGVyY2VudC1lbmNvZGVkIGRvdC1zZWdt
ZW50cyBpbiBgYFNwbGl0UmVzdWx0LmdldHBhdGgoKWBgLgotIE1pbm9yIHBlcmZvcm1hbmNlIGlt
cHJvdmVtZW50cy4KLSBVcGRhdGUgYnVpbGQgZW52aXJvbm1lbnQuCgotIEFkZCBVUkkgY2xhc3Np
ZmljYXRpb24gbWV0aG9kcyBhbmQgZnVuY3Rpb25zLgogIG9iamVjdHMgZnJvbSBgYFNwbGl0UmVz
dWx0LmdldGhvc3QoKWBgIGluc3RlYWQuCi0gQWRkIGBgU3BsaXRSZXN1bHQuZ2V0cXVlcnlsaXN0
KClgYCBhbmQKICBgYFNwbGl0UmVzdWx0LmdldHF1ZXJ5ZGljdCgpYGAuCi0tLQogLi4uL3tweXRo
b24zLXVyaXRvb2xzXzcuMC4wLmJiID0+IHB5dGhvbjMtdXJpdG9vbHNfNy4wLjEuYmJ9ICAgIHwg
MiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5h
bWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy11cml0b29sc183LjAuMC5i
YiA9PiBweXRob24zLXVyaXRvb2xzXzcuMC4xLmJifSAoNzklKQoKZGlmZiAtLWdpdCBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11cml0b29sc183LjAuMC5iYiBiL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11cml0b29sc183LjAuMS5iYgpzaW1pbGFy
aXR5IGluZGV4IDc5JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMtdXJpdG9vbHNfNy4wLjAuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9w
eXRob24vcHl0aG9uMy11cml0b29sc183LjAuMS5iYgppbmRleCBhMTk5NDljNzIxLi5iYmVjNjYw
N2EzIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXJp
dG9vbHNfNy4wLjAuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LXVyaXRvb2xzXzcuMC4xLmJiCkBAIC00LDcgKzQsNyBAQCBIT01FUEFHRSA9ICJodHRwczovL2dp
dGh1Yi5jb20vdGtlbS91cml0b29scy8iCiBMSUNFTlNFID0gIk1JVCIKIExJQ19GSUxFU19DSEtT
VU0gPSAiZmlsZTovL0xJQ0VOU0U7bWQ1PTA3OTkzM2RmYmEzNmViNjBiNWUzNTEyY2EwYWI2MWFl
IgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiMTEwYjc3M2UzZjhmYmFlYmNkY2JlMTM3N2QwNGU0
MThiMTk4NWFkZjY5ZGVlY2E0ZWQ1NjlmM2UzMjhjYmY0OCIKK1NSQ19VUklbc2hhMjU2c3VtXSA9
ICJhYmYwOWY4OTliOTI1ZmFkMDU0MDdkN2YzOTA2MTMxOGM2YmU2MmNjZTA2NWRiNzI3YTAyNGRh
YWRmOTZlZWJmIgogCiBpbmhlcml0IHB5cGkgcHl0aG9uX3NldHVwdG9vbHNfYnVpbGRfbWV0YSBw
dGVzdC1weXRob24tcHl0ZXN0CiAKLS0gCjIuNDcuMQoK

--===============0076552823373246564==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-uritools: PKGV changed from 7.0.0 [default] to 7.0.1 [default]
packages/x86-64-v3-poky-linux/python3-uritools: SRC_URI changed from "https://files.pythonhosted.org/packages/source/u/uritools/uritools-7.0.0.tar.gz" to "https://files.pythonhosted.org/packages/source/u/uritools/uritools-7.0.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-uritools: PV changed from "7.0.0" to "7.0.1"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dbg: PKGV changed from 7.0.0 [default] to 7.0.1 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dbg: PV changed from "7.0.0" to "7.0.1"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dev: PKGV changed from 7.0.0 [default] to 7.0.1 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dev: PV changed from "7.0.0" to "7.0.1"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-doc: PKGV changed from 7.0.0 [default] to 7.0.1 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-doc: PV changed from "7.0.0" to "7.0.1"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-locale: PKGV changed from 7.0.0 [default] to 7.0.1 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-locale: PV changed from "7.0.0" to "7.0.1"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PKGV changed from 7.0.0 [default] to 7.0.1 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PV changed from "7.0.0" to "7.0.1"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PKGSIZE changed from 58857 to 59293 (+1%)
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-src: PKGV changed from 7.0.0 [default] to 7.0.1 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-src: PV changed from "7.0.0" to "7.0.1"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-staticdev: PKGV changed from 7.0.0 [default] to 7.0.1 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-staticdev: PV changed from "7.0.0" to "7.0.1"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PKGV changed from 7.0.0 [default] to 7.0.1 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info -> /usr/lib/python3.15/site-packages/uritools-7.0.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/uritools-7.0.1.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PV changed from "7.0.0" to "7.0.1"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PKGSIZE changed from 76377 to 79163 (+4%)
Changes to packages/x86-64-v3-poky-linux/python3-uritools (sysroot):
  /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info moved to /usr/lib/python3.15/site-packages/uritools-7.0.1.dist-info

--===============0076552823373246564==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info -> /usr/lib/python3.15/site-packages/uritools-7.0.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/uritools-7.0.1.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-uritools (sysroot):
  /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info moved to /usr/lib/python3.15/site-packages/uritools-7.0.1.dist-info

--===============0076552823373246564==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-uritools-changelog.txt"

v7.0.1 (2026-11-19)
===================

- Remove percent-encoded dot-segments in ``SplitResult.getpath()``.
- Minor performance improvements.
- Update build environment.

- Add URI classification methods and functions.
  objects from ``SplitResult.gethost()`` instead.
- Add ``SplitResult.getquerylist()`` and
  ``SplitResult.getquerydict()``.

--===============0076552823373246564==--
