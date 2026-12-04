Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3186.1796407246195662077
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=M7YEIsqD;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=zTYWA0kH;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a242373ac4-fcedb935-d50f-452c-9956-a3f6353b8283-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407245;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=PtehUNNqPnh11TbAU2/UNaId4t91iJBlYcnPxgfm8l4=;
	b=M7YEIsqDXmXQNc8XKfNeyow3wvyqq3nOsEsWnlW40mJecvz/iKiKk63jVS35cW1R
	IIX4yM2lgGzSqFg4W1RCJyHNw4u9VOpclYRdkveLOU3ySVhwy5RJEcEexB7qdYpAAja
	0Da3nTT3P7l6ZmStDpE7+jQbXF882ao6WQtzs5HM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407245;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=PtehUNNqPnh11TbAU2/UNaId4t91iJBlYcnPxgfm8l4=;
	b=zTYWA0kHwd6/ZNTlmXODbY+zqeBXnuRT9Mkr1PIraPuzPnKuQZTr/QXcrSx5a1/U
	j7Q7NnmbWyaxOX02sTKdlOg/C9kC/Cus003IHtEMzuR1pNSxZ8gAk/ucmkT9QQcTNox
	qAXMwfRfVID6Kz5BPueANnOjy1DH9gfiX08qnhFI=
Content-Type: multipart/mixed; boundary="===============5092096116171591672=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-markdown: upgrading to 3.11.4 SUCCEEDED
Message-ID: <010101a242373ac4-fcedb935-d50f-452c-9956-a3f6353b8283-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:45 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252048

--===============5092096116171591672==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-markdown* to *3.11.4* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-markdown-upgrade-3.11.1-3.11.4.patch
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
From e5f7fdfe188ee83a55dea85ed66482a399bf6592 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 14:20:30 +0000
Subject: [PATCH] python3-markdown: upgrade 3.11.1 -> 3.11.4

## [3.11.4] - 2026-11-25
### Fixed
## [3.11.3] - 2026-11-05
### Fixed
## [3.11.2] - 2026-10-19
### Fixed
---
 .../{python3-markdown_3.11.1.bb => python3-markdown_3.11.4.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-markdown_3.11.1.bb => python3-markdown_3.11.4.bb} (79%)

diff --git a/meta/recipes-devtools/python/python3-markdown_3.11.1.bb b/meta/recipes-devtools/python/python3-markdown_3.11.4.bb
similarity index 79%
rename from meta/recipes-devtools/python/python3-markdown_3.11.1.bb
rename to meta/recipes-devtools/python/python3-markdown_3.11.4.bb
index 3611675782..6ff6e79cbe 100644
--- a/meta/recipes-devtools/python/python3-markdown_3.11.1.bb
+++ b/meta/recipes-devtools/python/python3-markdown_3.11.4.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.md;md5=ec58cdf7cfed06a21f7a9362627a5480"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "496f4f80f9ebd3395a04c8ec9595c40bbe8ec19e9c67d21fe071a1643e876606"
+SRC_URI[sha256sum] = "c911a757f33d64a2578bed2d20c57e007b2aedd8a67bceabd593b31143d54ead"
 
 BBCLASSEXTEND = "native nativesdk"
 
-- 
2.47.1


--===============5092096116171591672==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-markdown-upgrade-3.11.1-3.11.4.patch"

RnJvbSBlNWY3ZmRmZTE4OGVlODNhNTVkZWE4NWVkNjY0ODJhMzk5YmY2NTkyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNDoyMDozMCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtbWFya2Rvd246IHVwZ3JhZGUgMy4xMS4xIC0+IDMuMTEuNAoKIyMgWzMuMTEuNF0gLSAy
MDI2LTExLTI1CiMjIyBGaXhlZAojIyBbMy4xMS4zXSAtIDIwMjYtMTEtMDUKIyMjIEZpeGVkCiMj
IFszLjExLjJdIC0gMjAyNi0xMC0xOQojIyMgRml4ZWQKLS0tCiAuLi4ve3B5dGhvbjMtbWFya2Rv
d25fMy4xMS4xLmJiID0+IHB5dGhvbjMtbWFya2Rvd25fMy4xMS40LmJifSAgfCAyICstCiAxIGZp
bGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLW1hcmtkb3duXzMuMTEuMS5iYiA9PiBweXRo
b24zLW1hcmtkb3duXzMuMTEuNC5iYn0gKDc5JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtbWFya2Rvd25fMy4xMS4xLmJiIGIvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLW1hcmtkb3duXzMuMTEuNC5iYgpzaW1pbGFyaXR5IGlu
ZGV4IDc5JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMt
bWFya2Rvd25fMy4xMS4xLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMtbWFya2Rvd25fMy4xMS40LmJiCmluZGV4IDM2MTE2NzU3ODIuLjZmZjZlNzljYmUg
MTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1tYXJrZG93
bl8zLjExLjEuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLW1h
cmtkb3duXzMuMTEuNC5iYgpAQCAtNSw3ICs1LDcgQEAgTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxl
Oi8vTElDRU5TRS5tZDttZDU9ZWM1OGNkZjdjZmVkMDZhMjFmN2E5MzYyNjI3YTU0ODAiCiAKIGlu
aGVyaXQgcHlwaSBweXRob25fc2V0dXB0b29sc19idWlsZF9tZXRhCiAKLVNSQ19VUklbc2hhMjU2
c3VtXSA9ICI0OTZmNGY4MGY5ZWJkMzM5NWEwNGM4ZWM5NTk1YzQwYmJlOGVjMTllOWM2N2QyMWZl
MDcxYTE2NDNlODc2NjA2IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gImM5MTFhNzU3ZjMzZDY0YTI1
NzhiZWQyZDIwYzU3ZTAwN2IyYWVkZDhhNjdiY2VhYmQ1OTNiMzExNDNkNTRlYWQiCiAKIEJCQ0xB
U1NFWFRFTkQgPSAibmF0aXZlIG5hdGl2ZXNkayIKIAotLSAKMi40Ny4xCgo=

--===============5092096116171591672==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-markdown: SRC_URI changed from "https://files.pythonhosted.org/packages/source/m/markdown/markdown-3.11.1.tar.gz" to "https://files.pythonhosted.org/packages/source/m/markdown/markdown-3.11.4.tar.gz"
packages/x86-64-v3-poky-linux/python3-markdown: PKGV changed from 3.11.1 [default] to 3.11.4 [default]
packages/x86-64-v3-poky-linux/python3-markdown: PV changed from "3.11.1" to "3.11.4"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-dbg: PKGV changed from 3.11.1 [default] to 3.11.4 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-dbg: PV changed from "3.11.1" to "3.11.4"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-dev: PKGV changed from 3.11.1 [default] to 3.11.4 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-dev: PV changed from "3.11.1" to "3.11.4"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-doc: PKGV changed from 3.11.1 [default] to 3.11.4 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-doc: PV changed from "3.11.1" to "3.11.4"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-locale: PKGV changed from 3.11.1 [default] to 3.11.4 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-locale: PV changed from "3.11.1" to "3.11.4"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-src: PKGV changed from 3.11.1 [default] to 3.11.4 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-src: PV changed from "3.11.1" to "3.11.4"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-staticdev: PKGV changed from 3.11.1 [default] to 3.11.4 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown-staticdev: PV changed from "3.11.1" to "3.11.4"
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown: FILELIST: directory renamed /usr/lib/python3.15/site-packages/markdown-3.11.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/markdown-3.11.1.dist-info -> /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown: PKGV changed from 3.11.1 [default] to 3.11.4 [default]
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown: PKGSIZE changed from 834673 to 847884 (+2%)
packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown: PV changed from "3.11.1" to "3.11.4"
Changes to packages/x86-64-v3-poky-linux/python3-markdown (sysroot):
  /usr/lib/python3.15/site-packages/markdown-3.11.1.dist-info moved to /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info

--===============5092096116171591672==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-markdown/python3-markdown: FILELIST: directory renamed /usr/lib/python3.15/site-packages/markdown-3.11.1.dist-info -> /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info, directory renamed /usr/lib/python3.15/site-packages/markdown-3.11.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-markdown (sysroot):
  /usr/lib/python3.15/site-packages/markdown-3.11.1.dist-info moved to /usr/lib/python3.15/site-packages/markdown-3.11.4.dist-info

--===============5092096116171591672==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-markdown-changelog.txt"

## [3.11.4] - 2026-11-25
### Fixed
## [3.11.3] - 2026-11-05
### Fixed
## [3.11.2] - 2026-10-19
### Fixed

--===============5092096116171591672==--
