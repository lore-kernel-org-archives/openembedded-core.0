Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14893.1797487099238727811
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 21:58:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Dum+Ty0C;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=EmE+7kUb;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a282947b77-c43d88b3-0546-4daf-b1ef-dc232d26975a-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797487098;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=Yy5sWC5x2imE8t8+WF8vD2ue+zaCYv9+m87n+7jcTy0=;
	b=Dum+Ty0CMpKF0sdUTpD+1BtWBInRqkeFesdkc3a8N3J7SarUAc0Y+b33nG1LLKZo
	UkOSuZkLvdQ6Noj87ZRdnW/z0x8dsDuag4irWMZryGReqwkNytIjndFYpY2oPViV5Do
	jp9odAjixhroIZhH+UAQEuCi5ExPVVVBBi/n6I0g=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797487098;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=Yy5sWC5x2imE8t8+WF8vD2ue+zaCYv9+m87n+7jcTy0=;
	b=EmE+7kUblIPKR11ZTqDu6zsW6PGQboG6MHPa38ZegZgc1wCK16tpzwkNoz/S0ZZs
	uPsQrFScA4eXe9oHU2gNW7Fev4zkgqzrUe4rIB0H7/lFwacHIPZ1nNq/ayC4P20YWMu
	mCAn2F02Te8n6jPZndmvg02ICDEBWEhR3OflMqcU=
Content-Type: multipart/mixed; boundary="===============4913060959418298837=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Wang Mingyu <wangmy@fujitsu.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libpciaccess: upgrading to 0.19.1 SUCCEEDED
Message-ID: <010101a282947b77-c43d88b3-0546-4daf-b1ef-dc232d26975a-000000@us-west-2.amazonses.com>
Date: Thu, 17 Dec 2026 05:58:18 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.17-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:58:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253146

--===============4913060959418298837==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libpciaccess* to *0.19.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libpciaccess-upgrade-0.19-0.19.1.patch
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
From 1ea7866dec9ea2dcdde2ad8a882a710671a1fb28 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 17 Dec 2026 05:50:28 +0000
Subject: [PATCH] libpciaccess: upgrade 0.19 -> 0.19.1

---
 .../xorg-lib/{libpciaccess_0.19.bb => libpciaccess_0.19.1.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/xorg-lib/{libpciaccess_0.19.bb => libpciaccess_0.19.1.bb} (86%)

diff --git a/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb b/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.1.bb
similarity index 86%
rename from meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb
rename to meta/recipes-graphics/xorg-lib/libpciaccess_0.19.1.bb
index 9eac2f467b..a042c815d4 100644
--- a/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb
+++ b/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.1.bb
@@ -10,7 +10,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://COPYING;md5=54c978968e565218eea36cf03ef24352"
 
 SRC_URI = "${XORG_MIRROR}/individual/lib/${BP}.tar.xz"
-SRC_URI[sha256sum] = "3c55aa86c82e54a4e3109786f0463530d53b36b6d1cfd14616454f985dd2aa43"
+SRC_URI[sha256sum] = "4fe577ca49bc019a6a7d2250ce17c1b9be50d8e3035959dd51f8c2cf900ebe49"
 
 inherit pkgconfig meson
 
-- 
2.47.1


--===============4913060959418298837==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libpciaccess: SRC_URI changed from "https://www.x.org/releases//individual/lib/libpciaccess-0.19.tar.xz" to "https://www.x.org/releases//individual/lib/libpciaccess-0.19.1.tar.xz"
packages/x86-64-v3-poky-linux/libpciaccess: PV changed from "0.19" to "0.19.1"
packages/x86-64-v3-poky-linux/libpciaccess: PKGV changed from 0.19 [default] to 0.19.1 [default]
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-dbg: PKGSIZE changed from 132472 to 132552 (+0%)
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-dbg: PV changed from "0.19" to "0.19.1"
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-dbg: PKGV changed from 0.19 [default] to 0.19.1 [default]
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-dev: PKGSIZE changed from 15868 to 15870 (+0%)
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-dev: PV changed from "0.19" to "0.19.1"
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-dev: PKGV changed from 0.19 [default] to 0.19.1 [default]
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-doc: PV changed from "0.19" to "0.19.1"
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-doc: PKGV changed from 0.19 [default] to 0.19.1 [default]
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-locale: PV changed from "0.19" to "0.19.1"
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-locale: PKGV changed from 0.19 [default] to 0.19.1 [default]
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-src: PKGSIZE changed from 126181 to 126445 (+0%)
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-src: PV changed from "0.19" to "0.19.1"
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-src: FILELIST: directory renamed /usr/src/debug/libpciaccess/0.19/src -> /usr/src/debug/libpciaccess/0.19.1/src, directory renamed /usr/src/debug/libpciaccess/0.19/include -> /usr/src/debug/libpciaccess/0.19.1/include
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-src: PKGV changed from 0.19 [default] to 0.19.1 [default]
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-staticdev: PV changed from "0.19" to "0.19.1"
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess-staticdev: PKGV changed from 0.19 [default] to 0.19.1 [default]
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess: PV changed from "0.19" to "0.19.1"
packages/x86-64-v3-poky-linux/libpciaccess/libpciaccess: PKGV changed from 0.19 [default] to 0.19.1 [default]

--===============4913060959418298837==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libpciaccess-upgrade-0.19-0.19.1.patch"

RnJvbSAxZWE3ODY2ZGVjOWVhMmRjZGRlMmFkOGE4ODJhNzEwNjcxYTFmYjI4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMTcgRGVjIDIwMjYgMDU6NTA6MjggKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJwY2lhY2Nlc3M6IHVwZ3JhZGUgMC4xOSAtPiAwLjE5LjEKCi0tLQogLi4uL3hvcmctbGliL3ts
aWJwY2lhY2Nlc3NfMC4xOS5iYiA9PiBsaWJwY2lhY2Nlc3NfMC4xOS4xLmJifSAgIHwgMiArLQog
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0
YS9yZWNpcGVzLWdyYXBoaWNzL3hvcmctbGliL3tsaWJwY2lhY2Nlc3NfMC4xOS5iYiA9PiBsaWJw
Y2lhY2Nlc3NfMC4xOS4xLmJifSAoODYlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1ncmFw
aGljcy94b3JnLWxpYi9saWJwY2lhY2Nlc3NfMC4xOS5iYiBiL21ldGEvcmVjaXBlcy1ncmFwaGlj
cy94b3JnLWxpYi9saWJwY2lhY2Nlc3NfMC4xOS4xLmJiCnNpbWlsYXJpdHkgaW5kZXggODYlCnJl
bmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1ncmFwaGljcy94b3JnLWxpYi9saWJwY2lhY2Nlc3NfMC4x
OS5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3hvcmctbGliL2xpYnBjaWFjY2Vz
c18wLjE5LjEuYmIKaW5kZXggOWVhYzJmNDY3Yi4uYTA0MmM4MTVkNCAxMDA2NDQKLS0tIGEvbWV0
YS9yZWNpcGVzLWdyYXBoaWNzL3hvcmctbGliL2xpYnBjaWFjY2Vzc18wLjE5LmJiCisrKyBiL21l
dGEvcmVjaXBlcy1ncmFwaGljcy94b3JnLWxpYi9saWJwY2lhY2Nlc3NfMC4xOS4xLmJiCkBAIC0x
MCw3ICsxMCw3IEBAIExJQ0VOU0UgPSAiTUlUIgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8v
Q09QWUlORzttZDU9NTRjOTc4OTY4ZTU2NTIxOGVlYTM2Y2YwM2VmMjQzNTIiCiAKIFNSQ19VUkkg
PSAiJHtYT1JHX01JUlJPUn0vaW5kaXZpZHVhbC9saWIvJHtCUH0udGFyLnh6IgotU1JDX1VSSVtz
aGEyNTZzdW1dID0gIjNjNTVhYTg2YzgyZTU0YTRlMzEwOTc4NmYwNDYzNTMwZDUzYjM2YjZkMWNm
ZDE0NjE2NDU0Zjk4NWRkMmFhNDMiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiNGZlNTc3Y2E0OWJj
MDE5YTZhN2QyMjUwY2UxN2MxYjliZTUwZDhlMzAzNTk1OWRkNTFmOGMyY2Y5MDBlYmU0OSIKIAog
aW5oZXJpdCBwa2djb25maWcgbWVzb24KIAotLSAKMi40Ny4xCgo=

--===============4913060959418298837==--
