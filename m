Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3062.1796407242742658592
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=DsZjQgtl;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=LSUMadpD;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a242373a0a-77c5625a-8c9b-42e3-b583-b294222c9351-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407245;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=a/Al8E4ElU4N7Uw3Whv3uRT8nxWXNe8QTsr628VwC30=;
	b=DsZjQgtlCH1w22JnSBY3JezxQtN1lBg0e2AVKgWA0Xio9ZJvJcnjjEKJVEjl1EzX
	uSaPs9uljg7VU9wNd5iUOJStpBduUJY9cJtG6rqABEPoGDsLcedL3zqUrAaDwu7fYSc
	WR7f/3ctTWnGF5KOH6kbB8aXumD2yl9vjAkehcfg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407245;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=a/Al8E4ElU4N7Uw3Whv3uRT8nxWXNe8QTsr628VwC30=;
	b=LSUMadpD+x4Snpqkk3i54jOfn1PKgcSonJzYIqvhmQm8f4F0I1+8E71WXx8c13+0
	ErUONt/0Zm89wcn4mn3xYZ/Vflby4dzlrbANtxnxl7mz7vvfayNWkdT5HiuFYZWU9a8
	+wwDbeqc1U+JPlVKS3d8CBQt+C/tOZCbK2/ywJyE=
Content-Type: multipart/mixed; boundary="===============7707950324106177501=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-jsonpointer: upgrading to 3.12 SUCCEEDED
Message-ID: <010101a242373a0a-77c5625a-8c9b-42e3-b583-b294222c9351-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:45 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252044

--===============7707950324106177501==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-jsonpointer* to *3.12* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-jsonpointer-upgrade-3.8-3.12.patch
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
From f2513eb990fbfd744d4c5c6f836c365d01bbb7c5 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 14:11:13 +0000
Subject: [PATCH] python3-jsonpointer: upgrade 3.8 -> 3.12

---
 .../{python3-jsonpointer_3.8.bb => python3-jsonpointer_3.12.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-jsonpointer_3.8.bb => python3-jsonpointer_3.12.bb} (89%)

diff --git a/meta/recipes-devtools/python/python3-jsonpointer_3.8.bb b/meta/recipes-devtools/python/python3-jsonpointer_3.12.bb
similarity index 89%
rename from meta/recipes-devtools/python/python3-jsonpointer_3.8.bb
rename to meta/recipes-devtools/python/python3-jsonpointer_3.12.bb
index b9fdf6347e..c9a836c0f2 100644
--- a/meta/recipes-devtools/python/python3-jsonpointer_3.8.bb
+++ b/meta/recipes-devtools/python/python3-jsonpointer_3.12.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=32b15c843b7a329130f4e266a281ebb3"
 
 inherit pypi ptest setuptools3
 
-SRC_URI[sha256sum] = "a627a255641390bfb4d51d4cfbb90648078ae855b45804ef7e19ea13a4cca355"
+SRC_URI[sha256sum] = "7a3dcc11b64053eaa9c549e85e413f8d40a075215f793a331bed9182a14251ae"
 
 SRC_URI += " \
 	file://run-ptest \
-- 
2.47.1


--===============7707950324106177501==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-jsonpointer-upgrade-3.8-3.12.patch"

RnJvbSBmMjUxM2ViOTkwZmJmZDc0NGQ0YzVjNmY4MzZjMzY1ZDAxYmJiN2M1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNDoxMToxMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtanNvbnBvaW50ZXI6IHVwZ3JhZGUgMy44IC0+IDMuMTIKCi0tLQogLi4uL3tweXRob24z
LWpzb25wb2ludGVyXzMuOC5iYiA9PiBweXRob24zLWpzb25wb2ludGVyXzMuMTIuYmJ9IHwgMiAr
LQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUg
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy1qc29ucG9pbnRlcl8zLjguYmIg
PT4gcHl0aG9uMy1qc29ucG9pbnRlcl8zLjEyLmJifSAoODklKQoKZGlmZiAtLWdpdCBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1qc29ucG9pbnRlcl8zLjguYmIgYi9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtanNvbnBvaW50ZXJfMy4xMi5iYgpzaW1p
bGFyaXR5IGluZGV4IDg5JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMtanNvbnBvaW50ZXJfMy44LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtanNvbnBvaW50ZXJfMy4xMi5iYgppbmRleCBiOWZkZjYzNDdlLi5j
OWE4MzZjMGYyIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhv
bjMtanNvbnBvaW50ZXJfMy44LmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy1qc29ucG9pbnRlcl8zLjEyLmJiCkBAIC01LDcgKzUsNyBAQCBMSUNfRklMRVNfQ0hL
U1VNID0gImZpbGU6Ly9MSUNFTlNFLnR4dDttZDU9MzJiMTVjODQzYjdhMzI5MTMwZjRlMjY2YTI4
MWViYjMiCiAKIGluaGVyaXQgcHlwaSBwdGVzdCBzZXR1cHRvb2xzMwogCi1TUkNfVVJJW3NoYTI1
NnN1bV0gPSAiYTYyN2EyNTU2NDEzOTBiZmI0ZDUxZDRjZmJiOTA2NDgwNzhhZTg1NWI0NTgwNGVm
N2UxOWVhMTNhNGNjYTM1NSIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICI3YTNkY2MxMWI2NDA1M2Vh
YTljNTQ5ZTg1ZTQxM2Y4ZDQwYTA3NTIxNWY3OTNhMzMxYmVkOTE4MmExNDI1MWFlIgogCiBTUkNf
VVJJICs9ICIgXAogCWZpbGU6Ly9ydW4tcHRlc3QgXAotLSAKMi40Ny4xCgo=

--===============7707950324106177501==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-jsonpointer: SRC_URI changed from "https://files.pythonhosted.org/packages/source/j/jsonpointer/jsonpointer-3.8.tar.gz file://run-ptest" to "https://files.pythonhosted.org/packages/source/j/jsonpointer/jsonpointer-3.12.tar.gz file://run-ptest"
packages/x86-64-v3-poky-linux/python3-jsonpointer: PV changed from "3.8" to "3.12"
packages/x86-64-v3-poky-linux/python3-jsonpointer: PKGV changed from 3.8 [default] to 3.12 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-dbg: PV changed from "3.8" to "3.12"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-dbg: PKGV changed from 3.8 [default] to 3.12 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-dev: PV changed from "3.8" to "3.12"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-dev: PKGV changed from 3.8 [default] to 3.12 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-doc: PV changed from "3.8" to "3.12"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-doc: PKGV changed from 3.8 [default] to 3.12 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-locale: PV changed from "3.8" to "3.12"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-locale: PKGV changed from 3.8 [default] to 3.12 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-ptest: PV changed from "3.8" to "3.12"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-ptest: PKGV changed from 3.8 [default] to 3.12 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-ptest: PKGSIZE changed from 49029 to 54827 (+12%)
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-src: PV changed from "3.8" to "3.12"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-src: PKGV changed from 3.8 [default] to 3.12 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-staticdev: PV changed from "3.8" to "3.12"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-staticdev: PKGV changed from 3.8 [default] to 3.12 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer: PV changed from "3.8" to "3.12"
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer: PKGV changed from 3.8 [default] to 3.12 [default]
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer: FILELIST: directory renamed /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/licenses -> /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info -> /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer: PKGSIZE changed from 42058 to 43013 (+2%)
Changes to packages/x86-64-v3-poky-linux/python3-jsonpointer (sysroot):
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/licenses/AUTHORS was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/licenses/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/top_level.txt was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/licenses/AUTHORS was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/licenses/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/top_level.txt was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/WHEEL was removed

--===============7707950324106177501==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer-ptest: PKGSIZE changed from 49029 to 54827 (+12%)
packages/x86-64-v3-poky-linux/python3-jsonpointer/python3-jsonpointer: FILELIST: directory renamed /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/licenses -> /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info -> /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-jsonpointer (sysroot):
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/licenses/AUTHORS was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/licenses/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/top_level.txt was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.12.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/licenses/AUTHORS was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/licenses/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/top_level.txt was removed
  /usr/lib/python3.15/site-packages/jsonpointer-3.8.dist-info/WHEEL was removed

--===============7707950324106177501==--
