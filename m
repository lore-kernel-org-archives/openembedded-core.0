Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2159.1796365642971272358
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:27:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=gqBsvqVI;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=kX9zxIUE;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a23fbc6a00-1c3e6e97-a9aa-4566-b102-bc227ab3bfed-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796365642;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=dhS4zzytZVW/CWtylfUKPE1OnsyHuFf4fuxWqe0oFCY=;
	b=gqBsvqVI2IWABI7sAzMlFPFCBPAfOl+ynQ13eVwT0wOTJKciITc2nbPc6kK+R4n9
	9LymkMxMlY9X9rPHCEwun0ixBIsV4u29otlfngGJG6/jcQYA04bZPXtzC7oNiQ6wEnf
	MpepgSkSrkHbi5+sx4xa2/S8CAgNBL8oT+0QYGLA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796365642;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=dhS4zzytZVW/CWtylfUKPE1OnsyHuFf4fuxWqe0oFCY=;
	b=kX9zxIUE9wYvLJH7IPJXzYU6f7JhOp2KMGz3tw7uCEH/x1tcLNnX38HPF+XLEpdO
	fmYhpYZriE14jwmCUcwElomaTIPLWZOsjXKvB/Yjmp9UQ1PStzSGTq8VULihgxzOwzI
	yK/QDXIgTkf26E9HSUL4RwVBA7vfCm//KZOj7p7I=
Content-Type: multipart/mixed; boundary="===============1356970832492759657=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-wcwidth: upgrading to 0.9.6 SUCCEEDED
Message-ID: <010101a23fbc6a00-1c3e6e97-a9aa-4566-b102-bc227ab3bfed-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 06:27:22 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:27:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251929

--===============1356970832492759657==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-wcwidth* to *0.9.6* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-wcwidth-upgrade-0.9.5-0.9.6.patch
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
From e510ff2074eed436ca4fceaa821ce5cac03ca64f Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 05:36:46 +0000
Subject: [PATCH] python3-wcwidth: upgrade 0.9.5 -> 0.9.6

0.9.6 *2026-12-03*
0.9.5 *2026-11-21*
---
 .../{python3-wcwidth_0.9.5.bb => python3-wcwidth_0.9.6.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-wcwidth_0.9.5.bb => python3-wcwidth_0.9.6.bb} (88%)

diff --git a/meta/recipes-devtools/python/python3-wcwidth_0.9.5.bb b/meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb
similarity index 88%
rename from meta/recipes-devtools/python/python3-wcwidth_0.9.5.bb
rename to meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb
index 55d2372a59..a489b5923c 100644
--- a/meta/recipes-devtools/python/python3-wcwidth_0.9.5.bb
+++ b/meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/jquast/wcwidth"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b15979c39a2543892fca8cd86b4b52cb"
 
-SRC_URI[sha256sum] = "713534e2ecb16e0fc39f19e0a5dda997da76d010953e9e8f803e7971f8accd80"
+SRC_URI[sha256sum] = "17ed780897b9dcc95eb71324425b2bc0500a6f4d4f2461db6ac4fd212daa3f3c"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-- 
2.47.1


--===============1356970832492759657==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-wcwidth: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth: SRC_URI changed from "https://files.pythonhosted.org/packages/source/w/wcwidth/wcwidth-0.9.5.tar.gz" to "https://files.pythonhosted.org/packages/source/w/wcwidth/wcwidth-0.9.6.tar.gz"
packages/x86-64-v3-poky-linux/python3-wcwidth: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-dbg: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-dbg: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-dbg: PKGSIZE changed from 1661200 to 1665736 (+0%)
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-dev: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-dev: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-doc: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-doc: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-locale: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-locale: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-ptest: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-ptest: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-ptest: PKGSIZE changed from 4306227 to 4327827 (+1%)
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-ptest: FILELIST: added "/usr/lib/python3-wcwidth/ptest/libwcwidth/src/utf8_dfa.c"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-src: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-src: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-src: PKGSIZE changed from 3911116 to 3921601 (+0%)
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-src: FILELIST: directory renamed /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/include/wcwidth -> /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/include/wcwidth, directory renamed /usr/src/debug/python3-wcwidth/0.9.5/wcwidth -> /usr/src/debug/python3-wcwidth/0.9.6/wcwidth, directory renamed /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/tables -> /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/tables, removed "/usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/sgr.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/linebreak.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/align.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/grapheme.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/text_sizing.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/clip.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/escape.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/terminal_override.c /usr/sr
 c/debug/python3-wcwidth/0.9.5/libwcwidth/src/textwrap.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/bisearch.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/wcwidth.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/utf8.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/width.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/wcswidth.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/wcstwidth.c", added "/usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/sgr.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/linebreak.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/align.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/grapheme.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/text_sizing.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/clip.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/escape.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/terminal_override.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/textwr
 ap.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/bisearch.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/utf8_dfa.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/wcwidth.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/utf8.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/width.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/wcswidth.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/wcstwidth.c"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-staticdev: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-staticdev: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth: PKGSIZE changed from 5614678 to 5616767 (+0%)
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth: FILELIST: directory renamed /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info/licenses -> /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info -> /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-wcwidth (sysroot):
  /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info moved to /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info

--===============1356970832492759657==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-wcwidth-upgrade-0.9.5-0.9.6.patch"

RnJvbSBlNTEwZmYyMDc0ZWVkNDM2Y2E0ZmNlYWE4MjFjZTVjYWMwM2NhNjRmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAwNTozNjo0NiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtd2N3aWR0aDogdXBncmFkZSAwLjkuNSAtPiAwLjkuNgoKMC45LjYgKjIwMjYtMTItMDMq
CjAuOS41ICoyMDI2LTExLTIxKgotLS0KIC4uLi97cHl0aG9uMy13Y3dpZHRoXzAuOS41LmJiID0+
IHB5dGhvbjMtd2N3aWR0aF8wLjkuNi5iYn0gICAgICB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24ve3B5dGhvbjMtd2N3aWR0aF8wLjkuNS5iYiA9PiBweXRob24zLXdjd2lkdGhfMC45
LjYuYmJ9ICg4OCUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9w
eXRob24zLXdjd2lkdGhfMC45LjUuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMtd2N3aWR0aF8wLjkuNi5iYgpzaW1pbGFyaXR5IGluZGV4IDg4JQpyZW5hbWUgZnJvbSBt
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtd2N3aWR0aF8wLjkuNS5iYgpyZW5h
bWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXdjd2lkdGhfMC45LjYu
YmIKaW5kZXggNTVkMjM3MmE1OS4uYTQ4OWI1OTIzYyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLXdjd2lkdGhfMC45LjUuYmIKKysrIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXdjd2lkdGhfMC45LjYuYmIKQEAgLTQsNyArNCw3
IEBAIEhPTUVQQUdFID0gImh0dHBzOi8vZ2l0aHViLmNvbS9qcXVhc3Qvd2N3aWR0aCIKIExJQ0VO
U0UgPSAiTUlUIgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9YjE1OTc5
YzM5YTI1NDM4OTJmY2E4Y2Q4NmI0YjUyY2IiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI3MTM1
MzRlMmVjYjE2ZTBmYzM5ZjE5ZTBhNWRkYTk5N2RhNzZkMDEwOTUzZTllOGY4MDNlNzk3MWY4YWNj
ZDgwIgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjE3ZWQ3ODA4OTdiOWRjYzk1ZWI3MTMyNDQyNWIy
YmMwNTAwYTZmNGQ0ZjI0NjFkYjZhYzRmZDIxMmRhYTNmM2MiCiAKIGluaGVyaXQgcHlwaSBweXRo
b25fc2V0dXB0b29sc19idWlsZF9tZXRhIHB0ZXN0LXB5dGhvbi1weXRlc3QKIAotLSAKMi40Ny4x
Cgo=

--===============1356970832492759657==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-ptest: FILELIST: added "/usr/lib/python3-wcwidth/ptest/libwcwidth/src/utf8_dfa.c"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth: FILELIST: directory renamed /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info -> /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info, directory renamed /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info/licenses -> /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-wcwidth (sysroot):
  /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info moved to /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info

--===============1356970832492759657==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-wcwidth-changelog.txt"

0.9.6 *2026-12-03*
0.9.5 *2026-11-21*

--===============1356970832492759657==--
