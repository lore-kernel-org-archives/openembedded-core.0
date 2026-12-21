Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.44332.1797831103173993011
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 21:31:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=rmzBlPyw;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=VkE7D9fI;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a297158f55-c3324f7b-fb93-4d1a-b614-538f50475007-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797831102;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=kp/KYzufG11iCtGV2ASUPBS+erxJR3sKvJRGbvO21k8=;
	b=rmzBlPywc2OfbGsJUvbb34vxdDGwcVV0heBPTZOi+5UnENkyk/9ofW7dQk7IHZ9+
	8IgvXniSamwjlCmhW5W0PaPJGxI5l1CHNmjEAVfD45U9cIa9Ijeu58OBir+VNdH1F1T
	n8LSXRlhn/gsm2p85umB/xr3A8HKQVWVgCXseuRU=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797831102;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=kp/KYzufG11iCtGV2ASUPBS+erxJR3sKvJRGbvO21k8=;
	b=VkE7D9fIFk9wmfEROWZgL/rFJgh9TgjorJZIxoFsBWMF2DBOLsWjNCezcp+wP1Mp
	U2zfAixJQh316qfGwnwFG9B2w7DTWAY7131jQDf4dVftdcI/JiABN36gpb5DJ0nSI+0
	CjU3FWX8wIG7aAN33jWLIYFPCgy/97LSYWkEY9OU=
Content-Type: multipart/mixed; boundary="===============7394623737313502458=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libtimedate-perl: upgrading to 2.40 SUCCEEDED
Message-ID: <010101a297158f55-c3324f7b-fb93-4d1a-b614-538f50475007-000000@us-west-2.amazonses.com>
Date: Mon, 21 Dec 2026 05:31:42 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.21-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 05:31:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253427

--===============7394623737313502458==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libtimedate-perl* to *2.40* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libtimedate-perl-upgrade-2.35-2.40.patch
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
From 5a52242acddc460d2283dba1afc35427b6fbd7c1 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Mon, 21 Dec 2026 05:27:25 +0000
Subject: [PATCH] libtimedate-perl: upgrade 2.35 -> 2.40

2.40      2026-12-20 19:32:23-07:00 America/Denver
2.39      2026-12-18 21:57:54-07:00 America/Denver
2.38      2026-12-13 21:10:42-07:00 America/Denver
2.37      2026-12-13 10:27:41-07:00 America/Denver
2.36      2026-12-08 16:37:38-07:00 America/Denver
---
 .../perl/{libtimedate-perl_2.35.bb => libtimedate-perl_2.40.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/perl/{libtimedate-perl_2.35.bb => libtimedate-perl_2.40.bb} (92%)

diff --git a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb b/meta/recipes-extended/perl/libtimedate-perl_2.40.bb
similarity index 92%
rename from meta/recipes-extended/perl/libtimedate-perl_2.35.bb
rename to meta/recipes-extended/perl/libtimedate-perl_2.40.bb
index 531b6c5310..a98ddf16df 100644
--- a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
+++ b/meta/recipes-extended/perl/libtimedate-perl_2.40.bb
@@ -9,7 +9,7 @@ LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=785dacdd4fe95b580e7b020d087ce54e"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/A/AT/ATOOMIC/TimeDate-${PV}.tar.gz"
-SRC_URI[sha256sum] = "baddd0306ae2e86e9ec28d3de5439e514643e80b3735e43bd0fbb426d73304de"
+SRC_URI[sha256sum] = "c896ea5f201836334cb426eb1dcc15c3285829f921add6c76795b8b8405eab1f"
 
 S = "${UNPACKDIR}/TimeDate-${PV}"
 
-- 
2.47.1


--===============7394623737313502458==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libtimedate-perl: SRC_URI changed from "https://cpan.metacpan.org/authors/id/A/AT/ATOOMIC/TimeDate-2.35.tar.gz file://ptest-perl/run-ptest" to "https://cpan.metacpan.org/authors/id/A/AT/ATOOMIC/TimeDate-2.40.tar.gz file://ptest-perl/run-ptest"
packages/x86-64-v3-poky-linux/libtimedate-perl: PKGV changed from 2.35 [default] to 2.40 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl: PV changed from "2.35" to "2.40"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dbg: PKGV changed from 2.35 [default] to 2.40 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dbg: PV changed from "2.35" to "2.40"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dev: PKGV changed from 2.35 [default] to 2.40 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dev: PV changed from "2.35" to "2.40"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PKGV changed from 2.35 [default] to 2.40 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PKGSIZE changed from 104457 to 109907 (+5%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PV changed from "2.35" to "2.40"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-locale: PKGV changed from 2.35 [default] to 2.40 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-locale: PV changed from "2.35" to "2.40"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: FILELIST: added "/usr/lib/libtimedate-perl/ptest/t/wkyr.t /usr/lib/libtimedate-perl/ptest/t/lang-str2time.t /usr/lib/libtimedate-perl/ptest/t/strftime-lang.t /usr/lib/libtimedate-perl/ptest/t/strftime-epoch.t /usr/lib/libtimedate-perl/ptest/t/iso-week-date.t /usr/lib/libtimedate-perl/ptest/t/time2str-tz-epoch.t /usr/lib/libtimedate-perl/ptest/t/ghsa-g2g8-nested-parens.t /usr/lib/libtimedate-perl/ptest/t/ddmmyyyy.t /usr/lib/libtimedate-perl/ptest/t/ampm-validation.t /usr/lib/libtimedate-perl/ptest/t/tzn-cache-bound.t /usr/lib/libtimedate-perl/ptest/t/ghsa-978p-9q5g-2633.t /usr/lib/libtimedate-perl/ptest/t/iso-ordinal-date.t /usr/lib/libtimedate-perl/ptest/t/ghsa-7m4f-whitespace.t /usr/lib/libtimedate-perl/ptest/t/lib/TimeDatePlatform.pm /usr/lib/libtimedate-perl/ptest/t/gps-week.t /usr/lib/libtimedate-perl/ptest/t/gh9.t /usr/lib/libtimedate-perl/ptest/t/tz-restore.t /usr/lib/libtimedate-perl/ptest/t/gh145.t /usr/li
 b/libtimedate-perl/ptest/t/gh125.t /usr/lib/libtimedate-perl/ptest/t/frac-seconds.t /usr/lib/libtimedate-perl/ptest/t/gh153.t /usr/lib/libtimedate-perl/ptest/t/gh173.t /usr/lib/libtimedate-perl/ptest/t/gh176.t /usr/lib/libtimedate-perl/ptest/t/gh184.t /usr/lib/libtimedate-perl/ptest/t/format-z-sign.t /usr/lib/libtimedate-perl/ptest/t/zoneinfo-candidates.t /usr/lib/libtimedate-perl/ptest/t/czech-strftime.t /usr/lib/libtimedate-perl/ptest/t/iso-week-number.t /usr/lib/libtimedate-perl/ptest/t/undef-zone.t /usr/lib/libtimedate-perl/ptest/t/epoch-zero.t /usr/lib/libtimedate-perl/ptest/t/ascii-digits.t /usr/lib/libtimedate-perl/ptest/t/strptime-to-epoch.t"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGV changed from 2.35 [default] to 2.40 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGSIZE changed from 79536 to 174579 (+119%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PV changed from "2.35" to "2.40"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-src: PKGV changed from 2.35 [default] to 2.40 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-src: PV changed from "2.35" to "2.40"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-staticdev: PKGV changed from 2.35 [default] to 2.40 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-staticdev: PV changed from "2.35" to "2.40"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGV changed from 2.35 [default] to 2.40 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGSIZE changed from 106409 to 122724 (+15%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PV changed from "2.35" to "2.40"

--===============7394623737313502458==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libtimedate-perl-changelog.txt"

2.40      2026-12-20 19:32:23-07:00 America/Denver
2.39      2026-12-18 21:57:54-07:00 America/Denver
2.38      2026-12-13 21:10:42-07:00 America/Denver
2.37      2026-12-13 10:27:41-07:00 America/Denver
2.36      2026-12-08 16:37:38-07:00 America/Denver

--===============7394623737313502458==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGSIZE changed from 79536 to 174579 (+119%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: FILELIST: added "/usr/lib/libtimedate-perl/ptest/t/ascii-digits.t /usr/lib/libtimedate-perl/ptest/t/tzn-cache-bound.t /usr/lib/libtimedate-perl/ptest/t/format-z-sign.t /usr/lib/libtimedate-perl/ptest/t/gh173.t /usr/lib/libtimedate-perl/ptest/t/gh176.t /usr/lib/libtimedate-perl/ptest/t/gh184.t /usr/lib/libtimedate-perl/ptest/t/gh153.t /usr/lib/libtimedate-perl/ptest/t/gh125.t /usr/lib/libtimedate-perl/ptest/t/strptime-to-epoch.t /usr/lib/libtimedate-perl/ptest/t/wkyr.t /usr/lib/libtimedate-perl/ptest/t/czech-strftime.t /usr/lib/libtimedate-perl/ptest/t/ampm-validation.t /usr/lib/libtimedate-perl/ptest/t/zoneinfo-candidates.t /usr/lib/libtimedate-perl/ptest/t/undef-zone.t /usr/lib/libtimedate-perl/ptest/t/gh9.t /usr/lib/libtimedate-perl/ptest/t/time2str-tz-epoch.t /usr/lib/libtimedate-perl/ptest/t/frac-seconds.t /usr/lib/libtimedate-perl/ptest/t/ddmmyyyy.t /usr/lib/libtimedate-perl/ptest/t/epoch-zero.t /usr/lib/libt
 imedate-perl/ptest/t/iso-week-number.t /usr/lib/libtimedate-perl/ptest/t/ghsa-7m4f-whitespace.t /usr/lib/libtimedate-perl/ptest/t/ghsa-g2g8-nested-parens.t /usr/lib/libtimedate-perl/ptest/t/strftime-epoch.t /usr/lib/libtimedate-perl/ptest/t/lang-str2time.t /usr/lib/libtimedate-perl/ptest/t/strftime-lang.t /usr/lib/libtimedate-perl/ptest/t/iso-ordinal-date.t /usr/lib/libtimedate-perl/ptest/t/iso-week-date.t /usr/lib/libtimedate-perl/ptest/t/ghsa-978p-9q5g-2633.t /usr/lib/libtimedate-perl/ptest/t/tz-restore.t /usr/lib/libtimedate-perl/ptest/t/gps-week.t /usr/lib/libtimedate-perl/ptest/t/lib/TimeDatePlatform.pm /usr/lib/libtimedate-perl/ptest/t/gh145.t"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGSIZE changed from 106409 to 122724 (+15%)

--===============7394623737313502458==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libtimedate-perl-upgrade-2.35-2.40.patch"

RnJvbSA1YTUyMjQyYWNkZGM0NjBkMjI4M2RiYTFhZmMzNTQyN2I2ZmJkN2MxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IE1vbiwgMjEgRGVjIDIwMjYgMDU6Mjc6MjUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJ0aW1lZGF0ZS1wZXJsOiB1cGdyYWRlIDIuMzUgLT4gMi40MAoKMi40MCAgICAgIDIwMjYtMTIt
MjAgMTk6MzI6MjMtMDc6MDAgQW1lcmljYS9EZW52ZXIKMi4zOSAgICAgIDIwMjYtMTItMTggMjE6
NTc6NTQtMDc6MDAgQW1lcmljYS9EZW52ZXIKMi4zOCAgICAgIDIwMjYtMTItMTMgMjE6MTA6NDIt
MDc6MDAgQW1lcmljYS9EZW52ZXIKMi4zNyAgICAgIDIwMjYtMTItMTMgMTA6Mjc6NDEtMDc6MDAg
QW1lcmljYS9EZW52ZXIKMi4zNiAgICAgIDIwMjYtMTItMDggMTY6Mzc6MzgtMDc6MDAgQW1lcmlj
YS9EZW52ZXIKLS0tCiAuLi4vcGVybC97bGlidGltZWRhdGUtcGVybF8yLjM1LmJiID0+IGxpYnRp
bWVkYXRlLXBlcmxfMi40MC5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24o
KyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC97bGli
dGltZWRhdGUtcGVybF8yLjM1LmJiID0+IGxpYnRpbWVkYXRlLXBlcmxfMi40MC5iYn0gKDkyJSkK
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC9saWJ0aW1lZGF0ZS1wZXJs
XzIuMzUuYmIgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC9saWJ0aW1lZGF0ZS1wZXJsXzIu
NDAuYmIKc2ltaWxhcml0eSBpbmRleCA5MiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWV4dGVu
ZGVkL3BlcmwvbGlidGltZWRhdGUtcGVybF8yLjM1LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMt
ZXh0ZW5kZWQvcGVybC9saWJ0aW1lZGF0ZS1wZXJsXzIuNDAuYmIKaW5kZXggNTMxYjZjNTMxMC4u
YTk4ZGRmMTZkZiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3BlcmwvbGlidGlt
ZWRhdGUtcGVybF8yLjM1LmJiCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9wZXJsL2xpYnRp
bWVkYXRlLXBlcmxfMi40MC5iYgpAQCAtOSw3ICs5LDcgQEAgTElDRU5TRSA9ICJBcnRpc3RpYy0x
LjAgT1IgR1BMLTEuMC1vci1sYXRlciIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJQ0VO
U0U7bWQ1PTc4NWRhY2RkNGZlOTViNTgwZTdiMDIwZDA4N2NlNTRlIgogCiBTUkNfVVJJID0gIiR7
Q1BBTl9NSVJST1J9L2F1dGhvcnMvaWQvQS9BVC9BVE9PTUlDL1RpbWVEYXRlLSR7UFZ9LnRhci5n
eiIKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICJiYWRkZDAzMDZhZTJlODZlOWVjMjhkM2RlNTQzOWU1
MTQ2NDNlODBiMzczNWU0M2JkMGZiYjQyNmQ3MzMwNGRlIgorU1JDX1VSSVtzaGEyNTZzdW1dID0g
ImM4OTZlYTVmMjAxODM2MzM0Y2I0MjZlYjFkY2MxNWMzMjg1ODI5ZjkyMWFkZDZjNzY3OTViOGI4
NDA1ZWFiMWYiCiAKIFMgPSAiJHtVTlBBQ0tESVJ9L1RpbWVEYXRlLSR7UFZ9IgogCi0tIAoyLjQ3
LjEKCg==

--===============7394623737313502458==--
