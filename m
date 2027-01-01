Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5350.1798782557870866448
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 21:49:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=PkoLgZgY;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=WJkdAjTe;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2cfcba796-c937f604-994a-4113-891e-6a8a3a5df933-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798782560;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=fdC9pbBktyu/VHAu69PhUcquAlS7PRJsq+EhP6Wryms=;
	b=PkoLgZgY4DRauYuHm9HYoFZy0nTIZ6Xqth5DFEwh6TJ39UwrwtZAm0aw4xxm1keo
	TgigF7Jhq68AM22SoNgYyz9Yg7BDsHZCLKPRQCJZUmWbKcnrS1QZF2guLMoVVsLYChp
	yd9vNA9WC+qRakaeHkWl8YiAO0GyDbBoFKGlHGLY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798782560;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=fdC9pbBktyu/VHAu69PhUcquAlS7PRJsq+EhP6Wryms=;
	b=WJkdAjTeienKAlyINAql3EXeGGYa4dBC6MSYCXtaPi1opUC4/qAa2tQXNkd/B7kS
	z4iAn2al1DRW/tVx4GnMDM3+LzTRBnFiSh6zQvg6civUTTn1ks5o2HmZhGCSLGPpPaf
	O9Xf/iatg/A5FKVLSc2/kRKhXQfy31mf5XnlDCSE=
Content-Type: multipart/mixed; boundary="===============5490587624658737188=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] xorgproto: upgrading to 2026.2 SUCCEEDED
Message-ID: <010101a2cfcba796-c937f604-994a-4113-891e-6a8a3a5df933-000000@us-west-2.amazonses.com>
Date: Fri, 1 Jan 2027 05:49:20 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 05:49:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253899

--===============5490587624658737188==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *xorgproto* to *2026.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-xorgproto-upgrade-2026.1-2026.2.patch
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
From 987b3d2dacc96344bf797cf7f5b4407852262498 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 1 Jan 2027 05:45:22 +0000
Subject: [PATCH] xorgproto: upgrade 2026.1 -> 2026.2

---
 .../xorg-proto/{xorgproto_2026.1.bb => xorgproto_2026.2.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/xorg-proto/{xorgproto_2026.1.bb => xorgproto_2026.2.bb} (90%)

diff --git a/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb b/meta/recipes-graphics/xorg-proto/xorgproto_2026.2.bb
similarity index 90%
rename from meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb
rename to meta/recipes-graphics/xorg-proto/xorgproto_2026.2.bb
index 37327b2d06..6ea2ad9360 100644
--- a/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb
+++ b/meta/recipes-graphics/xorg-proto/xorgproto_2026.2.bb
@@ -9,7 +9,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://COPYING-x11proto;md5=0b9fe3db4015bcbe920e7c67a39ee3f1"
 
 SRC_URI = "${XORG_MIRROR}/individual/proto/${BP}.tar.xz"
-SRC_URI[sha256sum] = "f9bfe4a9ed8c8ab9d2a3b0d49797f046052dadd06b7a8b45dbffaffb137e8290"
+SRC_URI[sha256sum] = "3cb81ae5d703fd34089bc08f4999aae34c14822239552e2b97576e58ea0dad46"
 
 inherit meson
 
-- 
2.47.1


--===============5490587624658737188==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-xorgproto-upgrade-2026.1-2026.2.patch"

RnJvbSA5ODdiM2QyZGFjYzk2MzQ0YmY3OTdjZjdmNWI0NDA3ODUyMjYyNDk4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMSBKYW4gMjAyNyAwNTo0NToyMiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHhv
cmdwcm90bzogdXBncmFkZSAyMDI2LjEgLT4gMjAyNi4yCgotLS0KIC4uLi94b3JnLXByb3RvL3t4
b3JncHJvdG9fMjAyNi4xLmJiID0+IHhvcmdwcm90b18yMDI2LjIuYmJ9ICAgICB8IDIgKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEv
cmVjaXBlcy1ncmFwaGljcy94b3JnLXByb3RvL3t4b3JncHJvdG9fMjAyNi4xLmJiID0+IHhvcmdw
cm90b18yMDI2LjIuYmJ9ICg5MCUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNz
L3hvcmctcHJvdG8veG9yZ3Byb3RvXzIwMjYuMS5iYiBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy94
b3JnLXByb3RvL3hvcmdwcm90b18yMDI2LjIuYmIKc2ltaWxhcml0eSBpbmRleCA5MCUKcmVuYW1l
IGZyb20gbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3hvcmctcHJvdG8veG9yZ3Byb3RvXzIwMjYuMS5i
YgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3hvcmctcHJvdG8veG9yZ3Byb3RvXzIw
MjYuMi5iYgppbmRleCAzNzMyN2IyZDA2Li42ZWEyYWQ5MzYwIDEwMDY0NAotLS0gYS9tZXRhL3Jl
Y2lwZXMtZ3JhcGhpY3MveG9yZy1wcm90by94b3JncHJvdG9fMjAyNi4xLmJiCisrKyBiL21ldGEv
cmVjaXBlcy1ncmFwaGljcy94b3JnLXByb3RvL3hvcmdwcm90b18yMDI2LjIuYmIKQEAgLTksNyAr
OSw3IEBAIExJQ0VOU0UgPSAiTUlUIgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vQ09QWUlO
Ry14MTFwcm90bzttZDU9MGI5ZmUzZGI0MDE1YmNiZTkyMGU3YzY3YTM5ZWUzZjEiCiAKIFNSQ19V
UkkgPSAiJHtYT1JHX01JUlJPUn0vaW5kaXZpZHVhbC9wcm90by8ke0JQfS50YXIueHoiCi1TUkNf
VVJJW3NoYTI1NnN1bV0gPSAiZjliZmU0YTllZDhjOGFiOWQyYTNiMGQ0OTc5N2YwNDYwNTJkYWRk
MDZiN2E4YjQ1ZGJmZmFmZmIxMzdlODI5MCIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICIzY2I4MWFl
NWQ3MDNmZDM0MDg5YmMwOGY0OTk5YWFlMzRjMTQ4MjIyMzk1NTJlMmI5NzU3NmU1OGVhMGRhZDQ2
IgogCiBpbmhlcml0IG1lc29uCiAKLS0gCjIuNDcuMQoK

--===============5490587624658737188==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/xorgproto: PV changed from "2026.1" to "2026.2"
packages/x86-64-v3-poky-linux/xorgproto: PKGV changed from 2026.1 [default] to 2026.2 [default]
packages/x86-64-v3-poky-linux/xorgproto: SRC_URI changed from "https://www.x.org/releases//individual/proto/xorgproto-2026.1.tar.xz" to "https://www.x.org/releases//individual/proto/xorgproto-2026.2.tar.xz"
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-dbg: PV changed from "2026.1" to "2026.2"
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-dbg: PKGV changed from 2026.1 [default] to 2026.2 [default]
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-dev: PV changed from "2026.1" to "2026.2"
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-dev: PKGV changed from 2026.1 [default] to 2026.2 [default]
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-dev: PKGSIZE changed from 1184601 to 1194269 (+1%)
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-doc: PV changed from "2026.1" to "2026.2"
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-doc: PKGV changed from 2026.1 [default] to 2026.2 [default]
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-locale: PV changed from "2026.1" to "2026.2"
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-locale: PKGV changed from 2026.1 [default] to 2026.2 [default]
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-src: PV changed from "2026.1" to "2026.2"
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-src: PKGV changed from 2026.1 [default] to 2026.2 [default]
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-staticdev: PV changed from "2026.1" to "2026.2"
packages/x86-64-v3-poky-linux/xorgproto/xorgproto-staticdev: PKGV changed from 2026.1 [default] to 2026.2 [default]
packages/x86-64-v3-poky-linux/xorgproto/xorgproto: PV changed from "2026.1" to "2026.2"
packages/x86-64-v3-poky-linux/xorgproto/xorgproto: PKGV changed from 2026.1 [default] to 2026.2 [default]

--===============5490587624658737188==--
