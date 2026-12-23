Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14228.1798044371925824523
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=iVTQ9/Bc;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=QKBH5z6X;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2a3cbc890-01edc812-6758-4de2-9e3b-2506659182da-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044371;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=lfd612PKfsyjkeaXFlK951aivdrrDqNbBiQrxNy0HNo=;
	b=iVTQ9/BcQ4nr1XWE6JMM9wTrBXj/ZHsP8CyKvwba4k3BD5YhUncSxCq5BYhE5r5m
	XJo4pkALZXRV5fXw00npLjAnV3Zeh+QxTKxcT9J1rhsfgyUctbNwLWE5KCvRU1KA2lj
	8IPYbmBqGeqr4oS7AY1jCuVpib2CBgV0zNDzsheU=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044371;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=lfd612PKfsyjkeaXFlK951aivdrrDqNbBiQrxNy0HNo=;
	b=QKBH5z6XXZijA0pwto9fnYJ9h7YJcJsU3TBgBrWi3el93fKz8GN8UPdr7m6OO8ZX
	x9QURIPvqn94ZmVgEqioxh9irMZ0hAAqAfqYa+XRwLws/ZQ7e3UcqgInWsqkOfex9TH
	pkOqofRYc5C70ZTGLH6YgJUERzkKq8HgP6S9C1TI=
Content-Type: multipart/mixed; boundary="===============2451062139894130244=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Markus Volk <f_l_k@t-online.de>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] fastfloat: upgrading to 9.0.2 SUCCEEDED
Message-ID: <010101a2a3cbc890-01edc812-6758-4de2-9e3b-2506659182da-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:11 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253618

--===============2451062139894130244==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *fastfloat* to *9.0.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-fastfloat-upgrade-9.0.0-9.0.2.patch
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
From 5fae050cf14f8eaa818c17524ff3c5144ba443d0 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 23 Dec 2026 14:53:54 +0000
Subject: [PATCH] fastfloat: upgrade 9.0.0 -> 9.0.2

Version 9.0.2
Merge pull request #457 from satnam6502/clang-constexpr-table-bounds
Merge pull request #455 from fastfloat/int-chunks
Integer parsing: stop after a full block of digits followed by a delimiter
Integer parsing: skip leading zeros once, return early after a full block of
digits
Give the lookup tables read at compile time an explicit bound
Integer parsing: count the digits instead of looping over them
Merge pull request #454 from fastfloat/agents-file
[no ci] AGENTS.md: a human must approve the code before a pull request
[no ci] Add AGENTS.md: bug reports must concern the documented public API
Merge pull request #452 from fastfloat/cheaper-short-guard
Merge pull request #453 from fastfloat/readme-rounding-wording
[no ci] README: clarify that we round to nearest, ties to even
short_numbers: cheaper test of the decimal point
Merge pull request #451 from satnam6502/short-numbers-sign-decimal-point
short_numbers: do not take the short path for a sign or space decimal point
Version 9.0.1
Merge pull request #448 from fastfloat/short-numbers-high-bytes
parse_short_number: trim the comments
parse_short_number: do not read bytes of 0x80 and above as digits
---
 .../fastfloat/{fastfloat_9.0.0.bb => fastfloat_9.0.2.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/fastfloat/{fastfloat_9.0.0.bb => fastfloat_9.0.2.bb} (90%)

diff --git a/meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb b/meta/recipes-devtools/fastfloat/fastfloat_9.0.2.bb
similarity index 90%
rename from meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb
rename to meta/recipes-devtools/fastfloat/fastfloat_9.0.2.bb
index 669a3b454f..eb6fb6586b 100644
--- a/meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb
+++ b/meta/recipes-devtools/fastfloat/fastfloat_9.0.2.bb
@@ -9,6 +9,6 @@ LIC_FILES_CHKSUM = " \
 
 SRC_URI = "git://github.com/fastfloat/fast_float.git;protocol=https;branch=main;tag=v${PV}"
 
-SRCREV = "7b546290044a3ad1f44ca7a36f42356048cc4f57"
+SRCREV = "59cafef0c72a1d341484d89675eb97ef39efb370"
 
 inherit cmake
-- 
2.47.1


--===============2451062139894130244==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-fastfloat-upgrade-9.0.0-9.0.2.patch"

RnJvbSA1ZmFlMDUwY2YxNGY4ZWFhODE4YzE3NTI0ZmYzYzUxNDRiYTQ0M2QwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTQ6NTM6NTQgKzAwMDAKU3ViamVjdDogW1BBVENIXSBm
YXN0ZmxvYXQ6IHVwZ3JhZGUgOS4wLjAgLT4gOS4wLjIKClZlcnNpb24gOS4wLjIKTWVyZ2UgcHVs
bCByZXF1ZXN0ICM0NTcgZnJvbSBzYXRuYW02NTAyL2NsYW5nLWNvbnN0ZXhwci10YWJsZS1ib3Vu
ZHMKTWVyZ2UgcHVsbCByZXF1ZXN0ICM0NTUgZnJvbSBmYXN0ZmxvYXQvaW50LWNodW5rcwpJbnRl
Z2VyIHBhcnNpbmc6IHN0b3AgYWZ0ZXIgYSBmdWxsIGJsb2NrIG9mIGRpZ2l0cyBmb2xsb3dlZCBi
eSBhIGRlbGltaXRlcgpJbnRlZ2VyIHBhcnNpbmc6IHNraXAgbGVhZGluZyB6ZXJvcyBvbmNlLCBy
ZXR1cm4gZWFybHkgYWZ0ZXIgYSBmdWxsIGJsb2NrIG9mCmRpZ2l0cwpHaXZlIHRoZSBsb29rdXAg
dGFibGVzIHJlYWQgYXQgY29tcGlsZSB0aW1lIGFuIGV4cGxpY2l0IGJvdW5kCkludGVnZXIgcGFy
c2luZzogY291bnQgdGhlIGRpZ2l0cyBpbnN0ZWFkIG9mIGxvb3Bpbmcgb3ZlciB0aGVtCk1lcmdl
IHB1bGwgcmVxdWVzdCAjNDU0IGZyb20gZmFzdGZsb2F0L2FnZW50cy1maWxlCltubyBjaV0gQUdF
TlRTLm1kOiBhIGh1bWFuIG11c3QgYXBwcm92ZSB0aGUgY29kZSBiZWZvcmUgYSBwdWxsIHJlcXVl
c3QKW25vIGNpXSBBZGQgQUdFTlRTLm1kOiBidWcgcmVwb3J0cyBtdXN0IGNvbmNlcm4gdGhlIGRv
Y3VtZW50ZWQgcHVibGljIEFQSQpNZXJnZSBwdWxsIHJlcXVlc3QgIzQ1MiBmcm9tIGZhc3RmbG9h
dC9jaGVhcGVyLXNob3J0LWd1YXJkCk1lcmdlIHB1bGwgcmVxdWVzdCAjNDUzIGZyb20gZmFzdGZs
b2F0L3JlYWRtZS1yb3VuZGluZy13b3JkaW5nCltubyBjaV0gUkVBRE1FOiBjbGFyaWZ5IHRoYXQg
d2Ugcm91bmQgdG8gbmVhcmVzdCwgdGllcyB0byBldmVuCnNob3J0X251bWJlcnM6IGNoZWFwZXIg
dGVzdCBvZiB0aGUgZGVjaW1hbCBwb2ludApNZXJnZSBwdWxsIHJlcXVlc3QgIzQ1MSBmcm9tIHNh
dG5hbTY1MDIvc2hvcnQtbnVtYmVycy1zaWduLWRlY2ltYWwtcG9pbnQKc2hvcnRfbnVtYmVyczog
ZG8gbm90IHRha2UgdGhlIHNob3J0IHBhdGggZm9yIGEgc2lnbiBvciBzcGFjZSBkZWNpbWFsIHBv
aW50ClZlcnNpb24gOS4wLjEKTWVyZ2UgcHVsbCByZXF1ZXN0ICM0NDggZnJvbSBmYXN0ZmxvYXQv
c2hvcnQtbnVtYmVycy1oaWdoLWJ5dGVzCnBhcnNlX3Nob3J0X251bWJlcjogdHJpbSB0aGUgY29t
bWVudHMKcGFyc2Vfc2hvcnRfbnVtYmVyOiBkbyBub3QgcmVhZCBieXRlcyBvZiAweDgwIGFuZCBh
Ym92ZSBhcyBkaWdpdHMKLS0tCiAuLi4vZmFzdGZsb2F0L3tmYXN0ZmxvYXRfOS4wLjAuYmIgPT4g
ZmFzdGZsb2F0XzkuMC4yLmJifSAgICAgICAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNl
cnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmFz
dGZsb2F0L3tmYXN0ZmxvYXRfOS4wLjAuYmIgPT4gZmFzdGZsb2F0XzkuMC4yLmJifSAoOTAlKQoK
ZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mYXN0ZmxvYXQvZmFzdGZsb2F0Xzku
MC4wLmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2Zhc3RmbG9hdC9mYXN0ZmxvYXRfOS4wLjIu
YmIKc2ltaWxhcml0eSBpbmRleCA5MCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xz
L2Zhc3RmbG9hdC9mYXN0ZmxvYXRfOS4wLjAuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0
b29scy9mYXN0ZmxvYXQvZmFzdGZsb2F0XzkuMC4yLmJiCmluZGV4IDY2OWEzYjQ1NGYuLmViNmZi
NjU4NmIgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mYXN0ZmxvYXQvZmFzdGZs
b2F0XzkuMC4wLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mYXN0ZmxvYXQvZmFzdGZs
b2F0XzkuMC4yLmJiCkBAIC05LDYgKzksNiBAQCBMSUNfRklMRVNfQ0hLU1VNID0gIiBcCiAKIFNS
Q19VUkkgPSAiZ2l0Oi8vZ2l0aHViLmNvbS9mYXN0ZmxvYXQvZmFzdF9mbG9hdC5naXQ7cHJvdG9j
b2w9aHR0cHM7YnJhbmNoPW1haW47dGFnPXYke1BWfSIKIAotU1JDUkVWID0gIjdiNTQ2MjkwMDQ0
YTNhZDFmNDRjYTdhMzZmNDIzNTYwNDhjYzRmNTciCitTUkNSRVYgPSAiNTljYWZlZjBjNzJhMWQz
NDE0ODRkODk2NzVlYjk3ZWYzOWVmYjM3MCIKIAogaW5oZXJpdCBjbWFrZQotLSAKMi40Ny4xCgo=

--===============2451062139894130244==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="fastfloat-changelog.txt"

Version 9.0.2
Merge pull request #457 from satnam6502/clang-constexpr-table-bounds
Merge pull request #455 from fastfloat/int-chunks
Integer parsing: stop after a full block of digits followed by a delimiter
Integer parsing: skip leading zeros once, return early after a full block of
digits
Give the lookup tables read at compile time an explicit bound
Integer parsing: count the digits instead of looping over them
Merge pull request #454 from fastfloat/agents-file
[no ci] AGENTS.md: a human must approve the code before a pull request
[no ci] Add AGENTS.md: bug reports must concern the documented public API
Merge pull request #452 from fastfloat/cheaper-short-guard
Merge pull request #453 from fastfloat/readme-rounding-wording
[no ci] README: clarify that we round to nearest, ties to even
short_numbers: cheaper test of the decimal point
Merge pull request #451 from satnam6502/short-numbers-sign-decimal-point
short_numbers: do not take the short path for a sign or space decimal point
Version 9.0.1
Merge pull request #448 from fastfloat/short-numbers-high-bytes
parse_short_number: trim the comments
parse_short_number: do not read bytes of 0x80 and above as digits

--===============2451062139894130244==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dbg: PV changed from "9.0.0" to "9.0.2"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dbg: PKGV changed from 9.0.0 [default] to 9.0.2 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dev: PKGSIZE changed from 231558 to 231197 (-0%)
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dev: PV changed from "9.0.0" to "9.0.2"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dev: PKGV changed from 9.0.0 [default] to 9.0.2 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-doc: PV changed from "9.0.0" to "9.0.2"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-doc: PKGV changed from 9.0.0 [default] to 9.0.2 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-locale: PV changed from "9.0.0" to "9.0.2"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-locale: PKGV changed from 9.0.0 [default] to 9.0.2 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-src: PV changed from "9.0.0" to "9.0.2"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-src: PKGV changed from 9.0.0 [default] to 9.0.2 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-staticdev: PV changed from "9.0.0" to "9.0.2"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-staticdev: PKGV changed from 9.0.0 [default] to 9.0.2 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat: PV changed from "9.0.0" to "9.0.2"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat: PKGV changed from 9.0.0 [default] to 9.0.2 [default]
packages/x86-64-v3-poky-linux/fastfloat: PV changed from "9.0.0" to "9.0.2"
packages/x86-64-v3-poky-linux/fastfloat: SRC_URI changed from "git://github.com/fastfloat/fast_float.git;protocol=https;branch=main;tag=v9.0.0" to "git://github.com/fastfloat/fast_float.git;protocol=https;branch=main;tag=v9.0.2"
packages/x86-64-v3-poky-linux/fastfloat: PKGV changed from 9.0.0 [default] to 9.0.2 [default]

--===============2451062139894130244==--
