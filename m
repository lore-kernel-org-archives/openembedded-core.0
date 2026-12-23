Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14230.1798044374729426156
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=tU/MTSxY;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=dYTfE7Zm;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a2a3cbd448-ce8f231b-f66b-4319-99e6-9df6f8939112-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044374;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=TCJ3XYNsmhzqaJ24h5Em3VpbYr1Bl2zVJ3oTS3rmjDU=;
	b=tU/MTSxYvHEPGbq3BDIepEad4POaOz6h+w2hQBeLSh850PaUsxtc67LrPQFVg4R0
	rZnG5+wdQQ0L6FNjYKC03H75MvnBRFrVYa1VRJyOwaWV24LEiAHSprwKbicTipFrHXt
	82RRpNFYfB3sqT5CXm8ZJ3nzipkgcfZ6/PjTRwC8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044374;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=TCJ3XYNsmhzqaJ24h5Em3VpbYr1Bl2zVJ3oTS3rmjDU=;
	b=dYTfE7Zm67wn13EJKIchBxXXR4wc7Y8BUzRgL4GAgXwDxyQllK8iq7O1P8SmsSQC
	Ee2lmhXNSy2L6rqToWxRoUZwh4IcFgFcwd8Kj/RB3CFkhvNV82xycrwbNQdcNXxdwh6
	HasW02J0xDAVK1ZZ5FbPpa0z/zwTcLO+TCuALZto=
Content-Type: multipart/mixed; boundary="===============3718431389155468372=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-jsonpointer: upgrading to 3.13 SUCCEEDED
Message-ID: <010101a2a3cbd448-ce8f231b-f66b-4319-99e6-9df6f8939112-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:14 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253622

--===============3718431389155468372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-jsonpointer* to *3.13* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-jsonpointer-upgrade-3.12-3.13.patch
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
From 35610ced9351b8ad30cef64e3b67347edf891108 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 23 Dec 2026 15:50:05 +0000
Subject: [PATCH] python3-jsonpointer: upgrade 3.12 -> 3.13

---
 ...{python3-jsonpointer_3.12.bb => python3-jsonpointer_3.13.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-jsonpointer_3.12.bb => python3-jsonpointer_3.13.bb} (89%)

diff --git a/meta/recipes-devtools/python/python3-jsonpointer_3.12.bb b/meta/recipes-devtools/python/python3-jsonpointer_3.13.bb
similarity index 89%
rename from meta/recipes-devtools/python/python3-jsonpointer_3.12.bb
rename to meta/recipes-devtools/python/python3-jsonpointer_3.13.bb
index 9731ddb557..1147b412c9 100644
--- a/meta/recipes-devtools/python/python3-jsonpointer_3.12.bb
+++ b/meta/recipes-devtools/python/python3-jsonpointer_3.13.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=32b15c843b7a329130f4e266a281ebb3"
 
 inherit pypi ptest python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "7a3dcc11b64053eaa9c549e85e413f8d40a075215f793a331bed9182a14251ae"
+SRC_URI[sha256sum] = "55582f38c602adab3fb6866643d5aa60c5744c716f1aec98f943f3d5bccebf20"
 
 SRC_URI += " \
 	file://run-ptest \
-- 
2.47.1


--===============3718431389155468372==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-jsonpointer-upgrade-3.12-3.13.patch"

RnJvbSAzNTYxMGNlZDkzNTFiOGFkMzBjZWY2NGUzYjY3MzQ3ZWRmODkxMTA4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTU6NTA6MDUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLWpzb25wb2ludGVyOiB1cGdyYWRlIDMuMTIgLT4gMy4xMwoKLS0tCiAuLi57cHl0aG9u
My1qc29ucG9pbnRlcl8zLjEyLmJiID0+IHB5dGhvbjMtanNvbnBvaW50ZXJfMy4xMy5iYn0gfCAy
ICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFt
ZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLWpzb25wb2ludGVyXzMuMTIu
YmIgPT4gcHl0aG9uMy1qc29ucG9pbnRlcl8zLjEzLmJifSAoODklKQoKZGlmZiAtLWdpdCBhL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1qc29ucG9pbnRlcl8zLjEyLmJiIGIv
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWpzb25wb2ludGVyXzMuMTMuYmIK
c2ltaWxhcml0eSBpbmRleCA4OSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5
dGhvbi9weXRob24zLWpzb25wb2ludGVyXzMuMTIuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1k
ZXZ0b29scy9weXRob24vcHl0aG9uMy1qc29ucG9pbnRlcl8zLjEzLmJiCmluZGV4IDk3MzFkZGI1
NTcuLjExNDdiNDEyYzkgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy1qc29ucG9pbnRlcl8zLjEyLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9w
eXRob24vcHl0aG9uMy1qc29ucG9pbnRlcl8zLjEzLmJiCkBAIC01LDcgKzUsNyBAQCBMSUNfRklM
RVNfQ0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFLnR4dDttZDU9MzJiMTVjODQzYjdhMzI5MTMwZjRl
MjY2YTI4MWViYjMiCiAKIGluaGVyaXQgcHlwaSBwdGVzdCBweXRob25fc2V0dXB0b29sc19idWls
ZF9tZXRhCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI3YTNkY2MxMWI2NDA1M2VhYTljNTQ5ZTg1
ZTQxM2Y4ZDQwYTA3NTIxNWY3OTNhMzMxYmVkOTE4MmExNDI1MWFlIgorU1JDX1VSSVtzaGEyNTZz
dW1dID0gIjU1NTgyZjM4YzYwMmFkYWIzZmI2ODY2NjQzZDVhYTYwYzU3NDRjNzE2ZjFhZWM5OGY5
NDNmM2Q1YmNjZWJmMjAiCiAKIFNSQ19VUkkgKz0gIiBcCiAJZmlsZTovL3J1bi1wdGVzdCBcCi0t
IAoyLjQ3LjEKCg==

--===============3718431389155468372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer: FILELIST: directory renamed /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info -> /usr/lib/python3.15/site-packages/jsonpointer-3.13.dist-info, directory renamed /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/licenses -> /usr/lib/python3.15/site-packages/jsonpointer-3.13.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-jsonpointer (sysroot):
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info moved to /usr/lib/python3.15/site-packages/jsonpointer-3.13.dist-info

--===============3718431389155468372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-jsonpointer: SRC_URI changed from "https://files.pythonhosted.org/packages/source/j/jsonpointer/jsonpointer-3.12.tar.gz file://run-ptest" to "https://files.pythonhosted.org/packages/source/j/jsonpointer/jsonpointer-3.13.tar.gz file://run-ptest"
packages/x86-64-v3-poky-linux/python3-jsonpointer: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-dbg: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-dbg: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-dev: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-dev: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-doc: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-doc: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-locale: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-locale: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-ptest: PKGSIZE changed from 54827 to 58745 (+7%)
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-ptest: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-ptest: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-src: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-src: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-staticdev: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-staticdev: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer: PKGSIZE changed from 43013 to 43336 (+1%)
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer: FILELIST: directory renamed /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info -> /usr/lib/python3.15/site-packages/jsonpointer-3.13.dist-info, directory renamed /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/licenses -> /usr/lib/python3.15/site-packages/jsonpointer-3.13.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer: PV changed from "3.12" to "3.13"
Changes to packages/x86-64-v3-poky-linux/python3-jsonpointer (sysroot):
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info moved to /usr/lib/python3.15/site-packages/jsonpointer-3.13.dist-info

--===============3718431389155468372==--
