Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3057.1796407240232137063
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=TyxE1hBN;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=geFk78kH;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a24237240e-5588fae3-0fb8-4dba-87bf-2fb40a18fc08-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407239;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=VnDA9UNuBDClVgV6dlAqVw0mbfrw0hqTaIkA00ysLFw=;
	b=TyxE1hBNBkrR2mIGYfwYC+bQlIxO/y1DJKArnlxx2wTX3A4kNdiR6QzWxfyry/SI
	VnzYFQ/r3nIZFQYf1VAq0oQhaz4LN6o13pjkfVbS5QyfEP4uBa/KiB7EaVjf1T2ZTZX
	59YrdoZ6Qn9Xt/wKpr6tVlHvYmKGFAh2PgIkaNiQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407239;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=VnDA9UNuBDClVgV6dlAqVw0mbfrw0hqTaIkA00ysLFw=;
	b=geFk78kHb/Y7yY7OGPjrO8ckjkhgvLNKaTQV0rvxJE0BIK4aUbE/GgFxHGEd8inp
	LcdjinelNQuYlzmb7MB0CT5kzbLKvI/lX4XKmDJCN/qbuCs4baA6ipJqX/Gtm2jIkqF
	qWKvCRJscZkVlIYIabenoCTThpWVd32i75N2DsSI=
Content-Type: multipart/mixed; boundary="===============2196318462780807340=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] mobile-broadband-provider-info: upgrading to 20261111 SUCCEEDED
Message-ID: <010101a24237240e-5588fae3-0fb8-4dba-87bf-2fb40a18fc08-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:39 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252023

--===============2196318462780807340==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *mobile-broadband-provider-info* to *20261111* has Succeeded.

Next steps:
    - apply the patch: git am 0001-mobile-broadband-provider-info-upgrade-20251101-2026.patch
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
From 45bd133f093e35e1a288e973df6db824e69c131c Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 11:54:03 +0000
Subject: [PATCH] mobile-broadband-provider-info: upgrade 20251101 -> 20261111

20251111
--------
---
 ...o_20251101.bb => mobile-broadband-provider-info_20261111.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/mobile-broadband-provider-info/{mobile-broadband-provider-info_20251101.bb => mobile-broadband-provider-info_20261111.bb} (91%)

diff --git a/meta/recipes-connectivity/mobile-broadband-provider-info/mobile-broadband-provider-info_20251101.bb b/meta/recipes-connectivity/mobile-broadband-provider-info/mobile-broadband-provider-info_20261111.bb
similarity index 91%
rename from meta/recipes-connectivity/mobile-broadband-provider-info/mobile-broadband-provider-info_20251101.bb
rename to meta/recipes-connectivity/mobile-broadband-provider-info/mobile-broadband-provider-info_20261111.bb
index a4e93a97f9..2e2b81f967 100644
--- a/meta/recipes-connectivity/mobile-broadband-provider-info/mobile-broadband-provider-info_20251101.bb
+++ b/meta/recipes-connectivity/mobile-broadband-provider-info/mobile-broadband-provider-info_20261111.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=87964579b2a8ece4bc6744d2dc9a8b04"
 PE = "1"
 
 SRC_URI = "git://gitlab.gnome.org/GNOME/mobile-broadband-provider-info.git;protocol=https;branch=main;tag=${PV}"
-SRCREV = "18cb97517d9c831e1d2ec057e62d04fd3665e10f"
+SRCREV = "31d5240cc4712f615813aa2bb550244079a61f13"
 
 inherit meson
 
-- 
2.47.1


--===============2196318462780807340==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="mobile-broadband-provider-info-changelog.txt"

20251111
--------

--===============2196318462780807340==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-mobile-broadband-provider-info-upgrade-20251101-2026.patch"

RnJvbSA0NWJkMTMzZjA5M2UzNWUxYTI4OGU5NzNkZjZkYjgyNGU2OWMxMzFjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMTo1NDowMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIG1v
YmlsZS1icm9hZGJhbmQtcHJvdmlkZXItaW5mbzogdXBncmFkZSAyMDI1MTEwMSAtPiAyMDI2MTEx
MQoKMjAyNTExMTEKLS0tLS0tLS0KLS0tCiAuLi5vXzIwMjUxMTAxLmJiID0+IG1vYmlsZS1icm9h
ZGJhbmQtcHJvdmlkZXItaW5mb18yMDI2MTExMS5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtY29ubmVj
dGl2aXR5L21vYmlsZS1icm9hZGJhbmQtcHJvdmlkZXItaW5mby97bW9iaWxlLWJyb2FkYmFuZC1w
cm92aWRlci1pbmZvXzIwMjUxMTAxLmJiID0+IG1vYmlsZS1icm9hZGJhbmQtcHJvdmlkZXItaW5m
b18yMDI2MTExMS5iYn0gKDkxJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtY29ubmVjdGl2
aXR5L21vYmlsZS1icm9hZGJhbmQtcHJvdmlkZXItaW5mby9tb2JpbGUtYnJvYWRiYW5kLXByb3Zp
ZGVyLWluZm9fMjAyNTExMDEuYmIgYi9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L21vYmlsZS1i
cm9hZGJhbmQtcHJvdmlkZXItaW5mby9tb2JpbGUtYnJvYWRiYW5kLXByb3ZpZGVyLWluZm9fMjAy
NjExMTEuYmIKc2ltaWxhcml0eSBpbmRleCA5MSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWNv
bm5lY3Rpdml0eS9tb2JpbGUtYnJvYWRiYW5kLXByb3ZpZGVyLWluZm8vbW9iaWxlLWJyb2FkYmFu
ZC1wcm92aWRlci1pbmZvXzIwMjUxMTAxLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtY29ubmVj
dGl2aXR5L21vYmlsZS1icm9hZGJhbmQtcHJvdmlkZXItaW5mby9tb2JpbGUtYnJvYWRiYW5kLXBy
b3ZpZGVyLWluZm9fMjAyNjExMTEuYmIKaW5kZXggYTRlOTNhOTdmOS4uMmUyYjgxZjk2NyAxMDA2
NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9tb2JpbGUtYnJvYWRiYW5kLXByb3Zp
ZGVyLWluZm8vbW9iaWxlLWJyb2FkYmFuZC1wcm92aWRlci1pbmZvXzIwMjUxMTAxLmJiCisrKyBi
L21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvbW9iaWxlLWJyb2FkYmFuZC1wcm92aWRlci1pbmZv
L21vYmlsZS1icm9hZGJhbmQtcHJvdmlkZXItaW5mb18yMDI2MTExMS5iYgpAQCAtOCw3ICs4LDcg
QEAgTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vQ09QWUlORzttZDU9ODc5NjQ1NzliMmE4ZWNl
NGJjNjc0NGQyZGM5YThiMDQiCiBQRSA9ICIxIgogCiBTUkNfVVJJID0gImdpdDovL2dpdGxhYi5n
bm9tZS5vcmcvR05PTUUvbW9iaWxlLWJyb2FkYmFuZC1wcm92aWRlci1pbmZvLmdpdDtwcm90b2Nv
bD1odHRwczticmFuY2g9bWFpbjt0YWc9JHtQVn0iCi1TUkNSRVYgPSAiMThjYjk3NTE3ZDljODMx
ZTFkMmVjMDU3ZTYyZDA0ZmQzNjY1ZTEwZiIKK1NSQ1JFViA9ICIzMWQ1MjQwY2M0NzEyZjYxNTgx
M2FhMmJiNTUwMjQ0MDc5YTYxZjEzIgogCiBpbmhlcml0IG1lc29uCiAKLS0gCjIuNDcuMQoK

--===============2196318462780807340==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/mobile-broadband-provider-info: PKGV changed from 20251101 [default] to 20261111 [default]
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info: PV changed from "20251101" to "20261111"
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info: SRC_URI changed from "git://gitlab.gnome.org/GNOME/mobile-broadband-provider-info.git;protocol=https;branch=main;tag=20251101" to "git://gitlab.gnome.org/GNOME/mobile-broadband-provider-info.git;protocol=https;branch=main;tag=20261111"
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-dbg: PKGV changed from 20251101 [default] to 20261111 [default]
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-dbg: PV changed from "20251101" to "20261111"
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-dev: PKGV changed from 20251101 [default] to 20261111 [default]
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-dev: PV changed from "20251101" to "20261111"
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-doc: PKGV changed from 20251101 [default] to 20261111 [default]
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-doc: PV changed from "20251101" to "20261111"
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-locale: PKGV changed from 20251101 [default] to 20261111 [default]
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-locale: PV changed from "20251101" to "20261111"
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-src: PKGV changed from 20251101 [default] to 20261111 [default]
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-src: PV changed from "20251101" to "20261111"
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-staticdev: PKGV changed from 20251101 [default] to 20261111 [default]
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info-staticdev: PV changed from "20251101" to "20261111"
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info: PKGV changed from 20251101 [default] to 20261111 [default]
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info: PKGSIZE changed from 521336 to 534225 (+2%)
packages/x86-64-v3-poky-linux/mobile-broadband-provider-info/mobile-broadband-provider-info: PV changed from "20251101" to "20261111"

--===============2196318462780807340==--
