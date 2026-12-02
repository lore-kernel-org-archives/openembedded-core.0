Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.31014.1796196164559832108
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 23:22:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=TFgy5u7y;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=G9xHcbUI;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a235a260ef-596a9c63-5aeb-410a-8ea1-a3a004e1af6c-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796196163;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=rMQpdFgzdU421VSsyvB1/pc9YT+gNY1QDo/CNajNNjc=;
	b=TFgy5u7yeEJyLJ+8IOUdw8Own9tcEyTnvp+1aqLngu8n0cWIeurI6SNTRCGdisA+
	+IlIKlM27eQqXcuE5dGMcGq+bSIyoaEvniGSzEm/fDfIJ8wjuSnaQRS7EPfeM7fXJ9T
	ay3dBRpDdyahZC3bl020g+XWtG36COa1/s8SNLIM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796196163;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=rMQpdFgzdU421VSsyvB1/pc9YT+gNY1QDo/CNajNNjc=;
	b=G9xHcbUIDkOp80Ef3+AoZVZwUH9oqt2ntfjdYrdznBYYhhbnqEKe4GMm9d4HFqOw
	2xCT65QK9gSm56ixtcAMJl4qr2Y8uivXaFSROu4aN89gu7yFo9N63QWrs4PmeQ6iLGc
	zMdHDSMdV+rO5F4dTaMRAM7UDdEQvGWjWPb1YLwI=
Content-Type: multipart/mixed; boundary="===============1190998976540071468=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-docutils: upgrading to 0.23.1 SUCCEEDED
Message-ID: <010101a235a260ef-596a9c63-5aeb-410a-8ea1-a3a004e1af6c-000000@us-west-2.amazonses.com>
Date: Wed, 2 Dec 2026 07:22:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.02-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 07:22:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251792

--===============1190998976540071468==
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
From 2fc4172ad681fbb5457098444b790d6cf00ba50e Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 2 Dec 2026 05:58:01 +0000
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
 .../{python3-docutils_0.23.bb => python3-docutils_0.23.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-docutils_0.23.bb => python3-docutils_0.23.1.bb} (85%)

diff --git a/meta/recipes-devtools/python/python3-docutils_0.23.bb b/meta/recipes-devtools/python/python3-docutils_0.23.1.bb
similarity index 85%
rename from meta/recipes-devtools/python/python3-docutils_0.23.bb
rename to meta/recipes-devtools/python/python3-docutils_0.23.1.bb
index 27ed6c5514..b9c781dd2b 100644
--- a/meta/recipes-devtools/python/python3-docutils_0.23.bb
+++ b/meta/recipes-devtools/python/python3-docutils_0.23.1.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "BSD-2-Clause AND CC0-1.0 AND GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING.rst;md5=ce467b04b35c7ac3429b6908fc8b318e"
 
-SRC_URI[sha256sum] = "746f5060322511280a1e50eb76846ed6bf2342984b2ac04dc42caa1a8d78799e"
+SRC_URI[sha256sum] = "8a83ac8810e41228b6f20e96a183abd2460a1757f78e2603e3d4b31fe7d29622"
 
 inherit pypi python_flit_core
 
-- 
2.47.1


--===============1190998976540071468==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-docutils-upgrade-0.23-0.23.1.patch"

RnJvbSAyZmM0MTcyYWQ2ODFmYmI1NDU3MDk4NDQ0Yjc5MGQ2Y2YwMGJhNTBlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAwNTo1ODowMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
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
YW5pLgotLS0KIC4uLi97cHl0aG9uMy1kb2N1dGlsc18wLjIzLmJiID0+IHB5dGhvbjMtZG9jdXRp
bHNfMC4yMy4xLmJifSAgICB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwg
MSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhv
bjMtZG9jdXRpbHNfMC4yMy5iYiA9PiBweXRob24zLWRvY3V0aWxzXzAuMjMuMS5iYn0gKDg1JSkK
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtZG9jdXRp
bHNfMC4yMy5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1kb2N1dGls
c18wLjIzLjEuYmIKc2ltaWxhcml0eSBpbmRleCA4NSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLWRvY3V0aWxzXzAuMjMuYmIKcmVuYW1lIHRvIG1ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1kb2N1dGlsc18wLjIzLjEuYmIKaW5kZXgg
MjdlZDZjNTUxNC4uYjljNzgxZGQyYiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3B5dGhvbi9weXRob24zLWRvY3V0aWxzXzAuMjMuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3B5dGhvbi9weXRob24zLWRvY3V0aWxzXzAuMjMuMS5iYgpAQCAtNCw3ICs0LDcgQEAgU0VD
VElPTiA9ICJkZXZlbC9weXRob24iCiBMSUNFTlNFID0gIkJTRC0yLUNsYXVzZSBBTkQgQ0MwLTEu
MCBBTkQgR1BMLTMuMC1vbmx5IgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vQ09QWUlORy5y
c3Q7bWQ1PWNlNDY3YjA0YjM1YzdhYzM0MjliNjkwOGZjOGIzMThlIgogCi1TUkNfVVJJW3NoYTI1
NnN1bV0gPSAiNzQ2ZjUwNjAzMjI1MTEyODBhMWU1MGViNzY4NDZlZDZiZjIzNDI5ODRiMmFjMDRk
YzQyY2FhMWE4ZDc4Nzk5ZSIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICI4YTgzYWM4ODEwZTQxMjI4
YjZmMjBlOTZhMTgzYWJkMjQ2MGExNzU3Zjc4ZTI2MDNlM2Q0YjMxZmU3ZDI5NjIyIgogCiBpbmhl
cml0IHB5cGkgcHl0aG9uX2ZsaXRfY29yZQogCi0tIAoyLjQ3LjEKCg==

--===============1190998976540071468==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-docutils: SRC_URI changed from "https://files.pythonhosted.org/packages/source/d/docutils/docutils-0.23.tar.gz" to "https://files.pythonhosted.org/packages/source/d/docutils/docutils-0.23.1.tar.gz"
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
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: PKGSIZE changed from 4580588 to 4583270 (+0%)
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: FILELIST: directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses
packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: PKGV changed from 0.23 [default] to 0.23.1 [default]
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

--===============1190998976540071468==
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

--===============1190998976540071468==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-docutils/python3-docutils: FILELIST: directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info/licenses/licenses -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info/licenses/licenses, directory renamed /usr/lib/python3.15/site-packages/docutils-0.23.dist-info -> /usr/lib/python3.15/site-packages/docutils-0.23.1.dist-info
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

--===============1190998976540071468==--
