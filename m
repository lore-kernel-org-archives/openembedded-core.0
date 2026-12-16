Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5353.1797404083972453791
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=csfby78I;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=DBr098tf;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a27da1c453-0f21eea7-3e29-4384-93dc-f849a2215999-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404083;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=BJtBzEWANXzsTFVII3RWwavJq/XN/4/bP3kzHUGjzBA=;
	b=csfby78I1/pSJbcwIJHJXUaFJerafhSjAj5airUy+B187CQ40O01GZh8mquxDgoC
	ztYxBffusyuYZXRbwOsrzGQnvIWQUc25f1GM9RXrHj/xrmDLloLCTyVhFN7U35mbBxx
	SJh6nv24hpXiNW35L6I8jZLTXrMupCiML24TaxcA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404083;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=BJtBzEWANXzsTFVII3RWwavJq/XN/4/bP3kzHUGjzBA=;
	b=DBr098tfRz9Lbgj45hCS0vhNcLrmD9s+19G1MMW8puc/8GSzlIZbbuGIBldB41EJ
	O96TfoWB72fXzmNMSZ7q3vSXICNvrTLpzEsxjvTczPZVGoIyYF8mrvaC2MfezYFRN2e
	n/u0dr5HaGOPjTC0Anw/4I4Ex5oSSe8DHYepo5KQ=
Content-Type: multipart/mixed; boundary="===============4877625428410785382=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Jose Quaresma <quaresma.jose@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] glslang: upgrading to 1.4.370.0 SUCCEEDED
Message-ID: <010101a27da1c453-0f21eea7-3e29-4384-93dc-f849a2215999-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253049

--===============4877625428410785382==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *glslang* to *1.4.370.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-glslang-upgrade-1.4.363.0-1.4.370.0.patch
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
From 9fe00314222c8b1565181b96ef544f57b5bfe5a1 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 06:19:12 +0000
Subject: [PATCH] glslang: upgrade 1.4.363.0 -> 1.4.370.0

## 16.7.0 2026-12-01
### New Extensions
### New Features
### Built-in Functions and Variables
### Descriptor Heap
### Bindless Textures
### Stricter Checks
### HLSL
### Bug Fixes
### Build
---
 .../glslang/glslang/0001-generate-glslang-pkg-config.patch    | 4 ++--
 .../glslang/{glslang_1.4.363.0.bb => glslang_1.4.370.0.bb}    | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)
 rename meta/recipes-graphics/glslang/{glslang_1.4.363.0.bb => glslang_1.4.370.0.bb} (96%)

diff --git a/meta/recipes-graphics/glslang/glslang/0001-generate-glslang-pkg-config.patch b/meta/recipes-graphics/glslang/glslang/0001-generate-glslang-pkg-config.patch
index b000dabff9..1c89130e4e 100644
--- a/meta/recipes-graphics/glslang/glslang/0001-generate-glslang-pkg-config.patch
+++ b/meta/recipes-graphics/glslang/glslang/0001-generate-glslang-pkg-config.patch
@@ -1,4 +1,4 @@
-From 347ba2f438483f66d14fa0e8ef7baf828ed6be92 Mon Sep 17 00:00:00 2001
+From c5af406fbe8ea7f684796e07173b1d0455d03cda Mon Sep 17 00:00:00 2001
 From: Jose Quaresma <quaresma.jose@gmail.com>
 Date: Sun, 7 Feb 2021 01:30:39 +0000
 Subject: [PATCH] generate glslang pkg-config
@@ -15,7 +15,7 @@ Signed-off-by: Jose Quaresma <quaresma.jose@gmail.com>
  create mode 100644 glslang/glslang.pc.cmake.in
 
 diff --git a/glslang/CMakeLists.txt b/glslang/CMakeLists.txt
-index 1bf4c1f2..9a05cbaf 100644
+index 9a6b1496..6334740c 100644
 --- a/glslang/CMakeLists.txt
 +++ b/glslang/CMakeLists.txt
 @@ -256,6 +256,8 @@ if(GLSLANG_ENABLE_INSTALL)
diff --git a/meta/recipes-graphics/glslang/glslang_1.4.363.0.bb b/meta/recipes-graphics/glslang/glslang_1.4.370.0.bb
similarity index 96%
rename from meta/recipes-graphics/glslang/glslang_1.4.363.0.bb
rename to meta/recipes-graphics/glslang/glslang_1.4.370.0.bb
index 1a92e89564..a3b2822c83 100644
--- a/meta/recipes-graphics/glslang/glslang_1.4.363.0.bb
+++ b/meta/recipes-graphics/glslang/glslang_1.4.370.0.bb
@@ -8,7 +8,7 @@ HOMEPAGE = "https://www.khronos.org/opengles/sdk/tools/Reference-Compiler"
 LICENSE = "Apache-2.0 AND BSD-2-Clause AND BSD-3-Clause AND MIT AND GPL-3.0-or-later WITH Bison-exception-2.2"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=50ff9d0fcde2d5b953ebe431c48e34e3"
 
-SRCREV = "e1b562a8bed273a02f30b59b66a5d499793cede5"
+SRCREV = "d1af4663be4afac702c852479b233a93272165b9"
 SRC_URI = "git://github.com/KhronosGroup/glslang.git;protocol=https;branch=main;tag=vulkan-sdk-${PV} \
            file://0001-generate-glslang-pkg-config.patch \
            "
-- 
2.47.1


--===============4877625428410785382==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/glslang/glslang-dbg: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/glslang/glslang-dbg: PKGSIZE changed from 55584384 to 52891816 (-5%)
packages/x86-64-v3-poky-linux/glslang/glslang-dbg: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/glslang/glslang-dbg: FILELIST: removed "/usr/lib/.debug/libSPIRV.so.16.6.0 /usr/lib/.debug/libglslang.so.16.6.0 /usr/lib/.debug/libglslang-default-resource-limits.so.16.6.0", added "/usr/lib/.debug/libSPIRV.so.16.7.0 /usr/lib/.debug/libglslang-default-resource-limits.so.16.7.0 /usr/lib/.debug/libglslang.so.16.7.0"
packages/x86-64-v3-poky-linux/glslang/glslang-dev: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/glslang/glslang-dev: PKGSIZE changed from 447919 to 451359 (+1%)
packages/x86-64-v3-poky-linux/glslang/glslang-dev: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/glslang/glslang-doc: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/glslang/glslang-doc: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/glslang/glslang-locale: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/glslang/glslang-locale: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/glslang/glslang-src: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/glslang/glslang-src: PKGSIZE changed from 6440803 to 6523653 (+1%)
packages/x86-64-v3-poky-linux/glslang/glslang-src: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/glslang/glslang-src: FILELIST: directory renamed /usr/src/debug/glslang/1.4.363.0/glslang/MachineIndependent/preprocessor -> /usr/src/debug/glslang/1.4.370.0/glslang/MachineIndependent/preprocessor, directory renamed /usr/src/debug/glslang/1.4.363.0/glslang/ResourceLimits -> /usr/src/debug/glslang/1.4.370.0/glslang/ResourceLimits, directory renamed /usr/src/debug/glslang/1.4.363.0/glslang/Include -> /usr/src/debug/glslang/1.4.370.0/glslang/Include, directory renamed /usr/src/debug/glslang/1.4.363.0/glslang/Public -> /usr/src/debug/glslang/1.4.370.0/glslang/Public, directory renamed /usr/src/debug/glslang/1.4.363.0/glslang/CInterface -> /usr/src/debug/glslang/1.4.370.0/glslang/CInterface, directory renamed /usr/src/debug/glslang/1.4.363.0/glslang -> /usr/src/debug/glslang/1.4.370.0/glslang, directory renamed /usr/src/debug/glslang/1.4.363.0/StandAlone -> /usr/src/debug/glslang/1.4.370.0/StandAlone, directory renamed /usr/src/debug/glslang/1.4.363.0/glslan
 g/MachineIndependent -> /usr/src/debug/glslang/1.4.370.0/glslang/MachineIndependent, directory renamed /usr/src/debug/glslang/1.4.363.0/SPIRV/CInterface -> /usr/src/debug/glslang/1.4.370.0/SPIRV/CInterface, directory renamed /usr/src/debug/glslang/1.4.363.0/SPIRV -> /usr/src/debug/glslang/1.4.370.0/SPIRV, directory renamed /usr/src/debug/glslang/1.4.363.0/include/glslang -> /usr/src/debug/glslang/1.4.370.0/include/glslang, directory renamed /usr/src/debug/glslang/1.4.363.0/glslang/GenericCodeGen -> /usr/src/debug/glslang/1.4.370.0/glslang/GenericCodeGen, directory renamed /usr/src/debug/glslang/1.4.363.0/glslang/OSDependent -> /usr/src/debug/glslang/1.4.370.0/glslang/OSDependent, directory renamed /usr/src/debug/glslang/1.4.363.0/glslang/HLSL -> /usr/src/debug/glslang/1.4.370.0/glslang/HLSL, directory renamed /usr/src/debug/glslang/1.4.363.0/glslang/OSDependent/Unix -> /usr/src/debug/glslang/1.4.370.0/glslang/OSDependent/Unix
packages/x86-64-v3-poky-linux/glslang/glslang-staticdev: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/glslang/glslang-staticdev: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/glslang/glslang: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/glslang/glslang: PKGSIZE changed from 4165785 to 4210841 (+1%)
packages/x86-64-v3-poky-linux/glslang/glslang: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/glslang/glslang: FILELIST: removed "/usr/lib/libglslang-default-resource-limits.so.16.6.0 /usr/lib/libglslang.so.16.6.0 /usr/lib/libSPIRV.so.16.6.0", added "/usr/lib/libglslang.so.16.7.0 /usr/lib/libSPIRV.so.16.7.0 /usr/lib/libglslang-default-resource-limits.so.16.7.0"
packages/x86-64-v3-poky-linux/glslang: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/glslang: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/glslang: SRC_URI changed from "git://github.com/KhronosGroup/glslang.git;protocol=https;branch=main;tag=vulkan-sdk-1.4.363.0 file://0001-generate-glslang-pkg-config.patch" to "git://github.com/KhronosGroup/glslang.git;protocol=https;branch=main;tag=vulkan-sdk-1.4.370.0 file://0001-generate-glslang-pkg-config.patch"
Changes to packages/x86-64-v3-poky-linux/glslang (sysroot):
  /usr/lib/libglslang-default-resource-limits.so.16 changed symlink target from libglslang-default-resource-limits.so.16.6.0 to libglslang-default-resource-limits.so.16.7.0
  /usr/lib/libglslang.so.16 changed symlink target from libglslang.so.16.6.0 to libglslang.so.16.7.0
  /usr/lib/libSPIRV.so.16 changed symlink target from libSPIRV.so.16.6.0 to libSPIRV.so.16.7.0
  /usr/lib/libglslang-default-resource-limits.so.16.6.0 moved to /usr/lib/libglslang-default-resource-limits.so.16.7.0
  /usr/lib/libglslang.so.16.6.0 moved to /usr/lib/libglslang.so.16.7.0
  /usr/lib/libSPIRV.so.16.6.0 moved to /usr/lib/libSPIRV.so.16.7.0

--===============4877625428410785382==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-glslang-upgrade-1.4.363.0-1.4.370.0.patch"

RnJvbSA5ZmUwMDMxNDIyMmM4YjE1NjUxODFiOTZlZjU0NGY1N2I1YmZlNWExIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDY6MTk6MTIgKzAwMDAKU3ViamVjdDogW1BBVENIXSBn
bHNsYW5nOiB1cGdyYWRlIDEuNC4zNjMuMCAtPiAxLjQuMzcwLjAKCiMjIDE2LjcuMCAyMDI2LTEy
LTAxCiMjIyBOZXcgRXh0ZW5zaW9ucwojIyMgTmV3IEZlYXR1cmVzCiMjIyBCdWlsdC1pbiBGdW5j
dGlvbnMgYW5kIFZhcmlhYmxlcwojIyMgRGVzY3JpcHRvciBIZWFwCiMjIyBCaW5kbGVzcyBUZXh0
dXJlcwojIyMgU3RyaWN0ZXIgQ2hlY2tzCiMjIyBITFNMCiMjIyBCdWcgRml4ZXMKIyMjIEJ1aWxk
Ci0tLQogLi4uL2dsc2xhbmcvZ2xzbGFuZy8wMDAxLWdlbmVyYXRlLWdsc2xhbmctcGtnLWNvbmZp
Zy5wYXRjaCAgICB8IDQgKystLQogLi4uL2dsc2xhbmcve2dsc2xhbmdfMS40LjM2My4wLmJiID0+
IGdsc2xhbmdfMS40LjM3MC4wLmJifSAgICB8IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMyBpbnNl
cnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1ncmFwaGljcy9n
bHNsYW5nL3tnbHNsYW5nXzEuNC4zNjMuMC5iYiA9PiBnbHNsYW5nXzEuNC4zNzAuMC5iYn0gKDk2
JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvZ2xzbGFuZy9nbHNsYW5nLzAw
MDEtZ2VuZXJhdGUtZ2xzbGFuZy1wa2ctY29uZmlnLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWdyYXBo
aWNzL2dsc2xhbmcvZ2xzbGFuZy8wMDAxLWdlbmVyYXRlLWdsc2xhbmctcGtnLWNvbmZpZy5wYXRj
aAppbmRleCBiMDAwZGFiZmY5Li4xYzg5MTMwZTRlIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMt
Z3JhcGhpY3MvZ2xzbGFuZy9nbHNsYW5nLzAwMDEtZ2VuZXJhdGUtZ2xzbGFuZy1wa2ctY29uZmln
LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy9nbHNsYW5nL2dsc2xhbmcvMDAwMS1n
ZW5lcmF0ZS1nbHNsYW5nLXBrZy1jb25maWcucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDM0
N2JhMmY0Mzg0ODNmNjZkMTRmYTBlOGVmN2JhZjgyOGVkNmJlOTIgTW9uIFNlcCAxNyAwMDowMDow
MCAyMDAxCitGcm9tIGM1YWY0MDZmYmU4ZWE3ZjY4NDc5NmUwNzE3M2IxZDA0NTVkMDNjZGEgTW9u
IFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBKb3NlIFF1YXJlc21hIDxxdWFyZXNtYS5qb3Nl
QGdtYWlsLmNvbT4KIERhdGU6IFN1biwgNyBGZWIgMjAyMSAwMTozMDozOSArMDAwMAogU3ViamVj
dDogW1BBVENIXSBnZW5lcmF0ZSBnbHNsYW5nIHBrZy1jb25maWcKQEAgLTE1LDcgKzE1LDcgQEAg
U2lnbmVkLW9mZi1ieTogSm9zZSBRdWFyZXNtYSA8cXVhcmVzbWEuam9zZUBnbWFpbC5jb20+CiAg
Y3JlYXRlIG1vZGUgMTAwNjQ0IGdsc2xhbmcvZ2xzbGFuZy5wYy5jbWFrZS5pbgogCiBkaWZmIC0t
Z2l0IGEvZ2xzbGFuZy9DTWFrZUxpc3RzLnR4dCBiL2dsc2xhbmcvQ01ha2VMaXN0cy50eHQKLWlu
ZGV4IDFiZjRjMWYyLi45YTA1Y2JhZiAxMDA2NDQKK2luZGV4IDlhNmIxNDk2Li42MzM0NzQwYyAx
MDA2NDQKIC0tLSBhL2dsc2xhbmcvQ01ha2VMaXN0cy50eHQKICsrKyBiL2dsc2xhbmcvQ01ha2VM
aXN0cy50eHQKIEBAIC0yNTYsNiArMjU2LDggQEAgaWYoR0xTTEFOR19FTkFCTEVfSU5TVEFMTCkK
ZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9nbHNsYW5nL2dsc2xhbmdfMS40LjM2
My4wLmJiIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL2dsc2xhbmcvZ2xzbGFuZ18xLjQuMzcwLjAu
YmIKc2ltaWxhcml0eSBpbmRleCA5NiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWdyYXBoaWNz
L2dsc2xhbmcvZ2xzbGFuZ18xLjQuMzYzLjAuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1ncmFw
aGljcy9nbHNsYW5nL2dsc2xhbmdfMS40LjM3MC4wLmJiCmluZGV4IDFhOTJlODk1NjQuLmEzYjI4
MjJjODMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9nbHNsYW5nL2dsc2xhbmdf
MS40LjM2My4wLmJiCisrKyBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy9nbHNsYW5nL2dsc2xhbmdf
MS40LjM3MC4wLmJiCkBAIC04LDcgKzgsNyBAQCBIT01FUEFHRSA9ICJodHRwczovL3d3dy5raHJv
bm9zLm9yZy9vcGVuZ2xlcy9zZGsvdG9vbHMvUmVmZXJlbmNlLUNvbXBpbGVyIgogTElDRU5TRSA9
ICJBcGFjaGUtMi4wIEFORCBCU0QtMi1DbGF1c2UgQU5EIEJTRC0zLUNsYXVzZSBBTkQgTUlUIEFO
RCBHUEwtMy4wLW9yLWxhdGVyIFdJVEggQmlzb24tZXhjZXB0aW9uLTIuMiIKIExJQ19GSUxFU19D
SEtTVU0gPSAiZmlsZTovL0xJQ0VOU0UudHh0O21kNT01MGZmOWQwZmNkZTJkNWI5NTNlYmU0MzFj
NDhlMzRlMyIKIAotU1JDUkVWID0gImUxYjU2MmE4YmVkMjczYTAyZjMwYjU5YjY2YTVkNDk5Nzkz
Y2VkZTUiCitTUkNSRVYgPSAiZDFhZjQ2NjNiZTRhZmFjNzAyYzg1MjQ3OWIyMzNhOTMyNzIxNjVi
OSIKIFNSQ19VUkkgPSAiZ2l0Oi8vZ2l0aHViLmNvbS9LaHJvbm9zR3JvdXAvZ2xzbGFuZy5naXQ7
cHJvdG9jb2w9aHR0cHM7YnJhbmNoPW1haW47dGFnPXZ1bGthbi1zZGstJHtQVn0gXAogICAgICAg
ICAgICBmaWxlOi8vMDAwMS1nZW5lcmF0ZS1nbHNsYW5nLXBrZy1jb25maWcucGF0Y2ggXAogICAg
ICAgICAgICAiCi0tIAoyLjQ3LjEKCg==

--===============4877625428410785382==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="glslang-changelog.txt"

## 16.7.0 2026-12-01
### New Extensions
### New Features
### Built-in Functions and Variables
### Descriptor Heap
### Bindless Textures
### Stricter Checks
### HLSL
### Bug Fixes
### Build

--===============4877625428410785382==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/glslang/glslang: FILELIST: removed "/usr/lib/libSPIRV.so.16.6.0 /usr/lib/libglslang.so.16.6.0 /usr/lib/libglslang-default-resource-limits.so.16.6.0", added "/usr/lib/libglslang-default-resource-limits.so.16.7.0 /usr/lib/libSPIRV.so.16.7.0 /usr/lib/libglslang.so.16.7.0"
Changes to packages/x86-64-v3-poky-linux/glslang (sysroot):
  /usr/lib/libglslang-default-resource-limits.so.16 changed symlink target from libglslang-default-resource-limits.so.16.6.0 to libglslang-default-resource-limits.so.16.7.0
  /usr/lib/libglslang.so.16 changed symlink target from libglslang.so.16.6.0 to libglslang.so.16.7.0
  /usr/lib/libSPIRV.so.16 changed symlink target from libSPIRV.so.16.6.0 to libSPIRV.so.16.7.0
  /usr/lib/libglslang-default-resource-limits.so.16.6.0 moved to /usr/lib/libglslang-default-resource-limits.so.16.7.0
  /usr/lib/libglslang.so.16.6.0 moved to /usr/lib/libglslang.so.16.7.0
  /usr/lib/libSPIRV.so.16.6.0 moved to /usr/lib/libSPIRV.so.16.7.0

--===============4877625428410785382==--
