Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10907.1797661076081078914
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 22:17:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=fhblsqnV;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=1dfdGjht;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a28cf32801-699cfc01-5860-4b9d-bf60-24a1747a1873-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797661075;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=N/3kDCOp74eDDk4eRpivTMTU3VGRdkhIeV194muhFug=;
	b=fhblsqnVk3X91HB4XvogJ1nBP3C0/wmFzD1ja5YMYQlZjO5MPHCJfTLgSfWhi5uX
	FDKibxtS4SByIZ2TqAlndrZuGGPYLwxnYUoOnYNSbwezfIdZTx8ViKp3xtmEwdmRwMC
	Av+cPo0r7aeNAfthAl5O+rmG7aJBgRmSL+sFQFLg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797661075;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=N/3kDCOp74eDDk4eRpivTMTU3VGRdkhIeV194muhFug=;
	b=1dfdGjht1/rCfRYCBX3kTLsfd+QsH1HzSRBakEI9jmMZd3OEpqWDBER1ZRFAQSYs
	GNt4RfpjFMFsJahvji41ugwHae7Kaa6AEb17hiJTu+qO1YdADBigjIHxr+ZeT6kAdVj
	lLwJ4sTLdu8W/LQ8AVZD7RTH3pt1eOV+7NTcrQeA=
Content-Type: multipart/mixed; boundary="===============7554465545513651755=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libtimedate-perl: upgrading to 2.39 SUCCEEDED
Message-ID: <010101a28cf32801-699cfc01-5860-4b9d-bf60-24a1747a1873-000000@us-west-2.amazonses.com>
Date: Sat, 19 Dec 2026 06:17:55 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.19-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 06:17:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253360

--===============7554465545513651755==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libtimedate-perl* to *2.39* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libtimedate-perl-upgrade-2.35-2.39.patch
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
From 7e205a2daace8243995d5f08addc34f53afb27b1 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 19 Dec 2026 06:13:24 +0000
Subject: [PATCH] libtimedate-perl: upgrade 2.35 -> 2.39

2.39      2026-12-18 21:57:54-07:00 America/Denver
2.38      2026-12-13 21:10:42-07:00 America/Denver
2.37      2026-12-13 10:27:41-07:00 America/Denver
2.36      2026-12-08 16:37:38-07:00 America/Denver
---
 .../perl/{libtimedate-perl_2.35.bb => libtimedate-perl_2.39.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/perl/{libtimedate-perl_2.35.bb => libtimedate-perl_2.39.bb} (92%)

diff --git a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb b/meta/recipes-extended/perl/libtimedate-perl_2.39.bb
similarity index 92%
rename from meta/recipes-extended/perl/libtimedate-perl_2.35.bb
rename to meta/recipes-extended/perl/libtimedate-perl_2.39.bb
index 531b6c5310..c9c66d240d 100644
--- a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
+++ b/meta/recipes-extended/perl/libtimedate-perl_2.39.bb
@@ -9,7 +9,7 @@ LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=785dacdd4fe95b580e7b020d087ce54e"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/A/AT/ATOOMIC/TimeDate-${PV}.tar.gz"
-SRC_URI[sha256sum] = "baddd0306ae2e86e9ec28d3de5439e514643e80b3735e43bd0fbb426d73304de"
+SRC_URI[sha256sum] = "f4e9159ea3271ff0f00f276a182c973d62bb2cb94f24d16dcf7f7e7589c2b08d"
 
 S = "${UNPACKDIR}/TimeDate-${PV}"
 
-- 
2.47.1


--===============7554465545513651755==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libtimedate-perl-upgrade-2.35-2.39.patch"

RnJvbSA3ZTIwNWEyZGFhY2U4MjQzOTk1ZDVmMDhhZGRjMzRmNTNhZmIyN2IxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMTkgRGVjIDIwMjYgMDY6MTM6MjQgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJ0aW1lZGF0ZS1wZXJsOiB1cGdyYWRlIDIuMzUgLT4gMi4zOQoKMi4zOSAgICAgIDIwMjYtMTIt
MTggMjE6NTc6NTQtMDc6MDAgQW1lcmljYS9EZW52ZXIKMi4zOCAgICAgIDIwMjYtMTItMTMgMjE6
MTA6NDItMDc6MDAgQW1lcmljYS9EZW52ZXIKMi4zNyAgICAgIDIwMjYtMTItMTMgMTA6Mjc6NDEt
MDc6MDAgQW1lcmljYS9EZW52ZXIKMi4zNiAgICAgIDIwMjYtMTItMDggMTY6Mzc6MzgtMDc6MDAg
QW1lcmljYS9EZW52ZXIKLS0tCiAuLi4vcGVybC97bGlidGltZWRhdGUtcGVybF8yLjM1LmJiID0+
IGxpYnRpbWVkYXRlLXBlcmxfMi4zOS5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNl
cnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVy
bC97bGlidGltZWRhdGUtcGVybF8yLjM1LmJiID0+IGxpYnRpbWVkYXRlLXBlcmxfMi4zOS5iYn0g
KDkyJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC9saWJ0aW1lZGF0
ZS1wZXJsXzIuMzUuYmIgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC9saWJ0aW1lZGF0ZS1w
ZXJsXzIuMzkuYmIKc2ltaWxhcml0eSBpbmRleCA5MiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVz
LWV4dGVuZGVkL3BlcmwvbGlidGltZWRhdGUtcGVybF8yLjM1LmJiCnJlbmFtZSB0byBtZXRhL3Jl
Y2lwZXMtZXh0ZW5kZWQvcGVybC9saWJ0aW1lZGF0ZS1wZXJsXzIuMzkuYmIKaW5kZXggNTMxYjZj
NTMxMC4uYzljNjZkMjQwZCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3Blcmwv
bGlidGltZWRhdGUtcGVybF8yLjM1LmJiCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9wZXJs
L2xpYnRpbWVkYXRlLXBlcmxfMi4zOS5iYgpAQCAtOSw3ICs5LDcgQEAgTElDRU5TRSA9ICJBcnRp
c3RpYy0xLjAgT1IgR1BMLTEuMC1vci1sYXRlciIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTov
L0xJQ0VOU0U7bWQ1PTc4NWRhY2RkNGZlOTViNTgwZTdiMDIwZDA4N2NlNTRlIgogCiBTUkNfVVJJ
ID0gIiR7Q1BBTl9NSVJST1J9L2F1dGhvcnMvaWQvQS9BVC9BVE9PTUlDL1RpbWVEYXRlLSR7UFZ9
LnRhci5neiIKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICJiYWRkZDAzMDZhZTJlODZlOWVjMjhkM2Rl
NTQzOWU1MTQ2NDNlODBiMzczNWU0M2JkMGZiYjQyNmQ3MzMwNGRlIgorU1JDX1VSSVtzaGEyNTZz
dW1dID0gImY0ZTkxNTllYTMyNzFmZjBmMDBmMjc2YTE4MmM5NzNkNjJiYjJjYjk0ZjI0ZDE2ZGNm
N2Y3ZTc1ODljMmIwOGQiCiAKIFMgPSAiJHtVTlBBQ0tESVJ9L1RpbWVEYXRlLSR7UFZ9IgogCi0t
IAoyLjQ3LjEKCg==

--===============7554465545513651755==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libtimedate-perl: SRC_URI changed from "https://cpan.metacpan.org/authors/id/A/AT/ATOOMIC/TimeDate-2.35.tar.gz file://ptest-perl/run-ptest" to "https://cpan.metacpan.org/authors/id/A/AT/ATOOMIC/TimeDate-2.39.tar.gz file://ptest-perl/run-ptest"
packages/x86-64-v3-poky-linux/libtimedate-perl: PKGV changed from 2.35 [default] to 2.39 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl: PV changed from "2.35" to "2.39"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dbg: PKGV changed from 2.35 [default] to 2.39 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dbg: PV changed from "2.35" to "2.39"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dev: PKGV changed from 2.35 [default] to 2.39 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dev: PV changed from "2.35" to "2.39"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PKGV changed from 2.35 [default] to 2.39 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PV changed from "2.35" to "2.39"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PKGSIZE changed from 104457 to 109907 (+5%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-locale: PKGV changed from 2.35 [default] to 2.39 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-locale: PV changed from "2.35" to "2.39"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: FILELIST: added "/usr/lib/libtimedate-perl/ptest/t/iso-week-number.t /usr/lib/libtimedate-perl/ptest/t/strftime-lang.t /usr/lib/libtimedate-perl/ptest/t/tz-restore.t /usr/lib/libtimedate-perl/ptest/t/lang-str2time.t /usr/lib/libtimedate-perl/ptest/t/frac-seconds.t /usr/lib/libtimedate-perl/ptest/t/time2str-tz-epoch.t /usr/lib/libtimedate-perl/ptest/t/czech-strftime.t /usr/lib/libtimedate-perl/ptest/t/ghsa-g2g8-nested-parens.t /usr/lib/libtimedate-perl/ptest/t/iso-week-date.t /usr/lib/libtimedate-perl/ptest/t/undef-zone.t /usr/lib/libtimedate-perl/ptest/t/gh9.t /usr/lib/libtimedate-perl/ptest/t/ddmmyyyy.t /usr/lib/libtimedate-perl/ptest/t/tzn-cache-bound.t /usr/lib/libtimedate-perl/ptest/t/format-z-sign.t /usr/lib/libtimedate-perl/ptest/t/gps-week.t /usr/lib/libtimedate-perl/ptest/t/ghsa-978p-9q5g-2633.t /usr/lib/libtimedate-perl/ptest/t/strptime-to-epoch.t /usr/lib/libtimedate-perl/ptest/t/ghsa-7m4f-whitespace.t /
 usr/lib/libtimedate-perl/ptest/t/wkyr.t /usr/lib/libtimedate-perl/ptest/t/strftime-epoch.t /usr/lib/libtimedate-perl/ptest/t/ampm-validation.t /usr/lib/libtimedate-perl/ptest/t/iso-ordinal-date.t /usr/lib/libtimedate-perl/ptest/t/zoneinfo-candidates.t /usr/lib/libtimedate-perl/ptest/t/gh125.t /usr/lib/libtimedate-perl/ptest/t/gh145.t /usr/lib/libtimedate-perl/ptest/t/gh153.t /usr/lib/libtimedate-perl/ptest/t/epoch-zero.t /usr/lib/libtimedate-perl/ptest/t/gh173.t /usr/lib/libtimedate-perl/ptest/t/gh176.t /usr/lib/libtimedate-perl/ptest/t/ascii-digits.t"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGV changed from 2.35 [default] to 2.39 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PV changed from "2.35" to "2.39"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGSIZE changed from 79536 to 169009 (+112%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-src: PKGV changed from 2.35 [default] to 2.39 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-src: PV changed from "2.35" to "2.39"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-staticdev: PKGV changed from 2.35 [default] to 2.39 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-staticdev: PV changed from "2.35" to "2.39"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGV changed from 2.35 [default] to 2.39 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PV changed from "2.35" to "2.39"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGSIZE changed from 106409 to 122576 (+15%)

--===============7554465545513651755==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libtimedate-perl-changelog.txt"

2.39      2026-12-18 21:57:54-07:00 America/Denver
2.38      2026-12-13 21:10:42-07:00 America/Denver
2.37      2026-12-13 10:27:41-07:00 America/Denver
2.36      2026-12-08 16:37:38-07:00 America/Denver

--===============7554465545513651755==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: FILELIST: added "/usr/lib/libtimedate-perl/ptest/t/strftime-epoch.t /usr/lib/libtimedate-perl/ptest/t/gps-week.t /usr/lib/libtimedate-perl/ptest/t/wkyr.t /usr/lib/libtimedate-perl/ptest/t/ddmmyyyy.t /usr/lib/libtimedate-perl/ptest/t/ghsa-978p-9q5g-2633.t /usr/lib/libtimedate-perl/ptest/t/ampm-validation.t /usr/lib/libtimedate-perl/ptest/t/gh125.t /usr/lib/libtimedate-perl/ptest/t/gh145.t /usr/lib/libtimedate-perl/ptest/t/gh153.t /usr/lib/libtimedate-perl/ptest/t/gh173.t /usr/lib/libtimedate-perl/ptest/t/gh176.t /usr/lib/libtimedate-perl/ptest/t/strptime-to-epoch.t /usr/lib/libtimedate-perl/ptest/t/iso-ordinal-date.t /usr/lib/libtimedate-perl/ptest/t/zoneinfo-candidates.t /usr/lib/libtimedate-perl/ptest/t/tzn-cache-bound.t /usr/lib/libtimedate-perl/ptest/t/gh9.t /usr/lib/libtimedate-perl/ptest/t/strftime-lang.t /usr/lib/libtimedate-perl/ptest/t/epoch-zero.t /usr/lib/libtimedate-perl/ptest/t/iso-week-date.t /usr/lib
 /libtimedate-perl/ptest/t/iso-week-number.t /usr/lib/libtimedate-perl/ptest/t/time2str-tz-epoch.t /usr/lib/libtimedate-perl/ptest/t/ghsa-7m4f-whitespace.t /usr/lib/libtimedate-perl/ptest/t/czech-strftime.t /usr/lib/libtimedate-perl/ptest/t/lang-str2time.t /usr/lib/libtimedate-perl/ptest/t/ascii-digits.t /usr/lib/libtimedate-perl/ptest/t/undef-zone.t /usr/lib/libtimedate-perl/ptest/t/tz-restore.t /usr/lib/libtimedate-perl/ptest/t/frac-seconds.t /usr/lib/libtimedate-perl/ptest/t/ghsa-g2g8-nested-parens.t /usr/lib/libtimedate-perl/ptest/t/format-z-sign.t"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGSIZE changed from 79536 to 169009 (+112%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGSIZE changed from 106409 to 122576 (+15%)

--===============7554465545513651755==--
