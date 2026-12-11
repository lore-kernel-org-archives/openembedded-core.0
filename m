Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6476.1796970920499445852
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 22:35:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=l1/vuFOt;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=q2jdyTFb;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a263d0371d-aa90d3bc-5df5-451f-a2e1-84256e27aaac-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796970919;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=NQeZvPyNo7tSbvtFwzs3shfL+9J1S73E1JMNwhU9yKM=;
	b=l1/vuFOtw0G1FCMvo0P4DCP71AsVbYgC7L2Kuxe/+OVWlHE9QxaO7egaYpMzlIuL
	yh0g63pGsFLVhLQkvTFx7ZCHW4iRusPLq5jkuKeOJmVFwjjEe60gQEhn2PjeUPM/Cb9
	OL0igPNtZPTCsUimlEAqrGlQ+wrY5XYCg0h6qjqw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796970919;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=NQeZvPyNo7tSbvtFwzs3shfL+9J1S73E1JMNwhU9yKM=;
	b=q2jdyTFbqb8KceEABx5t5l23K67iuvxjkwVPYQEt5ITOhxh9+iHRbeXr0f+R6+oJ
	ur2yv2mdFiPN9uo0mam7ocNSkv4/4HAR0G3xgW0p4vOMja32OnRSWVbEvjXVyE6Z2wx
	W1kdQlS/ST3n0kmeePCOmBa+kKb36TvlNjiWZVEg=
Content-Type: multipart/mixed; boundary="===============2811265668227603692=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Marta Rybczynska <marta.rybczynska@ygreky.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-uritools: upgrading to 7.0.3 SUCCEEDED
Message-ID: <010101a263d0371d-aa90d3bc-5df5-451f-a2e1-84256e27aaac-000000@us-west-2.amazonses.com>
Date: Fri, 11 Dec 2026 06:35:19 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:35:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252589

--===============2811265668227603692==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-uritools* to *7.0.3* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-uritools-upgrade-7.0.2-7.0.3.patch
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
From d70dca83d0b318ed82ac2b9cc43ab8958b15788c Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 11 Dec 2026 05:47:22 +0000
Subject: [PATCH] python3-uritools: upgrade 7.0.2 -> 7.0.3

v7.0.3 (2026-12-08)
===================

- Restrict ``querysep`` in ``uricompose()`` to the reserved characters
  allowed in a query, except ``=``.

- Handle empty query names without values in ``uricompose()``.
- Various test improvements.
---
 .../{python3-uritools_7.0.2.bb => python3-uritools_7.0.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-uritools_7.0.2.bb => python3-uritools_7.0.3.bb} (79%)

diff --git a/meta/recipes-devtools/python/python3-uritools_7.0.2.bb b/meta/recipes-devtools/python/python3-uritools_7.0.3.bb
similarity index 79%
rename from meta/recipes-devtools/python/python3-uritools_7.0.2.bb
rename to meta/recipes-devtools/python/python3-uritools_7.0.3.bb
index 1fbcf28de8..e32d126230 100644
--- a/meta/recipes-devtools/python/python3-uritools_7.0.2.bb
+++ b/meta/recipes-devtools/python/python3-uritools_7.0.3.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/tkem/uritools/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=079933dfba36eb60b5e3512ca0ab61ae"
 
-SRC_URI[sha256sum] = "ca863bd6e5182238cb300bd2760be2d3b14216b7dec6bdd212ab668e957b09f1"
+SRC_URI[sha256sum] = "4b3583376a3c050028ff618130f6d9aa5a4a53326a0642c9c1dad851dd82bfb4"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-- 
2.47.1


--===============2811265668227603692==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-uritools-upgrade-7.0.2-7.0.3.patch"

RnJvbSBkNzBkY2E4M2QwYjMxOGVkODJhYzJiOWNjNDNhYjg5NThiMTU3ODhjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTEgRGVjIDIwMjYgMDU6NDc6MjIgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXVyaXRvb2xzOiB1cGdyYWRlIDcuMC4yIC0+IDcuMC4zCgp2Ny4wLjMgKDIwMjYtMTIt
MDgpCj09PT09PT09PT09PT09PT09PT0KCi0gUmVzdHJpY3QgYGBxdWVyeXNlcGBgIGluIGBgdXJp
Y29tcG9zZSgpYGAgdG8gdGhlIHJlc2VydmVkIGNoYXJhY3RlcnMKICBhbGxvd2VkIGluIGEgcXVl
cnksIGV4Y2VwdCBgYD1gYC4KCi0gSGFuZGxlIGVtcHR5IHF1ZXJ5IG5hbWVzIHdpdGhvdXQgdmFs
dWVzIGluIGBgdXJpY29tcG9zZSgpYGAuCi0gVmFyaW91cyB0ZXN0IGltcHJvdmVtZW50cy4KLS0t
CiAuLi4ve3B5dGhvbjMtdXJpdG9vbHNfNy4wLjIuYmIgPT4gcHl0aG9uMy11cml0b29sc183LjAu
My5iYn0gICAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRp
b24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLXVyaXRv
b2xzXzcuMC4yLmJiID0+IHB5dGhvbjMtdXJpdG9vbHNfNy4wLjMuYmJ9ICg3OSUpCgpkaWZmIC0t
Z2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXVyaXRvb2xzXzcuMC4y
LmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXVyaXRvb2xzXzcuMC4z
LmJiCnNpbWlsYXJpdHkgaW5kZXggNzklCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy11cml0b29sc183LjAuMi5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLXVyaXRvb2xzXzcuMC4zLmJiCmluZGV4IDFmYmNmMjhk
ZTguLmUzMmQxMjYyMzAgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy11cml0b29sc183LjAuMi5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0
aG9uL3B5dGhvbjMtdXJpdG9vbHNfNy4wLjMuYmIKQEAgLTQsNyArNCw3IEBAIEhPTUVQQUdFID0g
Imh0dHBzOi8vZ2l0aHViLmNvbS90a2VtL3VyaXRvb2xzLyIKIExJQ0VOU0UgPSAiTUlUIgogTElD
X0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9MDc5OTMzZGZiYTM2ZWI2MGI1ZTM1
MTJjYTBhYjYxYWUiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICJjYTg2M2JkNmU1MTgyMjM4Y2Iz
MDBiZDI3NjBiZTJkM2IxNDIxNmI3ZGVjNmJkZDIxMmFiNjY4ZTk1N2IwOWYxIgorU1JDX1VSSVtz
aGEyNTZzdW1dID0gIjRiMzU4MzM3NmEzYzA1MDAyOGZmNjE4MTMwZjZkOWFhNWE0YTUzMzI2YTA2
NDJjOWMxZGFkODUxZGQ4MmJmYjQiCiAKIGluaGVyaXQgcHlwaSBweXRob25fc2V0dXB0b29sc19i
dWlsZF9tZXRhIHB0ZXN0LXB5dGhvbi1weXRlc3QKIAotLSAKMi40Ny4xCgo=

--===============2811265668227603692==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-uritools: SRC_URI changed from "https://files.pythonhosted.org/packages/source/u/uritools/uritools-7.0.2.tar.gz" to "https://files.pythonhosted.org/packages/source/u/uritools/uritools-7.0.3.tar.gz"
packages/x86-64-v3-poky-linux/python3-uritools: PKGV changed from 7.0.2 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools: PV changed from "7.0.2" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dbg: PKGV changed from 7.0.2 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dbg: PV changed from "7.0.2" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dev: PKGV changed from 7.0.2 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dev: PV changed from "7.0.2" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-doc: PKGV changed from 7.0.2 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-doc: PV changed from "7.0.2" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-locale: PKGV changed from 7.0.2 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-locale: PV changed from "7.0.2" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PKGV changed from 7.0.2 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PKGSIZE changed from 69123 to 69157 (+0%)
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PV changed from "7.0.2" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-src: PKGV changed from 7.0.2 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-src: PV changed from "7.0.2" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-staticdev: PKGV changed from 7.0.2 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-staticdev: PV changed from "7.0.2" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PKGV changed from 7.0.2 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PKGSIZE changed from 83933 to 84199 (+0%)
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PV changed from "7.0.2" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info -> /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info, directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-uritools (sysroot):
  /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info moved to /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info

--===============2811265668227603692==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info -> /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info, directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-uritools (sysroot):
  /usr/lib/python3.15/site-packages/uritools-7.0.2.dist-info moved to /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info

--===============2811265668227603692==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-uritools-changelog.txt"

v7.0.3 (2026-12-08)
===================

- Restrict ``querysep`` in ``uricompose()`` to the reserved characters
  allowed in a query, except ``=``.

- Handle empty query names without values in ``uricompose()``.
- Various test improvements.

--===============2811265668227603692==--
