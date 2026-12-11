Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6570.1796970917630766620
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 22:35:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=oxPDghui;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Tx37qA5F;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a263d02b30-5731a81d-e7dc-46ea-8611-ecca440a9dda-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796970916;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=m+vINo5wRf2cnn3sNzlb5K0PN0mqC+A0l0WhTlhdWQc=;
	b=oxPDghuiQeahZH5d+sbTvw8dLJOVwNYCNYZH4nDbWWHm/rZafViNUjBK9GjmD/Sy
	MP/3DCdhoQzOEbxr+h7ZVH0vDGsAmVFmfW5vGxnHyIRJggtIufwKYBP5yCLbaGOPMFo
	amO78V6evtjkWH94mbXQvRGy50/cpDBt7bMba12c=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796970916;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=m+vINo5wRf2cnn3sNzlb5K0PN0mqC+A0l0WhTlhdWQc=;
	b=Tx37qA5Fo1CXMTtmsVunANenrgGl7N98wvvaL9q2NTKZa6ZGcGU9ll6D+GtW2fEf
	VbQgEf+G22CuMnsnWrKyxOqunZzgeTyJYM+UnkvTw33h2QuCcvnwiZeIkO5OeaTh8Ms
	NG9DQF/c5cNplpm6pZBj3y8y9/mySveDK9whmhho=
Content-Type: multipart/mixed; boundary="===============8032009941204632683=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-dtschema: upgrading to 2026.12 SUCCEEDED
Message-ID: <010101a263d02b30-5731a81d-e7dc-46ea-8611-ecca440a9dda-000000@us-west-2.amazonses.com>
Date: Fri, 11 Dec 2026 06:35:16 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:35:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252586

--===============8032009941204632683==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-dtschema* to *2026.12* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-dtschema-upgrade-2026.9-2026.12.patch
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
From 3703e3234557191c73b4d774c20414a33397a617 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 11 Dec 2026 05:34:32 +0000
Subject: [PATCH] python3-dtschema: upgrade 2026.9 -> 2026.12

---
 .../{python3-dtschema_2026.9.bb => python3-dtschema_2026.12.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-dtschema_2026.9.bb => python3-dtschema_2026.12.bb} (84%)

diff --git a/meta/recipes-devtools/python/python3-dtschema_2026.9.bb b/meta/recipes-devtools/python/python3-dtschema_2026.12.bb
similarity index 84%
rename from meta/recipes-devtools/python/python3-dtschema_2026.9.bb
rename to meta/recipes-devtools/python/python3-dtschema_2026.12.bb
index 1ab2d4ce3d..39d526043f 100644
--- a/meta/recipes-devtools/python/python3-dtschema_2026.9.bb
+++ b/meta/recipes-devtools/python/python3-dtschema_2026.12.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=457495c8fa03540db4a576bf7869e811"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "d50aa00414f09b7aadc776afabe623915b8f94e59d6eddef80920d6505cba671"
+SRC_URI[sha256sum] = "5e87cfb6e157ce9d04f39fab7f7091fa33cade6fb8714126121c72a8cf8a6726"
 
 DEPENDS += "python3-setuptools-scm-native"
 RDEPENDS:${PN} += "\
-- 
2.47.1


--===============8032009941204632683==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-dtschema: PKGV changed from 2026.9 [default] to 2026.12 [default]
packages/x86-64-v3-poky-linux/python3-dtschema: SRC_URI changed from "https://files.pythonhosted.org/packages/source/d/dtschema/dtschema-2026.9.tar.gz" to "https://files.pythonhosted.org/packages/source/d/dtschema/dtschema-2026.12.tar.gz"
packages/x86-64-v3-poky-linux/python3-dtschema: PV changed from "2026.9" to "2026.12"
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-dbg: PKGV changed from 2026.9 [default] to 2026.12 [default]
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-dbg: PV changed from "2026.9" to "2026.12"
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-dev: PKGV changed from 2026.9 [default] to 2026.12 [default]
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-dev: PV changed from "2026.9" to "2026.12"
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-doc: PKGV changed from 2026.9 [default] to 2026.12 [default]
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-doc: PV changed from "2026.9" to "2026.12"
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-locale: PKGV changed from 2026.9 [default] to 2026.12 [default]
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-locale: PV changed from "2026.9" to "2026.12"
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-src: PKGV changed from 2026.9 [default] to 2026.12 [default]
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-src: PV changed from "2026.9" to "2026.12"
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-staticdev: PKGV changed from 2026.9 [default] to 2026.12 [default]
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema-staticdev: PV changed from "2026.9" to "2026.12"
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema: PKGV changed from 2026.9 [default] to 2026.12 [default]
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema: PV changed from "2026.9" to "2026.12"
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema: PKGSIZE changed from 445161 to 445968 (+0%)
packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema: FILELIST: directory renamed /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info -> /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info, directory renamed /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/licenses -> /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-dtschema (sysroot):
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/entry_points.txt was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/licenses/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/top_level.txt was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/entry_points.txt was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/licenses/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/top_level.txt was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/WHEEL was removed

--===============8032009941204632683==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-dtschema/python3-dtschema: FILELIST: directory renamed /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/licenses -> /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info -> /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-dtschema (sysroot):
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/entry_points.txt was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/licenses/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/top_level.txt was added
  /usr/lib/python3.15/site-packages/dtschema-2026.12.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/entry_points.txt was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/licenses/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/top_level.txt was removed
  /usr/lib/python3.15/site-packages/dtschema-2026.9.dist-info/WHEEL was removed

--===============8032009941204632683==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-dtschema-upgrade-2026.9-2026.12.patch"

RnJvbSAzNzAzZTMyMzQ1NTcxOTFjNzNiNGQ3NzRjMjA0MTRhMzMzOTdhNjE3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTEgRGVjIDIwMjYgMDU6MzQ6MzIgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLWR0c2NoZW1hOiB1cGdyYWRlIDIwMjYuOSAtPiAyMDI2LjEyCgotLS0KIC4uLi97cHl0
aG9uMy1kdHNjaGVtYV8yMDI2LjkuYmIgPT4gcHl0aG9uMy1kdHNjaGVtYV8yMDI2LjEyLmJifSB8
IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVu
YW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtZHRzY2hlbWFfMjAyNi45
LmJiID0+IHB5dGhvbjMtZHRzY2hlbWFfMjAyNi4xMi5iYn0gKDg0JSkKCmRpZmYgLS1naXQgYS9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtZHRzY2hlbWFfMjAyNi45LmJiIGIv
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWR0c2NoZW1hXzIwMjYuMTIuYmIK
c2ltaWxhcml0eSBpbmRleCA4NCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5
dGhvbi9weXRob24zLWR0c2NoZW1hXzIwMjYuOS5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3B5dGhvbi9weXRob24zLWR0c2NoZW1hXzIwMjYuMTIuYmIKaW5kZXggMWFiMmQ0Y2Uz
ZC4uMzlkNTI2MDQzZiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9w
eXRob24zLWR0c2NoZW1hXzIwMjYuOS5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0
aG9uL3B5dGhvbjMtZHRzY2hlbWFfMjAyNi4xMi5iYgpAQCAtNSw3ICs1LDcgQEAgTElDX0ZJTEVT
X0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRS50eHQ7bWQ1PTQ1NzQ5NWM4ZmEwMzU0MGRiNGE1NzZi
Zjc4NjllODExIgogCiBpbmhlcml0IHB5cGkgcHl0aG9uX3NldHVwdG9vbHNfYnVpbGRfbWV0YQog
Ci1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiZDUwYWEwMDQxNGYwOWI3YWFkYzc3NmFmYWJlNjIzOTE1
YjhmOTRlNTlkNmVkZGVmODA5MjBkNjUwNWNiYTY3MSIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICI1
ZTg3Y2ZiNmUxNTdjZTlkMDRmMzlmYWI3ZjcwOTFmYTMzY2FkZTZmYjg3MTQxMjYxMjFjNzJhOGNm
OGE2NzI2IgogCiBERVBFTkRTICs9ICJweXRob24zLXNldHVwdG9vbHMtc2NtLW5hdGl2ZSIKIFJE
RVBFTkRTOiR7UE59ICs9ICJcCi0tIAoyLjQ3LjEKCg==

--===============8032009941204632683==--
