Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3062.1796407242742658592
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=syvsrZWO;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Lk9RFOTK;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a242372d51-cdbf3b57-a521-4e77-bd9f-f029e2d59d38-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407242;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=cZWpwzGBJyIVAy7VENPFiIu4s/XxDt1SzM8712d8yJQ=;
	b=syvsrZWOWivxu0Siz21fTjsRhG1NJxQAB8qxJFRPxCoPO9WgNUuyrdPQnuQvVjeQ
	M35/Hjc5nCvsrvgbueXejNjtokr+rnTKDU7JCMdszwMp5OpSZEGpAL4gHxSQEh8C/uu
	1h8BGWp7jku0yAONE8yq4EhG5S/WMMdGow/uakko=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407242;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=cZWpwzGBJyIVAy7VENPFiIu4s/XxDt1SzM8712d8yJQ=;
	b=Lk9RFOTKZBYMhNwYxJynsYpN9QWKdnoCulhadP1ImosYRZ0xluKaeBcaihek2qdt
	pOj1SNvAtHHhkfHwnxjxtuL9AHhumVHsK4OfkREZXg0pIVE7rp9W8MAQAU4QGoUU+XS
	4Cjj6cflhK8Fx7+zuXKoNmmTeIjf9niaVA20P8RQ=
Content-Type: multipart/mixed; boundary="===============4988800252703065137=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Markus Volk <f_l_k@t-online.de>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] fastfloat: upgrading to 9.0.0 SUCCEEDED
Message-ID: <010101a242372d51-cdbf3b57-a521-4e77-bd9f-f029e2d59d38-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:42 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252034

--===============4988800252703065137==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *fastfloat* to *9.0.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-fastfloat-upgrade-8.4.0-9.0.0.patch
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
From 18681531ea93c0ba6b1591a30835dfd727614276 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 13:24:06 +0000
Subject: [PATCH] fastfloat: upgrade 8.4.0 -> 9.0.0

Version 9.0.0
Merge pull request #434 from fastfloat/performance-hints
short_numbers: leave hexadecimal input to the hex parser
short_numbers: do not take the short path when the decimal point is a digit
short_numbers: reject inputs that cannot start a number at once
Fix narrowing conversions in performance_hints_test on 32-bit targets
Add performance hints: unpredictable_sign, assume_round_to_nearest,
short_numbers
Merge pull request #441 from fastfloat/hex-float-parsing
hex_float_test: avoid a false GCC 12 -Wrestrict error on string insert
hex_float_test: use an exact reference instead of strtod
Parse hexadecimal floating-point numbers with chars_format::hex
Merge pull request #438 from fastfloat/swar-short-ints
Merge pull request #442 from fastfloat/decimal-exponent-cutoff
Apply clang-format to the long exponent test
Read large decimal exponents in full
Merge branch 'main' into swar-short-ints
Parse integers of up to 7 digits with a single SWAR step
---
 .../fastfloat/{fastfloat_8.4.0.bb => fastfloat_9.0.0.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/fastfloat/{fastfloat_8.4.0.bb => fastfloat_9.0.0.bb} (90%)

diff --git a/meta/recipes-devtools/fastfloat/fastfloat_8.4.0.bb b/meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb
similarity index 90%
rename from meta/recipes-devtools/fastfloat/fastfloat_8.4.0.bb
rename to meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb
index 11fc4889e0..669a3b454f 100644
--- a/meta/recipes-devtools/fastfloat/fastfloat_8.4.0.bb
+++ b/meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb
@@ -9,6 +9,6 @@ LIC_FILES_CHKSUM = " \
 
 SRC_URI = "git://github.com/fastfloat/fast_float.git;protocol=https;branch=main;tag=v${PV}"
 
-SRCREV = "517e6b8e008341fc4ebf80cc709d8b51610a888e"
+SRCREV = "7b546290044a3ad1f44ca7a36f42356048cc4f57"
 
 inherit cmake
-- 
2.47.1


--===============4988800252703065137==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-fastfloat-upgrade-8.4.0-9.0.0.patch"

RnJvbSAxODY4MTUzMWVhOTNjMGJhNmIxNTkxYTMwODM1ZGZkNzI3NjE0Mjc2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMzoyNDowNiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGZh
c3RmbG9hdDogdXBncmFkZSA4LjQuMCAtPiA5LjAuMAoKVmVyc2lvbiA5LjAuMApNZXJnZSBwdWxs
IHJlcXVlc3QgIzQzNCBmcm9tIGZhc3RmbG9hdC9wZXJmb3JtYW5jZS1oaW50cwpzaG9ydF9udW1i
ZXJzOiBsZWF2ZSBoZXhhZGVjaW1hbCBpbnB1dCB0byB0aGUgaGV4IHBhcnNlcgpzaG9ydF9udW1i
ZXJzOiBkbyBub3QgdGFrZSB0aGUgc2hvcnQgcGF0aCB3aGVuIHRoZSBkZWNpbWFsIHBvaW50IGlz
IGEgZGlnaXQKc2hvcnRfbnVtYmVyczogcmVqZWN0IGlucHV0cyB0aGF0IGNhbm5vdCBzdGFydCBh
IG51bWJlciBhdCBvbmNlCkZpeCBuYXJyb3dpbmcgY29udmVyc2lvbnMgaW4gcGVyZm9ybWFuY2Vf
aGludHNfdGVzdCBvbiAzMi1iaXQgdGFyZ2V0cwpBZGQgcGVyZm9ybWFuY2UgaGludHM6IHVucHJl
ZGljdGFibGVfc2lnbiwgYXNzdW1lX3JvdW5kX3RvX25lYXJlc3QsCnNob3J0X251bWJlcnMKTWVy
Z2UgcHVsbCByZXF1ZXN0ICM0NDEgZnJvbSBmYXN0ZmxvYXQvaGV4LWZsb2F0LXBhcnNpbmcKaGV4
X2Zsb2F0X3Rlc3Q6IGF2b2lkIGEgZmFsc2UgR0NDIDEyIC1XcmVzdHJpY3QgZXJyb3Igb24gc3Ry
aW5nIGluc2VydApoZXhfZmxvYXRfdGVzdDogdXNlIGFuIGV4YWN0IHJlZmVyZW5jZSBpbnN0ZWFk
IG9mIHN0cnRvZApQYXJzZSBoZXhhZGVjaW1hbCBmbG9hdGluZy1wb2ludCBudW1iZXJzIHdpdGgg
Y2hhcnNfZm9ybWF0OjpoZXgKTWVyZ2UgcHVsbCByZXF1ZXN0ICM0MzggZnJvbSBmYXN0ZmxvYXQv
c3dhci1zaG9ydC1pbnRzCk1lcmdlIHB1bGwgcmVxdWVzdCAjNDQyIGZyb20gZmFzdGZsb2F0L2Rl
Y2ltYWwtZXhwb25lbnQtY3V0b2ZmCkFwcGx5IGNsYW5nLWZvcm1hdCB0byB0aGUgbG9uZyBleHBv
bmVudCB0ZXN0ClJlYWQgbGFyZ2UgZGVjaW1hbCBleHBvbmVudHMgaW4gZnVsbApNZXJnZSBicmFu
Y2ggJ21haW4nIGludG8gc3dhci1zaG9ydC1pbnRzClBhcnNlIGludGVnZXJzIG9mIHVwIHRvIDcg
ZGlnaXRzIHdpdGggYSBzaW5nbGUgU1dBUiBzdGVwCi0tLQogLi4uL2Zhc3RmbG9hdC97ZmFzdGZs
b2F0XzguNC4wLmJiID0+IGZhc3RmbG9hdF85LjAuMC5iYn0gICAgICAgIHwgMiArLQogMSBmaWxl
IGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNp
cGVzLWRldnRvb2xzL2Zhc3RmbG9hdC97ZmFzdGZsb2F0XzguNC4wLmJiID0+IGZhc3RmbG9hdF85
LjAuMC5iYn0gKDkwJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmFzdGZs
b2F0L2Zhc3RmbG9hdF84LjQuMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mYXN0ZmxvYXQv
ZmFzdGZsb2F0XzkuMC4wLmJiCnNpbWlsYXJpdHkgaW5kZXggOTAlCnJlbmFtZSBmcm9tIG1ldGEv
cmVjaXBlcy1kZXZ0b29scy9mYXN0ZmxvYXQvZmFzdGZsb2F0XzguNC4wLmJiCnJlbmFtZSB0byBt
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmFzdGZsb2F0L2Zhc3RmbG9hdF85LjAuMC5iYgppbmRleCAx
MWZjNDg4OWUwLi42NjlhM2I0NTRmIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMv
ZmFzdGZsb2F0L2Zhc3RmbG9hdF84LjQuMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMv
ZmFzdGZsb2F0L2Zhc3RmbG9hdF85LjAuMC5iYgpAQCAtOSw2ICs5LDYgQEAgTElDX0ZJTEVTX0NI
S1NVTSA9ICIgXAogCiBTUkNfVVJJID0gImdpdDovL2dpdGh1Yi5jb20vZmFzdGZsb2F0L2Zhc3Rf
ZmxvYXQuZ2l0O3Byb3RvY29sPWh0dHBzO2JyYW5jaD1tYWluO3RhZz12JHtQVn0iCiAKLVNSQ1JF
ViA9ICI1MTdlNmI4ZTAwODM0MWZjNGViZjgwY2M3MDlkOGI1MTYxMGE4ODhlIgorU1JDUkVWID0g
IjdiNTQ2MjkwMDQ0YTNhZDFmNDRjYTdhMzZmNDIzNTYwNDhjYzRmNTciCiAKIGluaGVyaXQgY21h
a2UKLS0gCjIuNDcuMQoK

--===============4988800252703065137==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dbg: PKGV changed from 8.4.0 [default] to 9.0.0 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dbg: PV changed from "8.4.0" to "9.0.0"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dev: PKGSIZE changed from 194371 to 231558 (+19%)
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dev: PKGV changed from 8.4.0 [default] to 9.0.0 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dev: PV changed from "8.4.0" to "9.0.0"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-doc: PKGV changed from 8.4.0 [default] to 9.0.0 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-doc: PV changed from "8.4.0" to "9.0.0"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-locale: PKGV changed from 8.4.0 [default] to 9.0.0 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-locale: PV changed from "8.4.0" to "9.0.0"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-src: PKGV changed from 8.4.0 [default] to 9.0.0 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-src: PV changed from "8.4.0" to "9.0.0"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-staticdev: PKGV changed from 8.4.0 [default] to 9.0.0 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat-staticdev: PV changed from "8.4.0" to "9.0.0"
packages/x86-64-v3-poky-linux/fastfloat/fastfloat: PKGV changed from 8.4.0 [default] to 9.0.0 [default]
packages/x86-64-v3-poky-linux/fastfloat/fastfloat: PV changed from "8.4.0" to "9.0.0"
packages/x86-64-v3-poky-linux/fastfloat: SRC_URI changed from "git://github.com/fastfloat/fast_float.git;protocol=https;branch=main;tag=v8.4.0" to "git://github.com/fastfloat/fast_float.git;protocol=https;branch=main;tag=v9.0.0"
packages/x86-64-v3-poky-linux/fastfloat: PKGV changed from 8.4.0 [default] to 9.0.0 [default]
packages/x86-64-v3-poky-linux/fastfloat: PV changed from "8.4.0" to "9.0.0"

--===============4988800252703065137==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/fastfloat/fastfloat-dev: PKGSIZE changed from 194371 to 231558 (+19%)

--===============4988800252703065137==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="fastfloat-changelog.txt"

Version 9.0.0
Merge pull request #434 from fastfloat/performance-hints
short_numbers: leave hexadecimal input to the hex parser
short_numbers: do not take the short path when the decimal point is a digit
short_numbers: reject inputs that cannot start a number at once
Fix narrowing conversions in performance_hints_test on 32-bit targets
Add performance hints: unpredictable_sign, assume_round_to_nearest,
short_numbers
Merge pull request #441 from fastfloat/hex-float-parsing
hex_float_test: avoid a false GCC 12 -Wrestrict error on string insert
hex_float_test: use an exact reference instead of strtod
Parse hexadecimal floating-point numbers with chars_format::hex
Merge pull request #438 from fastfloat/swar-short-ints
Merge pull request #442 from fastfloat/decimal-exponent-cutoff
Apply clang-format to the long exponent test
Read large decimal exponents in full
Merge branch 'main' into swar-short-ints
Parse integers of up to 7 digits with a single SWAR step

--===============4988800252703065137==--
