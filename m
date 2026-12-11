Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6475.1796970920451337653
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 22:35:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=E/U/JGkK;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=QBXWlZSM;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a263d0372a-f43b7c69-862b-449f-ae17-37298f9e2426-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796970919;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=wK2edF4bqa+a/1NMxGaP80xohAVdOcR/+Mwj/cZhg1s=;
	b=E/U/JGkKrbQpYqDgIq4f1YEjG8LP+mbrwZqiHMp5e7BjCmz61QVmlq3BWDWgSGng
	v9kF+MHUUZ+L9LalN6aM3ZnOfdnR9MzZZxEBgwsYxOD6hmkHR+0xiJb06DbpmgZIbMo
	xSNfM7pF+quUiPvCggAYH6TOap0/S795LvhPBRKo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796970919;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=wK2edF4bqa+a/1NMxGaP80xohAVdOcR/+Mwj/cZhg1s=;
	b=QBXWlZSMkH1XNCgFyqa+/MhT1hj+cBxhbnuONT6tFPhjaB8CKrm/F7Dg9+HWrSkl
	EQ+zzmgvTtp+ydY4763OWsLlYlu3dSo87x5r5WSsuGYGTbNOy/H0/2+jzGQne4YGCPi
	eFWCoDPkNNw6huhEn2atlwtn7ZQW0p3CX+MlwUEc=
Content-Type: multipart/mixed; boundary="===============2635950778866086171=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pip: upgrading to 26.3.1 SUCCEEDED
Message-ID: <010101a263d0372a-f43b7c69-862b-449f-ae17-37298f9e2426-000000@us-west-2.amazonses.com>
Date: Fri, 11 Dec 2026 06:35:19 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:35:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252591

--===============2635950778866086171==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pip* to *26.3.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pip-upgrade-26.3-26.3.1.patch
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
From 7cea69a2e3a864045c874045bafe4973486a136e Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 11 Dec 2026 05:44:33 +0000
Subject: [PATCH] python3-pip: upgrade 26.3 -> 26.3.1

26.3.1 (2026-12-10)
===================

Bug Fixes
---------

- Fix wheel installation when Python uses the ``distutils`` install scheme.
- Fix an import error on no-op installs with legacy ``.egg-info`` metadata.
  (`#14483 < >`_)
---
 .../python/python3-pip/no_shebang_mangling.patch                | 2 +-
 .../python/{python3-pip_26.3.bb => python3-pip_26.3.1.bb}       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-devtools/python/{python3-pip_26.3.bb => python3-pip_26.3.1.bb} (97%)

diff --git a/meta/recipes-devtools/python/python3-pip/no_shebang_mangling.patch b/meta/recipes-devtools/python/python3-pip/no_shebang_mangling.patch
index 998d8a73cf..a9bd49cb17 100644
--- a/meta/recipes-devtools/python/python3-pip/no_shebang_mangling.patch
+++ b/meta/recipes-devtools/python/python3-pip/no_shebang_mangling.patch
@@ -1,4 +1,4 @@
-From 717c440db8787fda9fb2abf207fe894e291ce0f0 Mon Sep 17 00:00:00 2001
+From d19b9df9d2b00192aaa0d878059da637a31b56c5 Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Wed, 23 Feb 2022 12:27:06 +0000
 Subject: [PATCH] python3-pip: Don't change shebang
diff --git a/meta/recipes-devtools/python/python3-pip_26.3.bb b/meta/recipes-devtools/python/python3-pip_26.3.1.bb
similarity index 97%
rename from meta/recipes-devtools/python/python3-pip_26.3.bb
rename to meta/recipes-devtools/python/python3-pip_26.3.1.bb
index a6ce6a1fbc..b8927f6386 100644
--- a/meta/recipes-devtools/python/python3-pip_26.3.bb
+++ b/meta/recipes-devtools/python/python3-pip_26.3.1.bb
@@ -26,7 +26,7 @@ inherit pypi python_flit_core
 
 SRC_URI += "file://no_shebang_mangling.patch"
 
-SRC_URI[sha256sum] = "6c36ae7da8695be67e3cd9f7d87919667ced53f57ce2ede75d89b5912ed2bc4c"
+SRC_URI[sha256sum] = "ee241985dd691cdaad474d27452e5014a546fb24b174c8b6419f8b77792c6a79"
 
 CVE_PRODUCT = "pypa:pip"
 
-- 
2.47.1


--===============2635950778866086171==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pip-upgrade-26.3-26.3.1.patch"

RnJvbSA3Y2VhNjlhMmUzYTg2NDA0NWM4NzQwNDViYWZlNDk3MzQ4NmExMzZlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTEgRGVjIDIwMjYgMDU6NDQ6MzMgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXBpcDogdXBncmFkZSAyNi4zIC0+IDI2LjMuMQoKMjYuMy4xICgyMDI2LTEyLTEwKQo9
PT09PT09PT09PT09PT09PT09CgpCdWcgRml4ZXMKLS0tLS0tLS0tCgotIEZpeCB3aGVlbCBpbnN0
YWxsYXRpb24gd2hlbiBQeXRob24gdXNlcyB0aGUgYGBkaXN0dXRpbHNgYCBpbnN0YWxsIHNjaGVt
ZS4KLSBGaXggYW4gaW1wb3J0IGVycm9yIG9uIG5vLW9wIGluc3RhbGxzIHdpdGggbGVnYWN5IGBg
LmVnZy1pbmZvYGAgbWV0YWRhdGEuCiAgKGAjMTQ0ODMgPCA+YF8pCi0tLQogLi4uL3B5dGhvbi9w
eXRob24zLXBpcC9ub19zaGViYW5nX21hbmdsaW5nLnBhdGNoICAgICAgICAgICAgICAgIHwgMiAr
LQogLi4uL3B5dGhvbi97cHl0aG9uMy1waXBfMjYuMy5iYiA9PiBweXRob24zLXBpcF8yNi4zLjEu
YmJ9ICAgICAgIHwgMiArLQogMiBmaWxlcyBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVs
ZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy1w
aXBfMjYuMy5iYiA9PiBweXRob24zLXBpcF8yNi4zLjEuYmJ9ICg5NyUpCgpkaWZmIC0tZ2l0IGEv
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXBpcC9ub19zaGViYW5nX21hbmds
aW5nLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXBpcC9ub19z
aGViYW5nX21hbmdsaW5nLnBhdGNoCmluZGV4IDk5OGQ4YTczY2YuLmE5YmQ0OWNiMTcgMTAwNjQ0
Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1waXAvbm9fc2hlYmFu
Z19tYW5nbGluZy5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhv
bjMtcGlwL25vX3NoZWJhbmdfbWFuZ2xpbmcucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDcx
N2M0NDBkYjg3ODdmZGE5ZmIyYWJmMjA3ZmU4OTRlMjkxY2UwZjAgTW9uIFNlcCAxNyAwMDowMDow
MCAyMDAxCitGcm9tIGQxOWI5ZGY5ZDJiMDAxOTJhYWEwZDg3ODA1OWRhNjM3YTMxYjU2YzUgTW9u
IFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBSaWNoYXJkIFB1cmRpZSA8cmljaGFyZC5wdXJk
aWVAbGludXhmb3VuZGF0aW9uLm9yZz4KIERhdGU6IFdlZCwgMjMgRmViIDIwMjIgMTI6Mjc6MDYg
KzAwMDAKIFN1YmplY3Q6IFtQQVRDSF0gcHl0aG9uMy1waXA6IERvbid0IGNoYW5nZSBzaGViYW5n
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcGlwXzI2
LjMuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcGlwXzI2LjMuMS5i
YgpzaW1pbGFyaXR5IGluZGV4IDk3JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMv
cHl0aG9uL3B5dGhvbjMtcGlwXzI2LjMuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy1waXBfMjYuMy4xLmJiCmluZGV4IGE2Y2U2YTFmYmMuLmI4OTI3ZjYz
ODYgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1waXBf
MjYuMy5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcGlwXzI2
LjMuMS5iYgpAQCAtMjYsNyArMjYsNyBAQCBpbmhlcml0IHB5cGkgcHl0aG9uX2ZsaXRfY29yZQog
CiBTUkNfVVJJICs9ICJmaWxlOi8vbm9fc2hlYmFuZ19tYW5nbGluZy5wYXRjaCIKIAotU1JDX1VS
SVtzaGEyNTZzdW1dID0gIjZjMzZhZTdkYTg2OTViZTY3ZTNjZDlmN2Q4NzkxOTY2N2NlZDUzZjU3
Y2UyZWRlNzVkODliNTkxMmVkMmJjNGMiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiZWUyNDE5ODVk
ZDY5MWNkYWFkNDc0ZDI3NDUyZTUwMTRhNTQ2ZmIyNGIxNzRjOGI2NDE5ZjhiNzc3OTJjNmE3OSIK
IAogQ1ZFX1BST0RVQ1QgPSAicHlwYTpwaXAiCiAKLS0gCjIuNDcuMQoK

--===============2635950778866086171==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pip-changelog.txt"

26.3.1 (2026-12-10)
===================

Bug Fixes
---------

- Fix wheel installation when Python uses the ``distutils`` install scheme.
- Fix an import error on no-op installs with legacy ``.egg-info`` metadata.
  (`#14483 < >`_)

--===============2635950778866086171==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pip: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/pip/pip-26.3.tar.gz file://no_shebang_mangling.patch" to "https://files.pythonhosted.org/packages/source/p/pip/pip-26.3.1.tar.gz file://no_shebang_mangling.patch"
packages/x86-64-v3-poky-linux/python3-pip: PKGV changed from 26.3 [default] to 26.3.1 [default]
packages/x86-64-v3-poky-linux/python3-pip: PV changed from "26.3" to "26.3.1"
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-dbg: PKGV changed from 26.3 [default] to 26.3.1 [default]
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-dbg: PV changed from "26.3" to "26.3.1"
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-dev: PKGV changed from 26.3 [default] to 26.3.1 [default]
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-dev: PV changed from "26.3" to "26.3.1"
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-doc: PKGV changed from 26.3 [default] to 26.3.1 [default]
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-doc: PV changed from "26.3" to "26.3.1"
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-locale: PKGV changed from 26.3 [default] to 26.3.1 [default]
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-locale: PV changed from "26.3" to "26.3.1"
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-src: PKGV changed from 26.3 [default] to 26.3.1 [default]
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-src: PV changed from "26.3" to "26.3.1"
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-staticdev: PKGV changed from 26.3 [default] to 26.3.1 [default]
packages/x86-64-v3-poky-linux/python3-pip/python3-pip-staticdev: PV changed from "26.3" to "26.3.1"
packages/x86-64-v3-poky-linux/python3-pip/python3-pip: PKGSIZE changed from 11959825 to 11960414 (+0%)
packages/x86-64-v3-poky-linux/python3-pip/python3-pip: PKGV changed from 26.3 [default] to 26.3.1 [default]
packages/x86-64-v3-poky-linux/python3-pip/python3-pip: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/urllib3 -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/urllib3, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pyproject_hooks -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pygments, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/idna -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/idna, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/cachecontrol -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/di
 stlib, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pkg_resources -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/requests, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/packaging -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/packaging, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pygments -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pyproject_hooks, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/rich -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/certifi, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/platformdirs -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vend
 or/rich, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/resolvelib -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distro, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/truststore -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/truststore, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/certifi -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/resolvelib, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pkg_resources, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/pip-26.
 3.dist-info/licenses/src/pip/_vendor/msgpack -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/msgpack, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distlib -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/cachecontrol, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distro -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli_w, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/requests -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/platformdirs, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli_w -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli
packages/x86-64-v3-poky-linux/python3-pip/python3-pip: PV changed from "26.3" to "26.3.1"
Changes to packages/x86-64-v3-poky-linux/python3-pip (sysroot):
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/entry_points.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/AUTHORS.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/cachecontrol was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/cachecontrol/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/certifi was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/certifi/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distlib was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distlib/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distro was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distro/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/idna was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/idna/LICENSE.md was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/msgpack was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/msgpack/COPYING was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/packaging was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/packaging/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/packaging/LICENSE.APACHE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/packaging/LICENSE.BSD was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pkg_resources was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pkg_resources/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/platformdirs was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/platformdirs/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pygments was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pygments/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pyproject_hooks was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pyproject_hooks/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/requests was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/requests/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/resolvelib was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/resolvelib/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/rich was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/rich/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli_w was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli_w/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/truststore was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/truststore/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/urllib3 was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/urllib3/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/entry_points.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/AUTHORS.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/cachecontrol was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/cachecontrol/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/certifi was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/certifi/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distlib was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distlib/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distro was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distro/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/idna was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/idna/LICENSE.md was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/msgpack was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/msgpack/COPYING was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/packaging was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/packaging/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/packaging/LICENSE.APACHE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/packaging/LICENSE.BSD was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pkg_resources was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pkg_resources/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/platformdirs was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/platformdirs/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pygments was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pygments/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pyproject_hooks was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pyproject_hooks/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/requests was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/requests/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/resolvelib was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/resolvelib/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/rich was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/rich/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli_w was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli_w/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/truststore was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/truststore/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/urllib3 was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/urllib3/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/WHEEL was removed

--===============2635950778866086171==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pip/python3-pip: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/platformdirs -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli_w -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distro, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/cachecontrol -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/cachecontrol, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/truststore -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli_w, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/packaging -> /usr/lib/python3.15/site-
 packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/packaging, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/certifi -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/platformdirs, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/urllib3 -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distlib, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distro -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/truststore, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pkg_resources -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pyproject_hooks, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/msgpack -> /usr/lib/python3.15
 /site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/msgpack, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distlib -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/urllib3, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/requests -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pygments, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/rich, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dis
 t-info/licenses/src/pip/_vendor/idna -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/idna, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/resolvelib -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/requests, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pyproject_hooks -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/certifi, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pygments -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pkg_resources, directory renamed /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/rich -> /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/resolvelib
Changes to packages/x86-64-v3-poky-linux/python3-pip (sysroot):
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/entry_points.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/AUTHORS.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/cachecontrol was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/cachecontrol/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/certifi was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/certifi/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distlib was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distlib/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distro was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/distro/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/idna was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/idna/LICENSE.md was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/msgpack was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/msgpack/COPYING was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/packaging was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/packaging/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/packaging/LICENSE.APACHE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/packaging/LICENSE.BSD was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pkg_resources was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pkg_resources/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/platformdirs was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/platformdirs/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pygments was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pygments/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pyproject_hooks was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/pyproject_hooks/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/requests was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/requests/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/resolvelib was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/resolvelib/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/rich was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/rich/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli_w was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/tomli_w/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/truststore was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/truststore/LICENSE was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/urllib3 was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/licenses/src/pip/_vendor/urllib3/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/pip-26.3.1.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/entry_points.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/AUTHORS.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/cachecontrol was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/cachecontrol/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/certifi was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/certifi/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distlib was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distlib/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distro was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/distro/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/idna was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/idna/LICENSE.md was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/msgpack was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/msgpack/COPYING was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/packaging was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/packaging/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/packaging/LICENSE.APACHE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/packaging/LICENSE.BSD was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pkg_resources was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pkg_resources/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/platformdirs was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/platformdirs/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pygments was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pygments/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pyproject_hooks was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/pyproject_hooks/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/requests was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/requests/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/resolvelib was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/resolvelib/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/rich was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/rich/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli_w was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/tomli_w/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/truststore was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/truststore/LICENSE was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/urllib3 was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/licenses/src/pip/_vendor/urllib3/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/pip-26.3.dist-info/WHEEL was removed

--===============2635950778866086171==--
