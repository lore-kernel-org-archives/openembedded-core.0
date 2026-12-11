Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6575.1796970923501856124
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 22:35:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Zlm37Fd3;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=IgYy5abw;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a263d042b7-32ea9ec3-2d80-4474-ab73-edad9969d74e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796970922;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=Yc/eN/cBvG6w8zyOHiFQj8vUNmO4HIZndbkuZsmdHNM=;
	b=Zlm37Fd3TKciCm9shFfjiLVdQvCRprmTwIwzBMkBCg3fkoH/vWGkrVUc0wvpZpbL
	X3W2Imxi0SvTcaVc9fjH6puObhCefJcYSdg0kFirxyYla0/dcN2P3DUH7ck87lRskAF
	OtX34c64eF5QGZgmNF5/LWt/+rU1KQDBBx3wQMM8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796970922;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=Yc/eN/cBvG6w8zyOHiFQj8vUNmO4HIZndbkuZsmdHNM=;
	b=IgYy5abwEr3wXj0gx1rb8PdFBuqv8hJ8cvf4pc0q9XIa9zRPnSjaKCUyY1Hm9hgu
	UqNahjJJi9MFHel3HftDGUNL3RQbRSNB2pYfa5oIVNsyOocU/HpH+OZXqRRVivEpTzv
	d7GkRaEpELroVDu/9na5bekNNjLHUEMDUvtyVOUE=
Content-Type: multipart/mixed; boundary="===============1421541955373194974=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] mpg123: upgrading to 1.34.1 SUCCEEDED
Message-ID: <010101a263d042b7-32ea9ec3-2d80-4474-ab73-edad9969d74e-000000@us-west-2.amazonses.com>
Date: Fri, 11 Dec 2026 06:35:22 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:35:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252596

--===============1421541955373194974==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *mpg123* to *1.34.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-mpg123-upgrade-1.34.0-1.34.1.patch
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
From 16a5cdf746dc5ecdc838fef09e3b252014af84bb Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 11 Dec 2026 06:26:17 +0000
Subject: [PATCH] mpg123: upgrade 1.34.0 -> 1.34.1

1.34.1
------
- compat: build fix on win32 without unistd.h (stray define, sorry)
---
 .../mpg123/{mpg123_1.34.0.bb => mpg123_1.34.1.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-multimedia/mpg123/{mpg123_1.34.0.bb => mpg123_1.34.1.bb} (96%)

diff --git a/meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb b/meta/recipes-multimedia/mpg123/mpg123_1.34.1.bb
similarity index 96%
rename from meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb
rename to meta/recipes-multimedia/mpg123/mpg123_1.34.1.bb
index f7c7e839ac..f5f977c4ed 100644
--- a/meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb
+++ b/meta/recipes-multimedia/mpg123/mpg123_1.34.1.bb
@@ -10,7 +10,7 @@ LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=e7b9c15fcfb986abb4cc5e8400a24169"
 
 SRC_URI = "https://www.mpg123.de/download/${BP}.tar.bz2"
-SRC_URI[sha256sum] = "1973178986722c26d960ff706607fa409f657c06fba33b085cdf86e76a495e57"
+SRC_URI[sha256sum] = "e96ff1978a60511fa2e23c06bcd056d81f57e2a11de7d3dcbbaca71975fcb0ad"
 
 UPSTREAM_CHECK_REGEX = "mpg123-(?P<pver>\d+(\.\d+)+)\.tar"
 
-- 
2.47.1


--===============1421541955373194974==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="mpg123-changelog.txt"

1.34.1
------
- compat: build fix on win32 without unistd.h (stray define, sorry)

--===============1421541955373194974==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-mpg123-upgrade-1.34.0-1.34.1.patch"

RnJvbSAxNmE1Y2RmNzQ2ZGM1ZWNkYzgzOGZlZjA5ZTNiMjUyMDE0YWY4NGJiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTEgRGVjIDIwMjYgMDY6MjY6MTcgKzAwMDAKU3ViamVjdDogW1BBVENIXSBt
cGcxMjM6IHVwZ3JhZGUgMS4zNC4wIC0+IDEuMzQuMQoKMS4zNC4xCi0tLS0tLQotIGNvbXBhdDog
YnVpbGQgZml4IG9uIHdpbjMyIHdpdGhvdXQgdW5pc3RkLmggKHN0cmF5IGRlZmluZSwgc29ycnkp
Ci0tLQogLi4uL21wZzEyMy97bXBnMTIzXzEuMzQuMC5iYiA9PiBtcGcxMjNfMS4zNC4xLmJifSAg
ICAgICAgICAgICAgIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRl
bGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvbXBnMTIzL3ttcGcxMjNf
MS4zNC4wLmJiID0+IG1wZzEyM18xLjM0LjEuYmJ9ICg5NiUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9y
ZWNpcGVzLW11bHRpbWVkaWEvbXBnMTIzL21wZzEyM18xLjM0LjAuYmIgYi9tZXRhL3JlY2lwZXMt
bXVsdGltZWRpYS9tcGcxMjMvbXBnMTIzXzEuMzQuMS5iYgpzaW1pbGFyaXR5IGluZGV4IDk2JQpy
ZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9tcGcxMjMvbXBnMTIzXzEuMzQuMC5i
YgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvbXBnMTIzL21wZzEyM18xLjM0LjEu
YmIKaW5kZXggZjdjN2U4MzlhYy4uZjVmOTc3YzRlZCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVz
LW11bHRpbWVkaWEvbXBnMTIzL21wZzEyM18xLjM0LjAuYmIKKysrIGIvbWV0YS9yZWNpcGVzLW11
bHRpbWVkaWEvbXBnMTIzL21wZzEyM18xLjM0LjEuYmIKQEAgLTEwLDcgKzEwLDcgQEAgTElDRU5T
RSA9ICJMR1BMLTIuMS1vbmx5IgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vQ09QWUlORztt
ZDU9ZTdiOWMxNWZjZmI5ODZhYmI0Y2M1ZTg0MDBhMjQxNjkiCiAKIFNSQ19VUkkgPSAiaHR0cHM6
Ly93d3cubXBnMTIzLmRlL2Rvd25sb2FkLyR7QlB9LnRhci5iejIiCi1TUkNfVVJJW3NoYTI1NnN1
bV0gPSAiMTk3MzE3ODk4NjcyMmMyNmQ5NjBmZjcwNjYwN2ZhNDA5ZjY1N2MwNmZiYTMzYjA4NWNk
Zjg2ZTc2YTQ5NWU1NyIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICJlOTZmZjE5NzhhNjA1MTFmYTJl
MjNjMDZiY2QwNTZkODFmNTdlMmExMWRlN2QzZGNiYmFjYTcxOTc1ZmNiMGFkIgogCiBVUFNUUkVB
TV9DSEVDS19SRUdFWCA9ICJtcGcxMjMtKD9QPHB2ZXI+XGQrKFwuXGQrKSspXC50YXIiCiAKLS0g
CjIuNDcuMQoK

--===============1421541955373194974==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/mpg123: PV changed from "1.34.0" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123: SRC_URI changed from "https://www.mpg123.de/download/mpg123-1.34.0.tar.bz2" to "https://www.mpg123.de/download/mpg123-1.34.1.tar.bz2"
packages/x86-64-v3-poky-linux/mpg123: PKGV changed from 1.34.0 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-dbg: PV changed from "1.34.0" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-dbg: PKGV changed from 1.34.0 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-dev: PV changed from "1.34.0" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-dev: PKGV changed from 1.34.0 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-doc: PV changed from "1.34.0" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-doc: PKGV changed from 1.34.0 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-locale: PV changed from "1.34.0" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-locale: PKGV changed from 1.34.0 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: PV changed from "1.34.0" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: PKGSIZE changed from 1940261 to 1940253 (-0%)
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: PKGV changed from 1.34.0 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: FILELIST: directory renamed /usr/src/debug/mpg123/1.34.0/src/include -> /usr/src/debug/mpg123/1.34.1/src/include, directory renamed /usr/src/debug/mpg123/1.34.0/src -> /usr/src/debug/mpg123/1.34.1/src, directory renamed /usr/src/debug/mpg123/1.34.0/src/libmpg123 -> /usr/src/debug/mpg123/1.34.1/src/libmpg123, directory renamed /usr/src/debug/mpg123/1.34.0/src/common -> /usr/src/debug/mpg123/1.34.1/src/common, directory renamed /usr/src/debug/mpg123/1.34.0/src/libout123 -> /usr/src/debug/mpg123/1.34.1/src/libout123, directory renamed /usr/src/debug/mpg123/1.34.0/src/libsyn123 -> /usr/src/debug/mpg123/1.34.1/src/libsyn123, directory renamed /usr/src/debug/mpg123/1.34.0/src/compat -> /usr/src/debug/mpg123/1.34.1/src/compat, directory renamed /usr/src/debug/mpg123/1.34.0/src/libout123/modules -> /usr/src/debug/mpg123/1.34.1/src/libout123/modules
packages/x86-64-v3-poky-linux/mpg123/mpg123-staticdev: PV changed from "1.34.0" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-staticdev: PKGV changed from 1.34.0 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123: PV changed from "1.34.0" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123: PKGV changed from 1.34.0 [default] to 1.34.1 [default]

--===============1421541955373194974==--
