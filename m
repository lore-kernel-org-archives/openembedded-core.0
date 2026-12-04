Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3065.1796407244147951725
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=eLf+6t36;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=t4FqHJhP;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a2423732ff-217271b6-2945-41c6-8dc9-515dd9663efc-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407243;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=FcQluBn+YnzXmJCB4FvMXetGwftnO30iit3TXRexM9I=;
	b=eLf+6t36oas4CqsYpFwGrvSqcJ5oCd5vpZMxrbwmh1N789bzErUmSaFgi0KD3BNP
	oErM0/Z9DCtMRJ0txH/zjS6+6QvY7fBojDS1G8/j7DKZUzJNqhDPSqHUUXAy8oRIrrM
	dPQ9W/KI4UKC0MIH83kVCYRxqmPqaaRHUGkX61eA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407243;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=FcQluBn+YnzXmJCB4FvMXetGwftnO30iit3TXRexM9I=;
	b=t4FqHJhPiCfewjyWH29SedSbXMzjguOuLZ7J1ILAEv8Y7b8Ut6xkRF3ggpCRq/YA
	9k2+KDwgGI8UVRxeuSERYkz6zC3+UYZmTd7CZedRZtHI5b2a2bMuwpvQQWwzDxxmYS5
	Atnhyb8G9+vVNxGZSEfEEigzojTYm92K7pZ0xOjY=
Content-Type: multipart/mixed; boundary="===============3146699996593245143=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-hatchling: upgrading to 1.33.0 SUCCEEDED
Message-ID: <010101a2423732ff-217271b6-2945-41c6-8dc9-515dd9663efc-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252041

--===============3146699996593245143==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-hatchling* to *1.33.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-hatchling-upgrade-1.32.4-1.33.0.patch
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
From cc1a6767cb77b916482e40f559254944b294f8ae Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 14:02:41 +0000
Subject: [PATCH] python3-hatchling: upgrade 1.32.4 -> 1.33.0

---
 ...{python3-hatchling_1.32.4.bb => python3-hatchling_1.33.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-hatchling_1.32.4.bb => python3-hatchling_1.33.0.bb} (82%)

diff --git a/meta/recipes-devtools/python/python3-hatchling_1.32.4.bb b/meta/recipes-devtools/python/python3-hatchling_1.33.0.bb
similarity index 82%
rename from meta/recipes-devtools/python/python3-hatchling_1.32.4.bb
rename to meta/recipes-devtools/python/python3-hatchling_1.33.0.bb
index 1420625d9e..04a27e6750 100644
--- a/meta/recipes-devtools/python/python3-hatchling_1.32.4.bb
+++ b/meta/recipes-devtools/python/python3-hatchling_1.33.0.bb
@@ -7,6 +7,6 @@ inherit pypi python_hatchling
 
 DEPENDS += "python3-packaging-native python3-pathspec-native python3-pluggy-native python3-tomlkit-native python3-trove-classifiers-native"
 
-SRC_URI[sha256sum] = "c4468f73144c054d2aab4ef0f0378c43b9878bf07f8ffd6b79690e970d375f07"
+SRC_URI[sha256sum] = "4c422bd4d554fcff5de5b73e9596f85e41e9f97f7e553d8f7595ecb31a627bef"
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.47.1


--===============3146699996593245143==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-hatchling-upgrade-1.32.4-1.33.0.patch"

RnJvbSBjYzFhNjc2N2NiNzdiOTE2NDgyZTQwZjU1OTI1NDk0NGIyOTRmOGFlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNDowMjo0MSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtaGF0Y2hsaW5nOiB1cGdyYWRlIDEuMzIuNCAtPiAxLjMzLjAKCi0tLQogLi4ue3B5dGhv
bjMtaGF0Y2hsaW5nXzEuMzIuNC5iYiA9PiBweXRob24zLWhhdGNobGluZ18xLjMzLjAuYmJ9IHwg
MiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5h
bWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy1oYXRjaGxpbmdfMS4zMi40
LmJiID0+IHB5dGhvbjMtaGF0Y2hsaW5nXzEuMzMuMC5iYn0gKDgyJSkKCmRpZmYgLS1naXQgYS9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaGF0Y2hsaW5nXzEuMzIuNC5iYiBi
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1oYXRjaGxpbmdfMS4zMy4wLmJi
CnNpbWlsYXJpdHkgaW5kZXggODIlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9w
eXRob24vcHl0aG9uMy1oYXRjaGxpbmdfMS4zMi40LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaGF0Y2hsaW5nXzEuMzMuMC5iYgppbmRleCAxNDIwNjI1
ZDllLi4wNGEyN2U2NzUwIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMtaGF0Y2hsaW5nXzEuMzIuNC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMv
cHl0aG9uL3B5dGhvbjMtaGF0Y2hsaW5nXzEuMzMuMC5iYgpAQCAtNyw2ICs3LDYgQEAgaW5oZXJp
dCBweXBpIHB5dGhvbl9oYXRjaGxpbmcKIAogREVQRU5EUyArPSAicHl0aG9uMy1wYWNrYWdpbmct
bmF0aXZlIHB5dGhvbjMtcGF0aHNwZWMtbmF0aXZlIHB5dGhvbjMtcGx1Z2d5LW5hdGl2ZSBweXRo
b24zLXRvbWxraXQtbmF0aXZlIHB5dGhvbjMtdHJvdmUtY2xhc3NpZmllcnMtbmF0aXZlIgogCi1T
UkNfVVJJW3NoYTI1NnN1bV0gPSAiYzQ0NjhmNzMxNDRjMDU0ZDJhYWI0ZWYwZjAzNzhjNDNiOTg3
OGJmMDdmOGZmZDZiNzk2OTBlOTcwZDM3NWYwNyIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICI0YzQy
MmJkNGQ1NTRmY2ZmNWRlNWI3M2U5NTk2Zjg1ZTQxZTlmOTdmN2U1NTNkOGY3NTk1ZWNiMzFhNjI3
YmVmIgogCiBCQkNMQVNTRVhURU5EID0gIm5hdGl2ZSBuYXRpdmVzZGsiCi0tIAoyLjQ3LjEKCg==

--===============3146699996593245143==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-hatchling: SRC_URI changed from "https://files.pythonhosted.org/packages/source/h/hatchling/hatchling-1.32.4.tar.gz" to "https://files.pythonhosted.org/packages/source/h/hatchling/hatchling-1.33.0.tar.gz"
packages/x86-64-v3-poky-linux/python3-hatchling: PKGV changed from 1.32.4 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/python3-hatchling: PV changed from "1.32.4" to "1.33.0"
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-dbg: PV changed from "1.32.4" to "1.33.0"
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-dbg: PKGV changed from 1.32.4 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-dev: PV changed from "1.32.4" to "1.33.0"
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-dev: PKGV changed from 1.32.4 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-doc: PV changed from "1.32.4" to "1.33.0"
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-doc: PKGV changed from 1.32.4 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-locale: PV changed from "1.32.4" to "1.33.0"
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-locale: PKGV changed from 1.32.4 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-src: PV changed from "1.32.4" to "1.33.0"
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-src: PKGV changed from 1.32.4 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-staticdev: PV changed from "1.32.4" to "1.33.0"
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling-staticdev: PKGV changed from 1.32.4 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling: FILELIST: directory renamed /usr/lib/python3.15/site-packages/hatchling-1.32.4.dist-info -> /usr/lib/python3.15/site-packages/hatchling-1.33.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/hatchling-1.32.4.dist-info/licenses -> /usr/lib/python3.15/site-packages/hatchling-1.33.0.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling: PKGSIZE changed from 738022 to 738073 (+0%)
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling: PV changed from "1.32.4" to "1.33.0"
packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling: PKGV changed from 1.32.4 [default] to 1.33.0 [default]
Changes to packages/x86-64-v3-poky-linux/python3-hatchling (sysroot):
  /usr/lib/python3.15/site-packages/hatchling-1.32.4.dist-info moved to /usr/lib/python3.15/site-packages/hatchling-1.33.0.dist-info
Changes to packages/x86_64-linux/python3-hatchling-native (sysroot):
  /usr/lib/python3.15/site-packages/hatchling-1.32.4.dist-info moved to /usr/lib/python3.15/site-packages/hatchling-1.33.0.dist-info

--===============3146699996593245143==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-hatchling/python3-hatchling: FILELIST: directory renamed /usr/lib/python3.15/site-packages/hatchling-1.32.4.dist-info -> /usr/lib/python3.15/site-packages/hatchling-1.33.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/hatchling-1.32.4.dist-info/licenses -> /usr/lib/python3.15/site-packages/hatchling-1.33.0.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-hatchling (sysroot):
  /usr/lib/python3.15/site-packages/hatchling-1.32.4.dist-info moved to /usr/lib/python3.15/site-packages/hatchling-1.33.0.dist-info
Changes to packages/x86_64-linux/python3-hatchling-native (sysroot):
  /usr/lib/python3.15/site-packages/hatchling-1.32.4.dist-info moved to /usr/lib/python3.15/site-packages/hatchling-1.33.0.dist-info

--===============3146699996593245143==--
