Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24926.1798435349385903358
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 21:22:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=XwU8IUsD;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=QsjdovMn;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2bb19a01c-0b762da8-6a28-4fbf-913a-0b9f77bdc9bc-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798435348;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=6uwnaC8SaTJzgQdMJrwkSRY+zGbY0Amc9zQw//z6J34=;
	b=XwU8IUsD0mygOTHigmRquwdlphH59eJViq3kzLt46mC3UWl4tXmxpWGOJ3OB0GGQ
	xwX6e0BLEF9bmn8UOBQQN8H/ugpwFC3vDwvjVOg5L0A9MMrYtDkYqohtdjjuxozehRe
	vkWAS7yBHsnMZlGJeZUEeiHlAURDn5d2fuF+girE=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798435348;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=6uwnaC8SaTJzgQdMJrwkSRY+zGbY0Amc9zQw//z6J34=;
	b=QsjdovMna4zuVYGm4+CqSBSFWWQtNMuk/t4Z8T06tD1GH4Ze0uaKfiAFo7D99eTf
	fhA+fnpR8RxY4BoMGRWK7qV2yndACI3s4VjSrbYGfaBCfRh2dMDtwTKvY96CCJ5lBRu
	4O8FZuInB7NboAYuB7kanM4nrASOTFRte43z6n/c=
Content-Type: multipart/mixed; boundary="===============2697558031959619307=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-webcolors: upgrading to 26.12.0 SUCCEEDED
Message-ID: <010101a2bb19a01c-0b762da8-6a28-4fbf-913a-0b9f77bdc9bc-000000@us-west-2.amazonses.com>
Date: Mon, 28 Dec 2026 05:22:28 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.28-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 05:22:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253729

--===============2697558031959619307==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-webcolors* to *26.12.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-webcolors-upgrade-25.10.0-26.12.0.patch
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
From e83dade346cce626ec0978b494ad928df5d44ccd Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Mon, 28 Dec 2026 05:15:53 +0000
Subject: [PATCH] python3-webcolors: upgrade 25.10.0 -> 26.12.0

Version 26.12.0
~~~~~~~~~~~~~~~

Released December 2026
  named grays of CSS 3 now normalize to the ``gray`` spelling. This affects the
---
 ...ython3-webcolors_25.10.0.bb => python3-webcolors_26.12.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-webcolors_25.10.0.bb => python3-webcolors_26.12.0.bb} (80%)

diff --git a/meta/recipes-devtools/python/python3-webcolors_25.10.0.bb b/meta/recipes-devtools/python/python3-webcolors_26.12.0.bb
similarity index 80%
rename from meta/recipes-devtools/python/python3-webcolors_25.10.0.bb
rename to meta/recipes-devtools/python/python3-webcolors_26.12.0.bb
index 8e4f264d04..f17bd8ded7 100644
--- a/meta/recipes-devtools/python/python3-webcolors_25.10.0.bb
+++ b/meta/recipes-devtools/python/python3-webcolors_26.12.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/webcolors/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=cbaebec43b7d199c7fd8f5411b3b0448"
 
-SRC_URI[sha256sum] = "62abae86504f66d0f6364c2a8520de4a0c47b80c03fc3a5f1815fedbef7c19bf"
+SRC_URI[sha256sum] = "eae3e939bd63ad0416a3e10b862fe8a925a2e02feff9ff7be29f593597c9c050"
 
 inherit pypi python_pdm ptest-python-pytest
 
-- 
2.47.1


--===============2697558031959619307==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-webcolors: PV changed from "25.10.0" to "26.12.0"
packages/x86-64-v3-poky-linux/python3-webcolors: PKGV changed from 25.10.0 [default] to 26.12.0 [default]
packages/x86-64-v3-poky-linux/python3-webcolors: SRC_URI changed from "https://files.pythonhosted.org/packages/source/w/webcolors/webcolors-25.10.0.tar.gz" to "https://files.pythonhosted.org/packages/source/w/webcolors/webcolors-26.12.0.tar.gz"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-dbg: PV changed from "25.10.0" to "26.12.0"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-dbg: PKGV changed from 25.10.0 [default] to 26.12.0 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-dev: PV changed from "25.10.0" to "26.12.0"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-dev: PKGV changed from 25.10.0 [default] to 26.12.0 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-doc: PV changed from "25.10.0" to "26.12.0"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-doc: PKGV changed from 25.10.0 [default] to 26.12.0 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-locale: PV changed from "25.10.0" to "26.12.0"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-locale: PKGV changed from 25.10.0 [default] to 26.12.0 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-ptest: PV changed from "25.10.0" to "26.12.0"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-ptest: PKGSIZE changed from 37693 to 46215 (+23%)
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-ptest: PKGV changed from 25.10.0 [default] to 26.12.0 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-src: PV changed from "25.10.0" to "26.12.0"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-src: PKGV changed from 25.10.0 [default] to 26.12.0 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-staticdev: PV changed from "25.10.0" to "26.12.0"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-staticdev: PKGV changed from 25.10.0 [default] to 26.12.0 [default]
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: PV changed from "25.10.0" to "26.12.0"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: FILELIST: directory renamed /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info -> /usr/lib/python3.15/site-packages/webcolors-26.12.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/webcolors-26.12.0.dist-info/licenses, added "/usr/lib/python3.15/site-packages/webcolors/py.typed"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: PKGSIZE changed from 90656 to 100109 (+10%)
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: PKGV changed from 25.10.0 [default] to 26.12.0 [default]
Changes to packages/x86-64-v3-poky-linux/python3-webcolors (sysroot):
  /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info moved to /usr/lib/python3.15/site-packages/webcolors-26.12.0.dist-info
  /usr/lib/python3.15/site-packages/webcolors/py.typed was added

--===============2697558031959619307==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors-ptest: PKGSIZE changed from 37693 to 46215 (+23%)
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: FILELIST: directory renamed /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info -> /usr/lib/python3.15/site-packages/webcolors-26.12.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/webcolors-26.12.0.dist-info/licenses, added "/usr/lib/python3.15/site-packages/webcolors/py.typed"
packages/x86-64-v3-poky-linux/python3-webcolors/python3-webcolors: PKGSIZE changed from 90656 to 100109 (+10%)
Changes to packages/x86-64-v3-poky-linux/python3-webcolors (sysroot):
  /usr/lib/python3.15/site-packages/webcolors-25.10.0.dist-info moved to /usr/lib/python3.15/site-packages/webcolors-26.12.0.dist-info
  /usr/lib/python3.15/site-packages/webcolors/py.typed was added

--===============2697558031959619307==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-webcolors-changelog.txt"

Version 26.12.0
~~~~~~~~~~~~~~~

Released December 2026
  named grays of CSS 3 now normalize to the ``gray`` spelling. This affects the

--===============2697558031959619307==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-webcolors-upgrade-25.10.0-26.12.0.patch"

RnJvbSBlODNkYWRlMzQ2Y2NlNjI2ZWMwOTc4YjQ5NGFkOTI4ZGY1ZDQ0Y2NkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IE1vbiwgMjggRGVjIDIwMjYgMDU6MTU6NTMgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXdlYmNvbG9yczogdXBncmFkZSAyNS4xMC4wIC0+IDI2LjEyLjAKClZlcnNpb24gMjYu
MTIuMAp+fn5+fn5+fn5+fn5+fn4KClJlbGVhc2VkIERlY2VtYmVyIDIwMjYKICBuYW1lZCBncmF5
cyBvZiBDU1MgMyBub3cgbm9ybWFsaXplIHRvIHRoZSBgYGdyYXlgYCBzcGVsbGluZy4gVGhpcyBh
ZmZlY3RzIHRoZQotLS0KIC4uLnl0aG9uMy13ZWJjb2xvcnNfMjUuMTAuMC5iYiA9PiBweXRob24z
LXdlYmNvbG9yc18yNi4xMi4wLmJifSB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
e3B5dGhvbjMtd2ViY29sb3JzXzI1LjEwLjAuYmIgPT4gcHl0aG9uMy13ZWJjb2xvcnNfMjYuMTIu
MC5iYn0gKDgwJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMtd2ViY29sb3JzXzI1LjEwLjAuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMtd2ViY29sb3JzXzI2LjEyLjAuYmIKc2ltaWxhcml0eSBpbmRleCA4MCUKcmVuYW1l
IGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXdlYmNvbG9yc18yNS4x
MC4wLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtd2Vi
Y29sb3JzXzI2LjEyLjAuYmIKaW5kZXggOGU0ZjI2NGQwNC4uZjE3YmQ4ZGVkNyAxMDA2NDQKLS0t
IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXdlYmNvbG9yc18yNS4xMC4w
LmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy13ZWJjb2xvcnNf
MjYuMTIuMC5iYgpAQCAtMyw3ICszLDcgQEAgSE9NRVBBR0UgPSAiaHR0cHM6Ly9weXBpLm9yZy9w
cm9qZWN0L3dlYmNvbG9ycy8iCiBMSUNFTlNFID0gIkJTRC0zLUNsYXVzZSIKIExJQ19GSUxFU19D
SEtTVU0gPSAiZmlsZTovL0xJQ0VOU0U7bWQ1PWNiYWViZWM0M2I3ZDE5OWM3ZmQ4ZjU0MTFiM2Iw
NDQ4IgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiNjJhYmFlODY1MDRmNjZkMGY2MzY0YzJhODUy
MGRlNGEwYzQ3YjgwYzAzZmMzYTVmMTgxNWZlZGJlZjdjMTliZiIKK1NSQ19VUklbc2hhMjU2c3Vt
XSA9ICJlYWUzZTkzOWJkNjNhZDA0MTZhM2UxMGI4NjJmZThhOTI1YTJlMDJmZWZmOWZmN2JlMjlm
NTkzNTk3YzljMDUwIgogCiBpbmhlcml0IHB5cGkgcHl0aG9uX3BkbSBwdGVzdC1weXRob24tcHl0
ZXN0CiAKLS0gCjIuNDcuMQoK

--===============2697558031959619307==--
