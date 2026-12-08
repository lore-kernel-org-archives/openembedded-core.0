Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6560.1796711195277408269
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:26:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=WiVCJX04;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=uZGtz4FW;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a254551ed1-cf2d0b1c-49ed-4688-8286-2d84b6e143b0-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796711194;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=A/siY0dkhvUY3e5TqLNdkNH8MkroknBnitU2vOfQoaI=;
	b=WiVCJX04TKebMWD9E4OxzCRn0KwdR3jnzb/nonXP592+sVe7K/2mGWtygjxK6PCo
	OQZfMS0uVMd/WbsvDW3L+KeU8zmcFC6vs204ubl+pTkJM7UOswguoywPRdrdWrjxLTn
	/8rQ+Evy2/kBOF7a5p4IQt2orAWfozYPF5VbsuJk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796711194;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=A/siY0dkhvUY3e5TqLNdkNH8MkroknBnitU2vOfQoaI=;
	b=uZGtz4FW3EDwdvH/iOpLtS+M3eysX3n8Fa3n9HQyXSt2m3CRXTo/n0d59fIxqfy9
	AsnQfoBk9mkdUX1OwLuXytM9ECKmFxVWDr0SJoHFEE0fy7CWvGbGljOv1OJFtKzJVqP
	NnkCUWNEI+kYNTh4ghxEEy63Ynw3/wRc+ME3Acdc=
Content-Type: multipart/mixed; boundary="===============7813036322210454045=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Marta Rybczynska <marta.rybczynska@ygreky.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-uritools: upgrading to 7.0.2 SUCCEEDED
Message-ID: <010101a254551ed1-cf2d0b1c-49ed-4688-8286-2d84b6e143b0-000000@us-west-2.amazonses.com>
Date: Tue, 8 Dec 2026 06:26:34 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.08-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 06:26:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252230

--===============7813036322210454045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-uritools* to *7.0.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-uritools-upgrade-7.0.0-7.0.2.patch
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
From 741fec870190e330e8fc0090ed804cc0396542a2 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 8 Dec 2026 05:25:00 +0000
Subject: [PATCH] python3-uritools: upgrade 7.0.0 -> 7.0.2

v7.0.2 (2026-12-06)
===================

- Raise ``TypeError`` instead of leaking ``AttributeError`` on a wrong
  type in ``uridecode()``, ``uridefrag()``, ``urijoin()`` and
  ``SplitResult.getquerylist()``.

- Encode ``=`` in query parameter names in ``uricompose()``.
- Various type stub, documentation, code and test improvements.
- Update build environment.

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
 .../{python3-uritools_7.0.0.bb => python3-uritools_7.0.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-uritools_7.0.0.bb => python3-uritools_7.0.2.bb} (79%)

diff --git a/meta/recipes-devtools/python/python3-uritools_7.0.0.bb b/meta/recipes-devtools/python/python3-uritools_7.0.2.bb
similarity index 79%
rename from meta/recipes-devtools/python/python3-uritools_7.0.0.bb
rename to meta/recipes-devtools/python/python3-uritools_7.0.2.bb
index a19949c721..1fbcf28de8 100644
--- a/meta/recipes-devtools/python/python3-uritools_7.0.0.bb
+++ b/meta/recipes-devtools/python/python3-uritools_7.0.2.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/tkem/uritools/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=079933dfba36eb60b5e3512ca0ab61ae"
 
-SRC_URI[sha256sum] = "110b773e3f8fbaebcdcbe1377d04e418b1985adf69deeca4ed569f3e328cbf48"
+SRC_URI[sha256sum] = "ca863bd6e5182238cb300bd2760be2d3b14216b7dec6bdd212ab668e957b09f1"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-- 
2.47.1


--===============7813036322210454045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PKGSIZE changed from 58857 to 69123 (+17%)
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info -> /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info, directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-uritools (sysroot):
  /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info moved to /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info

--===============7813036322210454045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-uritools: SRC_URI changed from "https://files.pythonhosted.org/packages/source/u/uritools/uritools-7.0.0.tar.gz" to "https://files.pythonhosted.org/packages/source/u/uritools/uritools-7.0.2.tar.gz"
packages/x86-64-v3-poky-linux/python3-uritools: PV changed from "7.0.0" to "7.0.2"
packages/x86-64-v3-poky-linux/python3-uritools: PKGV changed from 7.0.0 [default] to 7.0.2 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dbg: PV changed from "7.0.0" to "7.0.2"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dbg: PKGV changed from 7.0.0 [default] to 7.0.2 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dev: PV changed from "7.0.0" to "7.0.2"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dev: PKGV changed from 7.0.0 [default] to 7.0.2 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-doc: PV changed from "7.0.0" to "7.0.2"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-doc: PKGV changed from 7.0.0 [default] to 7.0.2 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-locale: PV changed from "7.0.0" to "7.0.2"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-locale: PKGV changed from 7.0.0 [default] to 7.0.2 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PKGSIZE changed from 58857 to 69123 (+17%)
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PV changed from "7.0.0" to "7.0.2"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PKGV changed from 7.0.0 [default] to 7.0.2 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-src: PV changed from "7.0.0" to "7.0.2"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-src: PKGV changed from 7.0.0 [default] to 7.0.2 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-staticdev: PV changed from "7.0.0" to "7.0.2"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-staticdev: PKGV changed from 7.0.0 [default] to 7.0.2 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info -> /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info, directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PKGSIZE changed from 76377 to 83933 (+10%)
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PV changed from "7.0.0" to "7.0.2"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PKGV changed from 7.0.0 [default] to 7.0.2 [default]
Changes to packages/x86-64-v3-poky-linux/python3-uritools (sysroot):
  /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info moved to /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info

--===============7813036322210454045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-uritools-changelog.txt"

v7.0.2 (2026-12-06)
===================

- Raise ``TypeError`` instead of leaking ``AttributeError`` on a wrong
  type in ``uridecode()``, ``uridefrag()``, ``urijoin()`` and
  ``SplitResult.getquerylist()``.

- Encode ``=`` in query parameter names in ``uricompose()``.
- Various type stub, documentation, code and test improvements.
- Update build environment.

v7.0.1 (2026-11-19)
===================

- Remove percent-encoded dot-segments in ``SplitResult.getpath()``.
- Minor performance improvements.
- Update build environment.

- Add URI classification methods and functions.
  objects from ``SplitResult.gethost()`` instead.
- Add ``SplitResult.getquerylist()`` and
  ``SplitResult.getquerydict()``.

--===============7813036322210454045==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-uritools-upgrade-7.0.0-7.0.2.patch"

RnJvbSA3NDFmZWM4NzAxOTBlMzMwZThmYzAwOTBlZDgwNGNjMDM5NjU0MmEyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgOCBEZWMgMjAyNiAwNToyNTowMCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtdXJpdG9vbHM6IHVwZ3JhZGUgNy4wLjAgLT4gNy4wLjIKCnY3LjAuMiAoMjAyNi0xMi0w
NikKPT09PT09PT09PT09PT09PT09PQoKLSBSYWlzZSBgYFR5cGVFcnJvcmBgIGluc3RlYWQgb2Yg
bGVha2luZyBgYEF0dHJpYnV0ZUVycm9yYGAgb24gYSB3cm9uZwogIHR5cGUgaW4gYGB1cmlkZWNv
ZGUoKWBgLCBgYHVyaWRlZnJhZygpYGAsIGBgdXJpam9pbigpYGAgYW5kCiAgYGBTcGxpdFJlc3Vs
dC5nZXRxdWVyeWxpc3QoKWBgLgoKLSBFbmNvZGUgYGA9YGAgaW4gcXVlcnkgcGFyYW1ldGVyIG5h
bWVzIGluIGBgdXJpY29tcG9zZSgpYGAuCi0gVmFyaW91cyB0eXBlIHN0dWIsIGRvY3VtZW50YXRp
b24sIGNvZGUgYW5kIHRlc3QgaW1wcm92ZW1lbnRzLgotIFVwZGF0ZSBidWlsZCBlbnZpcm9ubWVu
dC4KCnY3LjAuMSAoMjAyNi0xMS0xOSkKPT09PT09PT09PT09PT09PT09PQoKLSBSZW1vdmUgcGVy
Y2VudC1lbmNvZGVkIGRvdC1zZWdtZW50cyBpbiBgYFNwbGl0UmVzdWx0LmdldHBhdGgoKWBgLgot
IE1pbm9yIHBlcmZvcm1hbmNlIGltcHJvdmVtZW50cy4KLSBVcGRhdGUgYnVpbGQgZW52aXJvbm1l
bnQuCgotIEFkZCBVUkkgY2xhc3NpZmljYXRpb24gbWV0aG9kcyBhbmQgZnVuY3Rpb25zLgogIG9i
amVjdHMgZnJvbSBgYFNwbGl0UmVzdWx0LmdldGhvc3QoKWBgIGluc3RlYWQuCi0gQWRkIGBgU3Bs
aXRSZXN1bHQuZ2V0cXVlcnlsaXN0KClgYCBhbmQKICBgYFNwbGl0UmVzdWx0LmdldHF1ZXJ5ZGlj
dCgpYGAuCi0tLQogLi4uL3tweXRob24zLXVyaXRvb2xzXzcuMC4wLmJiID0+IHB5dGhvbjMtdXJp
dG9vbHNfNy4wLjIuYmJ9ICAgIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCsp
LCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0
aG9uMy11cml0b29sc183LjAuMC5iYiA9PiBweXRob24zLXVyaXRvb2xzXzcuMC4yLmJifSAoNzkl
KQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11cml0
b29sc183LjAuMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11cml0
b29sc183LjAuMi5iYgpzaW1pbGFyaXR5IGluZGV4IDc5JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXJpdG9vbHNfNy4wLjAuYmIKcmVuYW1lIHRvIG1l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11cml0b29sc183LjAuMi5iYgppbmRl
eCBhMTk5NDljNzIxLi4xZmJjZjI4ZGU4IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtdXJpdG9vbHNfNy4wLjAuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3B5dGhvbi9weXRob24zLXVyaXRvb2xzXzcuMC4yLmJiCkBAIC00LDcgKzQsNyBAQCBI
T01FUEFHRSA9ICJodHRwczovL2dpdGh1Yi5jb20vdGtlbS91cml0b29scy8iCiBMSUNFTlNFID0g
Ik1JVCIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJQ0VOU0U7bWQ1PTA3OTkzM2RmYmEz
NmViNjBiNWUzNTEyY2EwYWI2MWFlIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiMTEwYjc3M2Uz
ZjhmYmFlYmNkY2JlMTM3N2QwNGU0MThiMTk4NWFkZjY5ZGVlY2E0ZWQ1NjlmM2UzMjhjYmY0OCIK
K1NSQ19VUklbc2hhMjU2c3VtXSA9ICJjYTg2M2JkNmU1MTgyMjM4Y2IzMDBiZDI3NjBiZTJkM2Ix
NDIxNmI3ZGVjNmJkZDIxMmFiNjY4ZTk1N2IwOWYxIgogCiBpbmhlcml0IHB5cGkgcHl0aG9uX3Nl
dHVwdG9vbHNfYnVpbGRfbWV0YSBwdGVzdC1weXRob24tcHl0ZXN0CiAKLS0gCjIuNDcuMQoK

--===============7813036322210454045==--
