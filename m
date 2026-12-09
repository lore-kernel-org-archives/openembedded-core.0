Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4035.1796795600768353789
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:53:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ivAh1P/z;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=MTkIRTA8;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a2595d0d37-b473cab4-c486-49a3-882e-27ddc698b86d-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796795600;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=jy6Nrr63fqkJgDHwZgZPV4U222VJWagXYjy9GwUObBQ=;
	b=ivAh1P/zwXOyhffY4j1PTfz5kL/Bvf9C3Dv/WZis2Z57euKz8B0BosvLRO/buAzx
	QbQjPeK+jnVn4AByM4rr5vmNC0M9HjVO5Q/aeqeYKUErpsaFD2y/1upPCV2v0Zp3izI
	IDRmiW8meubAL4wrfTZqqO3lgx+q7tStAeCbKbdA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796795600;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=jy6Nrr63fqkJgDHwZgZPV4U222VJWagXYjy9GwUObBQ=;
	b=MTkIRTA8gNbNLnlOjEEP2TYYZAFOqJ+VU5S0v1Gw4p8GFtvt3q+o9nxwfu2Z+akG
	3m/yJZJ76DCqzzVPYSEwpLXardr6CzBevxVaf4A8jupgwUPQAufZ3QXgcuzCG/UvYBE
	mklTAb9OwntMa0YOXTGYpA2r34MiXVbrfparf0NE=
Content-Type: multipart/mixed; boundary="===============0960912617071964526=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libtimedate-perl: upgrading to 2.36 SUCCEEDED
Message-ID: <010101a2595d0d37-b473cab4-c486-49a3-882e-27ddc698b86d-000000@us-west-2.amazonses.com>
Date: Wed, 9 Dec 2026 05:53:20 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:53:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252334

--===============0960912617071964526==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libtimedate-perl* to *2.36* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libtimedate-perl-upgrade-2.35-2.36.patch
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
From bed892f323714eed7de6943874d52f733a4ec45d Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 9 Dec 2026 05:33:48 +0000
Subject: [PATCH] libtimedate-perl: upgrade 2.35 -> 2.36

2.36      2026-12-08 16:37:38-07:00 America/Denver
---
 .../perl/{libtimedate-perl_2.35.bb => libtimedate-perl_2.36.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/perl/{libtimedate-perl_2.35.bb => libtimedate-perl_2.36.bb} (92%)

diff --git a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb b/meta/recipes-extended/perl/libtimedate-perl_2.36.bb
similarity index 92%
rename from meta/recipes-extended/perl/libtimedate-perl_2.35.bb
rename to meta/recipes-extended/perl/libtimedate-perl_2.36.bb
index 269eff7cb4..b1efe74b63 100644
--- a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
+++ b/meta/recipes-extended/perl/libtimedate-perl_2.36.bb
@@ -9,7 +9,7 @@ LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=785dacdd4fe95b580e7b020d087ce54e"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/A/AT/ATOOMIC/TimeDate-${PV}.tar.gz"
-SRC_URI[sha256sum] = "baddd0306ae2e86e9ec28d3de5439e514643e80b3735e43bd0fbb426d73304de"
+SRC_URI[sha256sum] = "e8ccf30d546da6ca52c92bb223775f0650c41b5202c1f141fdbff51ab6936c8d"
 
 S = "${UNPACKDIR}/TimeDate-${PV}"
 
-- 
2.47.1


--===============0960912617071964526==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: FILELIST: added "/usr/lib/libtimedate-perl/ptest/t/ddmmyyyy.t /usr/lib/libtimedate-perl/ptest/t/czech-strftime.t /usr/lib/libtimedate-perl/ptest/t/wkyr.t /usr/lib/libtimedate-perl/ptest/t/ampm-validation.t /usr/lib/libtimedate-perl/ptest/t/gps-week.t /usr/lib/libtimedate-perl/ptest/t/iso-week-date.t /usr/lib/libtimedate-perl/ptest/t/gh9.t /usr/lib/libtimedate-perl/ptest/t/ghsa-978p-9q5g-2633.t /usr/lib/libtimedate-perl/ptest/t/gh125.t /usr/lib/libtimedate-perl/ptest/t/iso-week-number.t /usr/lib/libtimedate-perl/ptest/t/lang-str2time.t /usr/lib/libtimedate-perl/ptest/t/strftime-epoch.t /usr/lib/libtimedate-perl/ptest/t/frac-seconds.t"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGSIZE changed from 79536 to 113169 (+42%)

--===============0960912617071964526==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libtimedate-perl: SRC_URI changed from "https://cpan.metacpan.org/authors/id/A/AT/ATOOMIC/TimeDate-2.35.tar.gz file://ptest-perl/run-ptest" to "https://cpan.metacpan.org/authors/id/A/AT/ATOOMIC/TimeDate-2.36.tar.gz file://ptest-perl/run-ptest"
packages/x86-64-v3-poky-linux/libtimedate-perl: PV changed from "2.35" to "2.36"
packages/x86-64-v3-poky-linux/libtimedate-perl: PKGV changed from 2.35 [default] to 2.36 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dbg: PV changed from "2.35" to "2.36"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dbg: PKGV changed from 2.35 [default] to 2.36 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dev: PV changed from "2.35" to "2.36"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-dev: PKGV changed from 2.35 [default] to 2.36 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PKGSIZE changed from 104457 to 105026 (+1%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PV changed from "2.35" to "2.36"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-doc: PKGV changed from 2.35 [default] to 2.36 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-locale: PV changed from "2.35" to "2.36"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-locale: PKGV changed from 2.35 [default] to 2.36 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: FILELIST: added "/usr/lib/libtimedate-perl/ptest/t/czech-strftime.t /usr/lib/libtimedate-perl/ptest/t/iso-week-date.t /usr/lib/libtimedate-perl/ptest/t/ampm-validation.t /usr/lib/libtimedate-perl/ptest/t/strftime-epoch.t /usr/lib/libtimedate-perl/ptest/t/gh9.t /usr/lib/libtimedate-perl/ptest/t/wkyr.t /usr/lib/libtimedate-perl/ptest/t/lang-str2time.t /usr/lib/libtimedate-perl/ptest/t/ddmmyyyy.t /usr/lib/libtimedate-perl/ptest/t/ghsa-978p-9q5g-2633.t /usr/lib/libtimedate-perl/ptest/t/iso-week-number.t /usr/lib/libtimedate-perl/ptest/t/frac-seconds.t /usr/lib/libtimedate-perl/ptest/t/gh125.t /usr/lib/libtimedate-perl/ptest/t/gps-week.t"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGSIZE changed from 79536 to 113169 (+42%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PV changed from "2.35" to "2.36"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-ptest: PKGV changed from 2.35 [default] to 2.36 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-src: PV changed from "2.35" to "2.36"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-src: PKGV changed from 2.35 [default] to 2.36 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-staticdev: PV changed from "2.35" to "2.36"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl-staticdev: PKGV changed from 2.35 [default] to 2.36 [default]
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGSIZE changed from 106409 to 111717 (+5%)
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PV changed from "2.35" to "2.36"
packages/x86-64-v3-poky-linux/libtimedate-perl/libtimedate-perl: PKGV changed from 2.35 [default] to 2.36 [default]

--===============0960912617071964526==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libtimedate-perl-changelog.txt"

2.36      2026-12-08 16:37:38-07:00 America/Denver

--===============0960912617071964526==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libtimedate-perl-upgrade-2.35-2.36.patch"

RnJvbSBiZWQ4OTJmMzIzNzE0ZWVkN2RlNjk0Mzg3NGQ1MmY3MzNhNGVjNDVkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgOSBEZWMgMjAyNiAwNTozMzo0OCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YnRpbWVkYXRlLXBlcmw6IHVwZ3JhZGUgMi4zNSAtPiAyLjM2CgoyLjM2ICAgICAgMjAyNi0xMi0w
OCAxNjozNzozOC0wNzowMCBBbWVyaWNhL0RlbnZlcgotLS0KIC4uLi9wZXJsL3tsaWJ0aW1lZGF0
ZS1wZXJsXzIuMzUuYmIgPT4gbGlidGltZWRhdGUtcGVybF8yLjM2LmJifSB8IDIgKy0KIDEgZmls
ZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVj
aXBlcy1leHRlbmRlZC9wZXJsL3tsaWJ0aW1lZGF0ZS1wZXJsXzIuMzUuYmIgPT4gbGlidGltZWRh
dGUtcGVybF8yLjM2LmJifSAoOTIlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1leHRlbmRl
ZC9wZXJsL2xpYnRpbWVkYXRlLXBlcmxfMi4zNS5iYiBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9w
ZXJsL2xpYnRpbWVkYXRlLXBlcmxfMi4zNi5iYgpzaW1pbGFyaXR5IGluZGV4IDkyJQpyZW5hbWUg
ZnJvbSBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC9saWJ0aW1lZGF0ZS1wZXJsXzIuMzUuYmIK
cmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1leHRlbmRlZC9wZXJsL2xpYnRpbWVkYXRlLXBlcmxfMi4z
Ni5iYgppbmRleCAyNjllZmY3Y2I0Li5iMWVmZTc0YjYzIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lw
ZXMtZXh0ZW5kZWQvcGVybC9saWJ0aW1lZGF0ZS1wZXJsXzIuMzUuYmIKKysrIGIvbWV0YS9yZWNp
cGVzLWV4dGVuZGVkL3BlcmwvbGlidGltZWRhdGUtcGVybF8yLjM2LmJiCkBAIC05LDcgKzksNyBA
QCBMSUNFTlNFID0gIkFydGlzdGljLTEuMCBPUiBHUEwtMS4wLW9yLWxhdGVyIgogTElDX0ZJTEVT
X0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9Nzg1ZGFjZGQ0ZmU5NWI1ODBlN2IwMjBkMDg3
Y2U1NGUiCiAKIFNSQ19VUkkgPSAiJHtDUEFOX01JUlJPUn0vYXV0aG9ycy9pZC9BL0FUL0FUT09N
SUMvVGltZURhdGUtJHtQVn0udGFyLmd6IgotU1JDX1VSSVtzaGEyNTZzdW1dID0gImJhZGRkMDMw
NmFlMmU4NmU5ZWMyOGQzZGU1NDM5ZTUxNDY0M2U4MGIzNzM1ZTQzYmQwZmJiNDI2ZDczMzA0ZGUi
CitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiZThjY2YzMGQ1NDZkYTZjYTUyYzkyYmIyMjM3NzVmMDY1
MGM0MWI1MjAyYzFmMTQxZmRiZmY1MWFiNjkzNmM4ZCIKIAogUyA9ICIke1VOUEFDS0RJUn0vVGlt
ZURhdGUtJHtQVn0iCiAKLS0gCjIuNDcuMQoK

--===============0960912617071964526==--
