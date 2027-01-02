Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5147.1798867433607523111
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 21:23:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=hMArMAsM;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=arder2Vc;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a2d4dab540-9acec564-85f0-41e1-992d-1ff13c111d81-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798867432;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=58tHZKt+Umd/qgifs29kL+mfEE3VYEyweFsJunlWvU0=;
	b=hMArMAsM538ifIZpTc5Ea4x0aFdpt0MQ2CX0M8aCv6gJnlMDaHccrIs3v7/l/875
	2bqhNByzFBO3XKV2I8u7VElvL8wdmKpLiydK8u7kPHDuxCPnNx7+nrSaYvJTLv2I/AE
	BgLsDYR57MCejjzemfkL5hMtQa6XJKKky+Jusk0k=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798867432;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=58tHZKt+Umd/qgifs29kL+mfEE3VYEyweFsJunlWvU0=;
	b=arder2VccUocYfIwhDVopMOuBOyQfUuI1zwHGqHDUGR8P82Ri7EL527XOYZPwMEW
	1adpZZBBMxsO9Rd+8ZyACCSPt9q0b87kfGEGfrFm7V97a8rkw2UmZ3WSe/q0JxBaw8i
	pGHw9OQ2kKK+rZ0LotHjR10HMt5qrdpxcj27UIoE=
Content-Type: multipart/mixed; boundary="===============1903811913630695707=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-imagesize: upgrading to 2.0.3 SUCCEEDED
Message-ID: <010101a2d4dab540-9acec564-85f0-41e1-992d-1ff13c111d81-000000@us-west-2.amazonses.com>
Date: Sat, 2 Jan 2027 05:23:52 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2027.01.02-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 02 Jan 2027 05:24:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253918

--===============1903811913630695707==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-imagesize* to *2.0.3* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-imagesize-upgrade-2.0.2-2.0.3.patch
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
From 79a4b73ce594c49b1386ece3c9e96c9c22e82c81 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 2 Jan 2027 05:21:11 +0000
Subject: [PATCH] python3-imagesize: upgrade 2.0.2 -> 2.0.3

---
 .../{python3-imagesize_2.0.2.bb => python3-imagesize_2.0.3.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-imagesize_2.0.2.bb => python3-imagesize_2.0.3.bb} (78%)

diff --git a/meta/recipes-devtools/python/python3-imagesize_2.0.2.bb b/meta/recipes-devtools/python/python3-imagesize_2.0.3.bb
similarity index 78%
rename from meta/recipes-devtools/python/python3-imagesize_2.0.2.bb
rename to meta/recipes-devtools/python/python3-imagesize_2.0.3.bb
index b3d0dd73c2..cda1aa8ffc 100644
--- a/meta/recipes-devtools/python/python3-imagesize_2.0.2.bb
+++ b/meta/recipes-devtools/python/python3-imagesize_2.0.3.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/shibukawa/imagesize_py"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=0c128f0f7e8a02e1b83884c0b5a41cda"
 
-SRC_URI[sha256sum] = "04bb6059acb22cbc4bc4bd6f292bd8ade46cd9fa0aa26095eb94e21611d38196"
+SRC_URI[sha256sum] = "b8ab763e4ccac42ba1c74a8de03beecb663ec2a826bc3394c939e97980880608"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.47.1


--===============1903811913630695707==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-imagesize-upgrade-2.0.2-2.0.3.patch"

RnJvbSA3OWE0YjczY2U1OTRjNDliMTM4NmVjZTNjOWU5NmM5YzIyZTgyYzgxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMiBKYW4gMjAyNyAwNToyMToxMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtaW1hZ2VzaXplOiB1cGdyYWRlIDIuMC4yIC0+IDIuMC4zCgotLS0KIC4uLi97cHl0aG9u
My1pbWFnZXNpemVfMi4wLjIuYmIgPT4gcHl0aG9uMy1pbWFnZXNpemVfMi4wLjMuYmJ9ICB8IDIg
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1l
IG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtaW1hZ2VzaXplXzIuMC4yLmJi
ID0+IHB5dGhvbjMtaW1hZ2VzaXplXzIuMC4zLmJifSAoNzglKQoKZGlmZiAtLWdpdCBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1pbWFnZXNpemVfMi4wLjIuYmIgYi9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaW1hZ2VzaXplXzIuMC4zLmJiCnNpbWls
YXJpdHkgaW5kZXggNzglCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy1pbWFnZXNpemVfMi4wLjIuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy1pbWFnZXNpemVfMi4wLjMuYmIKaW5kZXggYjNkMGRkNzNjMi4uY2Rh
MWFhOGZmYyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LWltYWdlc2l6ZV8yLjAuMi5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMtaW1hZ2VzaXplXzIuMC4zLmJiCkBAIC0zLDcgKzMsNyBAQCBIT01FUEFHRSA9ICJodHRw
czovL2dpdGh1Yi5jb20vc2hpYnVrYXdhL2ltYWdlc2l6ZV9weSIKIExJQ0VOU0UgPSAiTUlUIgog
TElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRS5yc3Q7bWQ1PTBjMTI4ZjBmN2U4YTAy
ZTFiODM4ODRjMGI1YTQxY2RhIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiMDRiYjYwNTlhY2Iy
MmNiYzRiYzRiZDZmMjkyYmQ4YWRlNDZjZDlmYTBhYTI2MDk1ZWI5NGUyMTYxMWQzODE5NiIKK1NS
Q19VUklbc2hhMjU2c3VtXSA9ICJiOGFiNzYzZTRjY2FjNDJiYTFjNzRhOGRlMDNiZWVjYjY2M2Vj
MmE4MjZiYzMzOTRjOTM5ZTk3OTgwODgwNjA4IgogCiBpbmhlcml0IHB5cGkgcHl0aG9uX3NldHVw
dG9vbHNfYnVpbGRfbWV0YQogCi0tIAoyLjQ3LjEKCg==

--===============1903811913630695707==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-imagesize: SRC_URI changed from "https://files.pythonhosted.org/packages/source/i/imagesize/imagesize-2.0.2.tar.gz" to "https://files.pythonhosted.org/packages/source/i/imagesize/imagesize-2.0.3.tar.gz"
packages/x86-64-v3-poky-linux/python3-imagesize: PKGV changed from 2.0.2 [default] to 2.0.3 [default]
packages/x86-64-v3-poky-linux/python3-imagesize: PV changed from "2.0.2" to "2.0.3"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-dbg: PKGV changed from 2.0.2 [default] to 2.0.3 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-dbg: PV changed from "2.0.2" to "2.0.3"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-dev: PKGV changed from 2.0.2 [default] to 2.0.3 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-dev: PV changed from "2.0.2" to "2.0.3"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-doc: PKGV changed from 2.0.2 [default] to 2.0.3 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-doc: PV changed from "2.0.2" to "2.0.3"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-locale: PKGV changed from 2.0.2 [default] to 2.0.3 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-locale: PV changed from "2.0.2" to "2.0.3"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-src: PKGV changed from 2.0.2 [default] to 2.0.3 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-src: PV changed from "2.0.2" to "2.0.3"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-staticdev: PKGV changed from 2.0.2 [default] to 2.0.3 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-staticdev: PV changed from "2.0.2" to "2.0.3"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize: FILELIST: directory renamed /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info -> /usr/lib/python3.15/site-packages/imagesize-2.0.3.dist-info, directory renamed /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/imagesize-2.0.3.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize: PKGV changed from 2.0.2 [default] to 2.0.3 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize: PKGSIZE changed from 123251 to 131155 (+6%)
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize: PV changed from "2.0.2" to "2.0.3"
Changes to packages/x86-64-v3-poky-linux/python3-imagesize (sysroot):
  /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info moved to /usr/lib/python3.15/site-packages/imagesize-2.0.3.dist-info

--===============1903811913630695707==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize: FILELIST: directory renamed /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info -> /usr/lib/python3.15/site-packages/imagesize-2.0.3.dist-info, directory renamed /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/imagesize-2.0.3.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-imagesize (sysroot):
  /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info moved to /usr/lib/python3.15/site-packages/imagesize-2.0.3.dist-info

--===============1903811913630695707==--
