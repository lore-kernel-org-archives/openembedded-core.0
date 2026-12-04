Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.557.1796413461614101549
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 11:44:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=NbzPOiQL;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=xe77+6Ib;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a2429610ff-61e02235-3371-418f-b56d-c5c7fdcf0706-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796413460;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=cwn2HWLBRAg2LbFXavyJfQKG4zgAwpeyrFN/VwP9gUY=;
	b=NbzPOiQL0FYTZ378M3BeRcmKB1cTi/GioNPcMjZJNQtaug8oxiO6UCnPMqB6OAsZ
	iI8Po3vS1YlqCR7DfoHDGTWD1bvx85rhcBF1cQQyXc3D0+MW2H6FeF3d3+PnHfdf2Iz
	ys8SlP9AxeK5s9+KHcUMLnoVnC4gMUMbG1d/aRU4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796413460;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=cwn2HWLBRAg2LbFXavyJfQKG4zgAwpeyrFN/VwP9gUY=;
	b=xe77+6IbRaKS4xv1d79JD1w/MQd1IZD9WsB5fXHOEwQpgJLVTwRNJofIeQClOgJQ
	ZaY18YgoH+s8CrLghA7dak6FaR0987XJTEUaPDHfVKAUMV28sqtzpTfqR8OugxByT25
	cNdk+XOPD+pFuzicgN//aO/KMPForaF3usNT0+mo=
Content-Type: multipart/mixed; boundary="===============4373470051057531193=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Joshua Watt <JPEWhacker@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] diffoscope: upgrading to 341 SUCCEEDED
Message-ID: <010101a2429610ff-61e02235-3371-418f-b56d-c5c7fdcf0706-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 19:44:20 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 19:44:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252104

--===============4373470051057531193==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *diffoscope* to *341* has Succeeded.

Next steps:
    - apply the patch: git am 0001-diffoscope-upgrade-340-341.patch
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
From d0d64db299e5b6aabec4ec0ad98e9dddee645b0e Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 19:34:13 +0000
Subject: [PATCH] diffoscope: upgrade 340 -> 341

---
 .../diffoscope/{diffoscope_340.bb => diffoscope_341.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/diffoscope/{diffoscope_340.bb => diffoscope_341.bb} (93%)

diff --git a/meta/recipes-support/diffoscope/diffoscope_340.bb b/meta/recipes-support/diffoscope/diffoscope_341.bb
similarity index 93%
rename from meta/recipes-support/diffoscope/diffoscope_340.bb
rename to meta/recipes-support/diffoscope/diffoscope_341.bb
index f69eb9687f..bd9d36e363 100644
--- a/meta/recipes-support/diffoscope/diffoscope_340.bb
+++ b/meta/recipes-support/diffoscope/diffoscope_341.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "970a7858f78a45b1333091984bb2c5a59ef6f661be9cf06c5bea758a69696bcc"
+SRC_URI[sha256sum] = "36639483205251f3f2b8ff94c2dc9da25f91d009c1004d3d42b48474ebb6b2db"
 
 RDEPENDS:${PN} += "\
         binutils \
-- 
2.47.1


--===============4373470051057531193==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dbg: PV changed from "340" to "341"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dbg: PKGV changed from 340 [default] to 341 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dev: PV changed from "340" to "341"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dev: PKGV changed from 340 [default] to 341 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-doc: PV changed from "340" to "341"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-doc: PKGV changed from 340 [default] to 341 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-locale: PV changed from "340" to "341"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-locale: PKGV changed from 340 [default] to 341 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-src: PV changed from "340" to "341"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-src: PKGV changed from 340 [default] to 341 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-staticdev: PV changed from "340" to "341"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-staticdev: PKGV changed from 340 [default] to 341 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: PV changed from "340" to "341"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: FILELIST: directory renamed /usr/lib/python3.15/site-packages/diffoscope-340.dist-info -> /usr/lib/python3.15/site-packages/diffoscope-341.dist-info, directory renamed /usr/lib/python3.15/site-packages/diffoscope-340.dist-info/licenses -> /usr/lib/python3.15/site-packages/diffoscope-341.dist-info/licenses
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: PKGV changed from 340 [default] to 341 [default]
packages/x86-64-v3-poky-linux/diffoscope: PV changed from "340" to "341"
packages/x86-64-v3-poky-linux/diffoscope: SRC_URI changed from "https://files.pythonhosted.org/packages/source/d/diffoscope/diffoscope-340.tar.gz" to "https://files.pythonhosted.org/packages/source/d/diffoscope/diffoscope-341.tar.gz"
packages/x86-64-v3-poky-linux/diffoscope: PKGV changed from 340 [default] to 341 [default]
Changes to packages/x86-64-v3-poky-linux/diffoscope (sysroot):
  /usr/lib/python3.15/site-packages/diffoscope-340.dist-info moved to /usr/lib/python3.15/site-packages/diffoscope-341.dist-info

--===============4373470051057531193==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/diffoscope/diffoscope: FILELIST: directory renamed /usr/lib/python3.15/site-packages/diffoscope-340.dist-info -> /usr/lib/python3.15/site-packages/diffoscope-341.dist-info, directory renamed /usr/lib/python3.15/site-packages/diffoscope-340.dist-info/licenses -> /usr/lib/python3.15/site-packages/diffoscope-341.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/diffoscope (sysroot):
  /usr/lib/python3.15/site-packages/diffoscope-340.dist-info moved to /usr/lib/python3.15/site-packages/diffoscope-341.dist-info

--===============4373470051057531193==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-diffoscope-upgrade-340-341.patch"

RnJvbSBkMGQ2NGRiMjk5ZTViNmFhYmVjNGVjMGFkOThlOWRkZGVlNjQ1YjBlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxOTozNDoxMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGRp
ZmZvc2NvcGU6IHVwZ3JhZGUgMzQwIC0+IDM0MQoKLS0tCiAuLi4vZGlmZm9zY29wZS97ZGlmZm9z
Y29wZV8zNDAuYmIgPT4gZGlmZm9zY29wZV8zNDEuYmJ9ICAgICAgICAgfCAyICstCiAxIGZpbGUg
Y2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lw
ZXMtc3VwcG9ydC9kaWZmb3Njb3BlL3tkaWZmb3Njb3BlXzM0MC5iYiA9PiBkaWZmb3Njb3BlXzM0
MS5iYn0gKDkzJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9kaWZmb3Njb3Bl
L2RpZmZvc2NvcGVfMzQwLmJiIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvZGlmZm9zY29wZS9kaWZm
b3Njb3BlXzM0MS5iYgpzaW1pbGFyaXR5IGluZGV4IDkzJQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lw
ZXMtc3VwcG9ydC9kaWZmb3Njb3BlL2RpZmZvc2NvcGVfMzQwLmJiCnJlbmFtZSB0byBtZXRhL3Jl
Y2lwZXMtc3VwcG9ydC9kaWZmb3Njb3BlL2RpZmZvc2NvcGVfMzQxLmJiCmluZGV4IGY2OWViOTY4
N2YuLmJkOWQzNmUzNjMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2RpZmZvc2Nv
cGUvZGlmZm9zY29wZV8zNDAuYmIKKysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvZGlmZm9zY29w
ZS9kaWZmb3Njb3BlXzM0MS5iYgpAQCAtMTAsNyArMTAsNyBAQCBMSUNfRklMRVNfQ0hLU1VNID0g
ImZpbGU6Ly9DT1BZSU5HO21kNT1kMzIyMzliY2I2NzM0NjNhYjg3NGU4MGQ0N2ZhZTUwNCIKIAog
aW5oZXJpdCBweXBpIHNldHVwdG9vbHMzCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI5NzBhNzg1
OGY3OGE0NWIxMzMzMDkxOTg0YmIyYzVhNTllZjZmNjYxYmU5Y2YwNmM1YmVhNzU4YTY5Njk2YmNj
IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjM2NjM5NDgzMjA1MjUxZjNmMmI4ZmY5NGMyZGM5ZGEy
NWY5MWQwMDljMTAwNGQzZDQyYjQ4NDc0ZWJiNmIyZGIiCiAKIFJERVBFTkRTOiR7UE59ICs9ICJc
CiAgICAgICAgIGJpbnV0aWxzIFwKLS0gCjIuNDcuMQoK

--===============4373470051057531193==--
