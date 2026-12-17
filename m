Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14892.1797487096417818023
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 21:58:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Lv7t34nh;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=YBDzkx1i;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a282946fba-7b32e970-1946-49f3-9db4-15a246077559-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797487095;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=kM9B5Xaw7aaFL0OCgLCrGHdMJCdgEgRVAOAtjAdPZgE=;
	b=Lv7t34nhQaHhK9iwcEsh/4FfW3T9Ed9JalbpXyP7dD5f+oMWmS5G8C2C+EdrNNar
	D/qq+oLE8OimPUYIVyNf8V5izx7T6XQrl+57nIxyjyY58/OS5am296i414oNAs/3ICr
	yyBQgPmYByG2P9zMPrNfrUKxKWTckZ84+WUoY3Gw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797487095;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=kM9B5Xaw7aaFL0OCgLCrGHdMJCdgEgRVAOAtjAdPZgE=;
	b=YBDzkx1i5tylCeoD9q5WwoQ56LsNQZwaf6vz1a4hzE+p9mMVdUIfWK7uzT7q4pGs
	V2sBN2bT3uJM5da0LRBMI1vBkjz8w/FDjifoGd2N/BliUVKdLueATzrsQXU6Fk0QpL/
	E8G9RwTfy18X0UntuOhVdqU5XLDE/yCx3lh/yXpg=
Content-Type: multipart/mixed; boundary="===============2840380047544996177=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Markus Volk <f_l_k@t-online.de>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] fastfloat: upgrading to 9.0.1 SUCCEEDED
Message-ID: <010101a282946fba-7b32e970-1946-49f3-9db4-15a246077559-000000@us-west-2.amazonses.com>
Date: Thu, 17 Dec 2026 05:58:15 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.17-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:58:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253143

--===============2840380047544996177==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *fastfloat* to *9.0.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-fastfloat-upgrade-9.0.0-9.0.1.patch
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
From d66e5026f16aa75ceedb1d36df3ed8ad10070ccb Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 17 Dec 2026 05:19:02 +0000
Subject: [PATCH] fastfloat: upgrade 9.0.0 -> 9.0.1

Version 9.0.1
Merge pull request #448 from fastfloat/short-numbers-high-bytes
parse_short_number: trim the comments
parse_short_number: do not read bytes of 0x80 and above as digits
---
 .../fastfloat/{fastfloat_9.0.0.bb => fastfloat_9.0.1.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/fastfloat/{fastfloat_9.0.0.bb => fastfloat_9.0.1.bb} (90%)

diff --git a/meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb b/meta/recipes-devtools/fastfloat/fastfloat_9.0.1.bb
similarity index 90%
rename from meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb
rename to meta/recipes-devtools/fastfloat/fastfloat_9.0.1.bb
index 669a3b454f..794d81ad36 100644
--- a/meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb
+++ b/meta/recipes-devtools/fastfloat/fastfloat_9.0.1.bb
@@ -9,6 +9,6 @@ LIC_FILES_CHKSUM = " \
 
 SRC_URI = "git://github.com/fastfloat/fast_float.git;protocol=https;branch=main;tag=v${PV}"
 
-SRCREV = "7b546290044a3ad1f44ca7a36f42356048cc4f57"
+SRCREV = "dd25733fc73159330a883da357632ca517e17703"
 
 inherit cmake
-- 
2.47.1


--===============2840380047544996177==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dbg: PV changed from "9.0.0" to "9.0.1"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dbg: PKGV changed from 9.0.0 [default] to 9.0.1 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dev: PKGSIZE changed from 231558 to 231668 (+0%)
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dev: PV changed from "9.0.0" to "9.0.1"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dev: PKGV changed from 9.0.0 [default] to 9.0.1 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-doc: PV changed from "9.0.0" to "9.0.1"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-doc: PKGV changed from 9.0.0 [default] to 9.0.1 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-locale: PV changed from "9.0.0" to "9.0.1"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-locale: PKGV changed from 9.0.0 [default] to 9.0.1 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-src: PV changed from "9.0.0" to "9.0.1"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-src: PKGV changed from 9.0.0 [default] to 9.0.1 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-staticdev: PV changed from "9.0.0" to "9.0.1"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-staticdev: PKGV changed from 9.0.0 [default] to 9.0.1 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat: PV changed from "9.0.0" to "9.0.1"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat: PKGV changed from 9.0.0 [default] to 9.0.1 [default]
packages/x86-64-v3-poky-linux/fastfloat: PV changed from "9.0.0" to "9.0.1"
packages/x86-64-v3-poky-linux/fastfloat: SRC_URI changed from "git://github.com/fastfloat/fast_float.git;protocol=https;branch=main;tag=v9.0.0" to "git://github.com/fastfloat/fast_float.git;protocol=https;branch=main;tag=v9.0.1"
packages/x86-64-v3-poky-linux/fastfloat: PKGV changed from 9.0.0 [default] to 9.0.1 [default]

--===============2840380047544996177==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-fastfloat-upgrade-9.0.0-9.0.1.patch"

RnJvbSBkNjZlNTAyNmYxNmFhNzVjZWVkYjFkMzZkZjNlZDhhZDEwMDcwY2NiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMTcgRGVjIDIwMjYgMDU6MTk6MDIgKzAwMDAKU3ViamVjdDogW1BBVENIXSBm
YXN0ZmxvYXQ6IHVwZ3JhZGUgOS4wLjAgLT4gOS4wLjEKClZlcnNpb24gOS4wLjEKTWVyZ2UgcHVs
bCByZXF1ZXN0ICM0NDggZnJvbSBmYXN0ZmxvYXQvc2hvcnQtbnVtYmVycy1oaWdoLWJ5dGVzCnBh
cnNlX3Nob3J0X251bWJlcjogdHJpbSB0aGUgY29tbWVudHMKcGFyc2Vfc2hvcnRfbnVtYmVyOiBk
byBub3QgcmVhZCBieXRlcyBvZiAweDgwIGFuZCBhYm92ZSBhcyBkaWdpdHMKLS0tCiAuLi4vZmFz
dGZsb2F0L3tmYXN0ZmxvYXRfOS4wLjAuYmIgPT4gZmFzdGZsb2F0XzkuMC4xLmJifSAgICAgICAg
fCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJl
bmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmFzdGZsb2F0L3tmYXN0ZmxvYXRfOS4wLjAuYmIg
PT4gZmFzdGZsb2F0XzkuMC4xLmJifSAoOTAlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1k
ZXZ0b29scy9mYXN0ZmxvYXQvZmFzdGZsb2F0XzkuMC4wLmJiIGIvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL2Zhc3RmbG9hdC9mYXN0ZmxvYXRfOS4wLjEuYmIKc2ltaWxhcml0eSBpbmRleCA5MCUKcmVu
YW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL2Zhc3RmbG9hdC9mYXN0ZmxvYXRfOS4wLjAu
YmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9mYXN0ZmxvYXQvZmFzdGZsb2F0Xzku
MC4xLmJiCmluZGV4IDY2OWEzYjQ1NGYuLjc5NGQ4MWFkMzYgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1kZXZ0b29scy9mYXN0ZmxvYXQvZmFzdGZsb2F0XzkuMC4wLmJiCisrKyBiL21ldGEvcmVj
aXBlcy1kZXZ0b29scy9mYXN0ZmxvYXQvZmFzdGZsb2F0XzkuMC4xLmJiCkBAIC05LDYgKzksNiBA
QCBMSUNfRklMRVNfQ0hLU1VNID0gIiBcCiAKIFNSQ19VUkkgPSAiZ2l0Oi8vZ2l0aHViLmNvbS9m
YXN0ZmxvYXQvZmFzdF9mbG9hdC5naXQ7cHJvdG9jb2w9aHR0cHM7YnJhbmNoPW1haW47dGFnPXYk
e1BWfSIKIAotU1JDUkVWID0gIjdiNTQ2MjkwMDQ0YTNhZDFmNDRjYTdhMzZmNDIzNTYwNDhjYzRm
NTciCitTUkNSRVYgPSAiZGQyNTczM2ZjNzMxNTkzMzBhODgzZGEzNTc2MzJjYTUxN2UxNzcwMyIK
IAogaW5oZXJpdCBjbWFrZQotLSAKMi40Ny4xCgo=

--===============2840380047544996177==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="fastfloat-changelog.txt"

Version 9.0.1
Merge pull request #448 from fastfloat/short-numbers-high-bytes
parse_short_number: trim the comments
parse_short_number: do not read bytes of 0x80 and above as digits

--===============2840380047544996177==--
