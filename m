Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.94999.1797317274497727518
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 22:47:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=HgF3rcj2;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Cz1Ktt3B;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a2787527ae-c76b8a82-3b3a-4811-acf0-0a1926f94e82-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797317273;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=E/0Gln6GPIH4YBHkK3ohv8YEKuerazr6L+CNRVmpJOM=;
	b=HgF3rcj2krnlQIFp/YY6tXUbCQTwlPa5R1n14wxPd9oeHJlMpExsRzvLyxPnSrYQ
	O/aNKj6B42Cu497JNGg/MvXEDDEaqJQFcQTsddaj7otma7ZGLWOqww+FfP88G0u0Bxr
	rHX5F3So2ebe24GtAPwg/qrnz90SfrWDRsSfhbG8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797317273;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=E/0Gln6GPIH4YBHkK3ohv8YEKuerazr6L+CNRVmpJOM=;
	b=Cz1Ktt3BDLdsso2UTLFtfOmbjW24BouNB5LqROnssVz2JhMihmKcnsbxRaltODYg
	9lCzLoME2Llvt4A0esP+o67PtzAsg7XJ6ns745tTDWmO/VecW84TemIJ1X0TpJKHh80
	F+Anou10LRjR+Y2Yy0bkw4DmFZpPA8T5zfgJLsVc=
Content-Type: multipart/mixed; boundary="===============3861004973799927691=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-idna: upgrading to 3.22 SUCCEEDED
Message-ID: <010101a2787527ae-c76b8a82-3b3a-4811-acf0-0a1926f94e82-000000@us-west-2.amazonses.com>
Date: Tue, 15 Dec 2026 06:47:53 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.15-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 06:48:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252864

--===============3861004973799927691==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-idna* to *3.22* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-idna-upgrade-3.21-3.22.patch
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
From 5b2d180fa67e2226a31b8e67ca7441b6d919dd66 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 15 Dec 2026 05:41:38 +0000
Subject: [PATCH] python3-idna: upgrade 3.21 -> 3.22

## 3.22 (2026-12-10)

- Apply the Bidi Rule to every label of a domain name with a
  right-to-left label.
- Classify A-labels with a leading Punycode delimiter consistently
  on Python 3.16.
- Improved error handling for certain malformed inputs.
---
 .../python/{python3-idna_3.21.bb => python3-idna_3.22.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-idna_3.21.bb => python3-idna_3.22.bb} (84%)

diff --git a/meta/recipes-devtools/python/python3-idna_3.21.bb b/meta/recipes-devtools/python/python3-idna_3.22.bb
similarity index 84%
rename from meta/recipes-devtools/python/python3-idna_3.21.bb
rename to meta/recipes-devtools/python/python3-idna_3.22.bb
index 4cc48b6097..40ff6deaa3 100644
--- a/meta/recipes-devtools/python/python3-idna_3.21.bb
+++ b/meta/recipes-devtools/python/python3-idna_3.22.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/kjd/idna"
 LICENSE = "BSD-3-Clause AND Python-2.0 AND Unicode-TOU"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=9a6c29079fc90c29d80332f44d2625f2"
 
-SRC_URI[sha256sum] = "13c8b14853c5c336eaab526f3390817e9c8fcd8fa175abdd1a7480a5c94f99cb"
+SRC_URI[sha256sum] = "136575f565152762663bf6bd8c7f11b78fc2e31c9b7bc2305c5a7bc61b7788ed"
 
 inherit pypi python_flit_core ptest-python-pytest
 
-- 
2.47.1


--===============3861004973799927691==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-idna: SRC_URI changed from "https://files.pythonhosted.org/packages/source/i/idna/idna-3.21.tar.gz" to "https://files.pythonhosted.org/packages/source/i/idna/idna-3.22.tar.gz"
packages/x86-64-v3-poky-linux/python3-idna: PV changed from "3.21" to "3.22"
packages/x86-64-v3-poky-linux/python3-idna: PKGV changed from 3.21 [default] to 3.22 [default]
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-dbg: PV changed from "3.21" to "3.22"
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-dbg: PKGV changed from 3.21 [default] to 3.22 [default]
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-dev: PV changed from "3.21" to "3.22"
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-dev: PKGV changed from 3.21 [default] to 3.22 [default]
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-doc: PV changed from "3.21" to "3.22"
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-doc: PKGV changed from 3.21 [default] to 3.22 [default]
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-locale: PV changed from "3.21" to "3.22"
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-locale: PKGV changed from 3.21 [default] to 3.22 [default]
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-ptest: PV changed from "3.21" to "3.22"
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-ptest: PKGSIZE changed from 1549775 to 1558504 (+1%)
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-ptest: PKGV changed from 3.21 [default] to 3.22 [default]
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-src: PV changed from "3.21" to "3.22"
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-src: PKGV changed from 3.21 [default] to 3.22 [default]
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-staticdev: PV changed from "3.21" to "3.22"
packages/x86-64-v3-poky-linux/python3-idna/python3-idna-staticdev: PKGV changed from 3.21 [default] to 3.22 [default]
packages/x86-64-v3-poky-linux/python3-idna/python3-idna: PV changed from "3.21" to "3.22"
packages/x86-64-v3-poky-linux/python3-idna/python3-idna: PKGSIZE changed from 527575 to 536611 (+2%)
packages/x86-64-v3-poky-linux/python3-idna/python3-idna: FILELIST: directory renamed /usr/lib/python3.15/site-packages/idna-3.21.dist-info -> /usr/lib/python3.15/site-packages/idna-3.22.dist-info, directory renamed /usr/lib/python3.15/site-packages/idna-3.21.dist-info/licenses -> /usr/lib/python3.15/site-packages/idna-3.22.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-idna/python3-idna: PKGV changed from 3.21 [default] to 3.22 [default]
Changes to packages/x86-64-v3-poky-linux/python3-idna (sysroot):
  /usr/lib/python3.15/site-packages/idna-3.21.dist-info moved to /usr/lib/python3.15/site-packages/idna-3.22.dist-info

--===============3861004973799927691==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-idna-changelog.txt"

## 3.22 (2026-12-10)

- Apply the Bidi Rule to every label of a domain name with a
  right-to-left label.
- Classify A-labels with a leading Punycode delimiter consistently
  on Python 3.16.
- Improved error handling for certain malformed inputs.

--===============3861004973799927691==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-idna-upgrade-3.21-3.22.patch"

RnJvbSA1YjJkMTgwZmE2N2UyMjI2YTMxYjhlNjdjYTc0NDFiNmQ5MTlkZDY2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMTUgRGVjIDIwMjYgMDU6NDE6MzggKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLWlkbmE6IHVwZ3JhZGUgMy4yMSAtPiAzLjIyCgojIyAzLjIyICgyMDI2LTEyLTEwKQoK
LSBBcHBseSB0aGUgQmlkaSBSdWxlIHRvIGV2ZXJ5IGxhYmVsIG9mIGEgZG9tYWluIG5hbWUgd2l0
aCBhCiAgcmlnaHQtdG8tbGVmdCBsYWJlbC4KLSBDbGFzc2lmeSBBLWxhYmVscyB3aXRoIGEgbGVh
ZGluZyBQdW55Y29kZSBkZWxpbWl0ZXIgY29uc2lzdGVudGx5CiAgb24gUHl0aG9uIDMuMTYuCi0g
SW1wcm92ZWQgZXJyb3IgaGFuZGxpbmcgZm9yIGNlcnRhaW4gbWFsZm9ybWVkIGlucHV0cy4KLS0t
CiAuLi4vcHl0aG9uL3tweXRob24zLWlkbmFfMy4yMS5iYiA9PiBweXRob24zLWlkbmFfMy4yMi5i
Yn0gICAgICAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRp
b24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLWlkbmFf
My4yMS5iYiA9PiBweXRob24zLWlkbmFfMy4yMi5iYn0gKDg0JSkKCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaWRuYV8zLjIxLmJiIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWlkbmFfMy4yMi5iYgpzaW1pbGFyaXR5IGluZGV4
IDg0JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaWRu
YV8zLjIxLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMt
aWRuYV8zLjIyLmJiCmluZGV4IDRjYzQ4YjYwOTcuLjQwZmY2ZGVhYTMgMTAwNjQ0Ci0tLSBhL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1pZG5hXzMuMjEuYmIKKysrIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWlkbmFfMy4yMi5iYgpAQCAtMyw3ICsz
LDcgQEAgSE9NRVBBR0UgPSAiaHR0cHM6Ly9naXRodWIuY29tL2tqZC9pZG5hIgogTElDRU5TRSA9
ICJCU0QtMy1DbGF1c2UgQU5EIFB5dGhvbi0yLjAgQU5EIFVuaWNvZGUtVE9VIgogTElDX0ZJTEVT
X0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRS5tZDttZDU9OWE2YzI5MDc5ZmM5MGMyOWQ4MDMzMmY0
NGQyNjI1ZjIiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICIxM2M4YjE0ODUzYzVjMzM2ZWFhYjUy
NmYzMzkwODE3ZTljOGZjZDhmYTE3NWFiZGQxYTc0ODBhNWM5NGY5OWNiIgorU1JDX1VSSVtzaGEy
NTZzdW1dID0gIjEzNjU3NWY1NjUxNTI3NjI2NjNiZjZiZDhjN2YxMWI3OGZjMmUzMWM5YjdiYzIz
MDVjNWE3YmM2MWI3Nzg4ZWQiCiAKIGluaGVyaXQgcHlwaSBweXRob25fZmxpdF9jb3JlIHB0ZXN0
LXB5dGhvbi1weXRlc3QKIAotLSAKMi40Ny4xCgo=

--===============3861004973799927691==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-idna/python3-idna: FILELIST: directory renamed /usr/lib/python3.15/site-packages/idna-3.21.dist-info/licenses -> /usr/lib/python3.15/site-packages/idna-3.22.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/idna-3.21.dist-info -> /usr/lib/python3.15/site-packages/idna-3.22.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-idna (sysroot):
  /usr/lib/python3.15/site-packages/idna-3.21.dist-info moved to /usr/lib/python3.15/site-packages/idna-3.22.dist-info

--===============3861004973799927691==--
