Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8573.1798348654764206301
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 21:17:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=KlvU+9Mb;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=rNMI+Y0D;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a2b5eec589-4001470e-8799-4c1d-b638-a6dc757b06e7-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798348654;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=oynswpGNP0Y4iTwlApMG8qXilmbRFQqz622p18IRBOg=;
	b=KlvU+9Mbb8ebxkgnDyd8PjGCmcfHMkVwJd3lcvf2nhcYreuaotXRJ2akIwQ9LR9a
	f3Gb5e6gQ5H1qzigMRnwmQbjnZxxDe8EXfbbaljhtLymohI1ViJMZHGH9JK2xqKTChz
	cuz16hBak2Z5zluTJuUqtWgYgdfprfFfRbOWRDUM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798348654;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=oynswpGNP0Y4iTwlApMG8qXilmbRFQqz622p18IRBOg=;
	b=rNMI+Y0D6IMCkaPLbwBfNHNnfuoXKovr8bdeG4m3K5RXFEO7A8w4woyDUHPtjp+b
	wVDNGKhJNJMHMbNx6eD1LwMQyzbI30OU8ZzEOMmDdzOKS7/JLWOP/LLq3gx9LzgU+j9
	TuAqYc4N2A7yk77edvO5p1d1u7WnhUXJU0CPmpho=
Content-Type: multipart/mixed; boundary="===============2462051897398664742=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-imagesize: upgrading to 2.0.2 SUCCEEDED
Message-ID: <010101a2b5eec589-4001470e-8799-4c1d-b638-a6dc757b06e7-000000@us-west-2.amazonses.com>
Date: Sun, 27 Dec 2026 05:17:33 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.27-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 05:17:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253695

--===============2462051897398664742==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-imagesize* to *2.0.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-imagesize-upgrade-2.0.1-2.0.2.patch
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
From a49c5ae36357a283d2d718f9f8c462792cfd6299 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sun, 27 Dec 2026 05:13:51 +0000
Subject: [PATCH] python3-imagesize: upgrade 2.0.1 -> 2.0.2

---
 .../{python3-imagesize_2.0.1.bb => python3-imagesize_2.0.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-imagesize_2.0.1.bb => python3-imagesize_2.0.2.bb} (79%)

diff --git a/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb b/meta/recipes-devtools/python/python3-imagesize_2.0.2.bb
similarity index 79%
rename from meta/recipes-devtools/python/python3-imagesize_2.0.1.bb
rename to meta/recipes-devtools/python/python3-imagesize_2.0.2.bb
index f9c3581255..7445f53b8a 100644
--- a/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb
+++ b/meta/recipes-devtools/python/python3-imagesize_2.0.2.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=0c128f0f7e8a02e1b83884c0b5a41cda"
 
-SRC_URI[sha256sum] = "b2ba6a4dea487a7ebcd53248d3476aca449d30db12a2dde5e0c5ca9624fd77e5"
+SRC_URI[sha256sum] = "04bb6059acb22cbc4bc4bd6f292bd8ade46cd9fa0aa26095eb94e21611d38196"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.47.1


--===============2462051897398664742==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-imagesize-upgrade-2.0.1-2.0.2.patch"

RnJvbSBhNDljNWFlMzYzNTdhMjgzZDJkNzE4ZjlmOGM0NjI3OTJjZmQ2Mjk5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFN1biwgMjcgRGVjIDIwMjYgMDU6MTM6NTEgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLWltYWdlc2l6ZTogdXBncmFkZSAyLjAuMSAtPiAyLjAuMgoKLS0tCiAuLi4ve3B5dGhv
bjMtaW1hZ2VzaXplXzIuMC4xLmJiID0+IHB5dGhvbjMtaW1hZ2VzaXplXzIuMC4yLmJifSAgfCAy
ICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFt
ZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLWltYWdlc2l6ZV8yLjAuMS5i
YiA9PiBweXRob24zLWltYWdlc2l6ZV8yLjAuMi5iYn0gKDc5JSkKCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaW1hZ2VzaXplXzIuMC4xLmJiIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWltYWdlc2l6ZV8yLjAuMi5iYgpzaW1p
bGFyaXR5IGluZGV4IDc5JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMtaW1hZ2VzaXplXzIuMC4xLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtaW1hZ2VzaXplXzIuMC4yLmJiCmluZGV4IGY5YzM1ODEyNTUuLjc0
NDVmNTNiOGEgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My1pbWFnZXNpemVfMi4wLjEuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9w
eXRob24zLWltYWdlc2l6ZV8yLjAuMi5iYgpAQCAtNCw3ICs0LDcgQEAgU0VDVElPTiA9ICJkZXZl
bC9weXRob24iCiBMSUNFTlNFID0gIk1JVCIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJ
Q0VOU0UucnN0O21kNT0wYzEyOGYwZjdlOGEwMmUxYjgzODg0YzBiNWE0MWNkYSIKIAotU1JDX1VS
SVtzaGEyNTZzdW1dID0gImIyYmE2YTRkZWE0ODdhN2ViY2Q1MzI0OGQzNDc2YWNhNDQ5ZDMwZGIx
MmEyZGRlNWUwYzVjYTk2MjRmZDc3ZTUiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiMDRiYjYwNTlh
Y2IyMmNiYzRiYzRiZDZmMjkyYmQ4YWRlNDZjZDlmYTBhYTI2MDk1ZWI5NGUyMTYxMWQzODE5NiIK
IAogaW5oZXJpdCBweXBpIHB5dGhvbl9zZXR1cHRvb2xzX2J1aWxkX21ldGEKIAotLSAKMi40Ny4x
Cgo=

--===============2462051897398664742==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize: FILELIST: directory renamed /usr/lib/python3.15/site-packages/imagesize-2.0.1.dist-info -> /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info, directory renamed /usr/lib/python3.15/site-packages/imagesize-2.0.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-imagesize (sysroot):
  /usr/lib/python3.15/site-packages/imagesize-2.0.1.dist-info moved to /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info

--===============2462051897398664742==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-imagesize: PV changed from "2.0.1" to "2.0.2"
packages/x86-64-v3-poky-linux/python3-imagesize: SRC_URI changed from "https://files.pythonhosted.org/packages/source/i/imagesize/imagesize-2.0.1.tar.gz" to "https://files.pythonhosted.org/packages/source/i/imagesize/imagesize-2.0.2.tar.gz"
packages/x86-64-v3-poky-linux/python3-imagesize: PKGV changed from 2.0.1 [default] to 2.0.2 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-dbg: PV changed from "2.0.1" to "2.0.2"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-dbg: PKGV changed from 2.0.1 [default] to 2.0.2 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-dev: PV changed from "2.0.1" to "2.0.2"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-dev: PKGV changed from 2.0.1 [default] to 2.0.2 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-doc: PV changed from "2.0.1" to "2.0.2"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-doc: PKGV changed from 2.0.1 [default] to 2.0.2 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-locale: PV changed from "2.0.1" to "2.0.2"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-locale: PKGV changed from 2.0.1 [default] to 2.0.2 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-src: PV changed from "2.0.1" to "2.0.2"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-src: PKGV changed from 2.0.1 [default] to 2.0.2 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-staticdev: PV changed from "2.0.1" to "2.0.2"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize-staticdev: PKGV changed from 2.0.1 [default] to 2.0.2 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize: PV changed from "2.0.1" to "2.0.2"
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize: PKGV changed from 2.0.1 [default] to 2.0.2 [default]
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize: PKGSIZE changed from 122747 to 123251 (+0%)
packages/x86-64-v3-poky-linux/python3-imagesize/python3-imagesize: FILELIST: directory renamed /usr/lib/python3.15/site-packages/imagesize-2.0.1.dist-info -> /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info, directory renamed /usr/lib/python3.15/site-packages/imagesize-2.0.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-imagesize (sysroot):
  /usr/lib/python3.15/site-packages/imagesize-2.0.1.dist-info moved to /usr/lib/python3.15/site-packages/imagesize-2.0.2.dist-info

--===============2462051897398664742==--
