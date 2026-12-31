Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30146.1798694806853012995
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:26:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ASJjFjNK;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=diM41MFT;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a2ca90a1d9-42d9fe3c-ff50-4252-bf95-e4082cd88f1b-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798694806;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=dwgDMUUNPUpsKBAuwU3NI5w8U+v4Lnq4R7GjcWMSo8M=;
	b=ASJjFjNK5pWimrF5+kWgb9MHD9OzCwWbE1Fp793yx1uCq81OddQCa6h7GGNP8EM3
	bXmHgmzkoxmLzmoz9TYBQRNtTJbSnGkCNCtTGA5LVW6O9OFeQAD8400RfYYntCAXFl9
	hYdJSA9S6nXkgtAdj03u+JBSYfdLy1hmBVzqhR20=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798694806;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=dwgDMUUNPUpsKBAuwU3NI5w8U+v4Lnq4R7GjcWMSo8M=;
	b=diM41MFTgYB8EI7PfnE+0/GLxjdmeBI9IpVC3wUe0fWYq2rO282jc4wJhRaMWvfD
	SuwALJ54agdELaDIYNoHy/N7vBIHzgjCj/l63X5BMa9UgHxVQSFdyowEJosOeyywMTb
	7Prq1fF1TV+JxmxOPnLlQ1OPIua3C6H5kkI5E4Dg=
Content-Type: multipart/mixed; boundary="===============8749647327760956840=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Joshua Watt <JPEWhacker@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] diffoscope: upgrading to 344 SUCCEEDED
Message-ID: <010101a2ca90a1d9-42d9fe3c-ff50-4252-bf95-e4082cd88f1b-000000@us-west-2.amazonses.com>
Date: Thu, 31 Dec 2026 05:26:45 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.31-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 05:26:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253872

--===============8749647327760956840==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *diffoscope* to *344* has Succeeded.

Next steps:
    - apply the patch: git am 0001-diffoscope-upgrade-341-344.patch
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
From ede50e289a42f1d76f8c5fa6abc440dbd942a7a2 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 31 Dec 2026 05:26:40 +0000
Subject: [PATCH] diffoscope: upgrade 341 -> 344

---
 .../diffoscope/{diffoscope_341.bb => diffoscope_344.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/diffoscope/{diffoscope_341.bb => diffoscope_344.bb} (93%)

diff --git a/meta/recipes-support/diffoscope/diffoscope_341.bb b/meta/recipes-support/diffoscope/diffoscope_344.bb
similarity index 93%
rename from meta/recipes-support/diffoscope/diffoscope_341.bb
rename to meta/recipes-support/diffoscope/diffoscope_344.bb
index bd9d36e363..ce60d2bef0 100644
--- a/meta/recipes-support/diffoscope/diffoscope_341.bb
+++ b/meta/recipes-support/diffoscope/diffoscope_344.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "36639483205251f3f2b8ff94c2dc9da25f91d009c1004d3d42b48474ebb6b2db"
+SRC_URI[sha256sum] = "37e2191e5ea565e2feacfb8caa9e8761963224ec6008b1b4383f672bb6a5a4de"
 
 RDEPENDS:${PN} += "\
         binutils \
-- 
2.47.1


--===============8749647327760956840==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dbg: PV changed from "341" to "344"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dbg: PKGV changed from 341 [default] to 344 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dev: PV changed from "341" to "344"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dev: PKGV changed from 341 [default] to 344 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-doc: PV changed from "341" to "344"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-doc: PKGV changed from 341 [default] to 344 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-locale: PV changed from "341" to "344"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-locale: PKGV changed from 341 [default] to 344 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-src: PV changed from "341" to "344"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-src: PKGV changed from 341 [default] to 344 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-staticdev: PV changed from "341" to "344"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-staticdev: PKGV changed from 341 [default] to 344 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: PV changed from "341" to "344"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: PKGV changed from 341 [default] to 344 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: FILELIST: directory renamed /usr/lib/python3.15/site-packages/diffoscope-341.dist-info -> /usr/lib/python3.15/site-packages/diffoscope-344.dist-info, directory renamed /usr/lib/python3.15/site-packages/diffoscope-341.dist-info/licenses -> /usr/lib/python3.15/site-packages/diffoscope-344.dist-info/licenses
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: PKGSIZE changed from 1452372 to 1455497 (+0%)
packages/x86-64-v3-poky-linux/diffoscope: PV changed from "341" to "344"
packages/x86-64-v3-poky-linux/diffoscope: SRC_URI changed from "https://files.pythonhosted.org/packages/source/d/diffoscope/diffoscope-341.tar.gz" to "https://files.pythonhosted.org/packages/source/d/diffoscope/diffoscope-344.tar.gz"
packages/x86-64-v3-poky-linux/diffoscope: PKGV changed from 341 [default] to 344 [default]
Changes to packages/x86-64-v3-poky-linux/diffoscope (sysroot):
  /usr/lib/python3.15/site-packages/diffoscope-341.dist-info moved to /usr/lib/python3.15/site-packages/diffoscope-344.dist-info

--===============8749647327760956840==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-diffoscope-upgrade-341-344.patch"

RnJvbSBlZGU1MGUyODlhNDJmMWQ3NmY4YzVmYTZhYmM0NDBkYmQ5NDJhN2EyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMzEgRGVjIDIwMjYgMDU6MjY6NDAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBk
aWZmb3Njb3BlOiB1cGdyYWRlIDM0MSAtPiAzNDQKCi0tLQogLi4uL2RpZmZvc2NvcGUve2RpZmZv
c2NvcGVfMzQxLmJiID0+IGRpZmZvc2NvcGVfMzQ0LmJifSAgICAgICAgIHwgMiArLQogMSBmaWxl
IGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNp
cGVzLXN1cHBvcnQvZGlmZm9zY29wZS97ZGlmZm9zY29wZV8zNDEuYmIgPT4gZGlmZm9zY29wZV8z
NDQuYmJ9ICg5MyUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvZGlmZm9zY29w
ZS9kaWZmb3Njb3BlXzM0MS5iYiBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2RpZmZvc2NvcGUvZGlm
Zm9zY29wZV8zNDQuYmIKc2ltaWxhcml0eSBpbmRleCA5MyUKcmVuYW1lIGZyb20gbWV0YS9yZWNp
cGVzLXN1cHBvcnQvZGlmZm9zY29wZS9kaWZmb3Njb3BlXzM0MS5iYgpyZW5hbWUgdG8gbWV0YS9y
ZWNpcGVzLXN1cHBvcnQvZGlmZm9zY29wZS9kaWZmb3Njb3BlXzM0NC5iYgppbmRleCBiZDlkMzZl
MzYzLi5jZTYwZDJiZWYwIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9kaWZmb3Nj
b3BlL2RpZmZvc2NvcGVfMzQxLmJiCisrKyBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2RpZmZvc2Nv
cGUvZGlmZm9zY29wZV8zNDQuYmIKQEAgLTEwLDcgKzEwLDcgQEAgTElDX0ZJTEVTX0NIS1NVTSA9
ICJmaWxlOi8vQ09QWUlORzttZDU9ZDMyMjM5YmNiNjczNDYzYWI4NzRlODBkNDdmYWU1MDQiCiAK
IGluaGVyaXQgcHlwaSBzZXR1cHRvb2xzMwogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiMzY2Mzk0
ODMyMDUyNTFmM2YyYjhmZjk0YzJkYzlkYTI1ZjkxZDAwOWMxMDA0ZDNkNDJiNDg0NzRlYmI2YjJk
YiIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICIzN2UyMTkxZTVlYTU2NWUyZmVhY2ZiOGNhYTllODc2
MTk2MzIyNGVjNjAwOGIxYjQzODNmNjcyYmI2YTVhNGRlIgogCiBSREVQRU5EUzoke1BOfSArPSAi
XAogICAgICAgICBiaW51dGlscyBcCi0tIAoyLjQ3LjEKCg==

--===============8749647327760956840==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/diffoscope/diffoscope: FILELIST: directory renamed /usr/lib/python3.15/site-packages/diffoscope-341.dist-info/licenses -> /usr/lib/python3.15/site-packages/diffoscope-344.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/diffoscope-341.dist-info -> /usr/lib/python3.15/site-packages/diffoscope-344.dist-info
Changes to packages/x86-64-v3-poky-linux/diffoscope (sysroot):
  /usr/lib/python3.15/site-packages/diffoscope-341.dist-info moved to /usr/lib/python3.15/site-packages/diffoscope-344.dist-info

--===============8749647327760956840==--
