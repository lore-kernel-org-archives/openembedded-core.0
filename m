Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14238.1798044375133724982
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=VN6J3GFu;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=OKv2rlps;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a2a3cbd601-13d83ff8-0023-4491-9e58-4cf664b3d1dc-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044374;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=BAncBy076t3oR86fTDE833N8oSwKT76a3o/AOn50n9c=;
	b=VN6J3GFu7SqHzC1YEY4d0vsYWzBUPFy4VYc28DqYo2wbPAWgjSBwUj6zOXZSdv/z
	eS+qelzC9gu8PLaTrZaXIiw+IjgpyOlaQrAzaiSfHS77OphMQ3gvzcwAJj5l8LrgFs1
	Jgbbuwo40+Tw9jV0ynoOOAVCIRDNmTqEYtofOc8M=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044374;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=BAncBy076t3oR86fTDE833N8oSwKT76a3o/AOn50n9c=;
	b=OKv2rlpso2YswVl/33O7g/y9k3boktpkkoNdNZKh5Gzyx5QB+VhRXj2tCB6YkNeE
	5XwKCsOiIZJFFIwShQD2z6tr6bt4p9pnJd1g9Shyj6VB7J7zXEyErDpJhlPct+fXgyw
	R0Zr7p/68DCMEY59nzAFo5c7sXb6pMtkTXGeCmNE=
Content-Type: multipart/mixed; boundary="===============6852690488424596511=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Owen O'Hehir <oo.hehir@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] vulkan-wsi-layer: upgrading to
 789c78b986180a79a291ac310353e5f62ba85cf5 SUCCEEDED
Message-ID: <010101a2a3cbd601-13d83ff8-0023-4491-9e58-4cf664b3d1dc-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:14 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253626

--===============6852690488424596511==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *vulkan-wsi-layer* to *789c78b986180a79a291ac310353e5f62ba85cf5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-vulkan-wsi-layer-upgrade-to-latest-revision.patch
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
From 0d337fd3982c060774bf2db1d98b9c44ac66730f Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 23 Dec 2026 16:40:49 +0000
Subject: [PATCH] vulkan-wsi-layer: upgrade to latest revision

Merge 'wsialloc: initialize local_strides array' into 'main'
wsialloc: initialize local_strides array
Merge 'Update the Fedora image' into 'main'
Update the Fedora image
---
 .../vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch     | 5 +----
 meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb         | 2 +-
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch b/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch
index 2b567c3602..b370e1e1f5 100644
--- a/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch
+++ b/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch
@@ -1,4 +1,4 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From c2e121ac84b74e872ab9beda0219df35e0e7ebbe Mon Sep 17 00:00:00 2001
 From: Owen O'Hehir <oo.hehir@gmail.com>
 Date: Wed, 9 Dec 2026 16:08:43 +0000
 Subject: [PATCH] Do not build with -Werror
@@ -39,6 +39,3 @@ index b43b1ad..f332b98 100644
      " -Wshadow -Wconversion"
      " -Wstrict-prototypes"
      " -fPIC"
--- 
-2.43.0
-
diff --git a/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb b/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb
index d064d66db6..49c7583d01 100644
--- a/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb
@@ -15,7 +15,7 @@ PV = "0+git"
 SRC_URI = "git://gitlab.freedesktop.org/mesa/vulkan-wsi-layer.git;protocol=https;branch=main \
            file://0001-Do-not-build-with-Werror.patch \
            "
-SRCREV = "56e7a91f04f4e922a7869119b256770a07524518"
+SRCREV = "789c78b986180a79a291ac310353e5f62ba85cf5"
 
 UPSTREAM_CHECK_COMMITS = True
 
-- 
2.47.1


--===============6852690488424596511==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-dbg: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-dev: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-doc: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-locale: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-src: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-staticdev: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-udev-rules: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986

--===============6852690488424596511==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-vulkan-wsi-layer-upgrade-to-latest-revision.patch"

RnJvbSAwZDMzN2ZkMzk4MmMwNjA3NzRiZjJkYjFkOThiOWM0NGFjNjY3MzBmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTY6NDA6NDkgKzAwMDAKU3ViamVjdDogW1BBVENIXSB2
dWxrYW4td3NpLWxheWVyOiB1cGdyYWRlIHRvIGxhdGVzdCByZXZpc2lvbgoKTWVyZ2UgJ3dzaWFs
bG9jOiBpbml0aWFsaXplIGxvY2FsX3N0cmlkZXMgYXJyYXknIGludG8gJ21haW4nCndzaWFsbG9j
OiBpbml0aWFsaXplIGxvY2FsX3N0cmlkZXMgYXJyYXkKTWVyZ2UgJ1VwZGF0ZSB0aGUgRmVkb3Jh
IGltYWdlJyBpbnRvICdtYWluJwpVcGRhdGUgdGhlIEZlZG9yYSBpbWFnZQotLS0KIC4uLi92dWxr
YW4td3NpLWxheWVyLzAwMDEtRG8tbm90LWJ1aWxkLXdpdGgtV2Vycm9yLnBhdGNoICAgICB8IDUg
Ky0tLS0KIG1ldGEvcmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2FuLXdzaS1sYXllcl9naXQu
YmIgICAgICAgICB8IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCA1IGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVs
a2FuLXdzaS1sYXllci8wMDAxLURvLW5vdC1idWlsZC13aXRoLVdlcnJvci5wYXRjaCBiL21ldGEv
cmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2FuLXdzaS1sYXllci8wMDAxLURvLW5vdC1idWls
ZC13aXRoLVdlcnJvci5wYXRjaAppbmRleCAyYjU2N2MzNjAyLi5iMzcwZTFlMWY1IDEwMDY0NAot
LS0gYS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi13c2ktbGF5ZXIvMDAwMS1E
by1ub3QtYnVpbGQtd2l0aC1XZXJyb3IucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNz
L3Z1bGthbi92dWxrYW4td3NpLWxheWVyLzAwMDEtRG8tbm90LWJ1aWxkLXdpdGgtV2Vycm9yLnBh
dGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSBjMmUxMjFhYzg0Yjc0ZTg3
MmFiOWJlZGEwMjE5ZGYzNWUwZTdlYmJlIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTog
T3dlbiBPJ0hlaGlyIDxvby5oZWhpckBnbWFpbC5jb20+CiBEYXRlOiBXZWQsIDkgRGVjIDIwMjYg
MTY6MDg6NDMgKzAwMDAKIFN1YmplY3Q6IFtQQVRDSF0gRG8gbm90IGJ1aWxkIHdpdGggLVdlcnJv
cgpAQCAtMzksNiArMzksMyBAQCBpbmRleCBiNDNiMWFkLi5mMzMyYjk4IDEwMDY0NAogICAgICAi
IC1Xc2hhZG93IC1XY29udmVyc2lvbiIKICAgICAgIiAtV3N0cmljdC1wcm90b3R5cGVzIgogICAg
ICAiIC1mUElDIgotLS0gCi0yLjQzLjAKLQpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdyYXBo
aWNzL3Z1bGthbi92dWxrYW4td3NpLWxheWVyX2dpdC5iYiBiL21ldGEvcmVjaXBlcy1ncmFwaGlj
cy92dWxrYW4vdnVsa2FuLXdzaS1sYXllcl9naXQuYmIKaW5kZXggZDA2NGQ2NmRiNi4uNDljNzU4
M2QwMSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3Z1bGthbi92dWxrYW4td3Np
LWxheWVyX2dpdC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi13
c2ktbGF5ZXJfZ2l0LmJiCkBAIC0xNSw3ICsxNSw3IEBAIFBWID0gIjArZ2l0IgogU1JDX1VSSSA9
ICJnaXQ6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL21lc2EvdnVsa2FuLXdzaS1sYXllci5naXQ7
cHJvdG9jb2w9aHR0cHM7YnJhbmNoPW1haW4gXAogICAgICAgICAgICBmaWxlOi8vMDAwMS1Eby1u
b3QtYnVpbGQtd2l0aC1XZXJyb3IucGF0Y2ggXAogICAgICAgICAgICAiCi1TUkNSRVYgPSAiNTZl
N2E5MWYwNGY0ZTkyMmE3ODY5MTE5YjI1Njc3MGEwNzUyNDUxOCIKK1NSQ1JFViA9ICI3ODljNzhi
OTg2MTgwYTc5YTI5MWFjMzEwMzUzZTVmNjJiYTg1Y2Y1IgogCiBVUFNUUkVBTV9DSEVDS19DT01N
SVRTID0gVHJ1ZQogCi0tIAoyLjQ3LjEKCg==

--===============6852690488424596511==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="vulkan-wsi-layer-changelog.txt"

Merge 'wsialloc: initialize local_strides array' into 'main'
wsialloc: initialize local_strides array
Merge 'Update the Fedora image' into 'main'
Update the Fedora image

--===============6852690488424596511==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-dbg: PKGSIZE changed from 13974944 to 13975016 (+0%)
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-dbg: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-dev: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-doc: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-locale: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-src: PKGSIZE changed from 992646 to 992680 (+0%)
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-src: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-staticdev: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer-udev-rules: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986
packages/x86-64-v3-poky-linux/vulkan-wsi-layer/vulkan-wsi-layer: PKGV changed from 0+git0+56e7a91f04 to 0+git0+789c78b986

--===============6852690488424596511==--
