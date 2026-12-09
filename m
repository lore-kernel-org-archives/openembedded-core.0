Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4033.1796795598150880775
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:53:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=LYCk/orF;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=TwPyow8A;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a2595d01ea-8c24c6fa-3561-4452-8252-2c0e50b3b7ee-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796795597;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=NwTJg9eEJ6zTCJQ4XDKPCGNV5JKpAy39s7MhcOQuV3o=;
	b=LYCk/orFuyHj4iy+jgl/b5LCSMRmqeHZIOFH3Rh+p9bSd3l18eTimxE6B8lOT4s8
	bzLXy/WdxbYMIleB+G7Ggk+O5bj403tEueoN4d2lGp3jNmsUyjOwIigQdUKYvPRH3D/
	q9xLM4Iro45qAMakxwWWyvTMgHkwYTokYwzRoZfk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796795597;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=NwTJg9eEJ6zTCJQ4XDKPCGNV5JKpAy39s7MhcOQuV3o=;
	b=TwPyow8A863q+vBtBPxqkZLL5vvNghl3HGo2HTm6Yb1I6AWG3Rx1Fy0nN2JfYzyx
	+lX7COpim02JNFNoaN/YGsU3kma4uIO9mYJUMBCpZr6AnpECRCbv8LGr1yB4EI6UKfN
	iivVc/cCCGY89TvlMOHUDjzho7KQnz8xk3jCon/0=
Content-Type: multipart/mixed; boundary="===============6755809293193406593=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Leon Anavi <leon.anavi@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-xmltodict: upgrading to 1.1.1 SUCCEEDED
Message-ID: <010101a2595d01ea-8c24c6fa-3561-4452-8252-2c0e50b3b7ee-000000@us-west-2.amazonses.com>
Date: Wed, 9 Dec 2026 05:53:17 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:53:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252332

--===============6755809293193406593==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-xmltodict* to *1.1.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-xmltodict-upgrade-1.0.4-1.1.1.patch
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
From ac632144ae4d3baf29adc712948ac54698332f06 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 9 Dec 2026 05:21:00 +0000
Subject: [PATCH] python3-xmltodict: upgrade 1.0.4 -> 1.1.1

---
 .../{python3-xmltodict_1.0.4.bb => python3-xmltodict_1.1.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-xmltodict_1.0.4.bb => python3-xmltodict_1.1.1.bb} (82%)

diff --git a/meta/recipes-devtools/python/python3-xmltodict_1.0.4.bb b/meta/recipes-devtools/python/python3-xmltodict_1.1.1.bb
similarity index 82%
rename from meta/recipes-devtools/python/python3-xmltodict_1.0.4.bb
rename to meta/recipes-devtools/python/python3-xmltodict_1.1.1.bb
index fae85b583f..7cbcad16e5 100644
--- a/meta/recipes-devtools/python/python3-xmltodict_1.0.4.bb
+++ b/meta/recipes-devtools/python/python3-xmltodict_1.1.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/martinblech/xmltodict"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=01441d50dc74476db58a41ac10cb9fa2"
 
-SRC_URI[sha256sum] = "6d94c9f834dd9e44514162799d344d815a3a4faec913717a9ecbfa5be1bb8e61"
+SRC_URI[sha256sum] = "3a039b00d42d599c1d558cfde30e53b803f3cb4328631b56cd2b154f86998445"
 
 CVE_PRODUCT = "xmltodict:xmltodict"
 
-- 
2.47.1


--===============6755809293193406593==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PKGSIZE changed from 40114 to 64356 (+60%)
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: FILELIST: added "/usr/lib/python3-xmltodict/ptest/tests/test_comment_short_empty_elements.py"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: PKGSIZE changed from 67129 to 75227 (+12%)
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: FILELIST: directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info -> /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info/licenses -> /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-xmltodict (sysroot):
  /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info moved to /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info

--===============6755809293193406593==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-xmltodict: PV changed from "1.0.4" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict: SRC_URI changed from "https://files.pythonhosted.org/packages/source/x/xmltodict/xmltodict-1.0.4.tar.gz" to "https://files.pythonhosted.org/packages/source/x/xmltodict/xmltodict-1.1.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-xmltodict: PKGV changed from 1.0.4 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dbg: PV changed from "1.0.4" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dbg: PKGV changed from 1.0.4 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dev: PV changed from "1.0.4" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dev: PKGV changed from 1.0.4 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-doc: PV changed from "1.0.4" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-doc: PKGV changed from 1.0.4 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-locale: PV changed from "1.0.4" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-locale: PKGV changed from 1.0.4 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PV changed from "1.0.4" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: FILELIST: added "/usr/lib/python3-xmltodict/ptest/tests/test_comment_short_empty_elements.py"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PKGV changed from 1.0.4 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PKGSIZE changed from 40114 to 64356 (+60%)
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-src: PV changed from "1.0.4" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-src: PKGV changed from 1.0.4 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-staticdev: PV changed from "1.0.4" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-staticdev: PKGV changed from 1.0.4 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: PV changed from "1.0.4" to "1.1.1"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: FILELIST: directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info -> /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info/licenses -> /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: PKGV changed from 1.0.4 [default] to 1.1.1 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: PKGSIZE changed from 67129 to 75227 (+12%)
Changes to packages/x86-64-v3-poky-linux/python3-xmltodict (sysroot):
  /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info moved to /usr/lib/python3.15/site-packages/xmltodict-1.1.1.dist-info

--===============6755809293193406593==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-xmltodict-upgrade-1.0.4-1.1.1.patch"

RnJvbSBhYzYzMjE0NGFlNGQzYmFmMjlhZGM3MTI5NDhhYzU0Njk4MzMyZjA2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgOSBEZWMgMjAyNiAwNToyMTowMCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMteG1sdG9kaWN0OiB1cGdyYWRlIDEuMC40IC0+IDEuMS4xCgotLS0KIC4uLi97cHl0aG9u
My14bWx0b2RpY3RfMS4wLjQuYmIgPT4gcHl0aG9uMy14bWx0b2RpY3RfMS4xLjEuYmJ9ICB8IDIg
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1l
IG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMteG1sdG9kaWN0XzEuMC40LmJi
ID0+IHB5dGhvbjMteG1sdG9kaWN0XzEuMS4xLmJifSAoODIlKQoKZGlmZiAtLWdpdCBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy14bWx0b2RpY3RfMS4wLjQuYmIgYi9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMteG1sdG9kaWN0XzEuMS4xLmJiCnNpbWls
YXJpdHkgaW5kZXggODIlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy14bWx0b2RpY3RfMS4wLjQuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy14bWx0b2RpY3RfMS4xLjEuYmIKaW5kZXggZmFlODViNTgzZi4uN2Ni
Y2FkMTZlNSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LXhtbHRvZGljdF8xLjAuNC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMteG1sdG9kaWN0XzEuMS4xLmJiCkBAIC0zLDcgKzMsNyBAQCBIT01FUEFHRSA9ICJodHRw
czovL2dpdGh1Yi5jb20vbWFydGluYmxlY2gveG1sdG9kaWN0IgogTElDRU5TRSA9ICJNSVQiCiBM
SUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFO21kNT0wMTQ0MWQ1MGRjNzQ0NzZkYjU4
YTQxYWMxMGNiOWZhMiIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjZkOTRjOWY4MzRkZDllNDQ1
MTQxNjI3OTlkMzQ0ZDgxNWEzYTRmYWVjOTEzNzE3YTllY2JmYTViZTFiYjhlNjEiCitTUkNfVVJJ
W3NoYTI1NnN1bV0gPSAiM2EwMzliMDBkNDJkNTk5YzFkNTU4Y2ZkZTMwZTUzYjgwM2YzY2I0MzI4
NjMxYjU2Y2QyYjE1NGY4Njk5ODQ0NSIKIAogQ1ZFX1BST0RVQ1QgPSAieG1sdG9kaWN0OnhtbHRv
ZGljdCIKIAotLSAKMi40Ny4xCgo=

--===============6755809293193406593==--
