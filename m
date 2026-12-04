Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3183.1796407244124451256
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=rO3OqTbF;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Ek5DgyXp;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a24237329a-fc6525a4-d301-4cd5-9fd0-fa85c214ad48-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407243;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=68t8VdMPjr+/03/ICUX7RW8C7t1U9g62HOgeCAttTD8=;
	b=rO3OqTbFVYasEft1PunQK2+9Dfi/DAR2g0uBbeFsUusNGqQaU3uKnfQB948lofhL
	wAvgq1uM3gDogNJH5deNzw2nAKUBYAnjteWbXA9E6aVfNixyqL4C41S5hB151ipMY70
	ia+s7t/kYptEPtYcQVVm0vDrUwkPcevTa4K8FE3o=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407243;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=68t8VdMPjr+/03/ICUX7RW8C7t1U9g62HOgeCAttTD8=;
	b=Ek5DgyXpgg/j4eYiWSzcK64VebvWb00P/xAzpKe3GjoTzSIF5dumN86TsZ8c6ZBX
	/skvehdOVGvHp40ZWQiaNjY78oJJTGgCzioMNCmIvHC8g2W9+jKqsE775Ii/zJN3w1s
	/XOV8trFUIz/ED4Dcod3LOOtjy4IJ1NfhdzsjAnE=
Content-Type: multipart/mixed; boundary="===============0956622188507168430=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-docutils: upgrading to 0.23.1 SUCCEEDED
Message-ID: <010101a24237329a-fc6525a4-d301-4cd5-9fd0-fa85c214ad48-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252042

--===============0956622188507168430==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-docutils* to *0.23.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-docutils-upgrade-0.23-0.23.1.patch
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
From ac0ba3eec52cf582d29df2afb3070a62cad2eed9 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 13:59:51 +0000
Subject: [PATCH] python3-docutils: upgrade 0.23 -> 0.23.1

:Date: $Date: 2026-11-26 22:33:58 +0100 (Do, 26. Nov 2026) $
:Revision: $Revision: 10416 $
Release 0.23.1 (2026-11-26)
===========================

  - Encode "alt" text if an image is inserted as <video> or <object>.
  - Don't embed images if "file_insertion_enabled" setting is False.
    Fixes vulnerability reported by Zachariah Mithani.

  - Support extension "ogv" for video/ogg files.
  - Encode "alt" text if an image is inserted as <object>.
    Fixes vulnerability reported by Zachariah Mithani.

  - Report error for image URIs containing unbalanced braces, "^^", or "\".
    Fixes vulnerability reported by Zachariah Mithani.

  - Don't embed images if "file_insertion_enabled" setting is False.
    Fixes vulnerability reported by Zachariah Mithani.
---
 ...0001-pyproject.toml-allow-building-with-flit_core-4.patch | 5 +++++
 .../{python3-docutils_0.23.bb => python3-docutils_0.23.1.bb} | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-docutils_0.23.bb => python3-docutils_0.23.1.bb} (86%)

diff --git a/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
index 132a55d73a..8647a4e2b4 100644
--- a/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
+++ b/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -1,4 +1,6 @@
+From 52165d4db56fb0a662ca351bd13061c9fb86dcba Mon Sep 17 00:00:00 2001
 From: Tim Orling <tim.orling@konsulko.com>
+Date: Fri, 4 Dec 2026 13:58:22 +0000
 Subject: [PATCH] pyproject.toml: allow building with flit_core 4
 
 flit_core 4 only drops features this project does not use (the
@@ -10,6 +12,9 @@ Upstream-Status: Pending
 AI-Generated: Uses Claude Code (Claude Opus 5.5)
 Signed-off-by: Tim Orling <tim.orling@konsulko.com>
 ---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
 diff --git a/pyproject.toml b/pyproject.toml
 index 7827ebc..69e6296 100755
 --- a/pyproject.toml
diff --git a/meta/recipes-devtools/python/python3-docutils_0.23.bb b/meta/recipes-devtools/python/python3-docutils_0.23.1.bb
similarity index 86%
rename from meta/recipes-devtools/python/python3-docutils_0.23.bb
rename to meta/recipes-devtools/python/python3-docutils_0.23.1.bb
index 4b4356fa40..0678dbf617 100644
--- a/meta/recipes-devtools/python/python3-docutils_0.23.bb
+++ b/meta/recipes-devtools/python/python3-docutils_0.23.1.bb
@@ -5,7 +5,7 @@ LICENSE = "BSD-2-Clause AND CC0-1.0 AND GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING.rst;md5=ce467b04b35c7ac3429b6908fc8b318e"
 
 SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
-SRC_URI[sha256sum] = "746f5060322511280a1e50eb76846ed6bf2342984b2ac04dc42caa1a8d78799e"
+SRC_URI[sha256sum] = "8a83ac8810e41228b6f20e96a183abd2460a1757f78e2603e3d4b31fe7d29622"
 
 inherit pypi python_flit_core
 
-- 
2.47.1


--===============0956622188507168430==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-docutils-changelog.txt"

:Date: $Date: 2026-11-26 22:33:58 +0100 (Do, 26. Nov 2026) $
:Revision: $Revision: 10416 $
Release 0.23.1 (2026-11-26)
===========================

  - Encode "alt" text if an image is inserted as <video> or <object>.
  - Don't embed images if "file_insertion_enabled" setting is False.
    Fixes vulnerability reported by Zachariah Mithani.

  - Support extension "ogv" for video/ogg files.
  - Encode "alt" text if an image is inserted as <object>.
    Fixes vulnerability reported by Zachariah Mithani.

  - Report error for image URIs containing unbalanced braces, "^^", or "\".
    Fixes vulnerability reported by Zachariah Mithani.

  - Don't embed images if "file_insertion_enabled" setting is False.
    Fixes vulnerability reported by Zachariah Mithani.

--===============0956622188507168430==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-docutils: SRC_URI changed from "https://files.pythonhosted.org/packages/source/d/docutils/docutils-0.23.tar.gz file://0001-pyproject.toml-allow-building-with-flit_core-4.patch" to "https://files.pythonhosted.org/packages/source/d/docutils/docutils-0.23.1.tar.gz file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
packages/x86-64-v3-poky-linux/python3-docutils: PV changed from "0.23" to "0.23.1"
packages/x86-64-v3-poky-linux/python3-docutils: PKGV changed from 0.23 [default] to 0.23.1 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-dbg: PV changed from "0.23" to "0.23.1"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-dbg: PKGV changed from 0.23 [default] to 0.23.1 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-dev: PV changed from "0.23" to "0.23.1"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-dev: PKGV changed from 0.23 [default] to 0.23.1 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-doc: PV changed from "0.23" to "0.23.1"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-doc: PKGV changed from 0.23 [default] to 0.23.1 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-locale: PV changed from "0.23" to "0.23.1"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-locale: PKGV changed from 0.23 [default] to 0.23.1 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-src: PV changed from "0.23" to "0.23.1"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-src: PKGV changed from 0.23 [default] to 0.23.1 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-staticdev: PV changed from "0.23" to "0.23.1"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils-staticdev: PKGV changed from 0.23 [default] to 0.23.1 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: PV changed from "0.23" to "0.23.1"
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: PKGV changed from 0.23 [default] to 0.23.1 [default]
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: FILELIST: directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: PKGSIZE changed from 4580609 to 4583291 (+0%)
Changes to packages/x86-64-v3-poky-linux/python3-docutils (sysroot):
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/entry_points.txt was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/COPYING.rst was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses/BSD-0-Clause.rst was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses/BSD-2-Clause.rst was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses/gpl-3-0.txt was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/entry_points.txt was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/COPYING.rst was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses/BSD-0-Clause.rst was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses/BSD-2-Clause.rst was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses/gpl-3-0.txt was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/WHEEL was removed

--===============0956622188507168430==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: FILELIST: directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses
Changes to packages/x86-64-v3-poky-linux/python3-docutils (sysroot):
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/entry_points.txt was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/COPYING.rst was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses/BSD-0-Clause.rst was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses/BSD-2-Clause.rst was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses/gpl-3-0.txt was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/entry_points.txt was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/COPYING.rst was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses/BSD-0-Clause.rst was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses/BSD-2-Clause.rst was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses/gpl-3-0.txt was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/WHEEL was removed

--===============0956622188507168430==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-docutils-upgrade-0.23-0.23.1.patch"

RnJvbSBhYzBiYTNlZWM1MmNmNTgyZDI5ZGYyYWZiMzA3MGE2MmNhZDJlZWQ5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMzo1OTo1MSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtZG9jdXRpbHM6IHVwZ3JhZGUgMC4yMyAtPiAwLjIzLjEKCjpEYXRlOiAkRGF0ZTogMjAy
Ni0xMS0yNiAyMjozMzo1OCArMDEwMCAoRG8sIDI2LiBOb3YgMjAyNikgJAo6UmV2aXNpb246ICRS
ZXZpc2lvbjogMTA0MTYgJApSZWxlYXNlIDAuMjMuMSAoMjAyNi0xMS0yNikKPT09PT09PT09PT09
PT09PT09PT09PT09PT09CgogIC0gRW5jb2RlICJhbHQiIHRleHQgaWYgYW4gaW1hZ2UgaXMgaW5z
ZXJ0ZWQgYXMgPHZpZGVvPiBvciA8b2JqZWN0Pi4KICAtIERvbid0IGVtYmVkIGltYWdlcyBpZiAi
ZmlsZV9pbnNlcnRpb25fZW5hYmxlZCIgc2V0dGluZyBpcyBGYWxzZS4KICAgIEZpeGVzIHZ1bG5l
cmFiaWxpdHkgcmVwb3J0ZWQgYnkgWmFjaGFyaWFoIE1pdGhhbmkuCgogIC0gU3VwcG9ydCBleHRl
bnNpb24gIm9ndiIgZm9yIHZpZGVvL29nZyBmaWxlcy4KICAtIEVuY29kZSAiYWx0IiB0ZXh0IGlm
IGFuIGltYWdlIGlzIGluc2VydGVkIGFzIDxvYmplY3Q+LgogICAgRml4ZXMgdnVsbmVyYWJpbGl0
eSByZXBvcnRlZCBieSBaYWNoYXJpYWggTWl0aGFuaS4KCiAgLSBSZXBvcnQgZXJyb3IgZm9yIGlt
YWdlIFVSSXMgY29udGFpbmluZyB1bmJhbGFuY2VkIGJyYWNlcywgIl5eIiwgb3IgIlwiLgogICAg
Rml4ZXMgdnVsbmVyYWJpbGl0eSByZXBvcnRlZCBieSBaYWNoYXJpYWggTWl0aGFuaS4KCiAgLSBE
b24ndCBlbWJlZCBpbWFnZXMgaWYgImZpbGVfaW5zZXJ0aW9uX2VuYWJsZWQiIHNldHRpbmcgaXMg
RmFsc2UuCiAgICBGaXhlcyB2dWxuZXJhYmlsaXR5IHJlcG9ydGVkIGJ5IFphY2hhcmlhaCBNaXRo
YW5pLgotLS0KIC4uLjAwMDEtcHlwcm9qZWN0LnRvbWwtYWxsb3ctYnVpbGRpbmctd2l0aC1mbGl0
X2NvcmUtNC5wYXRjaCB8IDUgKysrKysKIC4uLi97cHl0aG9uMy1kb2N1dGlsc18wLjIzLmJiID0+
IHB5dGhvbjMtZG9jdXRpbHNfMC4yMy4xLmJifSB8IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgNiBp
bnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3B5dGhvbi97cHl0aG9uMy1kb2N1dGlsc18wLjIzLmJiID0+IHB5dGhvbjMtZG9jdXRpbHNfMC4y
My4xLmJifSAoODYlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy1kb2N1dGlscy8wMDAxLXB5cHJvamVjdC50b21sLWFsbG93LWJ1aWxkaW5nLXdpdGgt
ZmxpdF9jb3JlLTQucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMt
ZG9jdXRpbHMvMDAwMS1weXByb2plY3QudG9tbC1hbGxvdy1idWlsZGluZy13aXRoLWZsaXRfY29y
ZS00LnBhdGNoCmluZGV4IDEzMmE1NWQ3M2EuLjg2NDdhNGUyYjQgMTAwNjQ0Ci0tLSBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1kb2N1dGlscy8wMDAxLXB5cHJvamVjdC50
b21sLWFsbG93LWJ1aWxkaW5nLXdpdGgtZmxpdF9jb3JlLTQucGF0Y2gKKysrIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWRvY3V0aWxzLzAwMDEtcHlwcm9qZWN0LnRvbWwt
YWxsb3ctYnVpbGRpbmctd2l0aC1mbGl0X2NvcmUtNC5wYXRjaApAQCAtMSw0ICsxLDYgQEAKK0Zy
b20gNTIxNjVkNGRiNTZmYjBhNjYyY2EzNTFiZDEzMDYxYzlmYjg2ZGNiYSBNb24gU2VwIDE3IDAw
OjAwOjAwIDIwMDEKIEZyb206IFRpbSBPcmxpbmcgPHRpbS5vcmxpbmdAa29uc3Vsa28uY29tPgor
RGF0ZTogRnJpLCA0IERlYyAyMDI2IDEzOjU4OjIyICswMDAwCiBTdWJqZWN0OiBbUEFUQ0hdIHB5
cHJvamVjdC50b21sOiBhbGxvdyBidWlsZGluZyB3aXRoIGZsaXRfY29yZSA0CiAKIGZsaXRfY29y
ZSA0IG9ubHkgZHJvcHMgZmVhdHVyZXMgdGhpcyBwcm9qZWN0IGRvZXMgbm90IHVzZSAodGhlCkBA
IC0xMCw2ICsxMiw5IEBAIFVwc3RyZWFtLVN0YXR1czogUGVuZGluZwogQUktR2VuZXJhdGVkOiBV
c2VzIENsYXVkZSBDb2RlIChDbGF1ZGUgT3B1cyA1LjUpCiBTaWduZWQtb2ZmLWJ5OiBUaW0gT3Js
aW5nIDx0aW0ub3JsaW5nQGtvbnN1bGtvLmNvbT4KIC0tLQorIHB5cHJvamVjdC50b21sIHwgMiAr
LQorIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQorCiBkaWZm
IC0tZ2l0IGEvcHlwcm9qZWN0LnRvbWwgYi9weXByb2plY3QudG9tbAogaW5kZXggNzgyN2ViYy4u
NjllNjI5NiAxMDA3NTUKIC0tLSBhL3B5cHJvamVjdC50b21sCmRpZmYgLS1naXQgYS9tZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtZG9jdXRpbHNfMC4yMy5iYiBiL21ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1kb2N1dGlsc18wLjIzLjEuYmIKc2ltaWxhcml0
eSBpbmRleCA4NiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRo
b24zLWRvY3V0aWxzXzAuMjMuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRo
b24vcHl0aG9uMy1kb2N1dGlsc18wLjIzLjEuYmIKaW5kZXggNGI0MzU2ZmE0MC4uMDY3OGRiZjYx
NyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWRvY3V0
aWxzXzAuMjMuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWRv
Y3V0aWxzXzAuMjMuMS5iYgpAQCAtNSw3ICs1LDcgQEAgTElDRU5TRSA9ICJCU0QtMi1DbGF1c2Ug
QU5EIENDMC0xLjAgQU5EIEdQTC0zLjAtb25seSIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTov
L0NPUFlJTkcucnN0O21kNT1jZTQ2N2IwNGIzNWM3YWMzNDI5YjY5MDhmYzhiMzE4ZSIKIAogU1JD
X1VSSSArPSAiZmlsZTovLzAwMDEtcHlwcm9qZWN0LnRvbWwtYWxsb3ctYnVpbGRpbmctd2l0aC1m
bGl0X2NvcmUtNC5wYXRjaCIKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI3NDZmNTA2MDMyMjUxMTI4
MGExZTUwZWI3Njg0NmVkNmJmMjM0Mjk4NGIyYWMwNGRjNDJjYWExYThkNzg3OTllIgorU1JDX1VS
SVtzaGEyNTZzdW1dID0gIjhhODNhYzg4MTBlNDEyMjhiNmYyMGU5NmExODNhYmQyNDYwYTE3NTdm
NzhlMjYwM2UzZDRiMzFmZTdkMjk2MjIiCiAKIGluaGVyaXQgcHlwaSBweXRob25fZmxpdF9jb3Jl
CiAKLS0gCjIuNDcuMQoK

--===============0956622188507168430==--
