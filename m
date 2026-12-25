Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22413.1798176964889248496
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 21:36:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=E9MlkRDX;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=wU603bGa;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a2abb2fd84-958f1db1-ed40-4ed9-80db-98e14bfe9eb8-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798176964;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=JD3SIooT+FkwNawhrm+o8CFuv7bDshgtbxKje9UZGnc=;
	b=E9MlkRDXvMlSxlemkV3ZxqX1tF0tWjS+zKVTZkp9Z1XWRrBByIEaiKVVuHs3Pcet
	CuJKSBKbzQrufamYNcKc1WFgDT/Y+83V9Q1n6WH8slirW2DVStXCea2JKCWyT79UuQW
	O5LVfDWEgPOv1oo/jjuvHbezj8AB2A8hu+d8Yapo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798176964;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=JD3SIooT+FkwNawhrm+o8CFuv7bDshgtbxKje9UZGnc=;
	b=wU603bGaeRRiqMHRDcKnD2b891F/KlUcHcjINXk7CI8KqJLxzj+OT5pPS8B2H4se
	25kp2zKr7Mvsuwq3XnMH4LcbNK8QTvgXCPijQq0oARMWJXimpGQAQMK51TDGNsYJw7H
	Up9QJRr6H4dS3rKQQbsgouCn4jP+kqxTZGkyhNbg=
Content-Type: multipart/mixed; boundary="===============1580377169900968798=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-markdown: upgrading to 3.11.5 SUCCEEDED
Message-ID: <010101a2abb2fd84-958f1db1-ed40-4ed9-80db-98e14bfe9eb8-000000@us-west-2.amazonses.com>
Date: Fri, 25 Dec 2026 05:36:03 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.25-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 05:36:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253667

--===============1580377169900968798==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-markdown* to *3.11.5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-markdown-upgrade-3.11.4-3.11.5.patch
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
From cac3e194f75e0bf01562e07f66c0fffda14720d4 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 25 Dec 2026 05:20:52 +0000
Subject: [PATCH] python3-markdown: upgrade 3.11.4 -> 3.11.5

## [3.11.5] - 2026-12-24
### Fixed
---
 .../{python3-markdown_3.11.4.bb => python3-markdown_3.11.5.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-markdown_3.11.4.bb => python3-markdown_3.11.5.bb} (79%)

diff --git a/meta/recipes-devtools/python/python3-markdown_3.11.4.bb b/meta/recipes-devtools/python/python3-markdown_3.11.5.bb
similarity index 79%
rename from meta/recipes-devtools/python/python3-markdown_3.11.4.bb
rename to meta/recipes-devtools/python/python3-markdown_3.11.5.bb
index 6ff6e79cbe..69870581f7 100644
--- a/meta/recipes-devtools/python/python3-markdown_3.11.4.bb
+++ b/meta/recipes-devtools/python/python3-markdown_3.11.5.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.md;md5=ec58cdf7cfed06a21f7a9362627a5480"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "c911a757f33d64a2578bed2d20c57e007b2aedd8a67bceabd593b31143d54ead"
+SRC_URI[sha256sum] = "83f67474e06186dd2e60ff10c324dcdb90342479a83d9d16413b39ab3e4899d8"
 
 BBCLASSEXTEND = "native nativesdk"
 
-- 
2.47.1


--===============1580377169900968798==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-markdown: SRC_URI changed from "https://files.pythonhosted.org/packages/source/m/markdown/markdown-3.11.4.tar.gz" to "https://files.pythonhosted.org/packages/source/m/markdown/markdown-3.11.5.tar.gz"
packages/x86-64-v3-poky-linux/python3-markdown: PKGV changed from 3.11.4 [default] to 3.11.5 [default]
packages/x86-64-v3-poky-linux/python3-markdown: PV changed from "3.11.4" to "3.11.5"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-dbg: PKGV changed from 3.11.4 [default] to 3.11.5 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-dbg: PV changed from "3.11.4" to "3.11.5"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-dev: PKGV changed from 3.11.4 [default] to 3.11.5 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-dev: PV changed from "3.11.4" to "3.11.5"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-doc: PKGV changed from 3.11.4 [default] to 3.11.5 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-doc: PV changed from "3.11.4" to "3.11.5"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-locale: PKGV changed from 3.11.4 [default] to 3.11.5 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-locale: PV changed from "3.11.4" to "3.11.5"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-src: PKGV changed from 3.11.4 [default] to 3.11.5 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-src: PV changed from "3.11.4" to "3.11.5"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-staticdev: PKGV changed from 3.11.4 [default] to 3.11.5 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-staticdev: PV changed from "3.11.4" to "3.11.5"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown: PKGV changed from 3.11.4 [default] to 3.11.5 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown: FILELIST: directory renamed /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info/licenses -> /usr/lib/python3.15/site-packages/markdown-3.11.5.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info -> /usr/lib/python3.15/site-packages/markdown-3.11.5.dist-info
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown: PKGSIZE changed from 847884 to 878396 (+4%)
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown: PV changed from "3.11.4" to "3.11.5"
Changes to packages/x86-64-v3-poky-linux/python3-markdown (sysroot):
  /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info moved to /usr/lib/python3.15/site-packages/markdown-3.11.5.dist-info

--===============1580377169900968798==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-markdown-changelog.txt"

## [3.11.5] - 2026-12-24
### Fixed

--===============1580377169900968798==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-markdown-upgrade-3.11.4-3.11.5.patch"

RnJvbSBjYWMzZTE5NGY3NWUwYmYwMTU2MmUwN2Y2NmMwZmZmZGExNDcyMGQ0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMjUgRGVjIDIwMjYgMDU6MjA6NTIgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLW1hcmtkb3duOiB1cGdyYWRlIDMuMTEuNCAtPiAzLjExLjUKCiMjIFszLjExLjVdIC0g
MjAyNi0xMi0yNAojIyMgRml4ZWQKLS0tCiAuLi4ve3B5dGhvbjMtbWFya2Rvd25fMy4xMS40LmJi
ID0+IHB5dGhvbjMtbWFya2Rvd25fMy4xMS41LmJifSAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3tweXRob24zLW1hcmtkb3duXzMuMTEuNC5iYiA9PiBweXRob24zLW1hcmtkb3du
XzMuMTEuNS5iYn0gKDc5JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0
aG9uL3B5dGhvbjMtbWFya2Rvd25fMy4xMS40LmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5
dGhvbi9weXRob24zLW1hcmtkb3duXzMuMTEuNS5iYgpzaW1pbGFyaXR5IGluZGV4IDc5JQpyZW5h
bWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtbWFya2Rvd25fMy4x
MS40LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtbWFy
a2Rvd25fMy4xMS41LmJiCmluZGV4IDZmZjZlNzljYmUuLjY5ODcwNTgxZjcgMTAwNjQ0Ci0tLSBh
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1tYXJrZG93bl8zLjExLjQuYmIK
KysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLW1hcmtkb3duXzMuMTEu
NS5iYgpAQCAtNSw3ICs1LDcgQEAgTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRS5t
ZDttZDU9ZWM1OGNkZjdjZmVkMDZhMjFmN2E5MzYyNjI3YTU0ODAiCiAKIGluaGVyaXQgcHlwaSBw
eXRob25fc2V0dXB0b29sc19idWlsZF9tZXRhCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICJjOTEx
YTc1N2YzM2Q2NGEyNTc4YmVkMmQyMGM1N2UwMDdiMmFlZGQ4YTY3YmNlYWJkNTkzYjMxMTQzZDU0
ZWFkIgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjgzZjY3NDc0ZTA2MTg2ZGQyZTYwZmYxMGMzMjRk
Y2RiOTAzNDI0NzlhODNkOWQxNjQxM2IzOWFiM2U0ODk5ZDgiCiAKIEJCQ0xBU1NFWFRFTkQgPSAi
bmF0aXZlIG5hdGl2ZXNkayIKIAotLSAKMi40Ny4xCgo=

--===============1580377169900968798==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown: FILELIST: directory renamed /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info -> /usr/lib/python3.15/site-packages/markdown-3.11.5.dist-info, directory renamed /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info/licenses -> /usr/lib/python3.15/site-packages/markdown-3.11.5.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-markdown (sysroot):
  /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info moved to /usr/lib/python3.15/site-packages/markdown-3.11.5.dist-info

--===============1580377169900968798==--
