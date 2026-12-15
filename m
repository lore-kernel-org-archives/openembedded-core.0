Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.94730.1797317274709794755
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 22:47:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=bBrJvUay;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=QzEL2Yx2;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a2787528af-2997f9a9-f6a0-412f-840d-0c0fe19c9b6a-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797317274;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=bFMpQkC5E0B4AikVtt+jtPMdgMm3pkzS5ypSXi4k6Wo=;
	b=bBrJvUayI8hon0ILCUSZDHNTaYqksrcSCsgBqaQ7j+u8zJwmOrHQkfw/WRTIy+hM
	v7eENOcdgeaOEOuHAvs6dUXJmcaYG4f7sTqFpJUGnoObQluIBSYBJaNrWoOv43lGvBt
	5k/TaD+D6kiJe9Kaw7/Dd0Q2c0eu+CKH4minBq4A=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797317274;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=bFMpQkC5E0B4AikVtt+jtPMdgMm3pkzS5ypSXi4k6Wo=;
	b=QzEL2Yx28Beo2skErsw2YNnfIf6VrxN9gqWVZxKhtIgNLC12egMM8ELSaFs9/GAR
	5OeWxBRFcgV5UO5av7hStjRCp28zmAHmV88fd7SUuycORg+40JVl1BP5ZqtBm0kWSxx
	/sk4BL/zYfAHR7Apd4MPGuERDmoL17J66BUuOPJ4=
Content-Type: multipart/mixed; boundary="===============7699284775304218403=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pyyaml: upgrading to 6.0.5 SUCCEEDED
Message-ID: <010101a2787528af-2997f9a9-f6a0-412f-840d-0c0fe19c9b6a-000000@us-west-2.amazonses.com>
Date: Tue, 15 Dec 2026 06:47:53 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.15-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 06:48:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252865

--===============7699284775304218403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pyyaml* to *6.0.5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pyyaml-upgrade-6.0.4-6.0.5.patch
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
From 56aa4375b4f5edf846492ab5c2fd9d3dd1d0ca93 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 15 Dec 2026 05:48:44 +0000
Subject: [PATCH] python3-pyyaml: upgrade 6.0.4 -> 6.0.5

6.0.5 (2026-12-14)
---
 .../python/{python3-pyyaml_6.0.4.bb => python3-pyyaml_6.0.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pyyaml_6.0.4.bb => python3-pyyaml_6.0.5.bb} (88%)

diff --git a/meta/recipes-devtools/python/python3-pyyaml_6.0.4.bb b/meta/recipes-devtools/python/python3-pyyaml_6.0.5.bb
similarity index 88%
rename from meta/recipes-devtools/python/python3-pyyaml_6.0.4.bb
rename to meta/recipes-devtools/python/python3-pyyaml_6.0.5.bb
index a61f8e2279..19b7b09535 100644
--- a/meta/recipes-devtools/python/python3-pyyaml_6.0.4.bb
+++ b/meta/recipes-devtools/python/python3-pyyaml_6.0.5.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://pyyaml.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=6d8242660a8371add5fe547adf083079"
 
-SRC_URI[sha256sum] = "e24bf71af8a432d7808fabff134d38dfe16d3cbb41f2873bb4b1e42422de0a1a"
+SRC_URI[sha256sum] = "0a4ff1cc504d5eb9d6b29df2b701379809d9a98a6d30c09a0ae135feb9b3b5f4"
 
 SRC_URI += "\
     https://raw.githubusercontent.com/yaml/pyyaml/a98fd6088e81d7aca571220c966bbfe2ac43c335/tests/test_dump_load.py;name=test \
-- 
2.47.1


--===============7699284775304218403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pyyaml: PV changed from "6.0.4" to "6.0.5"
packages/x86-64-v3-poky-linux/python3-pyyaml: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/pyyaml/pyyaml-6.0.4.tar.gz https://raw.githubusercontent.com/yaml/pyyaml/a98fd6088e81d7aca571220c966bbfe2ac43c335/tests/test_dump_load.py;name=test" to "https://files.pythonhosted.org/packages/source/p/pyyaml/pyyaml-6.0.5.tar.gz https://raw.githubusercontent.com/yaml/pyyaml/a98fd6088e81d7aca571220c966bbfe2ac43c335/tests/test_dump_load.py;name=test"
packages/x86-64-v3-poky-linux/python3-pyyaml: PKGV changed from 6.0.4 [default] to 6.0.5 [default]
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-dbg: PV changed from "6.0.4" to "6.0.5"
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-dbg: PKGV changed from 6.0.4 [default] to 6.0.5 [default]
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-dev: PV changed from "6.0.4" to "6.0.5"
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-dev: PKGV changed from 6.0.4 [default] to 6.0.5 [default]
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-doc: PV changed from "6.0.4" to "6.0.5"
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-doc: PKGV changed from 6.0.4 [default] to 6.0.5 [default]
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-locale: PV changed from "6.0.4" to "6.0.5"
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-locale: PKGV changed from 6.0.4 [default] to 6.0.5 [default]
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-ptest: PV changed from "6.0.4" to "6.0.5"
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-ptest: PKGV changed from 6.0.4 [default] to 6.0.5 [default]
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-ptest: FILELIST: added "/usr/lib/python3-pyyaml/ptest/tests/test_type_quirks.py"
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-ptest: PKGSIZE changed from 236083 to 243978 (+3%)
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-src: PV changed from "6.0.4" to "6.0.5"
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-src: PKGV changed from 6.0.4 [default] to 6.0.5 [default]
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-src: FILELIST: directory renamed /usr/src/debug/python3-pyyaml/6.0.4/yaml -> /usr/src/debug/python3-pyyaml/6.0.5/yaml
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-staticdev: PV changed from "6.0.4" to "6.0.5"
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-staticdev: PKGV changed from 6.0.4 [default] to 6.0.5 [default]
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml: PV changed from "6.0.4" to "6.0.5"
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml: PKGV changed from 6.0.4 [default] to 6.0.5 [default]
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pyyaml-6.0.4.dist-info -> /usr/lib/python3.15/site-packages/pyyaml-6.0.5.dist-info, directory renamed /usr/lib/python3.15/site-packages/pyyaml-6.0.4.dist-info/licenses -> /usr/lib/python3.15/site-packages/pyyaml-6.0.5.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml: PKGSIZE changed from 755321 to 758477 (+0%)
Changes to packages/x86-64-v3-poky-linux/python3-pyyaml (sysroot):
  /usr/lib/python3.15/site-packages/pyyaml-6.0.4.dist-info moved to /usr/lib/python3.15/site-packages/pyyaml-6.0.5.dist-info

--===============7699284775304218403==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pyyaml-upgrade-6.0.4-6.0.5.patch"

RnJvbSA1NmFhNDM3NWI0ZjVlZGY4NDY0OTJhYjVjMmZkOWQzZGQxZDBjYTkzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMTUgRGVjIDIwMjYgMDU6NDg6NDQgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXB5eWFtbDogdXBncmFkZSA2LjAuNCAtPiA2LjAuNQoKNi4wLjUgKDIwMjYtMTItMTQp
Ci0tLQogLi4uL3B5dGhvbi97cHl0aG9uMy1weXlhbWxfNi4wLjQuYmIgPT4gcHl0aG9uMy1weXlh
bWxfNi4wLjUuYmJ9IHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRl
bGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy1w
eXlhbWxfNi4wLjQuYmIgPT4gcHl0aG9uMy1weXlhbWxfNi4wLjUuYmJ9ICg4OCUpCgpkaWZmIC0t
Z2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5eWFtbF82LjAuNC5i
YiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weXlhbWxfNi4wLjUuYmIK
c2ltaWxhcml0eSBpbmRleCA4OCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5
dGhvbi9weXRob24zLXB5eWFtbF82LjAuNC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3B5dGhvbi9weXRob24zLXB5eWFtbF82LjAuNS5iYgppbmRleCBhNjFmOGUyMjc5Li4xOWI3
YjA5NTM1IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMt
cHl5YW1sXzYuMC40LmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My1weXlhbWxfNi4wLjUuYmIKQEAgLTQsNyArNCw3IEBAIEhPTUVQQUdFID0gImh0dHBzOi8vcHl5
YW1sLm9yZy8iCiBMSUNFTlNFID0gIk1JVCIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJ
Q0VOU0U7bWQ1PTZkODI0MjY2MGE4MzcxYWRkNWZlNTQ3YWRmMDgzMDc5IgogCi1TUkNfVVJJW3No
YTI1NnN1bV0gPSAiZTI0YmY3MWFmOGE0MzJkNzgwOGZhYmZmMTM0ZDM4ZGZlMTZkM2NiYjQxZjI4
NzNiYjRiMWU0MjQyMmRlMGExYSIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICIwYTRmZjFjYzUwNGQ1
ZWI5ZDZiMjlkZjJiNzAxMzc5ODA5ZDlhOThhNmQzMGMwOWEwYWUxMzVmZWI5YjNiNWY0IgogCiBT
UkNfVVJJICs9ICJcCiAgICAgaHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL3lhbWwv
cHl5YW1sL2E5OGZkNjA4OGU4MWQ3YWNhNTcxMjIwYzk2NmJiZmUyYWM0M2MzMzUvdGVzdHMvdGVz
dF9kdW1wX2xvYWQucHk7bmFtZT10ZXN0IFwKLS0gCjIuNDcuMQoK

--===============7699284775304218403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pyyaml-changelog.txt"

6.0.5 (2026-12-14)

--===============7699284775304218403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml-ptest: FILELIST: added "/usr/lib/python3-pyyaml/ptest/tests/test_type_quirks.py"
packages/x86-64-v3-poky-linux/python3-pyyaml/python3-pyyaml: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pyyaml-6.0.4.dist-info -> /usr/lib/python3.15/site-packages/pyyaml-6.0.5.dist-info, directory renamed /usr/lib/python3.15/site-packages/pyyaml-6.0.4.dist-info/licenses -> /usr/lib/python3.15/site-packages/pyyaml-6.0.5.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-pyyaml (sysroot):
  /usr/lib/python3.15/site-packages/pyyaml-6.0.4.dist-info moved to /usr/lib/python3.15/site-packages/pyyaml-6.0.5.dist-info

--===============7699284775304218403==--
