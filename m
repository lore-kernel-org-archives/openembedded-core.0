Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25058.1798435351831333492
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 21:22:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=HsdsUXOy;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=ruJ9PE5c;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2bb19aa5a-c23ea201-8d02-4f92-a3cc-7bebb3c56c24-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798435351;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=6U39tuZRx/oJzLWsOCG6Fvug8nODBrwSXqlMTCuldU8=;
	b=HsdsUXOyicMDe04RO3IZ9eo42wa2jB5ua+ekxBXWw19HSWz0gF6iovz9C5vbB3zh
	TNH7p1UTFPtJ2l2nA7E3PLurlWbyudIlqLygBnLyjWdCURc4LjtuRiadGd9jzj5rkKX
	MCV8T3xCDVl1pv39N+6be96XqlFvgreg01alpVUo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798435351;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=6U39tuZRx/oJzLWsOCG6Fvug8nODBrwSXqlMTCuldU8=;
	b=ruJ9PE5c0T9NqUN7tgmPg0wLAfmlmNPwE/XAqZzdAl4dbjXM79h/iy7CkR3Swdg1
	waX+UqoOcxtJFwRJys1CoZP590ofE/WN80D592PqbBoeOE/ovtcV5JW6VR8FrGBzaUG
	35thczATmTTW/9NrTOkHA2mnDh1/NqgnzPeeJb7c=
Content-Type: multipart/mixed; boundary="===============4314211795595755161=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] utfcpp: upgrading to 5.0.2 SUCCEEDED
Message-ID: <010101a2bb19aa5a-c23ea201-8d02-4f92-a3cc-7bebb3c56c24-000000@us-west-2.amazonses.com>
Date: Mon, 28 Dec 2026 05:22:31 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.28-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 05:22:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253731

--===============4314211795595755161==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *utfcpp* to *5.0.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-utfcpp-upgrade-5.0.1-5.0.2.patch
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
From b5bfc869660a852aa04130cd13025e6097c32b9a Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Mon, 28 Dec 2026 05:22:25 +0000
Subject: [PATCH] utfcpp: upgrade 5.0.1 -> 5.0.2

Mask the word in prior16 so signed 16-bit types classify surrogates correctly
Fix for checked prior16: #153
---
 .../recipes-support/utfcpp/{utfcpp_5.0.1.bb => utfcpp_5.0.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/utfcpp/{utfcpp_5.0.1.bb => utfcpp_5.0.2.bb} (94%)

diff --git a/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb b/meta/recipes-support/utfcpp/utfcpp_5.0.2.bb
similarity index 94%
rename from meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
rename to meta/recipes-support/utfcpp/utfcpp_5.0.2.bb
index b4fb10a352..b60e7781f7 100644
--- a/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
+++ b/meta/recipes-support/utfcpp/utfcpp_5.0.2.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=e4224ccaecb14d942c71d31bef20d78c \
 SRC_URI = "git://github.com/nemtrif/utfcpp;protocol=https;branch=master;tag=v${PV} \
            file://run-ptest"
 
-SRCREV = "e8d9f678e249b8553a168c5b3656231745428a33"
+SRCREV = "d4287ab93858425e21c08654c04331260210b8d5"
 
 inherit cmake ptest
 
-- 
2.47.1


--===============4314211795595755161==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/utfcpp: PKGV changed from 5.0.1 [default] to 5.0.2 [default]
packages/x86-64-v3-poky-linux/utfcpp: PV changed from "5.0.1" to "5.0.2"
packages/x86-64-v3-poky-linux/utfcpp: SRC_URI changed from "git://github.com/nemtrif/utfcpp;protocol=https;branch=master;tag=v5.0.1 file://run-ptest" to "git://github.com/nemtrif/utfcpp;protocol=https;branch=master;tag=v5.0.2 file://run-ptest"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dbg: PKGSIZE changed from 4129952 to 4175560 (+1%)
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dbg: PV changed from "5.0.1" to "5.0.2"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dbg: PKGV changed from 5.0.1 [default] to 5.0.2 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dev: PKGSIZE changed from 76765 to 77054 (+0%)
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dev: PV changed from "5.0.1" to "5.0.2"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dev: PKGV changed from 5.0.1 [default] to 5.0.2 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-doc: PV changed from "5.0.1" to "5.0.2"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-doc: PKGV changed from 5.0.1 [default] to 5.0.2 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-locale: PV changed from "5.0.1" to "5.0.2"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-locale: PKGV changed from 5.0.1 [default] to 5.0.2 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-ptest: PKGSIZE changed from 398337 to 406529 (+2%)
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-ptest: PV changed from "5.0.1" to "5.0.2"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-ptest: PKGV changed from 5.0.1 [default] to 5.0.2 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-src: FILELIST: directory renamed /usr/src/debug/utfcpp/5.0.1/tests -> /usr/src/debug/utfcpp/5.0.2/tests, directory renamed /usr/src/debug/utfcpp/5.0.1/source/utf8 -> /usr/src/debug/utfcpp/5.0.2/source/utf8
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-src: PKGSIZE changed from 131581 to 133054 (+1%)
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-src: PV changed from "5.0.1" to "5.0.2"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-src: PKGV changed from 5.0.1 [default] to 5.0.2 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-staticdev: PV changed from "5.0.1" to "5.0.2"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-staticdev: PKGV changed from 5.0.1 [default] to 5.0.2 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp: PV changed from "5.0.1" to "5.0.2"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp: PKGV changed from 5.0.1 [default] to 5.0.2 [default]

--===============4314211795595755161==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="utfcpp-changelog.txt"

Mask the word in prior16 so signed 16-bit types classify surrogates correctly
Fix for checked prior16: #153

--===============4314211795595755161==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-utfcpp-upgrade-5.0.1-5.0.2.patch"

RnJvbSBiNWJmYzg2OTY2MGE4NTJhYTA0MTMwY2QxMzAyNWU2MDk3YzMyYjlhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IE1vbiwgMjggRGVjIDIwMjYgMDU6MjI6MjUgKzAwMDAKU3ViamVjdDogW1BBVENIXSB1
dGZjcHA6IHVwZ3JhZGUgNS4wLjEgLT4gNS4wLjIKCk1hc2sgdGhlIHdvcmQgaW4gcHJpb3IxNiBz
byBzaWduZWQgMTYtYml0IHR5cGVzIGNsYXNzaWZ5IHN1cnJvZ2F0ZXMgY29ycmVjdGx5CkZpeCBm
b3IgY2hlY2tlZCBwcmlvcjE2OiAjMTUzCi0tLQogLi4uL3JlY2lwZXMtc3VwcG9ydC91dGZjcHAv
e3V0ZmNwcF81LjAuMS5iYiA9PiB1dGZjcHBfNS4wLjIuYmJ9IHwgMiArLQogMSBmaWxlIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLXN1
cHBvcnQvdXRmY3BwL3t1dGZjcHBfNS4wLjEuYmIgPT4gdXRmY3BwXzUuMC4yLmJifSAoOTQlKQoK
ZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L3V0ZmNwcC91dGZjcHBfNS4wLjEuYmIg
Yi9tZXRhL3JlY2lwZXMtc3VwcG9ydC91dGZjcHAvdXRmY3BwXzUuMC4yLmJiCnNpbWlsYXJpdHkg
aW5kZXggOTQlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1zdXBwb3J0L3V0ZmNwcC91dGZjcHBf
NS4wLjEuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1zdXBwb3J0L3V0ZmNwcC91dGZjcHBfNS4w
LjIuYmIKaW5kZXggYjRmYjEwYTM1Mi4uYjYwZTc3ODFmNyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNp
cGVzLXN1cHBvcnQvdXRmY3BwL3V0ZmNwcF81LjAuMS5iYgorKysgYi9tZXRhL3JlY2lwZXMtc3Vw
cG9ydC91dGZjcHAvdXRmY3BwXzUuMC4yLmJiCkBAIC0xMSw3ICsxMSw3IEBAIExJQ19GSUxFU19D
SEtTVU0gPSAiZmlsZTovL0xJQ0VOU0U7bWQ1PWU0MjI0Y2NhZWNiMTRkOTQyYzcxZDMxYmVmMjBk
NzhjIFwKIFNSQ19VUkkgPSAiZ2l0Oi8vZ2l0aHViLmNvbS9uZW10cmlmL3V0ZmNwcDtwcm90b2Nv
bD1odHRwczticmFuY2g9bWFzdGVyO3RhZz12JHtQVn0gXAogICAgICAgICAgICBmaWxlOi8vcnVu
LXB0ZXN0IgogCi1TUkNSRVYgPSAiZThkOWY2NzhlMjQ5Yjg1NTNhMTY4YzViMzY1NjIzMTc0NTQy
OGEzMyIKK1NSQ1JFViA9ICJkNDI4N2FiOTM4NTg0MjVlMjFjMDg2NTRjMDQzMzEyNjAyMTBiOGQ1
IgogCiBpbmhlcml0IGNtYWtlIHB0ZXN0CiAKLS0gCjIuNDcuMQoK

--===============4314211795595755161==--
