Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5380.1797404084423546996
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=h8ZlOF5M;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=eg9dBNPt;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a27da1c595-42b48bfd-dfa2-4265-92c9-787922f0f608-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404083;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=YPSLYB6wxB7cvAzufB2lybTvDO0Wa+WUHvLNzbQvXTA=;
	b=h8ZlOF5M8VhPHwoMy4GAo/3bJE4SAWHJcfUCYXQ7kLgJt0b0Wl/XR8Fgk/+GDDLa
	y5AernQ0z2hSz6Q6PinJNDy7FHIolBlVi5th7LYwzhP7UXI9yEllwk3vljJCbN8XgVo
	ycLw616LiE6VjeHHqnEHbPdVB3FtGHzkU0LATnfk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404083;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=YPSLYB6wxB7cvAzufB2lybTvDO0Wa+WUHvLNzbQvXTA=;
	b=eg9dBNPt6BlavxViII0fz2ioaP1cO1vFoNc4/m3UqYCAX7m0bG/nvpwvDFUUPhqi
	RTuqMgt7S3CFNj27YbCXq2sk9ShiyvodtBFIY69SBadIP/JBsYXkkTGVJqJMJIkLPLx
	TaM8KonDOxT45s2V8qFOmG80DNUCmu+JMRvGttN4=
Content-Type: multipart/mixed; boundary="===============7683388268611898767=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] vulkan-headers: upgrading to 1.4.370.0 SUCCEEDED
Message-ID: <010101a27da1c595-42b48bfd-dfa2-4265-92c9-787922f0f608-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253053

--===============7683388268611898767==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *vulkan-headers* to *1.4.370.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-vulkan-headers-upgrade-1.4.363.0-1.4.370.0.patch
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
From faade35f7c2f733c3b1cc1c98feecec48da72530 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 06:26:18 +0000
Subject: [PATCH] vulkan-headers: upgrade 1.4.363.0 -> 1.4.370.0

Update for Vulkan-Docs 1.4.370
Update for Vulkan-Docs 1.4.369
Fix typos in comments
Update for Vulkan-Docs 1.4.368
Update for Vulkan-Docs 1.4.367
Add VK_ICD_WSI_PLATFORM_UBM and the VkIcdSurfaceUbm ICD surface structure so the
loader and ICDs can exchange VK_SEC_ubm_surface surfaces.
Update for Vulkan-Docs 1.4.366
Use setup-msvc-dev to set up the MSVC developer environment in CI
Update for Vulkan-Docs 1.4.365
Add vulkan_ubm.h to build.gn
Update for Vulkan-Docs 1.4.364
---
 ...{vulkan-headers_1.4.363.0.bb => vulkan-headers_1.4.370.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-headers_1.4.363.0.bb => vulkan-headers_1.4.370.0.bb} (95%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-headers_1.4.370.0.bb
similarity index 95%
rename from meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-headers_1.4.370.0.bb
index b187d75d5f..083d13b232 100644
--- a/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-headers_1.4.370.0.bb
@@ -11,7 +11,7 @@ LICENSE = "Apache-2.0 AND MIT AND (Apache-2.0 OR MIT)"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=adc9da32fdd898219b3db5529f2185c0"
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-Headers.git;branch=main;protocol=https;tag=vulkan-sdk-${PV}"
 
-SRCREV = "6802bb4733b63ed5efd3adb308a6c885ef180ea1"
+SRCREV = "ca4ece43971296ea761ab4d80425b2bdc142db71"
 
 inherit cmake
 
-- 
2.47.1


--===============7683388268611898767==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/vulkan-headers: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-headers: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-headers: SRC_URI changed from "git://github.com/KhronosGroup/Vulkan-Headers.git;branch=main;protocol=https;tag=vulkan-sdk-1.4.363.0" to "git://github.com/KhronosGroup/Vulkan-Headers.git;branch=main;protocol=https;tag=vulkan-sdk-1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-dbg: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-dbg: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-dev: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-dev: PKGSIZE changed from 22891864 to 23069787 (+1%)
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-dev: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-doc: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-doc: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-locale: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-locale: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-src: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-src: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-staticdev: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers-staticdev: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers: PKGSIZE changed from 19500027 to 19629607 (+1%)
packages/x86-64-v3-poky-linux/vulkan-headers/vulkan-headers: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]

--===============7683388268611898767==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="vulkan-headers-changelog.txt"

Update for Vulkan-Docs 1.4.370
Update for Vulkan-Docs 1.4.369
Fix typos in comments
Update for Vulkan-Docs 1.4.368
Update for Vulkan-Docs 1.4.367
Add VK_ICD_WSI_PLATFORM_UBM and the VkIcdSurfaceUbm ICD surface structure so the
loader and ICDs can exchange VK_SEC_ubm_surface surfaces.
Update for Vulkan-Docs 1.4.366
Use setup-msvc-dev to set up the MSVC developer environment in CI
Update for Vulkan-Docs 1.4.365
Add vulkan_ubm.h to build.gn
Update for Vulkan-Docs 1.4.364

--===============7683388268611898767==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-vulkan-headers-upgrade-1.4.363.0-1.4.370.0.patch"

RnJvbSBmYWFkZTM1ZjdjMmY3MzNjM2IxY2MxYzk4ZmVlY2VjNDhkYTcyNTMwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDY6MjY6MTggKzAwMDAKU3ViamVjdDogW1BBVENIXSB2
dWxrYW4taGVhZGVyczogdXBncmFkZSAxLjQuMzYzLjAgLT4gMS40LjM3MC4wCgpVcGRhdGUgZm9y
IFZ1bGthbi1Eb2NzIDEuNC4zNzAKVXBkYXRlIGZvciBWdWxrYW4tRG9jcyAxLjQuMzY5CkZpeCB0
eXBvcyBpbiBjb21tZW50cwpVcGRhdGUgZm9yIFZ1bGthbi1Eb2NzIDEuNC4zNjgKVXBkYXRlIGZv
ciBWdWxrYW4tRG9jcyAxLjQuMzY3CkFkZCBWS19JQ0RfV1NJX1BMQVRGT1JNX1VCTSBhbmQgdGhl
IFZrSWNkU3VyZmFjZVVibSBJQ0Qgc3VyZmFjZSBzdHJ1Y3R1cmUgc28gdGhlCmxvYWRlciBhbmQg
SUNEcyBjYW4gZXhjaGFuZ2UgVktfU0VDX3VibV9zdXJmYWNlIHN1cmZhY2VzLgpVcGRhdGUgZm9y
IFZ1bGthbi1Eb2NzIDEuNC4zNjYKVXNlIHNldHVwLW1zdmMtZGV2IHRvIHNldCB1cCB0aGUgTVNW
QyBkZXZlbG9wZXIgZW52aXJvbm1lbnQgaW4gQ0kKVXBkYXRlIGZvciBWdWxrYW4tRG9jcyAxLjQu
MzY1CkFkZCB2dWxrYW5fdWJtLmggdG8gYnVpbGQuZ24KVXBkYXRlIGZvciBWdWxrYW4tRG9jcyAx
LjQuMzY0Ci0tLQogLi4ue3Z1bGthbi1oZWFkZXJzXzEuNC4zNjMuMC5iYiA9PiB2dWxrYW4taGVh
ZGVyc18xLjQuMzcwLjAuYmJ9IHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCsp
LCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3Z1bGthbi97dnVs
a2FuLWhlYWRlcnNfMS40LjM2My4wLmJiID0+IHZ1bGthbi1oZWFkZXJzXzEuNC4zNzAuMC5iYn0g
KDk1JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi1o
ZWFkZXJzXzEuNC4zNjMuMC5iYiBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2Fu
LWhlYWRlcnNfMS40LjM3MC4wLmJiCnNpbWlsYXJpdHkgaW5kZXggOTUlCnJlbmFtZSBmcm9tIG1l
dGEvcmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2FuLWhlYWRlcnNfMS40LjM2My4wLmJiCnJl
bmFtZSB0byBtZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi1oZWFkZXJzXzEuNC4z
NzAuMC5iYgppbmRleCBiMTg3ZDc1ZDVmLi4wODNkMTNiMjMyIDEwMDY0NAotLS0gYS9tZXRhL3Jl
Y2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi1oZWFkZXJzXzEuNC4zNjMuMC5iYgorKysgYi9t
ZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi1oZWFkZXJzXzEuNC4zNzAuMC5iYgpA
QCAtMTEsNyArMTEsNyBAQCBMSUNFTlNFID0gIkFwYWNoZS0yLjAgQU5EIE1JVCBBTkQgKEFwYWNo
ZS0yLjAgT1IgTUlUKSIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJQ0VOU0UubWQ7bWQ1
PWFkYzlkYTMyZmRkODk4MjE5YjNkYjU1MjlmMjE4NWMwIgogU1JDX1VSSSA9ICJnaXQ6Ly9naXRo
dWIuY29tL0tocm9ub3NHcm91cC9WdWxrYW4tSGVhZGVycy5naXQ7YnJhbmNoPW1haW47cHJvdG9j
b2w9aHR0cHM7dGFnPXZ1bGthbi1zZGstJHtQVn0iCiAKLVNSQ1JFViA9ICI2ODAyYmI0NzMzYjYz
ZWQ1ZWZkM2FkYjMwOGE2Yzg4NWVmMTgwZWExIgorU1JDUkVWID0gImNhNGVjZTQzOTcxMjk2ZWE3
NjFhYjRkODA0MjViMmJkYzE0MmRiNzEiCiAKIGluaGVyaXQgY21ha2UKIAotLSAKMi40Ny4xCgo=

--===============7683388268611898767==--
