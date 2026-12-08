Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6860.1796711198375904840
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:26:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=V6smeZIb;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=hnqjnrcD;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a254552b21-aaeabc8c-2c32-4e59-8096-2ba72ea14820-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796711197;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=2MjMfm+G0JJ8AVt1gi0DJCnhF/utff1U+StlQTq1GrA=;
	b=V6smeZIbazcgl4uj28iCMNiPhW0G7uuIl2YiCgUHApWilAdFbeqO+x6Vs0iL7kjL
	PuHiRJTUOFh6mNsvoMhB0td+SEEb/L9haLP6qioB7PZuCw3ZZTSi4CO/nuMQsxJqVkE
	sLuTD+EK9tUY9y2uvXwrN+hOBbwHZy0lGx+0zxqg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796711197;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=2MjMfm+G0JJ8AVt1gi0DJCnhF/utff1U+StlQTq1GrA=;
	b=hnqjnrcDs1oweWFyOrz9E3rMUu3ZJCL6Tgf+kB9rNXfRHvaTCf1EZkrycuP8+72a
	zoRbbnRDfghAmvYHoCpaf9KffeSGsMdrBnlb5/gUoMrTqh556wZqDyKAy9W6frzG+Bx
	SrQe5ZREm8pNpq0t048yHHt9crPL8q7LydwrQQb4=
Content-Type: multipart/mixed; boundary="===============7574082958350611053=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] utfcpp: upgrading to 5.0.1 SUCCEEDED
Message-ID: <010101a254552b21-aaeabc8c-2c32-4e59-8096-2ba72ea14820-000000@us-west-2.amazonses.com>
Date: Tue, 8 Dec 2026 06:26:37 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.08-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 06:26:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252238

--===============7574082958350611053==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *utfcpp* to *5.0.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-utfcpp-upgrade-5.0.0-5.0.1.patch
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
From a8bc2b38599582a25bede48c0680b1c123cb73cb Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 8 Dec 2026 06:22:30 +0000
Subject: [PATCH] utfcpp: upgrade 5.0.0 -> 5.0.1

Release 5.0.1
Mask trail surrogate word in unchecked::next16
Add negative test coverage for UTF-16
Update README to include UTF-16 support
---
 .../recipes-support/utfcpp/{utfcpp_5.0.0.bb => utfcpp_5.0.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/utfcpp/{utfcpp_5.0.0.bb => utfcpp_5.0.1.bb} (94%)

diff --git a/meta/recipes-support/utfcpp/utfcpp_5.0.0.bb b/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
similarity index 94%
rename from meta/recipes-support/utfcpp/utfcpp_5.0.0.bb
rename to meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
index 5cfdc8d40d..e07eddef30 100644
--- a/meta/recipes-support/utfcpp/utfcpp_5.0.0.bb
+++ b/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=e4224ccaecb14d942c71d31bef20d78c \
 SRC_URI = "git://github.com/nemtrif/utfcpp;protocol=https;branch=master;tag=v${PV} \
            file://run-ptest"
 
-SRCREV = "3218d78a228e45b362d5b499d8dc9f60e6ce2e59"
+SRCREV = "e8d9f678e249b8553a168c5b3656231745428a33"
 
 inherit cmake ptest
 
-- 
2.47.1


--===============7574082958350611053==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/utfcpp: SRC_URI changed from "git://github.com/nemtrif/utfcpp;protocol=https;branch=master;tag=v5.0.0 file://run-ptest" to "git://github.com/nemtrif/utfcpp;protocol=https;branch=master;tag=v5.0.1 file://run-ptest"
packages/x86-64-v3-poky-linux/utfcpp: PKGV changed from 5.0.0 [default] to 5.0.1 [default]
packages/x86-64-v3-poky-linux/utfcpp: PV changed from "5.0.0" to "5.0.1"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dbg: PKGV changed from 5.0.0 [default] to 5.0.1 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dbg: PKGSIZE changed from 4028192 to 4129952 (+3%)
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dbg: PV changed from "5.0.0" to "5.0.1"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dev: PKGV changed from 5.0.0 [default] to 5.0.1 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dev: PKGSIZE changed from 76715 to 76765 (+0%)
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-dev: PV changed from "5.0.0" to "5.0.1"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-doc: PKGV changed from 5.0.0 [default] to 5.0.1 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-doc: PV changed from "5.0.0" to "5.0.1"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-locale: PKGV changed from 5.0.0 [default] to 5.0.1 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-locale: PV changed from "5.0.0" to "5.0.1"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-ptest: PKGV changed from 5.0.0 [default] to 5.0.1 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-ptest: PKGSIZE changed from 390145 to 398337 (+2%)
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-ptest: PV changed from "5.0.0" to "5.0.1"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-src: PKGV changed from 5.0.0 [default] to 5.0.1 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-src: PKGSIZE changed from 129720 to 131581 (+1%)
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-src: PV changed from "5.0.0" to "5.0.1"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-src: FILELIST: directory renamed /usr/src/debug/utfcpp/5.0.0/tests -> /usr/src/debug/utfcpp/5.0.1/tests, directory renamed /usr/src/debug/utfcpp/5.0.0/source/utf8 -> /usr/src/debug/utfcpp/5.0.1/source/utf8
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-staticdev: PKGV changed from 5.0.0 [default] to 5.0.1 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp-staticdev: PV changed from "5.0.0" to "5.0.1"
packages/x86-64-v3-poky-linux/utfcpp/utfcpp: PKGV changed from 5.0.0 [default] to 5.0.1 [default]
packages/x86-64-v3-poky-linux/utfcpp/utfcpp: PV changed from "5.0.0" to "5.0.1"

--===============7574082958350611053==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="utfcpp-changelog.txt"

Release 5.0.1
Mask trail surrogate word in unchecked::next16
Add negative test coverage for UTF-16
Update README to include UTF-16 support

--===============7574082958350611053==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-utfcpp-upgrade-5.0.0-5.0.1.patch"

RnJvbSBhOGJjMmIzODU5OTU4MmEyNWJlZGU0OGMwNjgwYjFjMTIzY2I3M2NiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgOCBEZWMgMjAyNiAwNjoyMjozMCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHV0
ZmNwcDogdXBncmFkZSA1LjAuMCAtPiA1LjAuMQoKUmVsZWFzZSA1LjAuMQpNYXNrIHRyYWlsIHN1
cnJvZ2F0ZSB3b3JkIGluIHVuY2hlY2tlZDo6bmV4dDE2CkFkZCBuZWdhdGl2ZSB0ZXN0IGNvdmVy
YWdlIGZvciBVVEYtMTYKVXBkYXRlIFJFQURNRSB0byBpbmNsdWRlIFVURi0xNiBzdXBwb3J0Ci0t
LQogLi4uL3JlY2lwZXMtc3VwcG9ydC91dGZjcHAve3V0ZmNwcF81LjAuMC5iYiA9PiB1dGZjcHBf
NS4wLjEuYmJ9IHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0
aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLXN1cHBvcnQvdXRmY3BwL3t1dGZjcHBfNS4wLjAu
YmIgPT4gdXRmY3BwXzUuMC4xLmJifSAoOTQlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1z
dXBwb3J0L3V0ZmNwcC91dGZjcHBfNS4wLjAuYmIgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC91dGZj
cHAvdXRmY3BwXzUuMC4xLmJiCnNpbWlsYXJpdHkgaW5kZXggOTQlCnJlbmFtZSBmcm9tIG1ldGEv
cmVjaXBlcy1zdXBwb3J0L3V0ZmNwcC91dGZjcHBfNS4wLjAuYmIKcmVuYW1lIHRvIG1ldGEvcmVj
aXBlcy1zdXBwb3J0L3V0ZmNwcC91dGZjcHBfNS4wLjEuYmIKaW5kZXggNWNmZGM4ZDQwZC4uZTA3
ZWRkZWYzMCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvdXRmY3BwL3V0ZmNwcF81
LjAuMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC91dGZjcHAvdXRmY3BwXzUuMC4xLmJi
CkBAIC0xMSw3ICsxMSw3IEBAIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJQ0VOU0U7bWQ1
PWU0MjI0Y2NhZWNiMTRkOTQyYzcxZDMxYmVmMjBkNzhjIFwKIFNSQ19VUkkgPSAiZ2l0Oi8vZ2l0
aHViLmNvbS9uZW10cmlmL3V0ZmNwcDtwcm90b2NvbD1odHRwczticmFuY2g9bWFzdGVyO3RhZz12
JHtQVn0gXAogICAgICAgICAgICBmaWxlOi8vcnVuLXB0ZXN0IgogCi1TUkNSRVYgPSAiMzIxOGQ3
OGEyMjhlNDViMzYyZDViNDk5ZDhkYzlmNjBlNmNlMmU1OSIKK1NSQ1JFViA9ICJlOGQ5ZjY3OGUy
NDliODU1M2ExNjhjNWIzNjU2MjMxNzQ1NDI4YTMzIgogCiBpbmhlcml0IGNtYWtlIHB0ZXN0CiAK
LS0gCjIuNDcuMQoK

--===============7574082958350611053==--
