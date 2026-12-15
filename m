Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.94728.1797317271713900236
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 22:47:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=tJqmIzrk;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=BixL5ccP;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a278751cae-6911660c-05e4-4cc9-ba52-3ef74f9ec3e0-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797317270;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=czCYdbzz1G2BRBKj1TeTlUXe3j15SCS9t3wSjd6kzV4=;
	b=tJqmIzrkbbHtaKZxCw9YwKdLeiUISTSyC61N43YlLO5wqE8JI258wejiTcKUiKPF
	5H8pYiP+3ik2xLY2uvJOMR4gKjoRRWfFLBExuSiybyEqv+BOv0j8AWhXJa02FIDcDDJ
	M/rgKlEPBFzIVNfIg4PFdJzE7gB3+L0jIpKTKCRk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797317270;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=czCYdbzz1G2BRBKj1TeTlUXe3j15SCS9t3wSjd6kzV4=;
	b=BixL5ccPizEs+mVL/2JqB6F0jJrCaHUR/hpsGGfZRwwAm2gdnfJ6U4qAb1+orRru
	n9rh4DZoc2/P18rLFFL/4vOsv85Hnb4SoLGPyRRntVxJcwRfxa6t4PEjOTKgt1ep8QH
	4vIGJQ5S0JHcnETZNGmORumjUV4HkjrEgHm+5sco=
Content-Type: multipart/mixed; boundary="===============2758611882274606499=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-dbusmock: upgrading to 0.39.0 SUCCEEDED
Message-ID: <010101a278751cae-6911660c-05e4-4cc9-ba52-3ef74f9ec3e0-000000@us-west-2.amazonses.com>
Date: Tue, 15 Dec 2026 06:47:50 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.15-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 06:47:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252861

--===============2758611882274606499==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-dbusmock* to *0.39.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-dbusmock-upgrade-0.38.2-0.39.0.patch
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
From 20b11af6367bb6caead768a4951e946488e1168c Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 15 Dec 2026 05:36:55 +0000
Subject: [PATCH] python3-dbusmock: upgrade 0.38.2 -> 0.39.0

---
 .../{python3-dbusmock_0.38.2.bb => python3-dbusmock_0.39.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-dbusmock_0.38.2.bb => python3-dbusmock_0.39.0.bb} (88%)

diff --git a/meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb b/meta/recipes-devtools/python/python3-dbusmock_0.39.0.bb
similarity index 88%
rename from meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb
rename to meta/recipes-devtools/python/python3-dbusmock_0.39.0.bb
index cf3eefe540..36b89d523c 100644
--- a/meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb
+++ b/meta/recipes-devtools/python/python3-dbusmock_0.39.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://pypi.org/project/python-dbusmock/"
 LICENSE = "GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=e6a600fd5e1d9cbde2d983680233ad02"
 
-SRC_URI[sha256sum] = "f98644bd0fab8cc542156fdc45b7f72f6c32cd59df2df6ef7c2ea5cf503b400e"
+SRC_URI[sha256sum] = "ca5483c0d3dc33d0208c680f8696b47a80a6e971b19ec240cefc2c252f44e03e"
 
 PYPI_PACKAGE = "python-dbusmock"
 
-- 
2.47.1


--===============2758611882274606499==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-dbusmock: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/python_dbusmock/python_dbusmock-0.38.2.tar.gz" to "https://files.pythonhosted.org/packages/source/p/python_dbusmock/python_dbusmock-0.39.0.tar.gz"
packages/x86-64-v3-poky-linux/python3-dbusmock: PV changed from "0.38.2" to "0.39.0"
packages/x86-64-v3-poky-linux/python3-dbusmock: PKGV changed from 0.38.2 [default] to 0.39.0 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-dbg: PV changed from "0.38.2" to "0.39.0"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-dbg: PKGV changed from 0.38.2 [default] to 0.39.0 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-dev: PV changed from "0.38.2" to "0.39.0"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-dev: PKGV changed from 0.38.2 [default] to 0.39.0 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-doc: PV changed from "0.38.2" to "0.39.0"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-doc: PKGV changed from 0.38.2 [default] to 0.39.0 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-locale: PV changed from "0.38.2" to "0.39.0"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-locale: PKGV changed from 0.38.2 [default] to 0.39.0 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-src: PV changed from "0.38.2" to "0.39.0"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-src: PKGV changed from 0.38.2 [default] to 0.39.0 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-staticdev: PV changed from "0.38.2" to "0.39.0"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-staticdev: PKGV changed from 0.38.2 [default] to 0.39.0 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock: FILELIST: directory renamed /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info -> /usr/lib/python3.15/site-packages/python_dbusmock-0.39.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/python_dbusmock-0.39.0.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock: PV changed from "0.38.2" to "0.39.0"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock: PKGV changed from 0.38.2 [default] to 0.39.0 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock: PKGSIZE changed from 499565 to 503343 (+1%)
Changes to packages/x86-64-v3-poky-linux/python3-dbusmock (sysroot):
  /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info moved to /usr/lib/python3.15/site-packages/python_dbusmock-0.39.0.dist-info

--===============2758611882274606499==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-dbusmock-upgrade-0.38.2-0.39.0.patch"

RnJvbSAyMGIxMWFmNjM2N2JiNmNhZWFkNzY4YTQ5NTFlOTQ2NDg4ZTExNjhjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMTUgRGVjIDIwMjYgMDU6MzY6NTUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLWRidXNtb2NrOiB1cGdyYWRlIDAuMzguMiAtPiAwLjM5LjAKCi0tLQogLi4uL3tweXRo
b24zLWRidXNtb2NrXzAuMzguMi5iYiA9PiBweXRob24zLWRidXNtb2NrXzAuMzkuMC5iYn0gIHwg
MiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5h
bWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy1kYnVzbW9ja18wLjM4LjIu
YmIgPT4gcHl0aG9uMy1kYnVzbW9ja18wLjM5LjAuYmJ9ICg4OCUpCgpkaWZmIC0tZ2l0IGEvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWRidXNtb2NrXzAuMzguMi5iYiBiL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1kYnVzbW9ja18wLjM5LjAuYmIKc2lt
aWxhcml0eSBpbmRleCA4OCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhv
bi9weXRob24zLWRidXNtb2NrXzAuMzguMi5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3B5dGhvbi9weXRob24zLWRidXNtb2NrXzAuMzkuMC5iYgppbmRleCBjZjNlZWZlNTQwLi4z
NmI4OWQ1MjNjIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhv
bjMtZGJ1c21vY2tfMC4zOC4yLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy1kYnVzbW9ja18wLjM5LjAuYmIKQEAgLTQsNyArNCw3IEBAIEhPTUVQQUdFID0gImh0
dHBzOi8vcHlwaS5vcmcvcHJvamVjdC9weXRob24tZGJ1c21vY2svIgogTElDRU5TRSA9ICJHUEwt
My4wLW9ubHkiCiBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9DT1BZSU5HO21kNT1lNmE2MDBm
ZDVlMWQ5Y2JkZTJkOTgzNjgwMjMzYWQwMiIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gImY5ODY0
NGJkMGZhYjhjYzU0MjE1NmZkYzQ1YjdmNzJmNmMzMmNkNTlkZjJkZjZlZjdjMmVhNWNmNTAzYjQw
MGUiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiY2E1NDgzYzBkM2RjMzNkMDIwOGM2ODBmODY5NmI0
N2E4MGE2ZTk3MWIxOWVjMjQwY2VmYzJjMjUyZjQ0ZTAzZSIKIAogUFlQSV9QQUNLQUdFID0gInB5
dGhvbi1kYnVzbW9jayIKIAotLSAKMi40Ny4xCgo=

--===============2758611882274606499==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock: FILELIST: directory renamed /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/python_dbusmock-0.39.0.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info -> /usr/lib/python3.15/site-packages/python_dbusmock-0.39.0.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-dbusmock (sysroot):
  /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info moved to /usr/lib/python3.15/site-packages/python_dbusmock-0.39.0.dist-info

--===============2758611882274606499==--
