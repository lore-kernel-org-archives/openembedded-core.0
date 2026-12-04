Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3076.1796407255497324357
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=BvHTFAlB;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=sc8MprbD;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a242375fe0-81eccf05-31b8-4cb1-8548-e74dbeef522f-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407255;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=vT6u9y6F+UUTTpfK/eDOrvxI4utnE69cc9whkQpzr7M=;
	b=BvHTFAlBCg/w/jEm+nmdSW0C+xMpBGtaWeTu6xVMo49KZjF7j2K4TN/noTXkfnqT
	fUgwn0nFEXYROJFLk8jgAmPU4WFgWfpaQpOEOCIHyS7fYUNB1fb5OvaEJQPoEivb53z
	nbRavizrIFm9kQ7zCqUY4B7vaZCeN0N3zVREmRUI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407255;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=vT6u9y6F+UUTTpfK/eDOrvxI4utnE69cc9whkQpzr7M=;
	b=sc8MprbDwmq3B2xCTEf2pMP3wkNf5pfviwhijC9jvFLdPG6MzApNua9vzewTQqxI
	4UhDJ+iNLk9pOsKyjLJ3wGP9HUeoL/2EK8N4xKzWUXOACBhdRhG5fTphTcV5025M1Pf
	bW5AcMhtv0TLqESVKRQz+amhS7iYiG4bCeEF+7K0=
Content-Type: multipart/mixed; boundary="===============6631782151081746520=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Hiago De Franco <hfranco@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] hwdata: upgrading to 0.414 SUCCEEDED
Message-ID: <010101a242375fe0-81eccf05-31b8-4cb1-8548-e74dbeef522f-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:55 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252083

--===============6631782151081746520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *hwdata* to *0.414* has Succeeded.

Next steps:
    - apply the patch: git am 0001-hwdata-upgrade-0.413-0.414.patch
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
From 60bec524ad939213604b2c0760380c5d8cd61267 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 17:50:19 +0000
Subject: [PATCH] hwdata: upgrade 0.413 -> 0.414

Update pci, usb and vendor ids
---
 .../recipes-support/hwdata/{hwdata_0.413.bb => hwdata_0.414.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/hwdata/{hwdata_0.413.bb => hwdata_0.414.bb} (93%)

diff --git a/meta/recipes-support/hwdata/hwdata_0.413.bb b/meta/recipes-support/hwdata/hwdata_0.414.bb
similarity index 93%
rename from meta/recipes-support/hwdata/hwdata_0.413.bb
rename to meta/recipes-support/hwdata/hwdata_0.414.bb
index cbda8816dd..6e1786d0f7 100644
--- a/meta/recipes-support/hwdata/hwdata_0.413.bb
+++ b/meta/recipes-support/hwdata/hwdata_0.414.bb
@@ -8,7 +8,7 @@ LICENSE = "GPL-2.0-or-later OR X11"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=1556547711e8246992b999edd9445a57"
 
 SRC_URI = "git://github.com/vcrhonek/${BPN}.git;branch=master;protocol=https;tag=v${PV}"
-SRCREV = "1cf7032160ad57e2eaad36c4f23eede1edd8203b"
+SRCREV = "bd71208464bc968670687bfd0fa1b70eaa833dae"
 
 inherit allarch
 
-- 
2.47.1


--===============6631782151081746520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="hwdata-changelog.txt"

Update pci, usb and vendor ids

--===============6631782151081746520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/all-poky-linux/hwdata/hwdata-dbg: PV changed from "0.413" to "0.414"
packages/all-poky-linux/hwdata/hwdata-dbg: PKGV changed from 0.413 [default] to 0.414 [default]
packages/all-poky-linux/hwdata/hwdata-dev: PV changed from "0.413" to "0.414"
packages/all-poky-linux/hwdata/hwdata-dev: PKGV changed from 0.413 [default] to 0.414 [default]
packages/all-poky-linux/hwdata/hwdata-doc: PV changed from "0.413" to "0.414"
packages/all-poky-linux/hwdata/hwdata-doc: PKGV changed from 0.413 [default] to 0.414 [default]
packages/all-poky-linux/hwdata/hwdata-locale: PV changed from "0.413" to "0.414"
packages/all-poky-linux/hwdata/hwdata-locale: PKGV changed from 0.413 [default] to 0.414 [default]
packages/all-poky-linux/hwdata/hwdata-src: PV changed from "0.413" to "0.414"
packages/all-poky-linux/hwdata/hwdata-src: PKGV changed from 0.413 [default] to 0.414 [default]
packages/all-poky-linux/hwdata/hwdata-staticdev: PV changed from "0.413" to "0.414"
packages/all-poky-linux/hwdata/hwdata-staticdev: PKGV changed from 0.413 [default] to 0.414 [default]
packages/all-poky-linux/hwdata/hwdata: PV changed from "0.413" to "0.414"
packages/all-poky-linux/hwdata/hwdata: PKGSIZE changed from 10634146 to 10678795 (+0%)
packages/all-poky-linux/hwdata/hwdata: PKGV changed from 0.413 [default] to 0.414 [default]
packages/all-poky-linux/hwdata: SRC_URI changed from "git://github.com/vcrhonek/hwdata.git;branch=master;protocol=https;tag=v0.413" to "git://github.com/vcrhonek/hwdata.git;branch=master;protocol=https;tag=v0.414"
packages/all-poky-linux/hwdata: PV changed from "0.413" to "0.414"
packages/all-poky-linux/hwdata: PKGV changed from 0.413 [default] to 0.414 [default]

--===============6631782151081746520==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-hwdata-upgrade-0.413-0.414.patch"

RnJvbSA2MGJlYzUyNGFkOTM5MjEzNjA0YjJjMDc2MDM4MGM1ZDhjZDYxMjY3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNzo1MDoxOSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGh3
ZGF0YTogdXBncmFkZSAwLjQxMyAtPiAwLjQxNAoKVXBkYXRlIHBjaSwgdXNiIGFuZCB2ZW5kb3Ig
aWRzCi0tLQogLi4uL3JlY2lwZXMtc3VwcG9ydC9od2RhdGEve2h3ZGF0YV8wLjQxMy5iYiA9PiBo
d2RhdGFfMC40MTQuYmJ9IHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLXN1cHBvcnQvaHdkYXRhL3tod2RhdGFf
MC40MTMuYmIgPT4gaHdkYXRhXzAuNDE0LmJifSAoOTMlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVj
aXBlcy1zdXBwb3J0L2h3ZGF0YS9od2RhdGFfMC40MTMuYmIgYi9tZXRhL3JlY2lwZXMtc3VwcG9y
dC9od2RhdGEvaHdkYXRhXzAuNDE0LmJiCnNpbWlsYXJpdHkgaW5kZXggOTMlCnJlbmFtZSBmcm9t
IG1ldGEvcmVjaXBlcy1zdXBwb3J0L2h3ZGF0YS9od2RhdGFfMC40MTMuYmIKcmVuYW1lIHRvIG1l
dGEvcmVjaXBlcy1zdXBwb3J0L2h3ZGF0YS9od2RhdGFfMC40MTQuYmIKaW5kZXggY2JkYTg4MTZk
ZC4uNmUxNzg2ZDBmNyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvaHdkYXRhL2h3
ZGF0YV8wLjQxMy5iYgorKysgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9od2RhdGEvaHdkYXRhXzAu
NDE0LmJiCkBAIC04LDcgKzgsNyBAQCBMSUNFTlNFID0gIkdQTC0yLjAtb3ItbGF0ZXIgT1IgWDEx
IgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9MTU1NjU0NzcxMWU4MjQ2
OTkyYjk5OWVkZDk0NDVhNTciCiAKIFNSQ19VUkkgPSAiZ2l0Oi8vZ2l0aHViLmNvbS92Y3Job25l
ay8ke0JQTn0uZ2l0O2JyYW5jaD1tYXN0ZXI7cHJvdG9jb2w9aHR0cHM7dGFnPXYke1BWfSIKLVNS
Q1JFViA9ICIxY2Y3MDMyMTYwYWQ1N2UyZWFhZDM2YzRmMjNlZWRlMWVkZDgyMDNiIgorU1JDUkVW
ID0gImJkNzEyMDg0NjRiYzk2ODY3MDY4N2JmZDBmYTFiNzBlYWE4MzNkYWUiCiAKIGluaGVyaXQg
YWxsYXJjaAogCi0tIAoyLjQ3LjEKCg==

--===============6631782151081746520==--
