Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5310.1798782560876641206
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 21:49:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=WSIjBGRO;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=mifPgcEF;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2cfcba849-327e96b8-fe20-4bd0-a63d-e88e58a13f34-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798782560;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=pUmy7vSN/QlFpoDYMXhZd0cuWm1C2LMZkxIDusnrMjY=;
	b=WSIjBGROzFu3EeZvRCo4kzo+/MijNSkqK5zLrjm5l8wq7uCmnbe60CGEoSIDN/5X
	6SE2AkjR4Ft6uJXc4biNDSsuBHBWGZyDZJjmk8NJJ/y3O3EmYubUR2PWoKz1gmpDKG+
	Xuqv335FltlAZtgKU3BTqlTYStcHXrdjb8cSbRGo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798782560;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=pUmy7vSN/QlFpoDYMXhZd0cuWm1C2LMZkxIDusnrMjY=;
	b=mifPgcEFvJtxEnBD5nxcZoR5w23EbB0a4Kd3VIbH+h78f9lHkCeHBPp25Z8CAYge
	Un/gRmp3SSiD2xqI+AmSX2IErXO9ZDg0Y6FEUc4NyVikx0Eyt6gtSD6wOOYDvRIoCRx
	5Mh6B2eN6aQ6nzXFfeBqr3TZEa+K62+k7fynCcPk=
Content-Type: multipart/mixed; boundary="===============0361362114887823411=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] wireless-regdb: upgrading to 2026.12.31 SUCCEEDED
Message-ID: <010101a2cfcba849-327e96b8-fe20-4bd0-a63d-e88e58a13f34-000000@us-west-2.amazonses.com>
Date: Fri, 1 Jan 2027 05:49:20 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 05:49:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253904

--===============0361362114887823411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *wireless-regdb* to *2026.12.31* has Succeeded.

Next steps:
    - apply the patch: git am 0001-wireless-regdb-upgrade-2026.09.03-2026.12.31.patch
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
From 42dd171eab9b11c937b017761e6f48d7734c1d15 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 1 Jan 2027 05:47:47 +0000
Subject: [PATCH] wireless-regdb: upgrade 2026.09.03 -> 2026.12.31

---
 ...ireless-regdb_2026.09.03.bb => wireless-regdb_2026.12.31.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-kernel/wireless-regdb/{wireless-regdb_2026.09.03.bb => wireless-regdb_2026.12.31.bb} (94%)

diff --git a/meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.09.03.bb b/meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.12.31.bb
similarity index 94%
rename from meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.09.03.bb
rename to meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.12.31.bb
index 18cb4bf353..37d549646e 100644
--- a/meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.09.03.bb
+++ b/meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.12.31.bb
@@ -5,7 +5,7 @@ LICENSE = "ISC"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=07c4f6dea3845b02a18dc00c8c87699c"
 
 SRC_URI = "https://www.kernel.org/pub/software/network/${BPN}/${BP}.tar.xz"
-SRC_URI[sha256sum] = "b22e0901227b820cd1c280abe681a15b773a5103a5e10dc442e94ebb34cbf58d"
+SRC_URI[sha256sum] = "f50758d19d5659f60a85a614e6681b2b8d09ef3db2f65e14979d3713db5afb6e"
 
 inherit bin_package allarch
 
-- 
2.47.1


--===============0361362114887823411==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-wireless-regdb-upgrade-2026.09.03-2026.12.31.patch"

RnJvbSA0MmRkMTcxZWFiOWIxMWM5MzdiMDE3NzYxZTZmNDhkNzczNGMxZDE1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMSBKYW4gMjAyNyAwNTo0Nzo0NyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHdp
cmVsZXNzLXJlZ2RiOiB1cGdyYWRlIDIwMjYuMDkuMDMgLT4gMjAyNi4xMi4zMQoKLS0tCiAuLi5p
cmVsZXNzLXJlZ2RiXzIwMjYuMDkuMDMuYmIgPT4gd2lyZWxlc3MtcmVnZGJfMjAyNi4xMi4zMS5i
Yn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkK
IHJlbmFtZSBtZXRhL3JlY2lwZXMta2VybmVsL3dpcmVsZXNzLXJlZ2RiL3t3aXJlbGVzcy1yZWdk
Yl8yMDI2LjA5LjAzLmJiID0+IHdpcmVsZXNzLXJlZ2RiXzIwMjYuMTIuMzEuYmJ9ICg5NCUpCgpk
aWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWtlcm5lbC93aXJlbGVzcy1yZWdkYi93aXJlbGVzcy1y
ZWdkYl8yMDI2LjA5LjAzLmJiIGIvbWV0YS9yZWNpcGVzLWtlcm5lbC93aXJlbGVzcy1yZWdkYi93
aXJlbGVzcy1yZWdkYl8yMDI2LjEyLjMxLmJiCnNpbWlsYXJpdHkgaW5kZXggOTQlCnJlbmFtZSBm
cm9tIG1ldGEvcmVjaXBlcy1rZXJuZWwvd2lyZWxlc3MtcmVnZGIvd2lyZWxlc3MtcmVnZGJfMjAy
Ni4wOS4wMy5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWtlcm5lbC93aXJlbGVzcy1yZWdkYi93
aXJlbGVzcy1yZWdkYl8yMDI2LjEyLjMxLmJiCmluZGV4IDE4Y2I0YmYzNTMuLjM3ZDU0OTY0NmUg
MTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1rZXJuZWwvd2lyZWxlc3MtcmVnZGIvd2lyZWxlc3Mt
cmVnZGJfMjAyNi4wOS4wMy5iYgorKysgYi9tZXRhL3JlY2lwZXMta2VybmVsL3dpcmVsZXNzLXJl
Z2RiL3dpcmVsZXNzLXJlZ2RiXzIwMjYuMTIuMzEuYmIKQEAgLTUsNyArNSw3IEBAIExJQ0VOU0Ug
PSAiSVNDIgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9MDdjNGY2ZGVh
Mzg0NWIwMmExOGRjMDBjOGM4NzY5OWMiCiAKIFNSQ19VUkkgPSAiaHR0cHM6Ly93d3cua2VybmVs
Lm9yZy9wdWIvc29mdHdhcmUvbmV0d29yay8ke0JQTn0vJHtCUH0udGFyLnh6IgotU1JDX1VSSVtz
aGEyNTZzdW1dID0gImIyMmUwOTAxMjI3YjgyMGNkMWMyODBhYmU2ODFhMTViNzczYTUxMDNhNWUx
MGRjNDQyZTk0ZWJiMzRjYmY1OGQiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiZjUwNzU4ZDE5ZDU2
NTlmNjBhODVhNjE0ZTY2ODFiMmI4ZDA5ZWYzZGIyZjY1ZTE0OTc5ZDM3MTNkYjVhZmI2ZSIKIAog
aW5oZXJpdCBiaW5fcGFja2FnZSBhbGxhcmNoCiAKLS0gCjIuNDcuMQoK

--===============0361362114887823411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/all-poky-linux/wireless-regdb: PKGV changed from 2026.09.03 [default] to 2026.12.31 [default]
packages/all-poky-linux/wireless-regdb: SRC_URI changed from "https://www.kernel.org/pub/software/network/wireless-regdb/wireless-regdb-2026.09.03.tar.xz" to "https://www.kernel.org/pub/software/network/wireless-regdb/wireless-regdb-2026.12.31.tar.xz"
packages/all-poky-linux/wireless-regdb: PV changed from "2026.09.03" to "2026.12.31"
packages/all-poky-linux/wireless-regdb/wireless-regdb-src: PV changed from "2026.09.03" to "2026.12.31"
packages/all-poky-linux/wireless-regdb/wireless-regdb-src: PKGV changed from 2026.09.03 [default] to 2026.12.31 [default]
packages/all-poky-linux/wireless-regdb/wireless-regdb-static: PV changed from "2026.09.03" to "2026.12.31"
packages/all-poky-linux/wireless-regdb/wireless-regdb-static: PKGSIZE changed from 7433 to 7621 (+3%)
packages/all-poky-linux/wireless-regdb/wireless-regdb-static: PKGV changed from 2026.09.03 [default] to 2026.12.31 [default]
packages/all-poky-linux/wireless-regdb/wireless-regdb: PV changed from "2026.09.03" to "2026.12.31"
packages/all-poky-linux/wireless-regdb/wireless-regdb: PKGSIZE changed from 8815 to 9023 (+2%)
packages/all-poky-linux/wireless-regdb/wireless-regdb: PKGV changed from 2026.09.03 [default] to 2026.12.31 [default]

--===============0361362114887823411==--
