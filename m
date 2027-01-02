Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5184.1798867436338740300
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 21:23:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=HKnALOVJ;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=i6yvYafn;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2d4dac004-aac71a09-76b7-4e87-b938-004a8e7f2b2e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798867435;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=E4H4xiOkYDTXXu0JJlIAM92AV4OFOALS7zpr1cGhyAc=;
	b=HKnALOVJ8IMBOPVewC6Ge2R86ovyqZgtNlEmwuUTMWt+aVwVWLRvxDKOdCadwBpN
	gj1p6x3MuuZGvkMQ1kvRYa1qxMAuAeySAwjwcVgSPLywaXXb6QnS9wLoSjuOQVtiU/S
	DaIXw3Q6Ff1jplZSOGtjroonpmvSHM50wELBdmhE=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798867435;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=E4H4xiOkYDTXXu0JJlIAM92AV4OFOALS7zpr1cGhyAc=;
	b=i6yvYafnuCfJG/UQxldykQAS9rGKxYANh/TPMQdQE9tUyiB8m5e31hgPp4F+ljS7
	SCf2Y87iFg5Kd/CyYvCyb5K254BaCfw8rtpZn/aftjuJMKyYn3DjnB98JiGuIRK8T/1
	cKBdomi4FX5icp6fz9oGiwAGyA9vP7K1DupOupoE=
Content-Type: multipart/mixed; boundary="===============1304147081212680833=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pycparser: upgrading to 3.13 SUCCEEDED
Message-ID: <010101a2d4dac004-aac71a09-76b7-4e87-b938-004a8e7f2b2e-000000@us-west-2.amazonses.com>
Date: Sat, 2 Jan 2027 05:23:55 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2027.01.02-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 02 Jan 2027 05:24:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253920

--===============1304147081212680833==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pycparser* to *3.13* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pycparser-upgrade-3.12-3.13.patch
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
From 929445db2d9ecdfd01b8071ef236ca950be38b30 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 2 Jan 2027 05:23:49 +0000
Subject: [PATCH] python3-pycparser: upgrade 3.12 -> 3.13

---
 .../{python3-pycparser_3.12.bb => python3-pycparser_3.13.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pycparser_3.12.bb => python3-pycparser_3.13.bb} (83%)

diff --git a/meta/recipes-devtools/python/python3-pycparser_3.12.bb b/meta/recipes-devtools/python/python3-pycparser_3.13.bb
similarity index 83%
rename from meta/recipes-devtools/python/python3-pycparser_3.12.bb
rename to meta/recipes-devtools/python/python3-pycparser_3.13.bb
index a08d34ba56..c77528d2d6 100644
--- a/meta/recipes-devtools/python/python3-pycparser_3.12.bb
+++ b/meta/recipes-devtools/python/python3-pycparser_3.13.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/eliben/pycparser"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c453675224ee9a35b46135214d26c055"
 
-SRC_URI[sha256sum] = "f03387877eab82ce01bbdfd0ba7252ee55a90b1c708d5129e2ce915475cf1db6"
+SRC_URI[sha256sum] = "6a1b2214c736bc4a3b63775f12e9294dff7ce84665c25aa1110841aeba0515c3"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.47.1


--===============1304147081212680833==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pycparser: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/pycparser/pycparser-3.12.tar.gz" to "https://files.pythonhosted.org/packages/source/p/pycparser/pycparser-3.13.tar.gz"
packages/x86-64-v3-poky-linux/python3-pycparser: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-pycparser: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-dbg: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-dbg: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-dev: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-dev: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-doc: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-doc: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-locale: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-locale: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-src: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-src: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-staticdev: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser-staticdev: PV changed from "3.12" to "3.13"
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pycparser-3.12.dist-info -> /usr/lib/python3.15/site-packages/pycparser-3.13.dist-info, directory renamed /usr/lib/python3.15/site-packages/pycparser-3.12.dist-info/licenses -> /usr/lib/python3.15/site-packages/pycparser-3.13.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser: PKGV changed from 3.12 [default] to 3.13 [default]
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser: PKGSIZE changed from 610273 to 621735 (+2%)
packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser: PV changed from "3.12" to "3.13"
Changes to packages/x86-64-v3-poky-linux/python3-pycparser (sysroot):
  /usr/lib/python3.15/site-packages/pycparser-3.12.dist-info moved to /usr/lib/python3.15/site-packages/pycparser-3.13.dist-info

--===============1304147081212680833==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pycparser/python3-pycparser: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pycparser-3.12.dist-info -> /usr/lib/python3.15/site-packages/pycparser-3.13.dist-info, directory renamed /usr/lib/python3.15/site-packages/pycparser-3.12.dist-info/licenses -> /usr/lib/python3.15/site-packages/pycparser-3.13.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-pycparser (sysroot):
  /usr/lib/python3.15/site-packages/pycparser-3.12.dist-info moved to /usr/lib/python3.15/site-packages/pycparser-3.13.dist-info

--===============1304147081212680833==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pycparser-upgrade-3.12-3.13.patch"

RnJvbSA5Mjk0NDVkYjJkOWVjZGZkMDFiODA3MWVmMjM2Y2E5NTBiZTM4YjMwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMiBKYW4gMjAyNyAwNToyMzo0OSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtcHljcGFyc2VyOiB1cGdyYWRlIDMuMTIgLT4gMy4xMwoKLS0tCiAuLi4ve3B5dGhvbjMt
cHljcGFyc2VyXzMuMTIuYmIgPT4gcHl0aG9uMy1weWNwYXJzZXJfMy4xMy5iYn0gICAgfCAyICst
CiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBt
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLXB5Y3BhcnNlcl8zLjEyLmJiID0+
IHB5dGhvbjMtcHljcGFyc2VyXzMuMTMuYmJ9ICg4MyUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y3BhcnNlcl8zLjEyLmJiIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y3BhcnNlcl8zLjEzLmJiCnNpbWlsYXJpdHkg
aW5kZXggODMlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My1weWNwYXJzZXJfMy4xMi5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhv
bi9weXRob24zLXB5Y3BhcnNlcl8zLjEzLmJiCmluZGV4IGEwOGQzNGJhNTYuLmM3NzUyOGQyZDYg
MTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weWNwYXJz
ZXJfMy4xMi5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHlj
cGFyc2VyXzMuMTMuYmIKQEAgLTMsNyArMyw3IEBAIEhPTUVQQUdFID0gImh0dHBzOi8vZ2l0aHVi
LmNvbS9lbGliZW4vcHljcGFyc2VyIgogTElDRU5TRSA9ICJCU0QtMy1DbGF1c2UiCiBMSUNfRklM
RVNfQ0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFO21kNT1jNDUzNjc1MjI0ZWU5YTM1YjQ2MTM1MjE0
ZDI2YzA1NSIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gImYwMzM4Nzg3N2VhYjgyY2UwMWJiZGZk
MGJhNzI1MmVlNTVhOTBiMWM3MDhkNTEyOWUyY2U5MTU0NzVjZjFkYjYiCitTUkNfVVJJW3NoYTI1
NnN1bV0gPSAiNmExYjIyMTRjNzM2YmM0YTNiNjM3NzVmMTJlOTI5NGRmZjdjZTg0NjY1YzI1YWEx
MTEwODQxYWViYTA1MTVjMyIKIAogaW5oZXJpdCBweXBpIHB5dGhvbl9zZXR1cHRvb2xzX2J1aWxk
X21ldGEKIAotLSAKMi40Ny4xCgo=

--===============1304147081212680833==--
