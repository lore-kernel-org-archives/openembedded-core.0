Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7756.1796275675314291003
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 21:27:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=QHY62qML;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=l9guKgwm;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a23a5f9d26-38014833-40a2-47af-aab5-95725abe6e1e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796275674;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=/Sh9wMqNKHAINV3iWZtb9AcKWKKEzVmXNaFEMe5DhPc=;
	b=QHY62qML0FexnWdoolxAXRagm30RNHyDQ9k3yGfpPFRqYyfNm1vkqChXsSTZUrgv
	GINZ8iDSZt2d4tAxTr1Q4/O2F/oPdW315wOV102twvh0utZGxNJHlDRmZm0FNRnYXJ2
	ChAVsVaTpznS2EXTcxQfWytrV9s3WgVFAJ5dX3yY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796275674;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=/Sh9wMqNKHAINV3iWZtb9AcKWKKEzVmXNaFEMe5DhPc=;
	b=l9guKgwmmmMkXspGmup4796ggVHJHhkD5kwVsEkDHOn1v1RNwbyCjIVCYyq5d9DD
	veNUD28BoKg7P6V8KlMzzfMVQjtQITn+BGpV9L8NwtrcU8zOkMkHo7GDd3kCqJZCplC
	tia962gzZlYrxYGGW5Aw5JJIjUeHmvbxWgSnMh+o=
Content-Type: multipart/mixed; boundary="===============6578368513441380248=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Leon Anavi <leon.anavi@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-xmltodict: upgrading to 1.0.5 SUCCEEDED
Message-ID: <010101a23a5f9d26-38014833-40a2-47af-aab5-95725abe6e1e-000000@us-west-2.amazonses.com>
Date: Thu, 3 Dec 2026 05:27:54 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.03-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 05:28:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251870

--===============6578368513441380248==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-xmltodict* to *1.0.5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-xmltodict-upgrade-1.0.4-1.0.5.patch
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
From 42fbbc66fd74e36cc3fce70447ec7a7ca6d702d3 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 3 Dec 2026 05:27:48 +0000
Subject: [PATCH] python3-xmltodict: upgrade 1.0.4 -> 1.0.5

---
 .../{python3-xmltodict_1.0.4.bb => python3-xmltodict_1.0.5.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-xmltodict_1.0.4.bb => python3-xmltodict_1.0.5.bb} (82%)

diff --git a/meta/recipes-devtools/python/python3-xmltodict_1.0.4.bb b/meta/recipes-devtools/python/python3-xmltodict_1.0.5.bb
similarity index 82%
rename from meta/recipes-devtools/python/python3-xmltodict_1.0.4.bb
rename to meta/recipes-devtools/python/python3-xmltodict_1.0.5.bb
index fae85b583f..6d588f244d 100644
--- a/meta/recipes-devtools/python/python3-xmltodict_1.0.4.bb
+++ b/meta/recipes-devtools/python/python3-xmltodict_1.0.5.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/martinblech/xmltodict"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=01441d50dc74476db58a41ac10cb9fa2"
 
-SRC_URI[sha256sum] = "6d94c9f834dd9e44514162799d344d815a3a4faec913717a9ecbfa5be1bb8e61"
+SRC_URI[sha256sum] = "e5f147e905b9566c4b13d7e2fac0c86bf5d53e052103861488c3f19c561ccd08"
 
 CVE_PRODUCT = "xmltodict:xmltodict"
 
-- 
2.47.1


--===============6578368513441380248==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PKGSIZE changed from 40114 to 50904 (+27%)
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: FILELIST: directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info -> /usr/lib/python3.15/site-packages/xmltodict-1.0.5.dist-info, directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info/licenses -> /usr/lib/python3.15/site-packages/xmltodict-1.0.5.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-xmltodict (sysroot):
  /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info moved to /usr/lib/python3.15/site-packages/xmltodict-1.0.5.dist-info

--===============6578368513441380248==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-xmltodict: SRC_URI changed from "https://files.pythonhosted.org/packages/source/x/xmltodict/xmltodict-1.0.4.tar.gz" to "https://files.pythonhosted.org/packages/source/x/xmltodict/xmltodict-1.0.5.tar.gz"
packages/x86-64-v3-poky-linux/python3-xmltodict: PV changed from "1.0.4" to "1.0.5"
packages/x86-64-v3-poky-linux/python3-xmltodict: PKGV changed from 1.0.4 [default] to 1.0.5 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dbg: PV changed from "1.0.4" to "1.0.5"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dbg: PKGV changed from 1.0.4 [default] to 1.0.5 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dev: PV changed from "1.0.4" to "1.0.5"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-dev: PKGV changed from 1.0.4 [default] to 1.0.5 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-doc: PV changed from "1.0.4" to "1.0.5"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-doc: PKGV changed from 1.0.4 [default] to 1.0.5 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-locale: PV changed from "1.0.4" to "1.0.5"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-locale: PKGV changed from 1.0.4 [default] to 1.0.5 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PV changed from "1.0.4" to "1.0.5"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PKGSIZE changed from 40114 to 50904 (+27%)
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-ptest: PKGV changed from 1.0.4 [default] to 1.0.5 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-src: PV changed from "1.0.4" to "1.0.5"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-src: PKGV changed from 1.0.4 [default] to 1.0.5 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-staticdev: PV changed from "1.0.4" to "1.0.5"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict-staticdev: PKGV changed from 1.0.4 [default] to 1.0.5 [default]
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: FILELIST: directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info -> /usr/lib/python3.15/site-packages/xmltodict-1.0.5.dist-info, directory renamed /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info/licenses -> /usr/lib/python3.15/site-packages/xmltodict-1.0.5.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: PV changed from "1.0.4" to "1.0.5"
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: PKGSIZE changed from 67129 to 68813 (+3%)
packages/x86-64-v3-poky-linux/python3-xmltodict/python3-xmltodict: PKGV changed from 1.0.4 [default] to 1.0.5 [default]
Changes to packages/x86-64-v3-poky-linux/python3-xmltodict (sysroot):
  /usr/lib/python3.15/site-packages/xmltodict-1.0.4.dist-info moved to /usr/lib/python3.15/site-packages/xmltodict-1.0.5.dist-info

--===============6578368513441380248==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-xmltodict-upgrade-1.0.4-1.0.5.patch"

RnJvbSA0MmZiYmM2NmZkNzRlMzZjYzNmY2U3MDQ0N2VjN2E3Y2E2ZDcwMmQzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMyBEZWMgMjAyNiAwNToyNzo0OCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMteG1sdG9kaWN0OiB1cGdyYWRlIDEuMC40IC0+IDEuMC41CgotLS0KIC4uLi97cHl0aG9u
My14bWx0b2RpY3RfMS4wLjQuYmIgPT4gcHl0aG9uMy14bWx0b2RpY3RfMS4wLjUuYmJ9ICB8IDIg
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1l
IG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMteG1sdG9kaWN0XzEuMC40LmJi
ID0+IHB5dGhvbjMteG1sdG9kaWN0XzEuMC41LmJifSAoODIlKQoKZGlmZiAtLWdpdCBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy14bWx0b2RpY3RfMS4wLjQuYmIgYi9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMteG1sdG9kaWN0XzEuMC41LmJiCnNpbWls
YXJpdHkgaW5kZXggODIlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy14bWx0b2RpY3RfMS4wLjQuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy14bWx0b2RpY3RfMS4wLjUuYmIKaW5kZXggZmFlODViNTgzZi4uNmQ1
ODhmMjQ0ZCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LXhtbHRvZGljdF8xLjAuNC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMteG1sdG9kaWN0XzEuMC41LmJiCkBAIC0zLDcgKzMsNyBAQCBIT01FUEFHRSA9ICJodHRw
czovL2dpdGh1Yi5jb20vbWFydGluYmxlY2gveG1sdG9kaWN0IgogTElDRU5TRSA9ICJNSVQiCiBM
SUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFO21kNT0wMTQ0MWQ1MGRjNzQ0NzZkYjU4
YTQxYWMxMGNiOWZhMiIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjZkOTRjOWY4MzRkZDllNDQ1
MTQxNjI3OTlkMzQ0ZDgxNWEzYTRmYWVjOTEzNzE3YTllY2JmYTViZTFiYjhlNjEiCitTUkNfVVJJ
W3NoYTI1NnN1bV0gPSAiZTVmMTQ3ZTkwNWI5NTY2YzRiMTNkN2UyZmFjMGM4NmJmNWQ1M2UwNTIx
MDM4NjE0ODhjM2YxOWM1NjFjY2QwOCIKIAogQ1ZFX1BST0RVQ1QgPSAieG1sdG9kaWN0OnhtbHRv
ZGljdCIKIAotLSAKMi40Ny4xCgo=

--===============6578368513441380248==--
