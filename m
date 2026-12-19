Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10947.1797661073258506579
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 22:17:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=px2ZN4re;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=FIeNqYgX;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a28cf31bfc-53844249-b835-4575-a988-d2bafa8db7a0-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797661072;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=oeYFBcqAS/9v93zaxzkvNKFuA6xHBOpXi1ivl05DinY=;
	b=px2ZN4reOvUxUJx3z+wOH/rdA7ARZsXEfJS5l+QV0NyEhQUy0z1RgFYoxeB8h5eh
	llaAmKBfOexESL33Cn6kzWSLuIm+LkQW0J2DydSs4rHamBCVravTc7mL9eMuuu03a9z
	umPB22XtaesUQYwbTR1IrMiJqxrdn9hhx00/mDlM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797661072;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=oeYFBcqAS/9v93zaxzkvNKFuA6xHBOpXi1ivl05DinY=;
	b=FIeNqYgXNoXyw1ueNssFcgx76kVCUPnUbd7Ln0Ajg7+LA1JTOlP1F3K3F4r9jOw9
	D/5+t/qaXDUhhwSVQwHlm2ccGLeOXlv7nvP1NGsfDDs1VvphmUUEXe1DRkUE5bnZNl7
	OebLU2/AVvoW/ZqXR1vfNMVfusDSt9AOMmkRu4nk=
Content-Type: multipart/mixed; boundary="===============4898019119185648779=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] cmake,cmake-native: upgrading to 4.5.2 SUCCEEDED
Message-ID: <010101a28cf31bfc-53844249-b835-4575-a988-d2bafa8db7a0-000000@us-west-2.amazonses.com>
Date: Sat, 19 Dec 2026 06:17:52 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.19-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 06:18:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253356

--===============4898019119185648779==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *cmake,cmake-native* to *4.5.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-cmake-cmake-native-upgrade-4.5.1-4.5.2.patch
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
From 21e2262ee1e725ba13930d8b48189f601e91204a Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 19 Dec 2026 05:35:17 +0000
Subject: [PATCH] cmake,cmake-native: upgrade 4.5.1 -> 4.5.2

---
 .../cmake/{cmake-native_4.5.1.bb => cmake-native_4.5.2.bb}      | 0
 meta/recipes-devtools/cmake/cmake.inc                           | 2 +-
 meta/recipes-devtools/cmake/{cmake_4.5.1.bb => cmake_4.5.2.bb}  | 0
 3 files changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/cmake/{cmake-native_4.5.1.bb => cmake-native_4.5.2.bb} (100%)
 rename meta/recipes-devtools/cmake/{cmake_4.5.1.bb => cmake_4.5.2.bb} (100%)

diff --git a/meta/recipes-devtools/cmake/cmake-native_4.5.1.bb b/meta/recipes-devtools/cmake/cmake-native_4.5.2.bb
similarity index 100%
rename from meta/recipes-devtools/cmake/cmake-native_4.5.1.bb
rename to meta/recipes-devtools/cmake/cmake-native_4.5.2.bb
diff --git a/meta/recipes-devtools/cmake/cmake.inc b/meta/recipes-devtools/cmake/cmake.inc
index c7e3172098..b5dae4bf97 100644
--- a/meta/recipes-devtools/cmake/cmake.inc
+++ b/meta/recipes-devtools/cmake/cmake.inc
@@ -19,7 +19,7 @@ CMAKE_MAJOR_VERSION = "${@'.'.join(d.getVar('PV').split('.')[0:2])}"
 SRC_URI = "https://cmake.org/files/v${CMAKE_MAJOR_VERSION}/cmake-${PV}.tar.gz \
            "
 
-SRC_URI[sha256sum] = "a79bf33cbe05686fdf79c2bbbcfe5e8e62ad16d3d540fa737cbedfeed41fb69e"
+SRC_URI[sha256sum] = "643d30d1e939eaf827a9a8c4f1ec3ff67c2f6df9f8b90dc523f2c37eb545a2a7"
 
 UPSTREAM_CHECK_REGEX = "cmake-(?P<pver>\d+(\.\d+)+)\.tar"
 
diff --git a/meta/recipes-devtools/cmake/cmake_4.5.1.bb b/meta/recipes-devtools/cmake/cmake_4.5.2.bb
similarity index 100%
rename from meta/recipes-devtools/cmake/cmake_4.5.1.bb
rename to meta/recipes-devtools/cmake/cmake_4.5.2.bb
-- 
2.47.1


--===============4898019119185648779==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/cmake/cmake-bash-completion: PV changed from "4.5.1" to "4.5.2"
packages/x86-64-v3-poky-linux/cmake/cmake-bash-completion: PKGV changed from 4.5.1 [default] to 4.5.2 [default]
packages/x86-64-v3-poky-linux/cmake/cmake-dbg: PV changed from "4.5.1" to "4.5.2"
packages/x86-64-v3-poky-linux/cmake/cmake-dbg: PKGSIZE changed from 1472485808 to 1472379448 (-0%)
packages/x86-64-v3-poky-linux/cmake/cmake-dbg: PKGV changed from 4.5.1 [default] to 4.5.2 [default]
packages/x86-64-v3-poky-linux/cmake/cmake-dev: PV changed from "4.5.1" to "4.5.2"
packages/x86-64-v3-poky-linux/cmake/cmake-dev: PKGV changed from 4.5.1 [default] to 4.5.2 [default]
packages/x86-64-v3-poky-linux/cmake/cmake-doc: PV changed from "4.5.1" to "4.5.2"
packages/x86-64-v3-poky-linux/cmake/cmake-doc: PKGV changed from 4.5.1 [default] to 4.5.2 [default]
packages/x86-64-v3-poky-linux/cmake/cmake-locale: PV changed from "4.5.1" to "4.5.2"
packages/x86-64-v3-poky-linux/cmake/cmake-locale: PKGV changed from 4.5.1 [default] to 4.5.2 [default]
packages/x86-64-v3-poky-linux/cmake/cmake-src: PV changed from "4.5.1" to "4.5.2"
packages/x86-64-v3-poky-linux/cmake/cmake-src: FILELIST: directory renamed /usr/src/debug/cmake/4.5.1/Utilities/cmrapidhash -> /usr/src/debug/cmake/4.5.2/Utilities/cmrapidhash, directory renamed /usr/src/debug/cmake/4.5.1/Utilities/cmllpkgc -> /usr/src/debug/cmake/4.5.2/Utilities/cmllpkgc, directory renamed /usr/src/debug/cmake/4.5.1/Utilities/std/cm -> /usr/src/debug/cmake/4.5.2/Utilities/std/cm, directory renamed /usr/src/debug/cmake/4.5.1/Utilities/std/cm/bits -> /usr/src/debug/cmake/4.5.2/Utilities/std/cm/bits, directory renamed /usr/src/debug/cmake/4.5.1/Source/CTest -> /usr/src/debug/cmake/4.5.2/Source/CTest, directory renamed /usr/src/debug/cmake/4.5.1/Utilities/cmlibrhash/librhash -> /usr/src/debug/cmake/4.5.2/Utilities/cmlibrhash/librhash, directory renamed /usr/src/debug/cmake/4.5.1/Source -> /usr/src/debug/cmake/4.5.2/Source, directory renamed /usr/src/debug/cmake/4.5.1/Source/cmsys -> /usr/src/debug/cmake/4.5.2/Source/cmsys, directory renamed /usr/src/debug/cmake/4.5.1/So
 urce/kwsys -> /usr/src/debug/cmake/4.5.2/Source/kwsys, directory renamed /usr/src/debug/cmake/4.5.1/Utilities/cmelf -> /usr/src/debug/cmake/4.5.2/Utilities/cmelf, directory renamed /usr/src/debug/cmake/4.5.1/Utilities/cmlibarchive/libarchive -> /usr/src/debug/cmake/4.5.2/Utilities/cmlibarchive/libarchive, directory renamed /usr/src/debug/cmake/4.5.1/Source/CPack/IFW -> /usr/src/debug/cmake/4.5.2/Source/CPack/IFW, directory renamed /usr/src/debug/cmake/4.5.1/Utilities/cmjsoncpp/src/lib_json -> /usr/src/debug/cmake/4.5.2/Utilities/cmjsoncpp/src/lib_json, directory renamed /usr/src/debug/cmake/4.5.1/Source/CPack -> /usr/src/debug/cmake/4.5.2/Source/CPack, directory renamed /usr/src/debug/cmake/4.5.1/Utilities/cmjsoncpp/include/json -> /usr/src/debug/cmake/4.5.2/Utilities/cmjsoncpp/include/json, directory renamed /usr/src/debug/cmake/4.5.1/Utilities/std/cmext -> /usr/src/debug/cmake/4.5.2/Utilities/std/cmext, directory renamed /usr/src/debug/cmake/4.5.1/Source/LexerParser -> /usr/src/de
 bug/cmake/4.5.2/Source/LexerParser
packages/x86-64-v3-poky-linux/cmake/cmake-src: PKGSIZE changed from 11593931 to 11595101 (+0%)
packages/x86-64-v3-poky-linux/cmake/cmake-src: PKGV changed from 4.5.1 [default] to 4.5.2 [default]
packages/x86-64-v3-poky-linux/cmake/cmake-staticdev: PV changed from "4.5.1" to "4.5.2"
packages/x86-64-v3-poky-linux/cmake/cmake-staticdev: PKGV changed from 4.5.1 [default] to 4.5.2 [default]
packages/x86-64-v3-poky-linux/cmake/cmake: PV changed from "4.5.1" to "4.5.2"
packages/x86-64-v3-poky-linux/cmake/cmake: PKGSIZE changed from 57111120 to 57110994 (-0%)
packages/x86-64-v3-poky-linux/cmake/cmake: PKGV changed from 4.5.1 [default] to 4.5.2 [default]
packages/x86-64-v3-poky-linux/cmake: PV changed from "4.5.1" to "4.5.2"
packages/x86-64-v3-poky-linux/cmake: PKGV changed from 4.5.1 [default] to 4.5.2 [default]
packages/x86-64-v3-poky-linux/cmake: SRC_URI changed from "https://cmake.org/files/v4.5/cmake-4.5.1.tar.gz" to "https://cmake.org/files/v4.5/cmake-4.5.2.tar.gz"
Changes to packages/x86_64-linux/elfutils-native (sysroot):
  /usr/bin/eu-stackprof was added
Changes to packages/x86_64-linux/glib-2.0-native (sysroot):
  /usr/lib/libgio-2.0.so.0 changed symlink target from libgio-2.0.so.0.9000.3 to libgio-2.0.so.0.9000.2
  /usr/lib/libgirepository-2.0.so.0 changed symlink target from libgirepository-2.0.so.0.9000.3 to libgirepository-2.0.so.0.9000.2
  /usr/lib/libglib-2.0.so.0 changed symlink target from libglib-2.0.so.0.9000.3 to libglib-2.0.so.0.9000.2
  /usr/lib/libgmodule-2.0.so.0 changed symlink target from libgmodule-2.0.so.0.9000.3 to libgmodule-2.0.so.0.9000.2
  /usr/lib/libgobject-2.0.so.0 changed symlink target from libgobject-2.0.so.0.9000.3 to libgobject-2.0.so.0.9000.2
  /usr/lib/libgthread-2.0.so.0 changed symlink target from libgthread-2.0.so.0.9000.3 to libgthread-2.0.so.0.9000.2
  /usr/lib/libgio-2.0.so.0.9000.3 moved to /usr/lib/libgio-2.0.so.0.9000.2
  /usr/lib/libgirepository-2.0.so.0.9000.3 moved to /usr/lib/libgirepository-2.0.so.0.9000.2
  /usr/lib/libglib-2.0.so.0.9000.3 moved to /usr/lib/libglib-2.0.so.0.9000.2
  /usr/lib/libgmodule-2.0.so.0.9000.3 moved to /usr/lib/libgmodule-2.0.so.0.9000.2
  /usr/lib/libgobject-2.0.so.0.9000.3 moved to /usr/lib/libgobject-2.0.so.0.9000.2
  /usr/lib/libgthread-2.0.so.0.9000.3 moved to /usr/lib/libgthread-2.0.so.0.9000.2

--===============4898019119185648779==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

Changes to packages/x86_64-linux/elfutils-native (sysroot):
  /usr/bin/eu-stackprof was added
Changes to packages/x86_64-linux/glib-2.0-native (sysroot):
  /usr/lib/libgio-2.0.so.0 changed symlink target from libgio-2.0.so.0.9000.3 to libgio-2.0.so.0.9000.2
  /usr/lib/libgirepository-2.0.so.0 changed symlink target from libgirepository-2.0.so.0.9000.3 to libgirepository-2.0.so.0.9000.2
  /usr/lib/libglib-2.0.so.0 changed symlink target from libglib-2.0.so.0.9000.3 to libglib-2.0.so.0.9000.2
  /usr/lib/libgmodule-2.0.so.0 changed symlink target from libgmodule-2.0.so.0.9000.3 to libgmodule-2.0.so.0.9000.2
  /usr/lib/libgobject-2.0.so.0 changed symlink target from libgobject-2.0.so.0.9000.3 to libgobject-2.0.so.0.9000.2
  /usr/lib/libgthread-2.0.so.0 changed symlink target from libgthread-2.0.so.0.9000.3 to libgthread-2.0.so.0.9000.2
  /usr/lib/libgio-2.0.so.0.9000.3 moved to /usr/lib/libgio-2.0.so.0.9000.2
  /usr/lib/libgirepository-2.0.so.0.9000.3 moved to /usr/lib/libgirepository-2.0.so.0.9000.2
  /usr/lib/libglib-2.0.so.0.9000.3 moved to /usr/lib/libglib-2.0.so.0.9000.2
  /usr/lib/libgmodule-2.0.so.0.9000.3 moved to /usr/lib/libgmodule-2.0.so.0.9000.2
  /usr/lib/libgobject-2.0.so.0.9000.3 moved to /usr/lib/libgobject-2.0.so.0.9000.2
  /usr/lib/libgthread-2.0.so.0.9000.3 moved to /usr/lib/libgthread-2.0.so.0.9000.2

--===============4898019119185648779==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-cmake-cmake-native-upgrade-4.5.1-4.5.2.patch"

RnJvbSAyMWUyMjYyZWUxZTcyNWJhMTM5MzBkOGI0ODE4OWY2MDFlOTEyMDRhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMTkgRGVjIDIwMjYgMDU6MzU6MTcgKzAwMDAKU3ViamVjdDogW1BBVENIXSBj
bWFrZSxjbWFrZS1uYXRpdmU6IHVwZ3JhZGUgNC41LjEgLT4gNC41LjIKCi0tLQogLi4uL2NtYWtl
L3tjbWFrZS1uYXRpdmVfNC41LjEuYmIgPT4gY21ha2UtbmF0aXZlXzQuNS4yLmJifSAgICAgIHwg
MAogbWV0YS9yZWNpcGVzLWRldnRvb2xzL2NtYWtlL2NtYWtlLmluYyAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHwgMiArLQogbWV0YS9yZWNpcGVzLWRldnRvb2xzL2NtYWtlL3tjbWFrZV80LjUu
MS5iYiA9PiBjbWFrZV80LjUuMi5iYn0gIHwgMAogMyBmaWxlcyBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9jbWFrZS97
Y21ha2UtbmF0aXZlXzQuNS4xLmJiID0+IGNtYWtlLW5hdGl2ZV80LjUuMi5iYn0gKDEwMCUpCiBy
ZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL2NtYWtlL3tjbWFrZV80LjUuMS5iYiA9PiBjbWFr
ZV80LjUuMi5iYn0gKDEwMCUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2Nt
YWtlL2NtYWtlLW5hdGl2ZV80LjUuMS5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9jbWFrZS9j
bWFrZS1uYXRpdmVfNC41LjIuYmIKc2ltaWxhcml0eSBpbmRleCAxMDAlCnJlbmFtZSBmcm9tIG1l
dGEvcmVjaXBlcy1kZXZ0b29scy9jbWFrZS9jbWFrZS1uYXRpdmVfNC41LjEuYmIKcmVuYW1lIHRv
IG1ldGEvcmVjaXBlcy1kZXZ0b29scy9jbWFrZS9jbWFrZS1uYXRpdmVfNC41LjIuYmIKZGlmZiAt
LWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9jbWFrZS9jbWFrZS5pbmMgYi9tZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvY21ha2UvY21ha2UuaW5jCmluZGV4IGM3ZTMxNzIwOTguLmI1ZGFlNGJmOTcg
MTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9jbWFrZS9jbWFrZS5pbmMKKysrIGIv
bWV0YS9yZWNpcGVzLWRldnRvb2xzL2NtYWtlL2NtYWtlLmluYwpAQCAtMTksNyArMTksNyBAQCBD
TUFLRV9NQUpPUl9WRVJTSU9OID0gIiR7QCcuJy5qb2luKGQuZ2V0VmFyKCdQVicpLnNwbGl0KCcu
JylbMDoyXSl9IgogU1JDX1VSSSA9ICJodHRwczovL2NtYWtlLm9yZy9maWxlcy92JHtDTUFLRV9N
QUpPUl9WRVJTSU9OfS9jbWFrZS0ke1BWfS50YXIuZ3ogXAogICAgICAgICAgICAiCiAKLVNSQ19V
Uklbc2hhMjU2c3VtXSA9ICJhNzliZjMzY2JlMDU2ODZmZGY3OWMyYmJiY2ZlNWU4ZTYyYWQxNmQz
ZDU0MGZhNzM3Y2JlZGZlZWQ0MWZiNjllIgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjY0M2QzMGQx
ZTkzOWVhZjgyN2E5YThjNGYxZWMzZmY2N2MyZjZkZjlmOGI5MGRjNTIzZjJjMzdlYjU0NWEyYTci
CiAKIFVQU1RSRUFNX0NIRUNLX1JFR0VYID0gImNtYWtlLSg/UDxwdmVyPlxkKyhcLlxkKykrKVwu
dGFyIgogCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvY21ha2UvY21ha2VfNC41
LjEuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvY21ha2UvY21ha2VfNC41LjIuYmIKc2ltaWxh
cml0eSBpbmRleCAxMDAlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9jbWFrZS9j
bWFrZV80LjUuMS5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL2NtYWtlL2NtYWtl
XzQuNS4yLmJiCi0tIAoyLjQ3LjEKCg==

--===============4898019119185648779==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="cmake-native-changelog.txt"

CMake 4.2 Release Notes
***********************

.. only:: html
  .. contents::
Changes made since CMake 4.1 include the following.

New Features
============

File-Based API
--------------

Generators
----------

Platforms
---------

Command-Line
------------

Commands
--------

Variables
---------

Properties
----------

Modules
-------

Generator Expressions
---------------------

CPack
-----

Deprecated and Removed Features
===============================

Other Changes
=============

Updates
=======

Changes made since CMake 4.2.0 include the following.

4.2.1
-----

4.2.2
-----

4.2.3, 4.2.4, 4.2.5, 4.2.6, 4.2.7, 4.2.8, 4.2.9
-----------------------------------------------

CMake 4.3 Release Notes
***********************

.. only:: html
  .. contents::
Changes made since CMake 4.2 include the following.

New Features
============

Common Package Specification
----------------------------

.. |CPS| replace:: Common Package Specification

Instrumentation
---------------

Presets
-------

File-Based API
--------------

Platforms
---------

Command-Line
------------

Commands
--------

Variables
---------

Properties
----------

Modules
-------

Generator Expressions
---------------------

CTest
-----

CPack
-----

Deprecated and Removed Features
===============================

Other Changes
=============

Updates
=======

Changes made since CMake 4.3.0 include the following.

4.3.1, 4.3.2
------------

4.3.3
-----

4.3.4
-----

4.3.5, 4.3.6, 4.3.7
-------------------

CMake 4.4 Release Notes
***********************

.. only:: html
  .. contents::
Changes made since CMake 4.3 include the following.

New Features
============

Diagnostics
-----------

Presets
-------

File-Based API
--------------

Instrumentation
---------------

Generators
----------

Languages
---------

Compilers
---------

  The ``ASM_POASM`` language was added to support the Pelles Macro Assembler.

Command-Line
------------

Commands
--------

File Sets
---------

Variables
---------

Environment Variables
---------------------

Properties
----------

Modules
-------

Generator Expressions
---------------------

Swift
-----

CTest
-----

  The :variable:`CTEST_CONFIGURE_PRESET`, :variable:`CTEST_BUILD_PRESET`,
  :variable:`CTEST_TEST_PRESET`, :variable:`CTEST_PRESET`, and
  :variable:`CTEST_PRESETS_FILE` variables may be used to specify preset
  arguments to the above commands in a :ref:`Dashboard Client` script or
  on the :program:`ctest` command line via the
  :ctest-dashboard-option:`-D` option.

CPack
-----

Deprecated and Removed Features
===============================

Other Changes
=============

Updates
=======

Changes made since CMake 4.4.0 include the following.

4.4.1
-----

4.4.2
-----

4.4.3
-----

4.4.4, 4.4.5, 4.4.6
-------------------

CMake 4.5 Release Notes
***********************

.. only:: html
  .. contents::
Changes made since CMake 4.4 include the following.

New Features
============

Diagnostics
-----------

Presets
-------

File-Based API
--------------

Instrumentation
---------------

Generators
----------

Languages
---------

Compilers
---------

Command-Line
------------

Commands
--------

File Sets
---------

Variables
---------

Environment Variables
---------------------

Properties
----------

Modules
-------

Generator Expressions
---------------------

Autogen
-------

CTest
-----

CPack
-----

Deprecated and Removed Features
===============================

Other Changes
=============

.. |CPS| replace:: Common Package Specification

Updates
=======

Changes made since CMake 4.5.0 include the following.

4.5.1
-----

4.5.2
-----

--===============4898019119185648779==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="cmake-changelog.txt"

CMake 4.2 Release Notes
***********************

.. only:: html
  .. contents::
Changes made since CMake 4.1 include the following.

New Features
============

File-Based API
--------------

Generators
----------

Platforms
---------

Command-Line
------------

Commands
--------

Variables
---------

Properties
----------

Modules
-------

Generator Expressions
---------------------

CPack
-----

Deprecated and Removed Features
===============================

Other Changes
=============

Updates
=======

Changes made since CMake 4.2.0 include the following.

4.2.1
-----

4.2.2
-----

4.2.3, 4.2.4, 4.2.5, 4.2.6, 4.2.7, 4.2.8, 4.2.9
-----------------------------------------------

CMake 4.3 Release Notes
***********************

.. only:: html
  .. contents::
Changes made since CMake 4.2 include the following.

New Features
============

Common Package Specification
----------------------------

.. |CPS| replace:: Common Package Specification

Instrumentation
---------------

Presets
-------

File-Based API
--------------

Platforms
---------

Command-Line
------------

Commands
--------

Variables
---------

Properties
----------

Modules
-------

Generator Expressions
---------------------

CTest
-----

CPack
-----

Deprecated and Removed Features
===============================

Other Changes
=============

Updates
=======

Changes made since CMake 4.3.0 include the following.

4.3.1, 4.3.2
------------

4.3.3
-----

4.3.4
-----

4.3.5, 4.3.6, 4.3.7
-------------------

CMake 4.4 Release Notes
***********************

.. only:: html
  .. contents::
Changes made since CMake 4.3 include the following.

New Features
============

Diagnostics
-----------

Presets
-------

File-Based API
--------------

Instrumentation
---------------

Generators
----------

Languages
---------

Compilers
---------

  The ``ASM_POASM`` language was added to support the Pelles Macro Assembler.

Command-Line
------------

Commands
--------

File Sets
---------

Variables
---------

Environment Variables
---------------------

Properties
----------

Modules
-------

Generator Expressions
---------------------

Swift
-----

CTest
-----

  The :variable:`CTEST_CONFIGURE_PRESET`, :variable:`CTEST_BUILD_PRESET`,
  :variable:`CTEST_TEST_PRESET`, :variable:`CTEST_PRESET`, and
  :variable:`CTEST_PRESETS_FILE` variables may be used to specify preset
  arguments to the above commands in a :ref:`Dashboard Client` script or
  on the :program:`ctest` command line via the
  :ctest-dashboard-option:`-D` option.

CPack
-----

Deprecated and Removed Features
===============================

Other Changes
=============

Updates
=======

Changes made since CMake 4.4.0 include the following.

4.4.1
-----

4.4.2
-----

4.4.3
-----

4.4.4, 4.4.5, 4.4.6
-------------------

CMake 4.5 Release Notes
***********************

.. only:: html
  .. contents::
Changes made since CMake 4.4 include the following.

New Features
============

Diagnostics
-----------

Presets
-------

File-Based API
--------------

Instrumentation
---------------

Generators
----------

Languages
---------

Compilers
---------

Command-Line
------------

Commands
--------

File Sets
---------

Variables
---------

Environment Variables
---------------------

Properties
----------

Modules
-------

Generator Expressions
---------------------

Autogen
-------

CTest
-----

CPack
-----

Deprecated and Removed Features
===============================

Other Changes
=============

.. |CPS| replace:: Common Package Specification

Updates
=======

Changes made since CMake 4.5.0 include the following.

4.5.1
-----

4.5.2
-----

--===============4898019119185648779==--
