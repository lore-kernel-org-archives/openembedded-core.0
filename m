Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3064.1796407243408271207
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=FQuvXLe2;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=s4g8+fzx;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a242373078-146976c1-715a-4cee-b0f0-7cc5fb8e8d8a-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407243;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=pJWfio6z4KLFclPZBeIxYH+i3W4nSvM/zvZc5c/+QYU=;
	b=FQuvXLe2OPJKKYepuQzVOPt8WxWnjgCSh/X7HnxBXivjnkpxcEVujEER1z7ocCpZ
	n5hLi/2K4mwmj9yw+hqSa2M//YeYt15Kd8sHF+Cg55c1/1opG1VBZysGowZrUxhnSwE
	awuO7Vm+zRh66JTNPoyK0coRt+tWctSxQe/sPrk8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407243;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=pJWfio6z4KLFclPZBeIxYH+i3W4nSvM/zvZc5c/+QYU=;
	b=s4g8+fzxU6vrou3SkOTwRM9QbSsMoiOA9tbsCP2t24qUBXhMg9MUP2+ST3QRvZwt
	G7HBvETYX7jMqF5eM9wY9vVI4yVlPoVDW8ciY/1P3wSN6px37H9LoIH9wMVHQ2PmL2e
	cMDLM+NiZAL00PIjxiRRYWchaSgbbMSCyoxWLirE=
Content-Type: multipart/mixed; boundary="===============3551468093725138829=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-cython: upgrading to 3.3.2 SUCCEEDED
Message-ID: <010101a242373078-146976c1-715a-4cee-b0f0-7cc5fb8e8d8a-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:42 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252039

--===============3551468093725138829==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-cython* to *3.3.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-cython-upgrade-3.2.9-3.3.2.patch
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
From dfa9da98d401b00fe9de4e8ecd44d5cc97325b5e Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 13:54:20 +0000
Subject: [PATCH] python3-cython: upgrade 3.2.9 -> 3.3.2

3.3.2 (2026-11-25)
==================

Bugs fixed
----------

Other changes
-------------

3.3.1 (2026-11-01)
==================

Most of the bugs fixed in this release were regressions in 3.3.0.

Features added
--------------

Bugs fixed
----------

Other changes
-------------

3.3.0 (2026-08-22)
==================

(Complete changelog for the 3.3.0 release, including pre-releases.)

Features added
--------------

Bugs fixed
----------

Other changes
-------------

3.3.0b1 (2026-08-14)
====================

Features added
--------------

Bugs fixed
----------

Other changes
-------------

3.3.0a1 (2026-06-24)
====================

Features added
--------------

Bugs fixed
----------

Other changes
-------------

3.2.10 (2026-0?-??)
===================

Bugs fixed
----------

3.2.9 (2026-07-24)
---
 ...place-not-predictable-build-path-prefix-with-hardc.patch | 6 +++---
 .../{python3-cython_3.2.9.bb => python3-cython_3.3.2.bb}    | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-devtools/python/{python3-cython_3.2.9.bb => python3-cython_3.3.2.bb} (93%)

diff --git a/meta/recipes-devtools/python/python3-cython/0001-Replace-not-predictable-build-path-prefix-with-hardc.patch b/meta/recipes-devtools/python/python3-cython/0001-Replace-not-predictable-build-path-prefix-with-hardc.patch
index 573a53ee56..e4039306cb 100644
--- a/meta/recipes-devtools/python/python3-cython/0001-Replace-not-predictable-build-path-prefix-with-hardc.patch
+++ b/meta/recipes-devtools/python/python3-cython/0001-Replace-not-predictable-build-path-prefix-with-hardc.patch
@@ -1,4 +1,4 @@
-From a3b9d4303b6aaf5ef2ce9ffd1ba42a93f9cc68e0 Mon Sep 17 00:00:00 2001
+From 95e05da9e45c6a5a89d3205349abd48bfc23ca5e Mon Sep 17 00:00:00 2001
 From: Hongxu Jia <hongxu.jia@windriver.com>
 Date: Wed, 17 Sep 2025 01:42:08 -0700
 Subject: [PATCH] Replace not predictable build path prefix with hardcode
@@ -53,10 +53,10 @@ Signed-off-by: Hongxu Jia <hongxu.jia@windriver.com>
  1 file changed, 3 insertions(+), 1 deletion(-)
 
 diff --git a/Cython/Compiler/ModuleNode.py b/Cython/Compiler/ModuleNode.py
-index 34f1b32..b09350b 100644
+index 72e14f2..0c681d2 100644
 --- a/Cython/Compiler/ModuleNode.py
 +++ b/Cython/Compiler/ModuleNode.py
-@@ -877,7 +877,9 @@ class ModuleNode(Nodes.Node, Nodes.BlockNode):
+@@ -899,7 +899,9 @@ class ModuleNode(Nodes.Node, Nodes.BlockNode):
          code.put_generated_by()
          if metadata:
              code.putln("/* BEGIN: Cython Metadata")
diff --git a/meta/recipes-devtools/python/python3-cython_3.2.9.bb b/meta/recipes-devtools/python/python3-cython_3.3.2.bb
similarity index 93%
rename from meta/recipes-devtools/python/python3-cython_3.2.9.bb
rename to meta/recipes-devtools/python/python3-cython_3.3.2.bb
index 3457a91490..1ba33de79f 100644
--- a/meta/recipes-devtools/python/python3-cython_3.2.9.bb
+++ b/meta/recipes-devtools/python/python3-cython_3.3.2.bb
@@ -7,7 +7,7 @@ SECTION = "devel/python"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=61c3ee8961575861fa86c7e62bc9f69c"
 
-SRC_URI[sha256sum] = "d249c9022ab13286b17bd66f30609e800c5f95efeecb06168990c7a66cecde6c"
+SRC_URI[sha256sum] = "e789d9fd939b74fb8c572fc2b689e3b14bd141ba95243693a546064c8179a1d3"
 
 inherit pypi setuptools3 cython
 
-- 
2.47.1


--===============3551468093725138829==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-cython-upgrade-3.2.9-3.3.2.patch"

RnJvbSBkZmE5ZGE5OGQ0MDFiMDBmZTlkZTRlOGVjZDQ0ZDVjYzk3MzI1YjVlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMzo1NDoyMCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtY3l0aG9uOiB1cGdyYWRlIDMuMi45IC0+IDMuMy4yCgozLjMuMiAoMjAyNi0xMS0yNSkK
PT09PT09PT09PT09PT09PT09CgpCdWdzIGZpeGVkCi0tLS0tLS0tLS0KCk90aGVyIGNoYW5nZXMK
LS0tLS0tLS0tLS0tLQoKMy4zLjEgKDIwMjYtMTEtMDEpCj09PT09PT09PT09PT09PT09PQoKTW9z
dCBvZiB0aGUgYnVncyBmaXhlZCBpbiB0aGlzIHJlbGVhc2Ugd2VyZSByZWdyZXNzaW9ucyBpbiAz
LjMuMC4KCkZlYXR1cmVzIGFkZGVkCi0tLS0tLS0tLS0tLS0tCgpCdWdzIGZpeGVkCi0tLS0tLS0t
LS0KCk90aGVyIGNoYW5nZXMKLS0tLS0tLS0tLS0tLQoKMy4zLjAgKDIwMjYtMDgtMjIpCj09PT09
PT09PT09PT09PT09PQoKKENvbXBsZXRlIGNoYW5nZWxvZyBmb3IgdGhlIDMuMy4wIHJlbGVhc2Us
IGluY2x1ZGluZyBwcmUtcmVsZWFzZXMuKQoKRmVhdHVyZXMgYWRkZWQKLS0tLS0tLS0tLS0tLS0K
CkJ1Z3MgZml4ZWQKLS0tLS0tLS0tLQoKT3RoZXIgY2hhbmdlcwotLS0tLS0tLS0tLS0tCgozLjMu
MGIxICgyMDI2LTA4LTE0KQo9PT09PT09PT09PT09PT09PT09PQoKRmVhdHVyZXMgYWRkZWQKLS0t
LS0tLS0tLS0tLS0KCkJ1Z3MgZml4ZWQKLS0tLS0tLS0tLQoKT3RoZXIgY2hhbmdlcwotLS0tLS0t
LS0tLS0tCgozLjMuMGExICgyMDI2LTA2LTI0KQo9PT09PT09PT09PT09PT09PT09PQoKRmVhdHVy
ZXMgYWRkZWQKLS0tLS0tLS0tLS0tLS0KCkJ1Z3MgZml4ZWQKLS0tLS0tLS0tLQoKT3RoZXIgY2hh
bmdlcwotLS0tLS0tLS0tLS0tCgozLjIuMTAgKDIwMjYtMD8tPz8pCj09PT09PT09PT09PT09PT09
PT0KCkJ1Z3MgZml4ZWQKLS0tLS0tLS0tLQoKMy4yLjkgKDIwMjYtMDctMjQpCi0tLQogLi4ucGxh
Y2Utbm90LXByZWRpY3RhYmxlLWJ1aWxkLXBhdGgtcHJlZml4LXdpdGgtaGFyZGMucGF0Y2ggfCA2
ICsrKy0tLQogLi4uL3tweXRob24zLWN5dGhvbl8zLjIuOS5iYiA9PiBweXRob24zLWN5dGhvbl8z
LjMuMi5iYn0gICAgfCAyICstCiAyIGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBk
ZWxldGlvbnMoLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24z
LWN5dGhvbl8zLjIuOS5iYiA9PiBweXRob24zLWN5dGhvbl8zLjMuMi5iYn0gKDkzJSkKCmRpZmYg
LS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3l0aG9uLzAwMDEt
UmVwbGFjZS1ub3QtcHJlZGljdGFibGUtYnVpbGQtcGF0aC1wcmVmaXgtd2l0aC1oYXJkYy5wYXRj
aCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1jeXRob24vMDAwMS1SZXBs
YWNlLW5vdC1wcmVkaWN0YWJsZS1idWlsZC1wYXRoLXByZWZpeC13aXRoLWhhcmRjLnBhdGNoCmlu
ZGV4IDU3M2E1M2VlNTYuLmU0MDM5MzA2Y2IgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0
b29scy9weXRob24vcHl0aG9uMy1jeXRob24vMDAwMS1SZXBsYWNlLW5vdC1wcmVkaWN0YWJsZS1i
dWlsZC1wYXRoLXByZWZpeC13aXRoLWhhcmRjLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0
b29scy9weXRob24vcHl0aG9uMy1jeXRob24vMDAwMS1SZXBsYWNlLW5vdC1wcmVkaWN0YWJsZS1i
dWlsZC1wYXRoLXByZWZpeC13aXRoLWhhcmRjLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSBh
M2I5ZDQzMDNiNmFhZjVlZjJjZTlmZmQxYmE0MmE5M2Y5Y2M2OGUwIE1vbiBTZXAgMTcgMDA6MDA6
MDAgMjAwMQorRnJvbSA5NWUwNWRhOWU0NWM2YTVhODlkMzIwNTM0OWFiZDQ4YmZjMjNjYTVlIE1v
biBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogSG9uZ3h1IEppYSA8aG9uZ3h1LmppYUB3aW5k
cml2ZXIuY29tPgogRGF0ZTogV2VkLCAxNyBTZXAgMjAyNSAwMTo0MjowOCAtMDcwMAogU3ViamVj
dDogW1BBVENIXSBSZXBsYWNlIG5vdCBwcmVkaWN0YWJsZSBidWlsZCBwYXRoIHByZWZpeCB3aXRo
IGhhcmRjb2RlCkBAIC01MywxMCArNTMsMTAgQEAgU2lnbmVkLW9mZi1ieTogSG9uZ3h1IEppYSA8
aG9uZ3h1LmppYUB3aW5kcml2ZXIuY29tPgogIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMo
KyksIDEgZGVsZXRpb24oLSkKIAogZGlmZiAtLWdpdCBhL0N5dGhvbi9Db21waWxlci9Nb2R1bGVO
b2RlLnB5IGIvQ3l0aG9uL0NvbXBpbGVyL01vZHVsZU5vZGUucHkKLWluZGV4IDM0ZjFiMzIuLmIw
OTM1MGIgMTAwNjQ0CitpbmRleCA3MmUxNGYyLi4wYzY4MWQyIDEwMDY0NAogLS0tIGEvQ3l0aG9u
L0NvbXBpbGVyL01vZHVsZU5vZGUucHkKICsrKyBiL0N5dGhvbi9Db21waWxlci9Nb2R1bGVOb2Rl
LnB5Ci1AQCAtODc3LDcgKzg3Nyw5IEBAIGNsYXNzIE1vZHVsZU5vZGUoTm9kZXMuTm9kZSwgTm9k
ZXMuQmxvY2tOb2RlKToKK0BAIC04OTksNyArODk5LDkgQEAgY2xhc3MgTW9kdWxlTm9kZShOb2Rl
cy5Ob2RlLCBOb2Rlcy5CbG9ja05vZGUpOgogICAgICAgICAgY29kZS5wdXRfZ2VuZXJhdGVkX2J5
KCkKICAgICAgICAgIGlmIG1ldGFkYXRhOgogICAgICAgICAgICAgIGNvZGUucHV0bG4oIi8qIEJF
R0lOOiBDeXRob24gTWV0YWRhdGEiKQpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3B5dGhvbi9weXRob24zLWN5dGhvbl8zLjIuOS5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9w
eXRob24vcHl0aG9uMy1jeXRob25fMy4zLjIuYmIKc2ltaWxhcml0eSBpbmRleCA5MyUKcmVuYW1l
IGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWN5dGhvbl8zLjIuOS5i
YgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWN5dGhvbl8z
LjMuMi5iYgppbmRleCAzNDU3YTkxNDkwLi4xYmEzM2RlNzlmIDEwMDY0NAotLS0gYS9tZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3l0aG9uXzMuMi45LmJiCisrKyBiL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1jeXRob25fMy4zLjIuYmIKQEAgLTcsNyAr
Nyw3IEBAIFNFQ1RJT04gPSAiZGV2ZWwvcHl0aG9uIgogTElDRU5TRSA9ICJBcGFjaGUtMi4wIgog
TElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRS50eHQ7bWQ1PTYxYzNlZTg5NjE1NzU4
NjFmYTg2YzdlNjJiYzlmNjljIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiZDI0OWM5MDIyYWIx
MzI4NmIxN2JkNjZmMzA2MDllODAwYzVmOTVlZmVlY2IwNjE2ODk5MGM3YTY2Y2VjZGU2YyIKK1NS
Q19VUklbc2hhMjU2c3VtXSA9ICJlNzg5ZDlmZDkzOWI3NGZiOGM1NzJmYzJiNjg5ZTNiMTRiZDE0
MWJhOTUyNDM2OTNhNTQ2MDY0YzgxNzlhMWQzIgogCiBpbmhlcml0IHB5cGkgc2V0dXB0b29sczMg
Y3l0aG9uCiAKLS0gCjIuNDcuMQoK

--===============3551468093725138829==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-cython-changelog.txt"

3.3.2 (2026-11-25)
==================

Bugs fixed
----------

Other changes
-------------

3.3.1 (2026-11-01)
==================

Most of the bugs fixed in this release were regressions in 3.3.0.

Features added
--------------

Bugs fixed
----------

Other changes
-------------

3.3.0 (2026-08-22)
==================

(Complete changelog for the 3.3.0 release, including pre-releases.)

Features added
--------------

Bugs fixed
----------

Other changes
-------------

3.3.0b1 (2026-08-14)
====================

Features added
--------------

Bugs fixed
----------

Other changes
-------------

3.3.0a1 (2026-06-24)
====================

Features added
--------------

Bugs fixed
----------

Other changes
-------------

3.2.10 (2026-0?-??)
===================

Bugs fixed
----------

3.2.9 (2026-07-24)

--===============3551468093725138829==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-cython: PV changed from "3.2.9" to "3.3.2"
packages/x86-64-v3-poky-linux/python3-cython: PKGV changed from 3.2.9 [default] to 3.3.2 [default]
packages/x86-64-v3-poky-linux/python3-cython: SRC_URI changed from "https://files.pythonhosted.org/packages/source/c/cython/cython-3.2.9.tar.gz file://0001-Replace-not-predictable-build-path-prefix-with-hardc.patch" to "https://files.pythonhosted.org/packages/source/c/cython/cython-3.3.2.tar.gz file://0001-Replace-not-predictable-build-path-prefix-with-hardc.patch"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-dbg: PV changed from "3.2.9" to "3.3.2"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-dbg: FILELIST: added "/usr/lib/python3.15/site-packages/Cython/.debug/LZSS.cpython-315-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Cython/Compiler/.debug/StringEncoding.cpython-315-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Cython/.debug/_shared.cpython-315-x86_64-linux-gnu.so"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-dbg: PKGV changed from 3.2.9 [default] to 3.3.2 [default]
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-dbg: PKGSIZE changed from 27465200 to 27916416 (+2%)
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-dev: PV changed from "3.2.9" to "3.3.2"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-dev: PKGV changed from 3.2.9 [default] to 3.3.2 [default]
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-doc: PV changed from "3.2.9" to "3.3.2"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-doc: PKGV changed from 3.2.9 [default] to 3.3.2 [default]
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-locale: PV changed from "3.2.9" to "3.3.2"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-locale: PKGV changed from 3.2.9 [default] to 3.3.2 [default]
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-src: PV changed from "3.2.9" to "3.3.2"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-src: FILELIST: directory renamed /usr/src/debug/python3-cython/3.2.9/Cython/Plex -> /usr/src/debug/python3-cython/3.3.2/Cython/Plex, directory renamed /usr/src/debug/python3-cython/3.2.9/Cython/Runtime -> /usr/src/debug/python3-cython/3.3.2/Cython/Runtime, directory renamed /usr/src/debug/python3-cython/3.2.9/Cython/Tempita -> /usr/src/debug/python3-cython/3.3.2/Cython/Tempita, removed "/usr/src/debug/python3-cython/3.2.9/Cython/Compiler/FusedNode.c /usr/src/debug/python3-cython/3.2.9/Cython/StringIOTree.c /usr/src/debug/python3-cython/3.2.9/Cython/Compiler/Parsing.c /usr/src/debug/python3-cython/3.2.9/Cython/Utils.c /usr/src/debug/python3-cython/3.2.9/Cython/Compiler/Scanning.c /usr/src/debug/python3-cython/3.2.9/Cython/Compiler/Visitor.c /usr/src/debug/python3-cython/3.2.9/Cython/Compiler/FlowControl.c /usr/src/debug/python3-cython/3.2.9/Cython/Compiler/LineTable.c /usr/src/debug/python3-cython/3.2.9/Cython/Compiler/Code.c
 ", added "/usr/src/debug/python3-cython/3.3.2/Cython/Compiler/Parsing.c /usr/src/debug/python3-cython/3.3.2/Cython/Compiler/FusedNode.c /usr/src/debug/python3-cython/3.3.2/Cython/_shared.c /usr/src/debug/python3-cython/3.3.2/Cython/Compiler/Code.c /usr/src/debug/python3-cython/3.3.2/Cython/Compiler/FlowControl.c /usr/src/debug/python3-cython/3.3.2/Cython/Compiler/StringEncoding.c /usr/src/debug/python3-cython/3.3.2/Cython/LZSS.c /usr/src/debug/python3-cython/3.3.2/Cython/StringIOTree.c /usr/src/debug/python3-cython/3.3.2/Cython/Compiler/Scanning.c /usr/src/debug/python3-cython/3.3.2/Cython/Utils.c /usr/src/debug/python3-cython/3.3.2/Cython/Compiler/Visitor.c /usr/src/debug/python3-cython/3.3.2/Cython/Compiler/LineTable.c"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-src: PKGV changed from 3.2.9 [default] to 3.3.2 [default]
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-src: PKGSIZE changed from 23866107 to 26254704 (+10%)
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-staticdev: PV changed from "3.2.9" to "3.3.2"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython-staticdev: PKGV changed from 3.2.9 [default] to 3.3.2 [default]
packages/x86-64-v3-poky-linux/python3-cython/python3-cython: PV changed from "3.2.9" to "3.3.2"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython: FILELIST: directory renamed /usr/lib/python3.15/site-packages/cython-3.2.9.dist-info -> /usr/lib/python3.15/site-packages/cython-3.3.2.dist-info, removed "/usr/lib/python3.15/site-packages/Cython/Utility/Printing.c /usr/lib/python3.15/site-packages/Cython/__init__.pyi /usr/lib/python3.15/site-packages/Cython/Shadow.pyi", added "/usr/lib/python3.15/site-packages/Cython/Compiler/StringEncoding.cpython-315-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Cython/LZSS.py /usr/lib/python3.15/site-packages/Cython/Utility/MatchCase_Cy.pyx /usr/lib/python3.15/site-packages/Cython/Includes/libc/stdbool.pxd /usr/lib/python3.15/site-packages/Cython/Utility/MatchCase.c /usr/lib/python3.15/site-packages/Cython/Includes/cpython/frozendict.pxd /usr/lib/python3.15/site-packages/Cython/Utility/Exceptions_Cy.pyx /usr/lib/python3.15/site-packages/Cython/LZSS.cpython-315-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Cython/Includes
 /cpython/sentinel.pxd /usr/lib/python3.15/site-packages/Cython/_shared.cpython-315-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Cython/__pycache__/LZSS.cpython-315.pyc"
packages/x86-64-v3-poky-linux/python3-cython/python3-cython: PKGV changed from 3.2.9 [default] to 3.3.2 [default]
packages/x86-64-v3-poky-linux/python3-cython/python3-cython: PKGSIZE changed from 15404129 to 16235424 (+5%)
Changes to packages/x86-64-v3-poky-linux/python3-cython (sysroot):
  /usr/lib/python3.15/site-packages/cython-3.2.9.dist-info moved to /usr/lib/python3.15/site-packages/cython-3.3.2.dist-info
  /usr/lib/python3.15/site-packages/Cython/Compiler/StringEncoding.cpython-315-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Cython/Includes/cpython/frozendict.pxd was added
  /usr/lib/python3.15/site-packages/Cython/Includes/cpython/sentinel.pxd was added
  /usr/lib/python3.15/site-packages/Cython/Includes/libc/stdbool.pxd was added
  /usr/lib/python3.15/site-packages/Cython/LZSS.cpython-315-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Cython/LZSS.py was added
  /usr/lib/python3.15/site-packages/Cython/__pycache__/LZSS.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Cython/_shared.cpython-315-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Cython/Utility/Exceptions_Cy.pyx was added
  /usr/lib/python3.15/site-packages/Cython/Utility/MatchCase.c was added
  /usr/lib/python3.15/site-packages/Cython/Utility/MatchCase_Cy.pyx was added
  /usr/lib/python3.15/site-packages/Cython/__init__.pyi was removed
  /usr/lib/python3.15/site-packages/Cython/Shadow.pyi was removed
  /usr/lib/python3.15/site-packages/Cython/Utility/Printing.c was removed

--===============3551468093725138829==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-cython/python3-cython-src: PKGSIZE changed from 23866107 to 26254704 (+10%)
packages/x86-64-v3-poky-linux/python3-cython/python3-cython: FILELIST: directory renamed /usr/lib/python3.15/site-packages/cython-3.2.9.dist-info -> /usr/lib/python3.15/site-packages/cython-3.3.2.dist-info, removed "/usr/lib/python3.15/site-packages/Cython/Shadow.pyi /usr/lib/python3.15/site-packages/Cython/__init__.pyi /usr/lib/python3.15/site-packages/Cython/Utility/Printing.c", added "/usr/lib/python3.15/site-packages/Cython/_shared.cpython-315-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Cython/Includes/cpython/sentinel.pxd /usr/lib/python3.15/site-packages/Cython/__pycache__/LZSS.cpython-315.pyc /usr/lib/python3.15/site-packages/Cython/LZSS.cpython-315-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Cython/Includes/libc/stdbool.pxd /usr/lib/python3.15/site-packages/Cython/Utility/Exceptions_Cy.pyx /usr/lib/python3.15/site-packages/Cython/Compiler/StringEncoding.cpython-315-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Cython/Utility/MatchCase_Cy.pyx /usr/l
 ib/python3.15/site-packages/Cython/Includes/cpython/frozendict.pxd /usr/lib/python3.15/site-packages/Cython/LZSS.py /usr/lib/python3.15/site-packages/Cython/Utility/MatchCase.c"
Changes to packages/x86-64-v3-poky-linux/python3-cython (sysroot):
  /usr/lib/python3.15/site-packages/cython-3.2.9.dist-info moved to /usr/lib/python3.15/site-packages/cython-3.3.2.dist-info
  /usr/lib/python3.15/site-packages/Cython/Compiler/StringEncoding.cpython-315-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Cython/Includes/cpython/frozendict.pxd was added
  /usr/lib/python3.15/site-packages/Cython/Includes/cpython/sentinel.pxd was added
  /usr/lib/python3.15/site-packages/Cython/Includes/libc/stdbool.pxd was added
  /usr/lib/python3.15/site-packages/Cython/LZSS.cpython-315-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Cython/LZSS.py was added
  /usr/lib/python3.15/site-packages/Cython/__pycache__/LZSS.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Cython/_shared.cpython-315-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Cython/Utility/Exceptions_Cy.pyx was added
  /usr/lib/python3.15/site-packages/Cython/Utility/MatchCase.c was added
  /usr/lib/python3.15/site-packages/Cython/Utility/MatchCase_Cy.pyx was added
  /usr/lib/python3.15/site-packages/Cython/__init__.pyi was removed
  /usr/lib/python3.15/site-packages/Cython/Shadow.pyi was removed
  /usr/lib/python3.15/site-packages/Cython/Utility/Printing.c was removed

--===============3551468093725138829==--
