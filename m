Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.68972.1797225622692065873
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 21:20:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Rr87Z7iI;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=q2jBOzHP;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a272fea984-a25fc1e6-bbb6-4eb3-a98b-78dd456fe470-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797225622;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=yCuTCeCcoKD23zkPzJInCyUHHpfM3ofizyUVS7ylFog=;
	b=Rr87Z7iI6Gkq9CS1JfjkZllZ0z+Djr4FK3x9O5MV6VOqp4EeYPmqCuhVl9/PnuWj
	A1z6NF3MVgOJ4Yy1Kq9cSs/1FkuL5ac9h8FQ/T0ZSiKYdpQQQf8ZXvc4m441bYtPQP4
	S3IPxoKE6T+JW7vwUohMLz5b+3hsKFArNj0a3fik=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797225622;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=yCuTCeCcoKD23zkPzJInCyUHHpfM3ofizyUVS7ylFog=;
	b=q2jBOzHPZ+XIKfrZ35oKPzixW9jD1s3ceqUXytJaMT8H0YUvp+wOWlhC141EPz/4
	JXrQ9ePS9i+qNgCx3AeXqmIni9PY0ja8wZA5VSvepDZhbcxx07vc7hAQ9QkX9PrjxYh
	4XiATogAwDowdjfY7fDqmQ8aP9cDc41XQJgBI87I=
Content-Type: multipart/mixed; boundary="===============1747585596624517093=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pygobject: upgrading to 3.58.2 SUCCEEDED
Message-ID: <010101a272fea984-a25fc1e6-bbb6-4eb3-a98b-78dd456fe470-000000@us-west-2.amazonses.com>
Date: Mon, 14 Dec 2026 05:20:21 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.14-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 05:20:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252738

--===============1747585596624517093==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pygobject* to *3.58.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pygobject-upgrade-3.58.1-3.58.2.patch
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
From 2b61371c7d99fda55e595da1fa981377a906fa6e Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Mon, 14 Dec 2026 05:14:01 +0000
Subject: [PATCH] python3-pygobject: upgrade 3.58.1 -> 3.58.2

3.58.2 - 2026-12-13
-------------------
---
 ...{python3-pygobject_3.58.1.bb => python3-pygobject_3.58.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pygobject_3.58.1.bb => python3-pygobject_3.58.2.bb} (95%)

diff --git a/meta/recipes-devtools/python/python3-pygobject_3.58.1.bb b/meta/recipes-devtools/python/python3-pygobject_3.58.2.bb
similarity index 95%
rename from meta/recipes-devtools/python/python3-pygobject_3.58.1.bb
rename to meta/recipes-devtools/python/python3-pygobject_3.58.2.bb
index a26c7b182c..a3cf051a7f 100644
--- a/meta/recipes-devtools/python/python3-pygobject_3.58.1.bb
+++ b/meta/recipes-devtools/python/python3-pygobject_3.58.2.bb
@@ -20,7 +20,7 @@ GNOME_COMPRESS_TYPE = "gz"
 GNOMEBN = "pygobject"
 
 SRC_URI += "file://run-ptest"
-SRC_URI[archive.sha256sum] = "4c80598ade17fbaa7798e01a25d0bf29ce109740786026a074c5c62bb3e79d23"
+SRC_URI[archive.sha256sum] = "8247a76cf09b259e604d2d57320aecd5f4e904c20ce85604030f8678e3ea49e9"
 
 S = "${UNPACKDIR}/${GNOMEBN}-${PV}"
 
-- 
2.47.1


--===============1747585596624517093==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject: FILELIST: directory renamed /usr/lib/python3.15/site-packages/PyGObject-3.58.1.dist-info -> /usr/lib/python3.15/site-packages/PyGObject-3.58.2.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-pygobject (sysroot):
  /usr/lib/python3.15/site-packages/PyGObject-3.58.1.dist-info moved to /usr/lib/python3.15/site-packages/PyGObject-3.58.2.dist-info

--===============1747585596624517093==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pygobject: PV changed from "3.58.1" to "3.58.2"
packages/x86-64-v3-poky-linux/python3-pygobject: PKGV changed from 3.58.1 [default] to 3.58.2 [default]
packages/x86-64-v3-poky-linux/python3-pygobject: SRC_URI changed from "https://download.gnome.org/sources//pygobject/3.58/pygobject-3.58.1.tar.gz;name=archive file://run-ptest" to "https://download.gnome.org/sources//pygobject/3.58/pygobject-3.58.2.tar.gz;name=archive file://run-ptest"
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-dbg: PV changed from "3.58.1" to "3.58.2"
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-dbg: PKGV changed from 3.58.1 [default] to 3.58.2 [default]
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-dbg: PKGSIZE changed from 2531624 to 2538992 (+0%)
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-dev: PV changed from "3.58.1" to "3.58.2"
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-dev: PKGV changed from 3.58.1 [default] to 3.58.2 [default]
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-doc: PV changed from "3.58.1" to "3.58.2"
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-doc: PKGV changed from 3.58.1 [default] to 3.58.2 [default]
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-locale: PV changed from "3.58.1" to "3.58.2"
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-locale: PKGV changed from 3.58.1 [default] to 3.58.2 [default]
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-ptest: PV changed from "3.58.1" to "3.58.2"
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-ptest: PKGV changed from 3.58.1 [default] to 3.58.2 [default]
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-ptest: PKGSIZE changed from 1427011 to 1431766 (+0%)
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-src: PV changed from "3.58.1" to "3.58.2"
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-src: PKGV changed from 3.58.1 [default] to 3.58.2 [default]
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-src: PKGSIZE changed from 1550796 to 1553687 (+0%)
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-src: FILELIST: directory renamed /usr/src/debug/python3-pygobject/3.58.1/subprojects/gobject-introspection-tests -> /usr/src/debug/python3-pygobject/3.58.2/subprojects/gobject-introspection-tests, directory renamed /usr/src/debug/python3-pygobject/3.58.1/tests -> /usr/src/debug/python3-pygobject/3.58.2/tests, directory renamed /usr/src/debug/python3-pygobject/3.58.1/gi -> /usr/src/debug/python3-pygobject/3.58.2/gi
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-staticdev: PV changed from "3.58.1" to "3.58.2"
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject-staticdev: PKGV changed from 3.58.1 [default] to 3.58.2 [default]
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject: PV changed from "3.58.1" to "3.58.2"
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject: PKGV changed from 3.58.1 [default] to 3.58.2 [default]
packages/x86-64-v3-poky-linux/python3-pygobject/python3-pygobject: FILELIST: directory renamed /usr/lib/python3.15/site-packages/PyGObject-3.58.1.dist-info -> /usr/lib/python3.15/site-packages/PyGObject-3.58.2.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-pygobject (sysroot):
  /usr/lib/python3.15/site-packages/PyGObject-3.58.1.dist-info moved to /usr/lib/python3.15/site-packages/PyGObject-3.58.2.dist-info

--===============1747585596624517093==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pygobject-upgrade-3.58.1-3.58.2.patch"

RnJvbSAyYjYxMzcxYzdkOTlmZGE1NWU1OTVkYTFmYTk4MTM3N2E5MDZmYTZlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IE1vbiwgMTQgRGVjIDIwMjYgMDU6MTQ6MDEgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXB5Z29iamVjdDogdXBncmFkZSAzLjU4LjEgLT4gMy41OC4yCgozLjU4LjIgLSAyMDI2
LTEyLTEzCi0tLS0tLS0tLS0tLS0tLS0tLS0KLS0tCiAuLi57cHl0aG9uMy1weWdvYmplY3RfMy41
OC4xLmJiID0+IHB5dGhvbjMtcHlnb2JqZWN0XzMuNTguMi5iYn0gfCAyICstCiAxIGZpbGUgY2hh
bmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLXB5Z29iamVjdF8zLjU4LjEuYmIgPT4gcHl0aG9uMy1w
eWdvYmplY3RfMy41OC4yLmJifSAoOTUlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0
b29scy9weXRob24vcHl0aG9uMy1weWdvYmplY3RfMy41OC4xLmJiIGIvbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3B5dGhvbi9weXRob24zLXB5Z29iamVjdF8zLjU4LjIuYmIKc2ltaWxhcml0eSBpbmRl
eCA5NSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5
Z29iamVjdF8zLjU4LjEuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy1weWdvYmplY3RfMy41OC4yLmJiCmluZGV4IGEyNmM3YjE4MmMuLmEzY2YwNTFhN2Yg
MTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weWdvYmpl
Y3RfMy41OC4xLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1w
eWdvYmplY3RfMy41OC4yLmJiCkBAIC0yMCw3ICsyMCw3IEBAIEdOT01FX0NPTVBSRVNTX1RZUEUg
PSAiZ3oiCiBHTk9NRUJOID0gInB5Z29iamVjdCIKIAogU1JDX1VSSSArPSAiZmlsZTovL3J1bi1w
dGVzdCIKLVNSQ19VUklbYXJjaGl2ZS5zaGEyNTZzdW1dID0gIjRjODA1OThhZGUxN2ZiYWE3Nzk4
ZTAxYTI1ZDBiZjI5Y2UxMDk3NDA3ODYwMjZhMDc0YzVjNjJiYjNlNzlkMjMiCitTUkNfVVJJW2Fy
Y2hpdmUuc2hhMjU2c3VtXSA9ICI4MjQ3YTc2Y2YwOWIyNTllNjA0ZDJkNTczMjBhZWNkNWY0ZTkw
NGMyMGNlODU2MDQwMzBmODY3OGUzZWE0OWU5IgogCiBTID0gIiR7VU5QQUNLRElSfS8ke0dOT01F
Qk59LSR7UFZ9IgogCi0tIAoyLjQ3LjEKCg==

--===============1747585596624517093==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pygobject-changelog.txt"

3.58.2 - 2026-12-13
-------------------

--===============1747585596624517093==--
