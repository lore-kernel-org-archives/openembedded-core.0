Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5353.1797574408240328990
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 22:13:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=bZsHQixu;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=xIN+7csg;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a287c8b4d2-f6cff4ee-fc80-486d-968e-08e1c6859547-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797574407;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=TJGIPiiCU/96E1EAyexuw8+ch8DPnJcBh4rbzKWfoJk=;
	b=bZsHQixufwBIpiFV8bbq91SBIcfkJlesgdY+ipuTRgWofeziQII9cSce324ORRlj
	OtSX5vjC4YQlh72YE+mYiUySQgxnUF6a4xdTQFXm9Es6ClagRqK9fDWXR00dMDxeO59
	nt2Eq/hl5GI2Z7Ueh0eBB8rVhvoR+OBZO3CwGMmc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797574407;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=TJGIPiiCU/96E1EAyexuw8+ch8DPnJcBh4rbzKWfoJk=;
	b=xIN+7csg/o71q7WTPaTDVYIHLTlf0BLSghN/oTavUz5OXS0JGQB5fZ+c6FRhKmil
	I/vpV5gIb2LGLuujNcXZwO++OwBTok3KZuWBJbrxKEwZ60vZIgMyZpfykwsJnhyzLqB
	t0zHM1xvXO8VO6/3+6xEKcBEDWyiDP+hpo6n2Qs4=
Content-Type: multipart/mixed; boundary="===============2934660197306914331=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-docutils: upgrading to 0.23.2 SUCCEEDED
Message-ID: <010101a287c8b4d2-f6cff4ee-fc80-486d-968e-08e1c6859547-000000@us-west-2.amazonses.com>
Date: Fri, 18 Dec 2026 06:13:27 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.18-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 06:13:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253252

--===============2934660197306914331==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-docutils* to *0.23.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-docutils-upgrade-0.23.1-0.23.2.patch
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
From b466ac3b6c16da9334c0e63274d9850ead095c45 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 18 Dec 2026 05:51:21 +0000
Subject: [PATCH] python3-docutils: upgrade 0.23.1 -> 0.23.2

:Date: $Date: 2026-12-17 22:10:20 +0100 (Do, 17. Dez 2026) $
:Revision: $Revision: 10425 $
Release 0.23.2 (2026-12-17)
===========================

  - The "include" directive now checks the "file_insertion_enabled"
    setting before importing a custom parser module.
    Fixes vulnerability reported by William Woodruf.

  - Encode fallback URI if an image is inserted as <video>.
    Fixes vulnerability reported by Whitefield Chartier.
---
 .../0001-pyproject.toml-allow-building-with-flit_core-4.patch   | 2 +-
 .../{python3-docutils_0.23.1.bb => python3-docutils_0.23.2.bb}  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-devtools/python/{python3-docutils_0.23.1.bb => python3-docutils_0.23.2.bb} (86%)

diff --git a/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
index 8647a4e2b4..faf112e2fa 100644
--- a/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
+++ b/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -1,4 +1,4 @@
-From 52165d4db56fb0a662ca351bd13061c9fb86dcba Mon Sep 17 00:00:00 2001
+From 0be923fd2b2521f04444240621f04db1c23a36b5 Mon Sep 17 00:00:00 2001
 From: Tim Orling <tim.orling@konsulko.com>
 Date: Fri, 4 Dec 2026 13:58:22 +0000
 Subject: [PATCH] pyproject.toml: allow building with flit_core 4
diff --git a/meta/recipes-devtools/python/python3-docutils_0.23.1.bb b/meta/recipes-devtools/python/python3-docutils_0.23.2.bb
similarity index 86%
rename from meta/recipes-devtools/python/python3-docutils_0.23.1.bb
rename to meta/recipes-devtools/python/python3-docutils_0.23.2.bb
index 0678dbf617..838f62b344 100644
--- a/meta/recipes-devtools/python/python3-docutils_0.23.1.bb
+++ b/meta/recipes-devtools/python/python3-docutils_0.23.2.bb
@@ -5,7 +5,7 @@ LICENSE = "BSD-2-Clause AND CC0-1.0 AND GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING.rst;md5=ce467b04b35c7ac3429b6908fc8b318e"
 
 SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
-SRC_URI[sha256sum] = "8a83ac8810e41228b6f20e96a183abd2460a1757f78e2603e3d4b31fe7d29622"
+SRC_URI[sha256sum] = "fec9e0c783ddf63dd47727924e28382f5ba2ceae089eb68f150781cd8c4a8bee"
 
 inherit pypi python_flit_core
 
-- 
2.47.1


--===============2934660197306914331==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-docutils-changelog.txt"

:Date: $Date: 2026-12-17 22:10:20 +0100 (Do, 17. Dez 2026) $
:Revision: $Revision: 10425 $
Release 0.23.2 (2026-12-17)
===========================

  - The "include" directive now checks the "file_insertion_enabled"
    setting before importing a custom parser module.
    Fixes vulnerability reported by William Woodruf.

  - Encode fallback URI if an image is inserted as <video>.
    Fixes vulnerability reported by Whitefield Chartier.

--===============2934660197306914331==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: FILELIST: directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.2.dist-info/licenses/licenses, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info -> /usr/lib/python3.15/site-packages/docutils-0.23.2.dist-info, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.2.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-docutils (sysroot):
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info moved to /usr/lib/python3.15/site-packages/docutils-0.23.2.dist-info

--===============2934660197306914331==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-docutils-upgrade-0.23.1-0.23.2.patch"

RnJvbSBiNDY2YWMzYjZjMTZkYTkzMzRjMGU2MzI3NGQ5ODUwZWFkMDk1YzQ1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTggRGVjIDIwMjYgMDU6NTE6MjEgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLWRvY3V0aWxzOiB1cGdyYWRlIDAuMjMuMSAtPiAwLjIzLjIKCjpEYXRlOiAkRGF0ZTog
MjAyNi0xMi0xNyAyMjoxMDoyMCArMDEwMCAoRG8sIDE3LiBEZXogMjAyNikgJAo6UmV2aXNpb246
ICRSZXZpc2lvbjogMTA0MjUgJApSZWxlYXNlIDAuMjMuMiAoMjAyNi0xMi0xNykKPT09PT09PT09
PT09PT09PT09PT09PT09PT09CgogIC0gVGhlICJpbmNsdWRlIiBkaXJlY3RpdmUgbm93IGNoZWNr
cyB0aGUgImZpbGVfaW5zZXJ0aW9uX2VuYWJsZWQiCiAgICBzZXR0aW5nIGJlZm9yZSBpbXBvcnRp
bmcgYSBjdXN0b20gcGFyc2VyIG1vZHVsZS4KICAgIEZpeGVzIHZ1bG5lcmFiaWxpdHkgcmVwb3J0
ZWQgYnkgV2lsbGlhbSBXb29kcnVmLgoKICAtIEVuY29kZSBmYWxsYmFjayBVUkkgaWYgYW4gaW1h
Z2UgaXMgaW5zZXJ0ZWQgYXMgPHZpZGVvPi4KICAgIEZpeGVzIHZ1bG5lcmFiaWxpdHkgcmVwb3J0
ZWQgYnkgV2hpdGVmaWVsZCBDaGFydGllci4KLS0tCiAuLi4vMDAwMS1weXByb2plY3QudG9tbC1h
bGxvdy1idWlsZGluZy13aXRoLWZsaXRfY29yZS00LnBhdGNoICAgfCAyICstCiAuLi4ve3B5dGhv
bjMtZG9jdXRpbHNfMC4yMy4xLmJiID0+IHB5dGhvbjMtZG9jdXRpbHNfMC4yMy4yLmJifSAgfCAy
ICstCiAyIGZpbGVzIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKIHJl
bmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLWRvY3V0aWxzXzAuMjMu
MS5iYiA9PiBweXRob24zLWRvY3V0aWxzXzAuMjMuMi5iYn0gKDg2JSkKCmRpZmYgLS1naXQgYS9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtZG9jdXRpbHMvMDAwMS1weXByb2pl
Y3QudG9tbC1hbGxvdy1idWlsZGluZy13aXRoLWZsaXRfY29yZS00LnBhdGNoIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWRvY3V0aWxzLzAwMDEtcHlwcm9qZWN0LnRvbWwt
YWxsb3ctYnVpbGRpbmctd2l0aC1mbGl0X2NvcmUtNC5wYXRjaAppbmRleCA4NjQ3YTRlMmI0Li5m
YWYxMTJlMmZhIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhv
bjMtZG9jdXRpbHMvMDAwMS1weXByb2plY3QudG9tbC1hbGxvdy1idWlsZGluZy13aXRoLWZsaXRf
Y29yZS00LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1k
b2N1dGlscy8wMDAxLXB5cHJvamVjdC50b21sLWFsbG93LWJ1aWxkaW5nLXdpdGgtZmxpdF9jb3Jl
LTQucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDUyMTY1ZDRkYjU2ZmIwYTY2MmNhMzUxYmQx
MzA2MWM5ZmI4NmRjYmEgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDBiZTkyM2ZkMmIy
NTIxZjA0NDQ0MjQwNjIxZjA0ZGIxYzIzYTM2YjUgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBG
cm9tOiBUaW0gT3JsaW5nIDx0aW0ub3JsaW5nQGtvbnN1bGtvLmNvbT4KIERhdGU6IEZyaSwgNCBE
ZWMgMjAyNiAxMzo1ODoyMiArMDAwMAogU3ViamVjdDogW1BBVENIXSBweXByb2plY3QudG9tbDog
YWxsb3cgYnVpbGRpbmcgd2l0aCBmbGl0X2NvcmUgNApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLWRvY3V0aWxzXzAuMjMuMS5iYiBiL21ldGEvcmVjaXBl
cy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1kb2N1dGlsc18wLjIzLjIuYmIKc2ltaWxhcml0eSBp
bmRleCA4NiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LWRvY3V0aWxzXzAuMjMuMS5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhv
bi9weXRob24zLWRvY3V0aWxzXzAuMjMuMi5iYgppbmRleCAwNjc4ZGJmNjE3Li44MzhmNjJiMzQ0
IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtZG9jdXRp
bHNfMC4yMy4xLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1k
b2N1dGlsc18wLjIzLjIuYmIKQEAgLTUsNyArNSw3IEBAIExJQ0VOU0UgPSAiQlNELTItQ2xhdXNl
IEFORCBDQzAtMS4wIEFORCBHUEwtMy4wLW9ubHkiCiBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6
Ly9DT1BZSU5HLnJzdDttZDU9Y2U0NjdiMDRiMzVjN2FjMzQyOWI2OTA4ZmM4YjMxOGUiCiAKIFNS
Q19VUkkgKz0gImZpbGU6Ly8wMDAxLXB5cHJvamVjdC50b21sLWFsbG93LWJ1aWxkaW5nLXdpdGgt
ZmxpdF9jb3JlLTQucGF0Y2giCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiOGE4M2FjODgxMGU0MTIy
OGI2ZjIwZTk2YTE4M2FiZDI0NjBhMTc1N2Y3OGUyNjAzZTNkNGIzMWZlN2QyOTYyMiIKK1NSQ19V
Uklbc2hhMjU2c3VtXSA9ICJmZWM5ZTBjNzgzZGRmNjNkZDQ3NzI3OTI0ZTI4MzgyZjViYTJjZWFl
MDg5ZWI2OGYxNTA3ODFjZDhjNGE4YmVlIgogCiBpbmhlcml0IHB5cGkgcHl0aG9uX2ZsaXRfY29y
ZQogCi0tIAoyLjQ3LjEKCg==

--===============2934660197306914331==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-docutils: PV changed from "0.23.1" to "0.23.2"
packages/x86-64-v3-poky-linux/python3-docutils: PKGV changed from 0.23.1 [default] to 0.23.2 [default]
packages/x86-64-v3-poky-linux/python3-docutils: SRC_URI changed from "https://files.pythonhosted.org/packages/source/d/docutils/docutils-0.23.1.tar.gz file://0001-pyproject.toml-allow-building-with-flit_core-4.patch" to "https://files.pythonhosted.org/packages/source/d/docutils/docutils-0.23.2.tar.gz file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-dbg: PV changed from "0.23.1" to "0.23.2"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-dbg: PKGV changed from 0.23.1 [default] to 0.23.2 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-dev: PV changed from "0.23.1" to "0.23.2"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-dev: PKGV changed from 0.23.1 [default] to 0.23.2 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-doc: PV changed from "0.23.1" to "0.23.2"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-doc: PKGV changed from 0.23.1 [default] to 0.23.2 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-locale: PV changed from "0.23.1" to "0.23.2"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-locale: PKGV changed from 0.23.1 [default] to 0.23.2 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-src: PV changed from "0.23.1" to "0.23.2"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-src: PKGV changed from 0.23.1 [default] to 0.23.2 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-staticdev: PV changed from "0.23.1" to "0.23.2"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-staticdev: PKGV changed from 0.23.1 [default] to 0.23.2 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: PV changed from "0.23.1" to "0.23.2"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: PKGV changed from 0.23.1 [default] to 0.23.2 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: FILELIST: directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.2.dist-info/licenses/licenses, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info -> /usr/lib/python3.15/site-packages/docutils-0.23.2.dist-info, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.2.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: PKGSIZE changed from 4583291 to 4584126 (+0%)
Changes to packages/x86-64-v3-poky-linux/python3-docutils (sysroot):
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info moved to /usr/lib/python3.15/site-packages/docutils-0.23.2.dist-info

--===============2934660197306914331==--
