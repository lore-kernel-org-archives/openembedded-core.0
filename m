Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3180.1796407240758589123
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=meBJx8G9;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=yw+EmR4p;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a242374998-a03e7299-1962-4592-be62-0dff64f067a8-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407249;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=4viAI7upF8sQth2aJmDwICJf7foz53IZJiCVyx8DwCg=;
	b=meBJx8G9Cqx1+yxO8hUva45hbMmoL0VtTvZkke+1W2XuDbtzH4hVQtpZixN3lG0w
	bmgRX0TKH9sUASLaZazqmioocUpFx0Xc8Pcwnot/6jfbEFPxtsnM/qg0FfODhUO2Evx
	nDL2xU1nl7xStbZjuJjoGSvuljIhp0IghKfNmv0Q=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407249;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=4viAI7upF8sQth2aJmDwICJf7foz53IZJiCVyx8DwCg=;
	b=yw+EmR4pO53/zMoxKQfxtVjL9WPQvJP5EGvM2SRxWFWmv7SvKw2ViOlw8kxsROlN
	PgYupZ/MYjgFnpaH0LGpLED7BnlCfgzrWZazKB/HwSjk1t1PlQ5fAKLIrX4sqn3SE5g
	5goBsbVA5la6xBPFhNG+/f03XX/PirSxG3NzicJc=
Content-Type: multipart/mixed; boundary="===============7658170788419827196=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-wcwidth: upgrading to 0.9.6 SUCCEEDED
Message-ID: <010101a242374998-a03e7299-1962-4592-be62-0dff64f067a8-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:49 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252061

--===============7658170788419827196==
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
From b7ae505e5fd5677a684b87c7082e106bc440e2d0 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:05:15 +0000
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


--===============7658170788419827196==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-wcwidth-changelog.txt"

0.9.6 *2026-12-03*
0.9.5 *2026-11-21*

--===============7658170788419827196==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-wcwidth-upgrade-0.9.5-0.9.6.patch"

RnJvbSBiN2FlNTA1ZTVmZDU2NzdhNjg0Yjg3YzcwODJlMTA2YmM0NDBlMmQwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNTowNToxNSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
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

--===============7658170788419827196==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-wcwidth: SRC_URI changed from "https://files.pythonhosted.org/packages/source/w/wcwidth/wcwidth-0.9.5.tar.gz" to "https://files.pythonhosted.org/packages/source/w/wcwidth/wcwidth-0.9.6.tar.gz"
packages/x86-64-v3-poky-linux/python3-wcwidth: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-dbg: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-dbg: PKGSIZE changed from 1661200 to 1665736 (+0%)
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-dbg: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-dev: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-dev: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-doc: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-doc: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-locale: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-locale: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-ptest: FILELIST: added "/usr/lib/python3-wcwidth/ptest/libwcwidth/src/utf8_dfa.c"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-ptest: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-ptest: PKGSIZE changed from 4306227 to 4327827 (+1%)
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-ptest: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-src: FILELIST: directory renamed /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/tables -> /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/tables, directory renamed /usr/src/debug/python3-wcwidth/0.9.5/wcwidth -> /usr/src/debug/python3-wcwidth/0.9.6/wcwidth, directory renamed /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/include/wcwidth -> /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/include/wcwidth, removed "/usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/width.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/wcstwidth.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/wcswidth.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/sgr.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/escape.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/clip.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/grapheme.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/utf8.c /usr/src/debug/python3-
 wcwidth/0.9.5/libwcwidth/src/align.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/wcwidth.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/text_sizing.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/linebreak.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/bisearch.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/textwrap.c /usr/src/debug/python3-wcwidth/0.9.5/libwcwidth/src/terminal_override.c", added "/usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/width.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/wcstwidth.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/wcswidth.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/utf8_dfa.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/escape.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/sgr.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/clip.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/grapheme.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/utf8.c /usr/src/de
 bug/python3-wcwidth/0.9.6/libwcwidth/src/align.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/wcwidth.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/text_sizing.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/linebreak.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/bisearch.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/textwrap.c /usr/src/debug/python3-wcwidth/0.9.6/libwcwidth/src/terminal_override.c"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-src: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-src: PKGSIZE changed from 3911116 to 3921601 (+0%)
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-src: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-staticdev: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-staticdev: PV changed from "0.9.5" to "0.9.6"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth: FILELIST: directory renamed /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info/licenses -> /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info -> /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth: PKGV changed from 0.9.5 [default] to 0.9.6 [default]
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth: PKGSIZE changed from 5614678 to 5616767 (+0%)
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth: PV changed from "0.9.5" to "0.9.6"
Changes to packages/x86-64-v3-poky-linux/python3-wcwidth (sysroot):
  /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info moved to /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info

--===============7658170788419827196==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth-ptest: FILELIST: added "/usr/lib/python3-wcwidth/ptest/libwcwidth/src/utf8_dfa.c"
packages/x86-64-v3-poky-linux/python3-wcwidth/python3-wcwidth: FILELIST: directory renamed /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info -> /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info, directory renamed /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info/licenses -> /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-wcwidth (sysroot):
  /usr/lib/python3.15/site-packages/wcwidth-0.9.5.dist-info moved to /usr/lib/python3.15/site-packages/wcwidth-0.9.6.dist-info

--===============7658170788419827196==--
