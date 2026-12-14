Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.68973.1797225622889682869
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 21:20:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Q9WuISjk;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=4nbpRs9A;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a272feaa39-6ea7f1cc-1125-4c8a-9de4-e6f5ded2c3dc-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797225622;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=dZsIgvRbmssDlyMZD+TTo2aLxnbO9s8Be7vivnzgeWQ=;
	b=Q9WuISjkBl/s0jjuh8SLLdNFRbqWLHpJUTmhHGI1I130agxfu/D32wOC2gLDLn2J
	VHVEw2uFECmMxFnUL6+UAY+9S1pnd7riHBON492tn1ifVppYMtL2fZpU/29yX9qNNKT
	lfGCm6yGochpOxXeQgCzx2KLaAM9drVCr/BUTiPU=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797225622;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=dZsIgvRbmssDlyMZD+TTo2aLxnbO9s8Be7vivnzgeWQ=;
	b=4nbpRs9AfUw5AbCY8TZORbaAqIPoDCo66m8VW4Khz+MibhVaT9w3Oxcfs6tmiZJk
	aoRN8q2Polil8faWN3rqub9FUJhR8ugXYKdrrg7kwzm44i4WkXIEnJ+S64EqTwTQwrA
	EUp9bEdTc5DeS4wqWJV/13z4Ev99SPpoyBppCLdc=
Content-Type: multipart/mixed; boundary="===============7931475323969006032=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libtimedate-perl: upgrading to 2.38 SUCCEEDED
Message-ID: <010101a272feaa39-6ea7f1cc-1125-4c8a-9de4-e6f5ded2c3dc-000000@us-west-2.amazonses.com>
Date: Mon, 14 Dec 2026 05:20:22 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.14-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 05:20:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252739

--===============7931475323969006032==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libtimedate-perl* to *2.38* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libtimedate-perl-upgrade-2.35-2.38.patch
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
From 7905eea5b1ff0813525230696e6085cef7b6bfa7 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Mon, 14 Dec 2026 05:16:51 +0000
Subject: [PATCH] libtimedate-perl: upgrade 2.35 -> 2.38

2.38      2026-12-13 21:10:42-07:00 America/Denver
2.37      2026-12-13 10:27:41-07:00 America/Denver
2.36      2026-12-08 16:37:38-07:00 America/Denver
---
 .../perl/{libtimedate-perl_2.35.bb => libtimedate-perl_2.38.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/perl/{libtimedate-perl_2.35.bb => libtimedate-perl_2.38.bb} (92%)

diff --git a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb b/meta/recipes-extended/perl/libtimedate-perl_2.38.bb
similarity index 92%
rename from meta/recipes-extended/perl/libtimedate-perl_2.35.bb
rename to meta/recipes-extended/perl/libtimedate-perl_2.38.bb
index 269eff7cb4..3a6d5e9847 100644
--- a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
+++ b/meta/recipes-extended/perl/libtimedate-perl_2.38.bb
@@ -9,7 +9,7 @@ LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=785dacdd4fe95b580e7b020d087ce54e"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/A/AT/ATOOMIC/TimeDate-${PV}.tar.gz"
-SRC_URI[sha256sum] = "baddd0306ae2e86e9ec28d3de5439e514643e80b3735e43bd0fbb426d73304de"
+SRC_URI[sha256sum] = "390d13af631d51043492057841d021e4ccc0af96ff806af7472eeabebf68ad4d"
 
 S = "${UNPACKDIR}/TimeDate-${PV}"
 
-- 
2.47.1


--===============7931475323969006032==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: FILELIST: added "/usr/lib/libtimedate-perl/ptest/t/gps-week.t /usr/lib/libtimedate-perl/ptest/t/iso-week-date.t /usr/lib/libtimedate-perl/ptest/t/epoch-zero.t /usr/lib/libtimedate-perl/ptest/t/iso-week-number.t /usr/lib/libtimedate-perl/ptest/t/strftime-epoch.t /usr/lib/libtimedate-perl/ptest/t/wkyr.t /usr/lib/libtimedate-perl/ptest/t/undef-zone.t /usr/lib/libtimedate-perl/ptest/t/ascii-digits.t /usr/lib/libtimedate-perl/ptest/t/ghsa-g2g8-nested-parens.t /usr/lib/libtimedate-perl/ptest/t/frac-seconds.t /usr/lib/libtimedate-perl/ptest/t/ghsa-7m4f-whitespace.t /usr/lib/libtimedate-perl/ptest/t/strftime-lang.t /usr/lib/libtimedate-perl/ptest/t/lang-str2time.t /usr/lib/libtimedate-perl/ptest/t/ghsa-978p-9q5g-2633.t /usr/lib/libtimedate-perl/ptest/t/tzn-cache-bound.t /usr/lib/libtimedate-perl/ptest/t/iso-ordinal-date.t /usr/lib/libtimedate-perl/ptest/t/ampm-validation.t /usr/lib/libtimedate-perl/ptest/t/time2str-tz-epo
 ch.t /usr/lib/libtimedate-perl/ptest/t/czech-strftime.t /usr/lib/libtimedate-perl/ptest/t/gh125.t /usr/lib/libtimedate-perl/ptest/t/gh145.t /usr/lib/libtimedate-perl/ptest/t/gh153.t /usr/lib/libtimedate-perl/ptest/t/gh9.t /usr/lib/libtimedate-perl/ptest/t/tz-restore.t /usr/lib/libtimedate-perl/ptest/t/ddmmyyyy.t /usr/lib/libtimedate-perl/ptest/t/strptime-to-epoch.t /usr/lib/libtimedate-perl/ptest/t/format-z-sign.t"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGSIZE changed from 79536 to 161452 (+103%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGSIZE changed from 106409 to 120870 (+14%)

--===============7931475323969006032==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libtimedate-perl: PV changed from "2.35" to "2.38"
packages/x86-64-v3-poky-linux/libtimedate-perl: PKGV changed from 2.35 [default] to 2.38 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl: SRC_URI changed from "https://cpan.metacpan.org/authors/id/A/AT/ATOOMIC/TimeDate-2.35.tar.gz file://ptest-perl/run-ptest" to "https://cpan.metacpan.org/authors/id/A/AT/ATOOMIC/TimeDate-2.38.tar.gz file://ptest-perl/run-ptest"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dbg: PV changed from "2.35" to "2.38"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dbg: PKGV changed from 2.35 [default] to 2.38 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dev: PV changed from "2.35" to "2.38"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dev: PKGV changed from 2.35 [default] to 2.38 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PV changed from "2.35" to "2.38"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PKGV changed from 2.35 [default] to 2.38 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PKGSIZE changed from 104457 to 109503 (+5%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-locale: PV changed from "2.35" to "2.38"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-locale: PKGV changed from 2.35 [default] to 2.38 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PV changed from "2.35" to "2.38"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGV changed from 2.35 [default] to 2.38 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: FILELIST: added "/usr/lib/libtimedate-perl/ptest/t/ddmmyyyy.t /usr/lib/libtimedate-perl/ptest/t/gh145.t /usr/lib/libtimedate-perl/ptest/t/gh125.t /usr/lib/libtimedate-perl/ptest/t/strptime-to-epoch.t /usr/lib/libtimedate-perl/ptest/t/gh153.t /usr/lib/libtimedate-perl/ptest/t/lang-str2time.t /usr/lib/libtimedate-perl/ptest/t/ampm-validation.t /usr/lib/libtimedate-perl/ptest/t/ascii-digits.t /usr/lib/libtimedate-perl/ptest/t/tzn-cache-bound.t /usr/lib/libtimedate-perl/ptest/t/ghsa-7m4f-whitespace.t /usr/lib/libtimedate-perl/ptest/t/format-z-sign.t /usr/lib/libtimedate-perl/ptest/t/iso-week-number.t /usr/lib/libtimedate-perl/ptest/t/ghsa-g2g8-nested-parens.t /usr/lib/libtimedate-perl/ptest/t/frac-seconds.t /usr/lib/libtimedate-perl/ptest/t/tz-restore.t /usr/lib/libtimedate-perl/ptest/t/undef-zone.t /usr/lib/libtimedate-perl/ptest/t/czech-strftime.t /usr/lib/libtimedate-perl/ptest/t/gps-week.t /usr/lib/libtimedate-per
 l/ptest/t/wkyr.t /usr/lib/libtimedate-perl/ptest/t/epoch-zero.t /usr/lib/libtimedate-perl/ptest/t/time2str-tz-epoch.t /usr/lib/libtimedate-perl/ptest/t/strftime-epoch.t /usr/lib/libtimedate-perl/ptest/t/strftime-lang.t /usr/lib/libtimedate-perl/ptest/t/ghsa-978p-9q5g-2633.t /usr/lib/libtimedate-perl/ptest/t/gh9.t /usr/lib/libtimedate-perl/ptest/t/iso-week-date.t /usr/lib/libtimedate-perl/ptest/t/iso-ordinal-date.t"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGSIZE changed from 79536 to 161452 (+103%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-src: PV changed from "2.35" to "2.38"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-src: PKGV changed from 2.35 [default] to 2.38 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-staticdev: PV changed from "2.35" to "2.38"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-staticdev: PKGV changed from 2.35 [default] to 2.38 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PV changed from "2.35" to "2.38"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGV changed from 2.35 [default] to 2.38 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGSIZE changed from 106409 to 120870 (+14%)

--===============7931475323969006032==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libtimedate-perl-changelog.txt"

2.38      2026-12-13 21:10:42-07:00 America/Denver
2.37      2026-12-13 10:27:41-07:00 America/Denver
2.36      2026-12-08 16:37:38-07:00 America/Denver

--===============7931475323969006032==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libtimedate-perl-upgrade-2.35-2.38.patch"

RnJvbSA3OTA1ZWVhNWIxZmYwODEzNTI1MjMwNjk2ZTYwODVjZWY3YjZiZmE3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IE1vbiwgMTQgRGVjIDIwMjYgMDU6MTY6NTEgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJ0aW1lZGF0ZS1wZXJsOiB1cGdyYWRlIDIuMzUgLT4gMi4zOAoKMi4zOCAgICAgIDIwMjYtMTIt
MTMgMjE6MTA6NDItMDc6MDAgQW1lcmljYS9EZW52ZXIKMi4zNyAgICAgIDIwMjYtMTItMTMgMTA6
Mjc6NDEtMDc6MDAgQW1lcmljYS9EZW52ZXIKMi4zNiAgICAgIDIwMjYtMTItMDggMTY6Mzc6Mzgt
MDc6MDAgQW1lcmljYS9EZW52ZXIKLS0tCiAuLi4vcGVybC97bGlidGltZWRhdGUtcGVybF8yLjM1
LmJiID0+IGxpYnRpbWVkYXRlLXBlcmxfMi4zOC5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZXh0ZW5k
ZWQvcGVybC97bGlidGltZWRhdGUtcGVybF8yLjM1LmJiID0+IGxpYnRpbWVkYXRlLXBlcmxfMi4z
OC5iYn0gKDkyJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC9saWJ0
aW1lZGF0ZS1wZXJsXzIuMzUuYmIgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC9saWJ0aW1l
ZGF0ZS1wZXJsXzIuMzguYmIKc2ltaWxhcml0eSBpbmRleCA5MiUKcmVuYW1lIGZyb20gbWV0YS9y
ZWNpcGVzLWV4dGVuZGVkL3BlcmwvbGlidGltZWRhdGUtcGVybF8yLjM1LmJiCnJlbmFtZSB0byBt
ZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC9saWJ0aW1lZGF0ZS1wZXJsXzIuMzguYmIKaW5kZXgg
MjY5ZWZmN2NiNC4uM2E2ZDVlOTg0NyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVk
L3BlcmwvbGlidGltZWRhdGUtcGVybF8yLjM1LmJiCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRl
ZC9wZXJsL2xpYnRpbWVkYXRlLXBlcmxfMi4zOC5iYgpAQCAtOSw3ICs5LDcgQEAgTElDRU5TRSA9
ICJBcnRpc3RpYy0xLjAgT1IgR1BMLTEuMC1vci1sYXRlciIKIExJQ19GSUxFU19DSEtTVU0gPSAi
ZmlsZTovL0xJQ0VOU0U7bWQ1PTc4NWRhY2RkNGZlOTViNTgwZTdiMDIwZDA4N2NlNTRlIgogCiBT
UkNfVVJJID0gIiR7Q1BBTl9NSVJST1J9L2F1dGhvcnMvaWQvQS9BVC9BVE9PTUlDL1RpbWVEYXRl
LSR7UFZ9LnRhci5neiIKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICJiYWRkZDAzMDZhZTJlODZlOWVj
MjhkM2RlNTQzOWU1MTQ2NDNlODBiMzczNWU0M2JkMGZiYjQyNmQ3MzMwNGRlIgorU1JDX1VSSVtz
aGEyNTZzdW1dID0gIjM5MGQxM2FmNjMxZDUxMDQzNDkyMDU3ODQxZDAyMWU0Y2NjMGFmOTZmZjgw
NmFmNzQ3MmVlYWJlYmY2OGFkNGQiCiAKIFMgPSAiJHtVTlBBQ0tESVJ9L1RpbWVEYXRlLSR7UFZ9
IgogCi0tIAoyLjQ3LjEKCg==

--===============7931475323969006032==--
