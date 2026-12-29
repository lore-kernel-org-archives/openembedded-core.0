Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4141.1798540832273649159
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 02:40:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=qFrQB1c6;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=fPMJV4kl;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2c1632b0c-f1ba1686-7da2-4bf5-a232-814fa136ef62-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798540831;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=pwxXNRJiCrV1RlwVcXLPjBn2wHBpZdQFtKYNv44Sdqg=;
	b=qFrQB1c6oLl3dZeWO5TKBnI7zqbvMK81gzSy3b3en1s6b41lpGytJm0GbXjTNaa6
	xeHIn7EkujQHzY8Aw0E5nD1z8Ut4AuFozpSavtjYPPpMmX2Yfco9opeGFOufa1Ugy4A
	G8aP2xFehMumjM+baPMEZ3usEABbpB9KRXkpAyek=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798540831;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=pwxXNRJiCrV1RlwVcXLPjBn2wHBpZdQFtKYNv44Sdqg=;
	b=fPMJV4klEufHDYsOZ5AsbQbm2X5O8DD7mVi/t46Q5LneouSO5fUyhcUQbvVn5alB
	OLB5LMKnFiyX5lkExAVyqz1e0D1MFw3a5ds8+wb14V96CxG17TZ+cxb5Pt2zcW3vLTz
	lNRkAy1DGSzi5m4sjMAasKMtVp6jIT0wEYLxIUaM=
Content-Type: multipart/mixed; boundary="===============1524782485509119151=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-webcolors: upgrading to 26.12.1 SUCCEEDED
Message-ID: <010101a2c1632b0c-f1ba1686-7da2-4bf5-a232-814fa136ef62-000000@us-west-2.amazonses.com>
Date: Tue, 29 Dec 2026 10:40:31 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 10:40:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253793

--===============1524782485509119151==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-webcolors* to *26.12.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-webcolors-upgrade-25.10.0-26.12.1.patch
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
From e9c3b3fca8349663043b2a6c4c0bb08b16bf470a Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 29 Dec 2026 10:32:48 +0000
Subject: [PATCH] python3-webcolors: upgrade 25.10.0 -> 26.12.1

Version 26.12.1
~~~~~~~~~~~~~~~

Released December 2026

Version 26.12.0
~~~~~~~~~~~~~~~

Released December 2026
  named grays of CSS 3 now normalize to the ``gray`` spelling. This affects the
---
 ...ython3-webcolors_25.10.0.bb => python3-webcolors_26.12.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-webcolors_25.10.0.bb => python3-webcolors_26.12.1.bb} (80%)

diff --git a/meta/recipes-devtools/python/python3-webcolors_25.10.0.bb b/meta/recipes-devtools/python/python3-webcolors_26.12.1.bb
similarity index 80%
rename from meta/recipes-devtools/python/python3-webcolors_25.10.0.bb
rename to meta/recipes-devtools/python/python3-webcolors_26.12.1.bb
index 8e4f264d04..62359f2304 100644
--- a/meta/recipes-devtools/python/python3-webcolors_25.10.0.bb
+++ b/meta/recipes-devtools/python/python3-webcolors_26.12.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/webcolors/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=cbaebec43b7d199c7fd8f5411b3b0448"
 
-SRC_URI[sha256sum] = "62abae86504f66d0f6364c2a8520de4a0c47b80c03fc3a5f1815fedbef7c19bf"
+SRC_URI[sha256sum] = "e4a3403af39480235f5ff5f8419f45c1d6979ceb928b54fbf49d08796df868d3"
 
 inherit pypi python_pdm ptest-python-pytest
 
-- 
2.47.1


--===============1524782485509119151==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-webcolors: PKGV changed from 25.10.0 [default] to 26.12.1 [default]
packages/x86-64-v3-poky-linux/python3-webcolors: SRC_URI changed from "https://files.pythonhosted.org/packages/source/w/webcolors/webcolors-25.10.0.tar.gz" to "https://files.pythonhosted.org/packages/source/w/webcolors/webcolors-26.12.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-webcolors: PV changed from "25.10.0" to "26.12.1"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-dbg: PKGV changed from 25.10.0 [default] to 26.12.1 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-dbg: PV changed from "25.10.0" to "26.12.1"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-dev: PKGV changed from 25.10.0 [default] to 26.12.1 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-dev: PV changed from "25.10.0" to "26.12.1"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-doc: PKGV changed from 25.10.0 [default] to 26.12.1 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-doc: PV changed from "25.10.0" to "26.12.1"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-locale: PKGV changed from 25.10.0 [default] to 26.12.1 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-locale: PV changed from "25.10.0" to "26.12.1"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-ptest: PKGV changed from 25.10.0 [default] to 26.12.1 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-ptest: PV changed from "25.10.0" to "26.12.1"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-ptest: PKGSIZE changed from 37693 to 46215 (+23%)
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-src: PKGV changed from 25.10.0 [default] to 26.12.1 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-src: PV changed from "25.10.0" to "26.12.1"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-staticdev: PKGV changed from 25.10.0 [default] to 26.12.1 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-staticdev: PV changed from "25.10.0" to "26.12.1"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: PKGV changed from 25.10.0 [default] to 26.12.1 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: PV changed from "25.10.0" to "26.12.1"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: FILELIST: directory renamed /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/webcolors-26.12.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info -> /usr/lib/python3.15/site-packages/webcolors-26.12.1.dist-info, added "/usr/lib/python3.15/site-packages/webcolors/py.typed"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: PKGSIZE changed from 90656 to 100049 (+10%)
Changes to packages/x86-64-v3-poky-linux/python3-webcolors (sysroot):
  /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info moved to /usr/lib/python3.15/site-packages/webcolors-26.12.1.dist-info
  /usr/lib/python3.15/site-packages/webcolors/py.typed was added

--===============1524782485509119151==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-webcolors-changelog.txt"

Version 26.12.1
~~~~~~~~~~~~~~~

Released December 2026

Version 26.12.0
~~~~~~~~~~~~~~~

Released December 2026
  named grays of CSS 3 now normalize to the ``gray`` spelling. This affects the

--===============1524782485509119151==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-webcolors-upgrade-25.10.0-26.12.1.patch"

RnJvbSBlOWMzYjNmY2E4MzQ5NjYzMDQzYjJhNmM0YzBiYjA4YjE2YmY0NzBhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMjkgRGVjIDIwMjYgMTA6MzI6NDggKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXdlYmNvbG9yczogdXBncmFkZSAyNS4xMC4wIC0+IDI2LjEyLjEKClZlcnNpb24gMjYu
MTIuMQp+fn5+fn5+fn5+fn5+fn4KClJlbGVhc2VkIERlY2VtYmVyIDIwMjYKClZlcnNpb24gMjYu
MTIuMAp+fn5+fn5+fn5+fn5+fn4KClJlbGVhc2VkIERlY2VtYmVyIDIwMjYKICBuYW1lZCBncmF5
cyBvZiBDU1MgMyBub3cgbm9ybWFsaXplIHRvIHRoZSBgYGdyYXlgYCBzcGVsbGluZy4gVGhpcyBh
ZmZlY3RzIHRoZQotLS0KIC4uLnl0aG9uMy13ZWJjb2xvcnNfMjUuMTAuMC5iYiA9PiBweXRob24z
LXdlYmNvbG9yc18yNi4xMi4xLmJifSB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
e3B5dGhvbjMtd2ViY29sb3JzXzI1LjEwLjAuYmIgPT4gcHl0aG9uMy13ZWJjb2xvcnNfMjYuMTIu
MS5iYn0gKDgwJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMtd2ViY29sb3JzXzI1LjEwLjAuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMtd2ViY29sb3JzXzI2LjEyLjEuYmIKc2ltaWxhcml0eSBpbmRleCA4MCUKcmVuYW1l
IGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXdlYmNvbG9yc18yNS4x
MC4wLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtd2Vi
Y29sb3JzXzI2LjEyLjEuYmIKaW5kZXggOGU0ZjI2NGQwNC4uNjIzNTlmMjMwNCAxMDA2NDQKLS0t
IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXdlYmNvbG9yc18yNS4xMC4w
LmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy13ZWJjb2xvcnNf
MjYuMTIuMS5iYgpAQCAtMyw3ICszLDcgQEAgSE9NRVBBR0UgPSAiaHR0cHM6Ly9weXBpLm9yZy9w
cm9qZWN0L3dlYmNvbG9ycy8iCiBMSUNFTlNFID0gIkJTRC0zLUNsYXVzZSIKIExJQ19GSUxFU19D
SEtTVU0gPSAiZmlsZTovL0xJQ0VOU0U7bWQ1PWNiYWViZWM0M2I3ZDE5OWM3ZmQ4ZjU0MTFiM2Iw
NDQ4IgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiNjJhYmFlODY1MDRmNjZkMGY2MzY0YzJhODUy
MGRlNGEwYzQ3YjgwYzAzZmMzYTVmMTgxNWZlZGJlZjdjMTliZiIKK1NSQ19VUklbc2hhMjU2c3Vt
XSA9ICJlNGEzNDAzYWYzOTQ4MDIzNWY1ZmY1Zjg0MTlmNDVjMWQ2OTc5Y2ViOTI4YjU0ZmJmNDlk
MDg3OTZkZjg2OGQzIgogCiBpbmhlcml0IHB5cGkgcHl0aG9uX3BkbSBwdGVzdC1weXRob24tcHl0
ZXN0CiAKLS0gCjIuNDcuMQoK

--===============1524782485509119151==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-ptest: PKGSIZE changed from 37693 to 46215 (+23%)
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: FILELIST: directory renamed /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info -> /usr/lib/python3.15/site-packages/webcolors-26.12.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/webcolors-26.12.1.dist-info/licenses, added "/usr/lib/python3.15/site-packages/webcolors/py.typed"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: PKGSIZE changed from 90656 to 100049 (+10%)
Changes to packages/x86-64-v3-poky-linux/python3-webcolors (sysroot):
  /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info moved to /usr/lib/python3.15/site-packages/webcolors-26.12.1.dist-info
  /usr/lib/python3.15/site-packages/webcolors/py.typed was added

--===============1524782485509119151==--
