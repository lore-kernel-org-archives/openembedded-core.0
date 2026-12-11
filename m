Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6477.1796970923584192951
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 22:35:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=su/TljN0;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Z7EmwYzT;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a263d04257-05cde7a3-3891-4478-acf1-b1bfe6b22279-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796970922;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=Hg+EoOOvYt20H99Qb5oGzESWctS7D0uauaoFATmPT0g=;
	b=su/TljN08sRUv4jS5r4NNZ/lQVzag1yK+fg35tyjpaWDbzjNBGucNcbruMblQAMx
	osLbrvqiH8Li37K0MLfDKYFme4GcmqOOlmaCWfTpFUZMZb0AIVzKKtfLkRwYiOHAcZ+
	OCLYgSxQkawVxvCgrM+wSW0MJA7v+HMpY91/cG4E=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796970922;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=Hg+EoOOvYt20H99Qb5oGzESWctS7D0uauaoFATmPT0g=;
	b=Z7EmwYzT5WhCF0TgkC1SpLsKUUrvHywZbXayEfnhdy9K8AdV3x5zLPlTdtU2cVQk
	aUuHTFn5cSie9YLyQejkXmloAxg0lZngRO3H6+CfHDbxIjZ6JxQlTVWIr/X7gpBDRIb
	UGBjRoZ+1LaaZL8ZLjuynRXYQX1CP/0D4Qyh8HLE=
Content-Type: multipart/mixed; boundary="===============6339169209600575945=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Leon Anavi <leon.anavi@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-xmltodict: upgrading to 1.1.1 SUCCEEDED
Message-ID: <010101a263d04257-05cde7a3-3891-4478-acf1-b1bfe6b22279-000000@us-west-2.amazonses.com>
Date: Fri, 11 Dec 2026 06:35:22 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:35:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252597

--===============6339169209600575945==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-xmltodict* to *1.1.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-xmltodict-upgrade-1.1.0-1.1.1.patch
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
From ddb86dfc3f40944f279877f98d4f611fad55fcbc Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 11 Dec 2026 05:55:38 +0000
Subject: [PATCH] python3-xmltodict: upgrade 1.1.0 -> 1.1.1

---
 .../{python3-xmltodict_1.1.0.bb => python3-xmltodict_1.1.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-xmltodict_1.1.0.bb => python3-xmltodict_1.1.1.bb} (82%)

diff --git a/meta/recipes-devtools/python/python3-xmltodict_1.1.0.bb b/meta/recipes-devtools/python/python3-xmltodict_1.1.1.bb
similarity index 82%
rename from meta/recipes-devtools/python/python3-xmltodict_1.1.0.bb
rename to meta/recipes-devtools/python/python3-xmltodict_1.1.1.bb
index 1edd154f3d..7cbcad16e5 100644
--- a/meta/recipes-devtools/python/python3-xmltodict_1.1.0.bb
+++ b/meta/recipes-devtools/python/python3-xmltodict_1.1.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/martinblech/xmltodict"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=01441d50dc74476db58a41ac10cb9fa2"
 
-SRC_URI[sha256sum] = "5e4286de30b4379722733b782c6e2aa9f18aa5194abef49cd2c11e7f65246a35"
+SRC_URI[sha256sum] = "3a039b00d42d599c1d558cfde30e53b803f3cb4328631b56cd2b154f86998445"
 
 CVE_PRODUCT = "xmltodict:xmltodict"
 
-- 
2.47.1


--===============6339169209600575945==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-xmltodict-upgrade-1.1.0-1.1.1.patch"

RnJvbSBkZGI4NmRmYzNmNDA5NDRmMjc5ODc3Zjk4ZDRmNjExZmFkNTVmY2JjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTEgRGVjIDIwMjYgMDU6NTU6MzggKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXhtbHRvZGljdDogdXBncmFkZSAxLjEuMCAtPiAxLjEuMQoKLS0tCiAuLi4ve3B5dGhv
bjMteG1sdG9kaWN0XzEuMS4wLmJiID0+IHB5dGhvbjMteG1sdG9kaWN0XzEuMS4xLmJifSAgfCAy
ICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFt
ZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLXhtbHRvZGljdF8xLjEuMC5i
YiA9PiBweXRob24zLXhtbHRvZGljdF8xLjEuMS5iYn0gKDgyJSkKCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMteG1sdG9kaWN0XzEuMS4wLmJiIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXhtbHRvZGljdF8xLjEuMS5iYgpzaW1p
bGFyaXR5IGluZGV4IDgyJQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMteG1sdG9kaWN0XzEuMS4wLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMteG1sdG9kaWN0XzEuMS4xLmJiCmluZGV4IDFlZGQxNTRmM2QuLjdj
YmNhZDE2ZTUgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My14bWx0b2RpY3RfMS4xLjAuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9w
eXRob24zLXhtbHRvZGljdF8xLjEuMS5iYgpAQCAtMyw3ICszLDcgQEAgSE9NRVBBR0UgPSAiaHR0
cHM6Ly9naXRodWIuY29tL21hcnRpbmJsZWNoL3htbHRvZGljdCIKIExJQ0VOU0UgPSAiTUlUIgog
TElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9MDE0NDFkNTBkYzc0NDc2ZGI1
OGE0MWFjMTBjYjlmYTIiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI1ZTQyODZkZTMwYjQzNzk3
MjI3MzNiNzgyYzZlMmFhOWYxOGFhNTE5NGFiZWY0OWNkMmMxMWU3ZjY1MjQ2YTM1IgorU1JDX1VS
SVtzaGEyNTZzdW1dID0gIjNhMDM5YjAwZDQyZDU5OWMxZDU1OGNmZGUzMGU1M2I4MDNmM2NiNDMy
ODYzMWI1NmNkMmIxNTRmODY5OTg0NDUiCiAKIENWRV9QUk9EVUNUID0gInhtbHRvZGljdDp4bWx0
b2RpY3QiCiAKLS0gCjIuNDcuMQoK

--===============6339169209600575945==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-xmltodict: PV changed from "1.1.0" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict: SRC_URI changed from "https://files.pythonhosted.org/packages/source/x/xmltodict/xmltodict-1.1.0.tar.gz" to "https://files.pythonhosted.org/packages/source/x/xmltodict/xmltodict-1.1.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-xmltodict: PKGV changed from 1.1.0 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dbg: PV changed from "1.1.0" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dbg: PKGV changed from 1.1.0 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dev: PV changed from "1.1.0" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dev: PKGV changed from 1.1.0 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-doc: PV changed from "1.1.0" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-doc: PKGV changed from 1.1.0 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-locale: PV changed from "1.1.0" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-locale: PKGV changed from 1.1.0 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PV changed from "1.1.0" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PKGV changed from 1.1.0 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PKGSIZE changed from 63835 to 64356 (+1%)
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-src: PV changed from "1.1.0" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-src: PKGV changed from 1.1.0 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-staticdev: PV changed from "1.1.0" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-staticdev: PKGV changed from 1.1.0 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: PV changed from "1.1.0" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: PKGV changed from 1.1.0 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: PKGSIZE changed from 74819 to 75227 (+1%)
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: FILELIST: directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.1.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.1.0.dist-info -> /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-xmltodict (sysroot):
  /usr/lib/python3.15/site-packages/xmltodict-1.1.0.dist-info moved to /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info

--===============6339169209600575945==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: FILELIST: directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.1.0.dist-info -> /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.1.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-xmltodict (sysroot):
  /usr/lib/python3.15/site-packages/xmltodict-1.1.0.dist-info moved to /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info

--===============6339169209600575945==--
