Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3182.1796407243758016669
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=VOdsIKto;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=N6Zi9y18;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2423731e2-d27b944d-dfc6-4426-a9e0-25554a39d7bb-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407243;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=QxTL7uzyKUnMuJfeEXtpXMZeGPG1BDE7MdsHn4/lXMM=;
	b=VOdsIKtoeQBQ2oNoydAdZvLxaHXEUu9J1alk+tRcXdxVKhiXTuwXotRF6HEFby85
	Bsu8KCCqawgfV5J6ZxBgUm4icsOuFgqGzToNOUTqQfhFYKtTRNpJfxq3ZGw5Nk//nlm
	ed9lE368YNADH9gFQ5Rj+chAykK6R6Axn5PCFLBQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407243;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=QxTL7uzyKUnMuJfeEXtpXMZeGPG1BDE7MdsHn4/lXMM=;
	b=N6Zi9y18S6pRSuen98Xvr0BRBKBtIFN7iZpgkyeU2jHZkcgK42udSV5x99277Wx4
	GGdTzOlPGgYPgsOr1STKk/ZMPdJMzUPuDOph3iSKkLubRh4vU0TelLwN1yJxiO6di+i
	v2uOJp4Pwp8XXBh5QhUUC/HZ/AHfI4RoVXFnChx8=
Content-Type: multipart/mixed; boundary="===============4408070263025174517=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-dbusmock: upgrading to 0.38.2 SUCCEEDED
Message-ID: <010101a2423731e2-d27b944d-dfc6-4426-a9e0-25554a39d7bb-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252040

--===============4408070263025174517==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-dbusmock* to *0.38.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-dbusmock-upgrade-0.38.1-0.38.2.patch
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
From 7936c4d1aac46fc2aa41f28055c154cf2211e754 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 13:57:03 +0000
Subject: [PATCH] python3-dbusmock: upgrade 0.38.1 -> 0.38.2

---
 .../{python3-dbusmock_0.38.1.bb => python3-dbusmock_0.38.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-dbusmock_0.38.1.bb => python3-dbusmock_0.38.2.bb} (88%)

diff --git a/meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb b/meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb
similarity index 88%
rename from meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb
rename to meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb
index 4b6dc0a3fe..dc9d9c8664 100644
--- a/meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb
+++ b/meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://pypi.org/project/python-dbusmock/"
 LICENSE = "GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=e6a600fd5e1d9cbde2d983680233ad02"
 
-SRC_URI[sha256sum] = "221b65e1c2e48de9fd11bf7e8c165adaf91648f49a11f390d086a498386f2984"
+SRC_URI[sha256sum] = "f98644bd0fab8cc542156fdc45b7f72f6c32cd59df2df6ef7c2ea5cf503b400e"
 
 PYPI_PACKAGE = "python-dbusmock"
 
-- 
2.47.1


--===============4408070263025174517==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-dbusmock-upgrade-0.38.1-0.38.2.patch"

RnJvbSA3OTM2YzRkMWFhYzQ2ZmMyYWE0MWYyODA1NWMxNTRjZjIyMTFlNzU0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMzo1NzowMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtZGJ1c21vY2s6IHVwZ3JhZGUgMC4zOC4xIC0+IDAuMzguMgoKLS0tCiAuLi4ve3B5dGhv
bjMtZGJ1c21vY2tfMC4zOC4xLmJiID0+IHB5dGhvbjMtZGJ1c21vY2tfMC4zOC4yLmJifSAgfCAy
ICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFt
ZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLWRidXNtb2NrXzAuMzguMS5i
YiA9PiBweXRob24zLWRidXNtb2NrXzAuMzguMi5iYn0gKDg4JSkKCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtZGJ1c21vY2tfMC4zOC4xLmJiIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWRidXNtb2NrXzAuMzguMi5iYgpzaW1p
bGFyaXR5IGluZGV4IDg4JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMtZGJ1c21vY2tfMC4zOC4xLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtZGJ1c21vY2tfMC4zOC4yLmJiCmluZGV4IDRiNmRjMGEzZmUuLmRj
OWQ5Yzg2NjQgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My1kYnVzbW9ja18wLjM4LjEuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9w
eXRob24zLWRidXNtb2NrXzAuMzguMi5iYgpAQCAtNCw3ICs0LDcgQEAgSE9NRVBBR0UgPSAiaHR0
cHM6Ly9weXBpLm9yZy9wcm9qZWN0L3B5dGhvbi1kYnVzbW9jay8iCiBMSUNFTlNFID0gIkdQTC0z
LjAtb25seSIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0NPUFlJTkc7bWQ1PWU2YTYwMGZk
NWUxZDljYmRlMmQ5ODM2ODAyMzNhZDAyIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiMjIxYjY1
ZTFjMmU0OGRlOWZkMTFiZjdlOGMxNjVhZGFmOTE2NDhmNDlhMTFmMzkwZDA4NmE0OTgzODZmMjk4
NCIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICJmOTg2NDRiZDBmYWI4Y2M1NDIxNTZmZGM0NWI3Zjcy
ZjZjMzJjZDU5ZGYyZGY2ZWY3YzJlYTVjZjUwM2I0MDBlIgogCiBQWVBJX1BBQ0tBR0UgPSAicHl0
aG9uLWRidXNtb2NrIgogCi0tIAoyLjQ3LjEKCg==

--===============4408070263025174517==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-dbusmock: PKGV changed from 0.38.1 [default] to 0.38.2 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/python_dbusmock/python_dbusmock-0.38.1.tar.gz" to "https://files.pythonhosted.org/packages/source/p/python_dbusmock/python_dbusmock-0.38.2.tar.gz"
packages/x86-64-v3-poky-linux/python3-dbusmock: PV changed from "0.38.1" to "0.38.2"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-dbg: PKGV changed from 0.38.1 [default] to 0.38.2 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-dbg: PV changed from "0.38.1" to "0.38.2"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-dev: PKGV changed from 0.38.1 [default] to 0.38.2 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-dev: PV changed from "0.38.1" to "0.38.2"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-doc: PKGV changed from 0.38.1 [default] to 0.38.2 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-doc: PV changed from "0.38.1" to "0.38.2"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-locale: PKGV changed from 0.38.1 [default] to 0.38.2 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-locale: PV changed from "0.38.1" to "0.38.2"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-src: PKGV changed from 0.38.1 [default] to 0.38.2 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-src: PV changed from "0.38.1" to "0.38.2"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-staticdev: PKGV changed from 0.38.1 [default] to 0.38.2 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock-staticdev: PV changed from "0.38.1" to "0.38.2"
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock: FILELIST: directory renamed /usr/lib/python3.15/site-packages/python_dbusmock-0.38.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/python_dbusmock-0.38.1.dist-info -> /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock: PKGV changed from 0.38.1 [default] to 0.38.2 [default]
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock: PKGSIZE changed from 500287 to 499565 (-0%)
packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock: PV changed from "0.38.1" to "0.38.2"
Changes to packages/x86-64-v3-poky-linux/python3-dbusmock (sysroot):
  /usr/lib/python3.15/site-packages/python_dbusmock-0.38.1.dist-info moved to /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info

--===============4408070263025174517==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-dbusmock/python3-dbusmock: FILELIST: directory renamed /usr/lib/python3.15/site-packages/python_dbusmock-0.38.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/python_dbusmock-0.38.1.dist-info -> /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-dbusmock (sysroot):
  /usr/lib/python3.15/site-packages/python_dbusmock-0.38.1.dist-info moved to /usr/lib/python3.15/site-packages/python_dbusmock-0.38.2.dist-info

--===============4408070263025174517==--
