Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14237.1798044375121977753
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Yy8x6/mi;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=UDfabpIg;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a2a3cbd4fc-92de8060-4a98-4c20-8128-a140786baabe-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044374;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=dJDO6LX6ILXfARlC1ua2e//5+zZd4Sqm0cMakrhF7DA=;
	b=Yy8x6/miWOVDWPpkQJ+LrtPNGVMg2vgdYt1FVaCHCFIRONp8h2gT3dbXF24hyioU
	vM9fsO4uw1y7YCgZYHA3pqU7qK8XTWGDXKrjC2UZ626Q19DAC4d3oIS00Q0lq3W/BKU
	PjOm3hOcsmU3Y3nrgfbMd8mXVX9RaMxO3M92SZQk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044374;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=dJDO6LX6ILXfARlC1ua2e//5+zZd4Sqm0cMakrhF7DA=;
	b=UDfabpIgMg9SGlyWJJHOlYSjphXlmKy/ipPRDpPs9TCDLQTe059A7UW4ZqHLjHBL
	9DdCp1OX5Zxy9fh5pbfYBDphOF9+TMtzTM/geWSrXzsPElzoeVn6E8q7R7OPl2UQW+o
	mEqPlUDg0XfDJxVgaXt79s6aB3QtQOw8jORY9pR0=
Content-Type: multipart/mixed; boundary="===============6776286973310211194=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pygments: upgrading to 2.21.1 SUCCEEDED
Message-ID: <010101a2a3cbd4fc-92de8060-4a98-4c20-8128-a140786baabe-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:14 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253625

--===============6776286973310211194==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pygments* to *2.21.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pygments-upgrade-2.21.0-2.21.1.patch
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
From 0a7f4ec29f1e15d0ccf147f55f7d1d990a4c00a6 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 23 Dec 2026 16:25:30 +0000
Subject: [PATCH] python3-pygments: upgrade 2.21.0 -> 2.21.1

Version 2.21.1
--------------
(released December 22nd, 2026)

- Fixed superlinear regex blowup bugs and infinite loops:
- Fixed bugs:
--------------
---
 .../{python3-pygments_2.21.0.bb => python3-pygments_2.21.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pygments_2.21.0.bb => python3-pygments_2.21.1.bb} (81%)

diff --git a/meta/recipes-devtools/python/python3-pygments_2.21.0.bb b/meta/recipes-devtools/python/python3-pygments_2.21.1.bb
similarity index 81%
rename from meta/recipes-devtools/python/python3-pygments_2.21.0.bb
rename to meta/recipes-devtools/python/python3-pygments_2.21.1.bb
index b58e58a745..7a1ac33ffd 100644
--- a/meta/recipes-devtools/python/python3-pygments_2.21.0.bb
+++ b/meta/recipes-devtools/python/python3-pygments_2.21.1.bb
@@ -5,7 +5,7 @@ LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=36a13c90514e2899f1eba7f41c3ee592"
 
 inherit python_hatchling
-SRC_URI[sha256sum] = "610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c"
+SRC_URI[sha256sum] = "53c6f74de0141a082ac434e208b3f467b4698804b75b40e5e1570f331b04243d"
 
 RDEPENDS:${PN} += "python3-html"
 
-- 
2.47.1


--===============6776286973310211194==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pygments-upgrade-2.21.0-2.21.1.patch"

RnJvbSAwYTdmNGVjMjlmMWUxNWQwY2NmMTQ3ZjU1ZjdkMWQ5OTBhNGMwMGE2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTY6MjU6MzAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXB5Z21lbnRzOiB1cGdyYWRlIDIuMjEuMCAtPiAyLjIxLjEKClZlcnNpb24gMi4yMS4x
Ci0tLS0tLS0tLS0tLS0tCihyZWxlYXNlZCBEZWNlbWJlciAyMm5kLCAyMDI2KQoKLSBGaXhlZCBz
dXBlcmxpbmVhciByZWdleCBibG93dXAgYnVncyBhbmQgaW5maW5pdGUgbG9vcHM6Ci0gRml4ZWQg
YnVnczoKLS0tLS0tLS0tLS0tLS0KLS0tCiAuLi4ve3B5dGhvbjMtcHlnbWVudHNfMi4yMS4wLmJi
ID0+IHB5dGhvbjMtcHlnbWVudHNfMi4yMS4xLmJifSAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3tweXRob24zLXB5Z21lbnRzXzIuMjEuMC5iYiA9PiBweXRob24zLXB5Z21lbnRz
XzIuMjEuMS5iYn0gKDgxJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0
aG9uL3B5dGhvbjMtcHlnbWVudHNfMi4yMS4wLmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5
dGhvbi9weXRob24zLXB5Z21lbnRzXzIuMjEuMS5iYgpzaW1pbGFyaXR5IGluZGV4IDgxJQpyZW5h
bWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHlnbWVudHNfMi4y
MS4wLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHln
bWVudHNfMi4yMS4xLmJiCmluZGV4IGI1OGU1OGE3NDUuLjdhMWFjMzNmZmQgMTAwNjQ0Ci0tLSBh
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weWdtZW50c18yLjIxLjAuYmIK
KysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Z21lbnRzXzIuMjEu
MS5iYgpAQCAtNSw3ICs1LDcgQEAgTElDRU5TRSA9ICJCU0QtMi1DbGF1c2UiCiBMSUNfRklMRVNf
Q0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFO21kNT0zNmExM2M5MDUxNGUyODk5ZjFlYmE3ZjQxYzNl
ZTU5MiIKIAogaW5oZXJpdCBweXRob25faGF0Y2hsaW5nCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAi
NjEwY2E3NTFjOWJjMjQ5MmIzOGViOWEzOGE3ZmJjOTNlZGJiYjJkNzE4MmVkYWYzNGU2NmFlNDkz
ZGVlNWM4YyIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICI1M2M2Zjc0ZGUwMTQxYTA4MmFjNDM0ZTIw
OGIzZjQ2N2I0Njk4ODA0Yjc1YjQwZTVlMTU3MGYzMzFiMDQyNDNkIgogCiBSREVQRU5EUzoke1BO
fSArPSAicHl0aG9uMy1odG1sIgogCi0tIAoyLjQ3LjEKCg==

--===============6776286973310211194==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pygments-changelog.txt"

Version 2.21.1
--------------
(released December 22nd, 2026)

- Fixed superlinear regex blowup bugs and infinite loops:
- Fixed bugs:
--------------

--===============6776286973310211194==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pygments-2.21.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/pygments-2.21.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/pygments-2.21.0.dist-info -> /usr/lib/python3.15/site-packages/pygments-2.21.1.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-pygments (sysroot):
  /usr/lib/python3.15/site-packages/pygments-2.21.0.dist-info moved to /usr/lib/python3.15/site-packages/pygments-2.21.1.dist-info

--===============6776286973310211194==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pygments: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/pygments/pygments-2.21.0.tar.gz" to "https://files.pythonhosted.org/packages/source/p/pygments/pygments-2.21.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-pygments: PV changed from "2.21.0" to "2.21.1"
packages/x86-64-v3-poky-linux/python3-pygments: PKGV changed from 2.21.0 [default] to 2.21.1 [default]
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-dbg: PV changed from "2.21.0" to "2.21.1"
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-dbg: PKGV changed from 2.21.0 [default] to 2.21.1 [default]
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-dev: PV changed from "2.21.0" to "2.21.1"
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-dev: PKGV changed from 2.21.0 [default] to 2.21.1 [default]
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-doc: PV changed from "2.21.0" to "2.21.1"
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-doc: PKGV changed from 2.21.0 [default] to 2.21.1 [default]
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-locale: PV changed from "2.21.0" to "2.21.1"
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-locale: PKGV changed from 2.21.0 [default] to 2.21.1 [default]
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-src: PV changed from "2.21.0" to "2.21.1"
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-src: PKGV changed from 2.21.0 [default] to 2.21.1 [default]
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-staticdev: PV changed from "2.21.0" to "2.21.1"
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments-staticdev: PKGV changed from 2.21.0 [default] to 2.21.1 [default]
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments: PV changed from "2.21.0" to "2.21.1"
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments: PKGV changed from 2.21.0 [default] to 2.21.1 [default]
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pygments-2.21.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/pygments-2.21.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/pygments-2.21.0.dist-info -> /usr/lib/python3.15/site-packages/pygments-2.21.1.dist-info
packages/x86-64-v3-poky-linux/python3-pygments/python3-pygments: PKGSIZE changed from 8983769 to 9004240 (+0%)
Changes to packages/x86-64-v3-poky-linux/python3-pygments (sysroot):
  /usr/lib/python3.15/site-packages/pygments-2.21.0.dist-info moved to /usr/lib/python3.15/site-packages/pygments-2.21.1.dist-info

--===============6776286973310211194==--
