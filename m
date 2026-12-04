Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3059.1796407240711017781
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Y6I3m/DL;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=YoEsB4Je;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a24237457a-ff6f50d7-50ce-4b90-8688-d09eaaf26515-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407248;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=Ri/JtJMRh/a1j8oxJMnjzaWl2YSSwyIZTuJc0dywl00=;
	b=Y6I3m/DLqmKzgJ9+1BfWezREgdy2GJ+PGuF0AfFFnxmJ7DSYMVZj7zcaQl5YfXjF
	aAAwWoiyv/pLAhz8GRtIwqdvYRjGQma5dDe72rZrJQ+dQxWa7OyaiJS4ZSKlVhgUKQF
	bs4GP+6BP4aGqqS/jwge9EQ3M94A+rMaUaxdQIM0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407248;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=Ri/JtJMRh/a1j8oxJMnjzaWl2YSSwyIZTuJc0dywl00=;
	b=YoEsB4JeKmnhfCQDcCrWlv75Hj6wK6R3nDyJbNO+jNQmQlVx0UZQv0X6cGRPArgl
	LSnM6V3i23yNjtDl2GG4QNfjYqByouw5RuObLE+K4Hd1gAH9RYNA1iamcgntK+qc2vI
	r5l5LlkaCbrr2W0sLnrk2IPGUDDFDCTbCD15Gf4k=
Content-Type: multipart/mixed; boundary="===============1407243107731441413=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-testtools: upgrading to 2.9.2 SUCCEEDED
Message-ID: <010101a24237457a-ff6f50d7-50ce-4b90-8688-d09eaaf26515-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:48 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252055

--===============1407243107731441413==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-testtools* to *2.9.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-testtools-upgrade-2.9.1-2.9.2.patch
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
From acae55ba518c4905a6107e724fdbedcf47cc2e83 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 14:42:05 +0000
Subject: [PATCH] python3-testtools: upgrade 2.9.1 -> 2.9.2

NEXT
~~~~

2.9.2
~~~~~

Improvements
------------
---
 .../{python3-testtools_2.9.1.bb => python3-testtools_2.9.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-testtools_2.9.1.bb => python3-testtools_2.9.2.bb} (83%)

diff --git a/meta/recipes-devtools/python/python3-testtools_2.9.1.bb b/meta/recipes-devtools/python/python3-testtools_2.9.2.bb
similarity index 83%
rename from meta/recipes-devtools/python/python3-testtools_2.9.1.bb
rename to meta/recipes-devtools/python/python3-testtools_2.9.2.bb
index d5dc148756..68b14c26ed 100644
--- a/meta/recipes-devtools/python/python3-testtools_2.9.1.bb
+++ b/meta/recipes-devtools/python/python3-testtools_2.9.2.bb
@@ -8,7 +8,7 @@ DEPENDS += "python3-hatch-vcs-native"
 
 inherit pypi python_hatchling
 
-SRC_URI[sha256sum] = "39ad9eb9e1b935d6838f4b3aee4d6e72db65df5602f6feda998dbb4fe8de0b19"
+SRC_URI[sha256sum] = "64f35fc503ac0e51310e0be9f4336533d26e375f343fda39da72c62d4b9ddb6e"
 
 RDEPENDS:${PN} += "\
     python3-compression \
-- 
2.47.1


--===============1407243107731441413==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-testtools-changelog.txt"

NEXT
~~~~

2.9.2
~~~~~

Improvements
------------

--===============1407243107731441413==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-testtools-upgrade-2.9.1-2.9.2.patch"

RnJvbSBhY2FlNTViYTUxOGM0OTA1YTYxMDdlNzI0ZmRiZWRjZjQ3Y2MyZTgzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNDo0MjowNSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtdGVzdHRvb2xzOiB1cGdyYWRlIDIuOS4xIC0+IDIuOS4yCgpORVhUCn5+fn4KCjIuOS4y
Cn5+fn5+CgpJbXByb3ZlbWVudHMKLS0tLS0tLS0tLS0tCi0tLQogLi4uL3tweXRob24zLXRlc3R0
b29sc18yLjkuMS5iYiA9PiBweXRob24zLXRlc3R0b29sc18yLjkuMi5iYn0gIHwgMiArLQogMSBm
aWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy10ZXN0dG9vbHNfMi45LjEuYmIgPT4gcHl0
aG9uMy10ZXN0dG9vbHNfMi45LjIuYmJ9ICg4MyUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLXRlc3R0b29sc18yLjkuMS5iYiBiL21ldGEvcmVjaXBl
cy1kZXZ0b29scy9weXRob24vcHl0aG9uMy10ZXN0dG9vbHNfMi45LjIuYmIKc2ltaWxhcml0eSBp
bmRleCA4MyUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LXRlc3R0b29sc18yLjkuMS5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhv
bi9weXRob24zLXRlc3R0b29sc18yLjkuMi5iYgppbmRleCBkNWRjMTQ4NzU2Li42OGIxNGMyNmVk
IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdGVzdHRv
b2xzXzIuOS4xLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy10
ZXN0dG9vbHNfMi45LjIuYmIKQEAgLTgsNyArOCw3IEBAIERFUEVORFMgKz0gInB5dGhvbjMtaGF0
Y2gtdmNzLW5hdGl2ZSIKIAogaW5oZXJpdCBweXBpIHB5dGhvbl9oYXRjaGxpbmcKIAotU1JDX1VS
SVtzaGEyNTZzdW1dID0gIjM5YWQ5ZWI5ZTFiOTM1ZDY4MzhmNGIzYWVlNGQ2ZTcyZGI2NWRmNTYw
MmY2ZmVkYTk5OGRiYjRmZThkZTBiMTkiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiNjRmMzVmYzUw
M2FjMGU1MTMxMGUwYmU5ZjQzMzY1MzNkMjZlMzc1ZjM0M2ZkYTM5ZGE3MmM2MmQ0YjlkZGI2ZSIK
IAogUkRFUEVORFM6JHtQTn0gKz0gIlwKICAgICBweXRob24zLWNvbXByZXNzaW9uIFwKLS0gCjIu
NDcuMQoK

--===============1407243107731441413==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-testtools: SRC_URI changed from "https://files.pythonhosted.org/packages/source/t/testtools/testtools-2.9.1.tar.gz" to "https://files.pythonhosted.org/packages/source/t/testtools/testtools-2.9.2.tar.gz"
packages/x86-64-v3-poky-linux/python3-testtools: PKGV changed from 2.9.1 [default] to 2.9.2 [default]
packages/x86-64-v3-poky-linux/python3-testtools: PV changed from "2.9.1" to "2.9.2"
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-dbg: PKGV changed from 2.9.1 [default] to 2.9.2 [default]
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-dbg: PV changed from "2.9.1" to "2.9.2"
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-dev: PKGV changed from 2.9.1 [default] to 2.9.2 [default]
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-dev: PV changed from "2.9.1" to "2.9.2"
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-doc: PKGV changed from 2.9.1 [default] to 2.9.2 [default]
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-doc: PV changed from "2.9.1" to "2.9.2"
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-locale: PKGV changed from 2.9.1 [default] to 2.9.2 [default]
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-locale: PV changed from "2.9.1" to "2.9.2"
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-src: PKGV changed from 2.9.1 [default] to 2.9.2 [default]
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-src: PV changed from "2.9.1" to "2.9.2"
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-staticdev: PKGV changed from 2.9.1 [default] to 2.9.2 [default]
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools-staticdev: PV changed from "2.9.1" to "2.9.2"
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools: PKGV changed from 2.9.1 [default] to 2.9.2 [default]
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools: FILELIST: directory renamed /usr/lib/python3.15/site-packages/testtools-2.9.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/testtools-2.9.2.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/testtools-2.9.1.dist-info -> /usr/lib/python3.15/site-packages/testtools-2.9.2.dist-info
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools: PKGSIZE changed from 1002379 to 1024335 (+2%)
packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools: PV changed from "2.9.1" to "2.9.2"
Changes to packages/x86-64-v3-poky-linux/python3-testtools (sysroot):
  /usr/lib/python3.15/site-packages/testtools-2.9.1.dist-info moved to /usr/lib/python3.15/site-packages/testtools-2.9.2.dist-info

--===============1407243107731441413==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-testtools/python3-testtools: FILELIST: directory renamed /usr/lib/python3.15/site-packages/testtools-2.9.1.dist-info -> /usr/lib/python3.15/site-packages/testtools-2.9.2.dist-info, directory renamed /usr/lib/python3.15/site-packages/testtools-2.9.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/testtools-2.9.2.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-testtools (sysroot):
  /usr/lib/python3.15/site-packages/testtools-2.9.1.dist-info moved to /usr/lib/python3.15/site-packages/testtools-2.9.2.dist-info

--===============1407243107731441413==--
