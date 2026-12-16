Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5381.1797404084452069143
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=VGO+d7XE;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=KSdNgOil;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a27da1c6af-05b9dc3a-4415-495e-a47a-5862e72e904c-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404084;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=h9bSKXI1nenqcs3PlrMlrjHep2WyX4FGOUTlol0ZhbI=;
	b=VGO+d7XEwp0E5MimGrA9fASl9B3n2M/08l9o4UaEof/gQPxlViQ53sYm7cRzydcn
	bVVHLl0a9qqROE3NO5Y2+AQU64x46oCNrj63PMK3dX0uic44NJmnvjgC9I3XyN82xwR
	m4lJC7qn4Qa5cdLTKJyXtT+4Z/to0S6s+WY25Gpo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404084;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=h9bSKXI1nenqcs3PlrMlrjHep2WyX4FGOUTlol0ZhbI=;
	b=KSdNgOilRUrTUUkruTazk890/dNl0jkqOy15gklmaQBUcYcg9LvW3h8KkP+ws1RJ
	Dnq1b/syrHi70l/Mx4P9wgYgh9APknz07vaP3Zz3cST6cs88jMfUjkQpzqIoYFXEm+V
	cVxPzg0Ji2ySLZjr3DUS68tRD6xzDPLgGs1Pyvg8=
Content-Type: multipart/mixed; boundary="===============1588130541419692965=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Vincent Davis Jr <vince@underview.tech>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] vulkan-validation-layers: upgrading to 1.4.370.0 FAILED
Message-ID: <010101a27da1c6af-05b9dc3a-4415-495e-a47a-5862e72e904c-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253054

--===============1588130541419692965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *vulkan-validation-layers* to *1.4.370.0* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-vulkan-validation-layers-upgrade-1.4.363.1-1.4.370.0.patch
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
From 7a410e440b46a85b20dcdab08f121579607ce0ae Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 06:38:47 +0000
Subject: [PATCH] vulkan-validation-layers: upgrade 1.4.363.1 -> 1.4.370.0

---
 ... => vulkan-validation-layers_1.4.370.0.bb} | 52 +++++++++++++++++--
 1 file changed, 49 insertions(+), 3 deletions(-)
 rename meta/recipes-graphics/vulkan/{vulkan-validation-layers_1.4.363.1.bb => vulkan-validation-layers_1.4.370.0.bb} (48%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb b/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb
similarity index 48%
rename from meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
rename to meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb
index 9087e0c4f4..b9b5b818b9 100644
--- a/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb
@@ -1,3 +1,49 @@
+# FIXME: the LIC_FILES_CHKSUM values have been updated by 'devtool upgrade'.
+# The following is the difference between the old and the new license text.
+# Please update the LICENSE value if needed, and summarize the changes in
+# the commit message via 'License-Update:' tag.
+# (example: 'License-Update: copyright years updated.')
+#
+# The changes:
+#
+# --- LICENSE.txt
+# +++ LICENSE.txt
+# @@ -258,6 +258,32 @@
+#  DEALINGS IN THE SOFTWARE.
+#  
+#  ===========================================================================================
+# +File: layers/external/shader_abort/shader_abort_message.h
+# +File: layers/external/shader_abort/shader_abort_message.cpp
+# +
+# +MIT License
+# +
+# +Copyright (c) 2026 Spencer Fricke
+# +
+# +Permission is hereby granted, free of charge, to any person obtaining a copy
+# +of this software and associated documentation files (the "Software"), to deal
+# +in the Software without restriction, including without limitation the rights
+# +to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
+# +copies of the Software, and to permit persons to whom the Software is
+# +furnished to do so, subject to the following conditions:
+# +
+# +The above copyright notice and this permission notice shall be included in all
+# +copies or substantial portions of the Software.
+# +
+# +THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+# +IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+# +FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
+# +AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
+# +LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
+# +OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
+# +SOFTWARE.
+# +
+# +===========================================================================================
+#  File: layers/external/xxhash.h
+#  
+#  Copyright (c) 2020-2024 The Khronos Group Inc.
+# 
+#
+
 SUMMARY = "Vulkan Validation layers"
 DESCRIPTION = "Khronos official Vulkan validation layers to assist developers \
 in verifying that their applications correctly use the Vulkan API"
@@ -6,10 +52,10 @@ BUGTRACKER = "https://github.com/KhronosGroup/Vulkan-ValidationLayers"
 SECTION = "libs"
 
 LICENSE = "Apache-2.0 AND BSL-1.0 AND MIT AND BSD-2-Clause AND (Apache-2.0 WITH LLVM-exception)"
-LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=15158583155fe4efc33ea65c1370a177"
+LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=6f1a1c582a3f2aa482b2a7640c4da04d"
 
-SRC_URI = "git://github.com/KhronosGroup/Vulkan-ValidationLayers.git;branch=vulkan-sdk-1.4.363;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "317cff060893783f96d4174f50491e6374eb3714"
+SRC_URI = "git://github.com/KhronosGroup/Vulkan-ValidationLayers.git;branch=main;protocol=https;tag=vulkan-sdk-${PV}"
+SRCREV = "8f746234a8b4db6e0f1f2c24124b9135d7a4b81f"
 
 REQUIRED_DISTRO_FEATURES = "vulkan"
 
-- 
2.47.1


--===============1588130541419692965==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-vulkan-validation-layers-upgrade-1.4.363.1-1.4.370.0.patch"

RnJvbSA3YTQxMGU0NDBiNDZhODViMjBkY2RhYjA4ZjEyMTU3OTYwN2NlMGFlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDY6Mzg6NDcgKzAwMDAKU3ViamVjdDogW1BBVENIXSB2
dWxrYW4tdmFsaWRhdGlvbi1sYXllcnM6IHVwZ3JhZGUgMS40LjM2My4xIC0+IDEuNC4zNzAuMAoK
LS0tCiAuLi4gPT4gdnVsa2FuLXZhbGlkYXRpb24tbGF5ZXJzXzEuNC4zNzAuMC5iYn0gfCA1MiAr
KysrKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgNDkgaW5zZXJ0aW9ucygrKSwgMyBk
ZWxldGlvbnMoLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3t2dWxrYW4t
dmFsaWRhdGlvbi1sYXllcnNfMS40LjM2My4xLmJiID0+IHZ1bGthbi12YWxpZGF0aW9uLWxheWVy
c18xLjQuMzcwLjAuYmJ9ICg0OCUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNz
L3Z1bGthbi92dWxrYW4tdmFsaWRhdGlvbi1sYXllcnNfMS40LjM2My4xLmJiIGIvbWV0YS9yZWNp
cGVzLWdyYXBoaWNzL3Z1bGthbi92dWxrYW4tdmFsaWRhdGlvbi1sYXllcnNfMS40LjM3MC4wLmJi
CnNpbWlsYXJpdHkgaW5kZXggNDglCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1ncmFwaGljcy92
dWxrYW4vdnVsa2FuLXZhbGlkYXRpb24tbGF5ZXJzXzEuNC4zNjMuMS5iYgpyZW5hbWUgdG8gbWV0
YS9yZWNpcGVzLWdyYXBoaWNzL3Z1bGthbi92dWxrYW4tdmFsaWRhdGlvbi1sYXllcnNfMS40LjM3
MC4wLmJiCmluZGV4IDkwODdlMGM0ZjQuLmI5YjViODE4YjkgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2FuLXZhbGlkYXRpb24tbGF5ZXJzXzEuNC4zNjMuMS5i
YgorKysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi12YWxpZGF0aW9uLWxh
eWVyc18xLjQuMzcwLjAuYmIKQEAgLTEsMyArMSw0OSBAQAorIyBGSVhNRTogdGhlIExJQ19GSUxF
U19DSEtTVU0gdmFsdWVzIGhhdmUgYmVlbiB1cGRhdGVkIGJ5ICdkZXZ0b29sIHVwZ3JhZGUnLgor
IyBUaGUgZm9sbG93aW5nIGlzIHRoZSBkaWZmZXJlbmNlIGJldHdlZW4gdGhlIG9sZCBhbmQgdGhl
IG5ldyBsaWNlbnNlIHRleHQuCisjIFBsZWFzZSB1cGRhdGUgdGhlIExJQ0VOU0UgdmFsdWUgaWYg
bmVlZGVkLCBhbmQgc3VtbWFyaXplIHRoZSBjaGFuZ2VzIGluCisjIHRoZSBjb21taXQgbWVzc2Fn
ZSB2aWEgJ0xpY2Vuc2UtVXBkYXRlOicgdGFnLgorIyAoZXhhbXBsZTogJ0xpY2Vuc2UtVXBkYXRl
OiBjb3B5cmlnaHQgeWVhcnMgdXBkYXRlZC4nKQorIworIyBUaGUgY2hhbmdlczoKKyMKKyMgLS0t
IExJQ0VOU0UudHh0CisjICsrKyBMSUNFTlNFLnR4dAorIyBAQCAtMjU4LDYgKzI1OCwzMiBAQAor
IyAgREVBTElOR1MgSU4gVEhFIFNPRlRXQVJFLgorIyAgCisjICA9PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09CisjICtGaWxlOiBsYXllcnMvZXh0ZXJuYWwvc2hhZGVyX2Fib3J0L3No
YWRlcl9hYm9ydF9tZXNzYWdlLmgKKyMgK0ZpbGU6IGxheWVycy9leHRlcm5hbC9zaGFkZXJfYWJv
cnQvc2hhZGVyX2Fib3J0X21lc3NhZ2UuY3BwCisjICsKKyMgK01JVCBMaWNlbnNlCisjICsKKyMg
K0NvcHlyaWdodCAoYykgMjAyNiBTcGVuY2VyIEZyaWNrZQorIyArCisjICtQZXJtaXNzaW9uIGlz
IGhlcmVieSBncmFudGVkLCBmcmVlIG9mIGNoYXJnZSwgdG8gYW55IHBlcnNvbiBvYnRhaW5pbmcg
YSBjb3B5CisjICtvZiB0aGlzIHNvZnR3YXJlIGFuZCBhc3NvY2lhdGVkIGRvY3VtZW50YXRpb24g
ZmlsZXMgKHRoZSAiU29mdHdhcmUiKSwgdG8gZGVhbAorIyAraW4gdGhlIFNvZnR3YXJlIHdpdGhv
dXQgcmVzdHJpY3Rpb24sIGluY2x1ZGluZyB3aXRob3V0IGxpbWl0YXRpb24gdGhlIHJpZ2h0cwor
IyArdG8gdXNlLCBjb3B5LCBtb2RpZnksIG1lcmdlLCBwdWJsaXNoLCBkaXN0cmlidXRlLCBzdWJs
aWNlbnNlLCBhbmQvb3Igc2VsbAorIyArY29waWVzIG9mIHRoZSBTb2Z0d2FyZSwgYW5kIHRvIHBl
cm1pdCBwZXJzb25zIHRvIHdob20gdGhlIFNvZnR3YXJlIGlzCisjICtmdXJuaXNoZWQgdG8gZG8g
c28sIHN1YmplY3QgdG8gdGhlIGZvbGxvd2luZyBjb25kaXRpb25zOgorIyArCisjICtUaGUgYWJv
dmUgY29weXJpZ2h0IG5vdGljZSBhbmQgdGhpcyBwZXJtaXNzaW9uIG5vdGljZSBzaGFsbCBiZSBp
bmNsdWRlZCBpbiBhbGwKKyMgK2NvcGllcyBvciBzdWJzdGFudGlhbCBwb3J0aW9ucyBvZiB0aGUg
U29mdHdhcmUuCisjICsKKyMgK1RIRSBTT0ZUV0FSRSBJUyBQUk9WSURFRCAiQVMgSVMiLCBXSVRI
T1VUIFdBUlJBTlRZIE9GIEFOWSBLSU5ELCBFWFBSRVNTIE9SCisjICtJTVBMSUVELCBJTkNMVURJ
TkcgQlVUIE5PVCBMSU1JVEVEIFRPIFRIRSBXQVJSQU5USUVTIE9GIE1FUkNIQU5UQUJJTElUWSwK
KyMgK0ZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFIEFORCBOT05JTkZSSU5HRU1FTlQu
IElOIE5PIEVWRU5UIFNIQUxMIFRIRQorIyArQVVUSE9SUyBPUiBDT1BZUklHSFQgSE9MREVSUyBC
RSBMSUFCTEUgRk9SIEFOWSBDTEFJTSwgREFNQUdFUyBPUiBPVEhFUgorIyArTElBQklMSVRZLCBX
SEVUSEVSIElOIEFOIEFDVElPTiBPRiBDT05UUkFDVCwgVE9SVCBPUiBPVEhFUldJU0UsIEFSSVNJ
TkcgRlJPTSwKKyMgK09VVCBPRiBPUiBJTiBDT05ORUNUSU9OIFdJVEggVEhFIFNPRlRXQVJFIE9S
IFRIRSBVU0UgT1IgT1RIRVIgREVBTElOR1MgSU4gVEhFCisjICtTT0ZUV0FSRS4KKyMgKworIyAr
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQorIyAgRmlsZTogbGF5ZXJzL2V4dGVy
bmFsL3h4aGFzaC5oCisjICAKKyMgIENvcHlyaWdodCAoYykgMjAyMC0yMDI0IFRoZSBLaHJvbm9z
IEdyb3VwIEluYy4KKyMgCisjCisKIFNVTU1BUlkgPSAiVnVsa2FuIFZhbGlkYXRpb24gbGF5ZXJz
IgogREVTQ1JJUFRJT04gPSAiS2hyb25vcyBvZmZpY2lhbCBWdWxrYW4gdmFsaWRhdGlvbiBsYXll
cnMgdG8gYXNzaXN0IGRldmVsb3BlcnMgXAogaW4gdmVyaWZ5aW5nIHRoYXQgdGhlaXIgYXBwbGlj
YXRpb25zIGNvcnJlY3RseSB1c2UgdGhlIFZ1bGthbiBBUEkiCkBAIC02LDEwICs1MiwxMCBAQCBC
VUdUUkFDS0VSID0gImh0dHBzOi8vZ2l0aHViLmNvbS9LaHJvbm9zR3JvdXAvVnVsa2FuLVZhbGlk
YXRpb25MYXllcnMiCiBTRUNUSU9OID0gImxpYnMiCiAKIExJQ0VOU0UgPSAiQXBhY2hlLTIuMCBB
TkQgQlNMLTEuMCBBTkQgTUlUIEFORCBCU0QtMi1DbGF1c2UgQU5EIChBcGFjaGUtMi4wIFdJVEgg
TExWTS1leGNlcHRpb24pIgotTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRS50eHQ7
bWQ1PTE1MTU4NTgzMTU1ZmU0ZWZjMzNlYTY1YzEzNzBhMTc3IgorTElDX0ZJTEVTX0NIS1NVTSA9
ICJmaWxlOi8vTElDRU5TRS50eHQ7bWQ1PTZmMWExYzU4MmEzZjJhYTQ4MmIyYTc2NDBjNGRhMDRk
IgogCi1TUkNfVVJJID0gImdpdDovL2dpdGh1Yi5jb20vS2hyb25vc0dyb3VwL1Z1bGthbi1WYWxp
ZGF0aW9uTGF5ZXJzLmdpdDticmFuY2g9dnVsa2FuLXNkay0xLjQuMzYzO3Byb3RvY29sPWh0dHBz
O3RhZz12dWxrYW4tc2RrLSR7UFZ9IgotU1JDUkVWID0gIjMxN2NmZjA2MDg5Mzc4M2Y5NmQ0MTc0
ZjUwNDkxZTYzNzRlYjM3MTQiCitTUkNfVVJJID0gImdpdDovL2dpdGh1Yi5jb20vS2hyb25vc0dy
b3VwL1Z1bGthbi1WYWxpZGF0aW9uTGF5ZXJzLmdpdDticmFuY2g9bWFpbjtwcm90b2NvbD1odHRw
czt0YWc9dnVsa2FuLXNkay0ke1BWfSIKK1NSQ1JFViA9ICI4Zjc0NjIzNGE4YjRkYjZlMGYxZjJj
MjQxMjRiOTEzNWQ3YTRiODFmIgogCiBSRVFVSVJFRF9ESVNUUk9fRkVBVFVSRVMgPSAidnVsa2Fu
IgogCi0tIAoyLjQ3LjEKCg==

--===============1588130541419692965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2019 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the qemux86_64 sysroot...done.
Removing 1 recipes from the x86-64-v3 sysroot...done.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-0255ff9b32ec03f8b566d40a7a33cd7f86fe61f8"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:0255ff9b32ec03f8b566d40a7a33cd7f86fe61f8"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 156 Local 143 Mirrors 0 Missed 13 Current 429 (91% match, 97% complete)
done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 1297 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_recipe_qa)
NOTE: Running task 1406 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_create_recipe_spdx)
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_recipe_qa: Started
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1419 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_fetch)
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_fetch: Started
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_fetch: Succeeded
NOTE: Running task 1420 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_unpack)
NOTE: Running task 1421 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_unpack: Started
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_unpack: Succeeded
NOTE: Running task 1422 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_patch)
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_patch: Started
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_patch: Succeeded
NOTE: Running task 1423 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1424 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_generate_toolchain_file)
NOTE: Running task 1425 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_populate_lic)
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_generate_toolchain_file: Started
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_populate_lic: Started
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1426 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_configure)
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_populate_lic: Succeeded
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_configure: Started
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_configure: Succeeded
NOTE: Running task 1427 of 1438 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_compile)
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_compile: Started
Log data follows:
| DEBUG: Executing shell function do_compile
| NOTE: VERBOSE=1 cmake --build /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build --target all --
| Change Dir: '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build'
| 
| Run Build Command(s): ninja -v -j 16 all
| [0/2] /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot-native/usr/bin/cmake -P /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build/CMakeFiles/VerifyGlobs.cmake
| [1/259] cd /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0 && /srv/pokybuild/yocto-worker/auh/build/buildtools/sysroots/x86_64-pokysdk-linux/usr/bin/python3 scripts/generate_settings.py
| [2/259] /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot-native/usr/bin/x86_64-poky-linux/x86_64-poky-linux-g++ --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot -DVK_ENABLE_BETA_EXTENSIONS -DVK_USE_PLATFORM_WAYLAND_KHR -DVK_USE_PLATFORM_XCB_KHR -DVK_USE_PLATFORM_XLIB_KHR -DVK_USE_PLATFORM_XLIB_XRANDR_EXT -Dvvl_EXPORTS -isystem /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/external -isystem /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/. -isystem /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/v
 ulkan -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security  --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot  -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0=/usr/src/debug/vulkan-validation-layers/1.4.370.0  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build=/usr/src/debug/vulkan-validation-layers/1.4.370.0  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot-native=  -pipe
  -fvisibility-inlines-hidden  -std=c++17 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -Wall -Wextra -Wpointer-arith -Wno-unused-parameter -MD -MT layers/CMakeFiles/vvl.dir/vvl.cpp.o -MF layers/CMakeFiles/vvl.dir/vvl.cpp.o.d -o layers/CMakeFiles/vvl.dir/vvl.cpp.o -c /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vvl.cpp
| [3/259] /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot-native/usr/bin/x86_64-poky-linux/x86_64-poky-linux-g++ --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot -DSPV_ENABLE_UTILITY_CODE -DVK_ENABLE_BETA_EXTENSIONS -DVK_USE_PLATFORM_WAYLAND_KHR -DVK_USE_PLATFORM_XCB_KHR -DVK_USE_PLATFORM_XLIB_KHR -DVK_USE_PLATFORM_XLIB_XRANDR_EXT -I/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/. -I/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan -isystem /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/exter
 nal -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security  --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot  -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0=/usr/src/debug/vulkan-validation-layers/1.4.370.0  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build=/usr/src/debug/vulkan-validation-layers/1.4.370.0  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot-native=  -pipe -
 fvisibility-inlines-hidden  -std=c++17 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -Wall -Wextra -Wpointer-arith -Wno-unused-parameter -Winvalid-pch -x c++-header -include /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build/layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx -MD -MT layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx.gch -MF layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx.gch.d -o layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx.gch -c /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build/layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx.cxx
| FAILED: [code=1] layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx.gch
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot-native/usr/bin/x86_64-poky-linux/x86_64-poky-linux-g++ --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot -DSPV_ENABLE_UTILITY_CODE -DVK_ENABLE_BETA_EXTENSIONS -DVK_USE_PLATFORM_WAYLAND_KHR -DVK_USE_PLATFORM_XCB_KHR -DVK_USE_PLATFORM_XLIB_KHR -DVK_USE_PLATFORM_XLIB_XRANDR_EXT -I/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/. -I/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan -isystem /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/external -m64
  -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security  --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot  -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0=/usr/src/debug/vulkan-validation-layers/1.4.370.0  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build=/usr/src/debug/vulkan-validation-layers/1.4.370.0  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/recipe-sysroot-native=  -pipe -fvisibil
 ity-inlines-hidden  -std=c++17 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -Wall -Wextra -Wpointer-arith -Wno-unused-parameter -Winvalid-pch -x c++-header -include /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build/layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx -MD -MT layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx.gch -MF layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx.gch.d -o layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx.gch -c /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build/layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx.cxx
| In file included from /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/vk_dispatch_table_helper.h:32,
|                  from /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/./chassis/validation_object.h:44,
|                  from /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/state_tracker/state_tracker.h:25,
|                  from /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build/layers/CMakeFiles/vvl_core.dir/cmake_pch.hxx:36,
|                  from <command-line>:
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/vk_layer_dispatch_table.h:177:5: error: 'PFN_vkGetPhysicalDeviceCooperativeVectorPropertiesEXT' does not name a type; did you mean 'PFN_vkGetPhysicalDeviceCooperativeVectorPropertiesNV'?
|   177 |     PFN_vkGetPhysicalDeviceCooperativeVectorPropertiesEXT GetPhysicalDeviceCooperativeVectorPropertiesEXT;
|       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |     PFN_vkGetPhysicalDeviceCooperativeVectorPropertiesNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/vk_layer_dispatch_table.h:199:5: error: 'PFN_vkGetPhysicalDeviceInternalHandleNV' does not name a type; did you mean 'PFN_vkGetPhysicalDeviceFeatures2'?
|   199 |     PFN_vkGetPhysicalDeviceInternalHandleNV GetPhysicalDeviceInternalHandleNV;
|       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |     PFN_vkGetPhysicalDeviceFeatures2
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/vk_layer_dispatch_table.h:871:5: error: 'PFN_vkConvertCooperativeVectorMatrixEXT' does not name a type; did you mean 'PFN_vkConvertCooperativeVectorMatrixNV'?
|   871 |     PFN_vkConvertCooperativeVectorMatrixEXT ConvertCooperativeVectorMatrixEXT;
|       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |     PFN_vkConvertCooperativeVectorMatrixNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/vk_layer_dispatch_table.h:873:5: error: 'PFN_vkCmdConvertCooperativeVectorMatrixEXT' does not name a type; did you mean 'PFN_vkCmdConvertCooperativeVectorMatrixNV'?
|   873 |     PFN_vkCmdConvertCooperativeVectorMatrixEXT CmdConvertCooperativeVectorMatrixEXT;
|       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |     PFN_vkCmdConvertCooperativeVectorMatrixNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/vk_layer_dispatch_table.h:925:5: error: 'PFN_vkGetDeviceInternalHandleNV' does not name a type
|   925 |     PFN_vkGetDeviceInternalHandleNV GetDeviceInternalHandleNV;
|       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/vk_layer_dispatch_table.h:926:5: error: 'PFN_vkGetQueueInternalHandleNV' does not name a type
|   926 |     PFN_vkGetQueueInternalHandleNV GetQueueInternalHandleNV;
|       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/vk_layer_dispatch_table.h:927:5: error: 'PFN_vkGetCommandBufferInternalHandleNV' does not name a type
|   927 |     PFN_vkGetCommandBufferInternalHandleNV GetCommandBufferInternalHandleNV;
|       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
| In file included from /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/./chassis/validation_object.h:45:
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/./chassis/dispatch_object.h:122:5: error: 'VkPhysicalDeviceMaintenance12PropertiesKHR' does not name a type; did you mean 'VkPhysicalDeviceMaintenance10PropertiesKHR'?
|   122 |     VkPhysicalDeviceMaintenance12PropertiesKHR maintenance12_props;
|       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |     VkPhysicalDeviceMaintenance10PropertiesKHR
| In file included from /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/./chassis/dispatch_object.h:316:
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/dispatch_object_instance_methods.h:281:58: error: 'VkCooperativeVectorPropertiesEXT' has not been declared; did you mean 'VkCooperativeVectorPropertiesNV'?
|   281 |                                                          VkCooperativeVectorPropertiesEXT* pProperties);
|       |                                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                          VkCooperativeVectorPropertiesNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/dispatch_object_instance_methods.h:283:57: error: 'VkCooperativeVectorPropertiesEXT' has not been declared; did you mean 'VkCooperativeVectorPropertiesNV'?
|   283 |                                                         VkCooperativeVectorPropertiesEXT* pProperties);
|       |                                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                         VkCooperativeVectorPropertiesNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/dispatch_object_instance_methods.h:320:73: error: 'VkInternalHandleNV' has not been declared
|   320 | void GetPhysicalDeviceInternalHandleNV(VkPhysicalDevice physicalDevice, VkInternalHandleNV* pHandle);
|       |                                                                         ^~~~~~~~~~~~~~~~~~
| In file included from /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/./chassis/dispatch_object.h:414:
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/dispatch_object_device_methods.h:1012:67: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  1012 | VkResult ConvertCooperativeVectorMatrixEXT(VkDevice device, const VkConvertCooperativeVectorMatrixInfoEXT* pInfo);
|       |                                                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                   VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/dispatch_object_device_methods.h:1013:66: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  1013 | VkResult ConvertCooperativeVectorMatrixNV(VkDevice device, const VkConvertCooperativeVectorMatrixInfoEXT* pInfo);
|       |                                                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                  VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/dispatch_object_device_methods.h:1015:49: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  1015 |                                           const VkConvertCooperativeVectorMatrixInfoEXT* pInfos);
|       |                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                 VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/dispatch_object_device_methods.h:1017:48: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  1017 |                                          const VkConvertCooperativeVectorMatrixInfoEXT* pInfos);
|       |                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/dispatch_object_device_methods.h:1106:49: error: 'VkInternalHandleNV' has not been declared
|  1106 | void GetDeviceInternalHandleNV(VkDevice device, VkInternalHandleNV* pHandle);
|       |                                                 ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/dispatch_object_device_methods.h:1107:46: error: 'VkInternalHandleNV' has not been declared
|  1107 | void GetQueueInternalHandleNV(VkQueue queue, VkInternalHandleNV* pHandle);
|       |                                              ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/dispatch_object_device_methods.h:1108:70: error: 'VkInternalHandleNV' has not been declared
|  1108 | void GetCommandBufferInternalHandleNV(VkCommandBuffer commandBuffer, VkInternalHandleNV* pHandle);
|       |                                                                      ^~~~~~~~~~~~~~~~~~
| In file included from /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/./chassis/validation_object.h:140:
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_instance_methods.h:1290:77: error: 'VkCooperativeVectorPropertiesEXT' has not been declared; did you mean 'VkCooperativeVectorPropertiesNV'?
|  1290 |                                                                             VkCooperativeVectorPropertiesEXT* pProperties,
|       |                                                                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                             VkCooperativeVectorPropertiesNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_instance_methods.h:1295:75: error: 'VkCooperativeVectorPropertiesEXT' has not been declared; did you mean 'VkCooperativeVectorPropertiesNV'?
|  1295 |                                                                           VkCooperativeVectorPropertiesEXT* pProperties,
|       |                                                                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                           VkCooperativeVectorPropertiesNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_instance_methods.h:1299:76: error: 'VkCooperativeVectorPropertiesEXT' has not been declared; did you mean 'VkCooperativeVectorPropertiesNV'?
|  1299 |                                                                            VkCooperativeVectorPropertiesEXT* pProperties,
|       |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                            VkCooperativeVectorPropertiesNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_instance_methods.h:1303:76: error: 'VkCooperativeVectorPropertiesEXT' has not been declared; did you mean 'VkCooperativeVectorPropertiesNV'?
|  1303 |                                                                            VkCooperativeVectorPropertiesEXT* pProperties,
|       |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                            VkCooperativeVectorPropertiesNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_instance_methods.h:1308:74: error: 'VkCooperativeVectorPropertiesEXT' has not been declared; did you mean 'VkCooperativeVectorPropertiesNV'?
|  1308 |                                                                          VkCooperativeVectorPropertiesEXT* pProperties,
|       |                                                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                          VkCooperativeVectorPropertiesNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_instance_methods.h:1311:75: error: 'VkCooperativeVectorPropertiesEXT' has not been declared; did you mean 'VkCooperativeVectorPropertiesNV'?
|  1311 |                                                                           VkCooperativeVectorPropertiesEXT* pProperties,
|       |                                                                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                           VkCooperativeVectorPropertiesNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_instance_methods.h:1451:96: error: 'VkInternalHandleNV' has not been declared
|  1451 | virtual bool PreCallValidateGetPhysicalDeviceInternalHandleNV(VkPhysicalDevice physicalDevice, VkInternalHandleNV* pHandle,
|       |                                                                                                ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_instance_methods.h:1455:94: error: 'VkInternalHandleNV' has not been declared
|  1455 | virtual void PreCallRecordGetPhysicalDeviceInternalHandleNV(VkPhysicalDevice physicalDevice, VkInternalHandleNV* pHandle,
|       |                                                                                              ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_instance_methods.h:1457:95: error: 'VkInternalHandleNV' has not been declared
|  1457 | virtual void PostCallRecordGetPhysicalDeviceInternalHandleNV(VkPhysicalDevice physicalDevice, VkInternalHandleNV* pHandle,
|       |                                                                                               ^~~~~~~~~~~~~~~~~~
| In file included from /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/./chassis/validation_object.h:448:
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6096:86: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6096 | virtual bool PreCallValidateConvertCooperativeVectorMatrixEXT(VkDevice device, const VkConvertCooperativeVectorMatrixInfoEXT* pInfo,
|       |                                                                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                                      VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6100:84: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6100 | virtual void PreCallRecordConvertCooperativeVectorMatrixEXT(VkDevice device, const VkConvertCooperativeVectorMatrixInfoEXT* pInfo,
|       |                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                                    VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6102:85: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6102 | virtual void PostCallRecordConvertCooperativeVectorMatrixEXT(VkDevice device, const VkConvertCooperativeVectorMatrixInfoEXT* pInfo,
|       |                                                                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                                     VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6104:85: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6104 | virtual bool PreCallValidateConvertCooperativeVectorMatrixNV(VkDevice device, const VkConvertCooperativeVectorMatrixInfoEXT* pInfo,
|       |                                                                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                                     VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6108:83: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6108 | virtual void PreCallRecordConvertCooperativeVectorMatrixNV(VkDevice device, const VkConvertCooperativeVectorMatrixInfoEXT* pInfo,
|       |                                                                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                                   VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6110:84: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6110 | virtual void PostCallRecordConvertCooperativeVectorMatrixNV(VkDevice device, const VkConvertCooperativeVectorMatrixInfoEXT* pInfo,
|       |                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                                    VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6113:72: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6113 |                                                                  const VkConvertCooperativeVectorMatrixInfoEXT* pInfos,
|       |                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                        VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6118:70: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6118 |                                                                const VkConvertCooperativeVectorMatrixInfoEXT* pInfos,
|       |                                                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                      VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6121:71: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6121 |                                                                 const VkConvertCooperativeVectorMatrixInfoEXT* pInfos,
|       |                                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                       VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6124:71: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6124 |                                                                 const VkConvertCooperativeVectorMatrixInfoEXT* pInfos,
|       |                                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                       VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6129:69: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6129 |                                                               const VkConvertCooperativeVectorMatrixInfoEXT* pInfos,
|       |                                                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                     VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6132:70: error: 'VkConvertCooperativeVectorMatrixInfoEXT' does not name a type; did you mean 'VkConvertCooperativeVectorMatrixInfoNV'?
|  6132 |                                                                const VkConvertCooperativeVectorMatrixInfoEXT* pInfos,
|       |                                                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
|       |                                                                      VkConvertCooperativeVectorMatrixInfoNV
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6667:72: error: 'VkInternalHandleNV' has not been declared
|  6667 | virtual bool PreCallValidateGetDeviceInternalHandleNV(VkDevice device, VkInternalHandleNV* pHandle,
|       |                                                                        ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6671:70: error: 'VkInternalHandleNV' has not been declared
|  6671 | virtual void PreCallRecordGetDeviceInternalHandleNV(VkDevice device, VkInternalHandleNV* pHandle, const RecordObject& record_obj) {}
|       |                                                                      ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6672:71: error: 'VkInternalHandleNV' has not been declared
|  6672 | virtual void PostCallRecordGetDeviceInternalHandleNV(VkDevice device, VkInternalHandleNV* pHandle, const RecordObject& record_obj) {
|       |                                                                       ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6674:69: error: 'VkInternalHandleNV' has not been declared
|  6674 | virtual bool PreCallValidateGetQueueInternalHandleNV(VkQueue queue, VkInternalHandleNV* pHandle,
|       |                                                                     ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6678:67: error: 'VkInternalHandleNV' has not been declared
|  6678 | virtual void PreCallRecordGetQueueInternalHandleNV(VkQueue queue, VkInternalHandleNV* pHandle, const RecordObject& record_obj) {}
|       |                                                                   ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6679:68: error: 'VkInternalHandleNV' has not been declared
|  6679 | virtual void PostCallRecordGetQueueInternalHandleNV(VkQueue queue, VkInternalHandleNV* pHandle, const RecordObject& record_obj) {}
|       |                                                                    ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6680:93: error: 'VkInternalHandleNV' has not been declared
|  6680 | virtual bool PreCallValidateGetCommandBufferInternalHandleNV(VkCommandBuffer commandBuffer, VkInternalHandleNV* pHandle,
|       |                                                                                             ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6684:91: error: 'VkInternalHandleNV' has not been declared
|  6684 | virtual void PreCallRecordGetCommandBufferInternalHandleNV(VkCommandBuffer commandBuffer, VkInternalHandleNV* pHandle,
|       |                                                                                           ^~~~~~~~~~~~~~~~~~
| /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/sources/vulkan-validation-layers-1.4.370.0/layers/vulkan/generated/validation_object_device_methods.h:6686:92: error: 'VkInternalHandleNV' has not been declared
|  6686 | virtual void PostCallRecordGetCommandBufferInternalHandleNV(VkCommandBuffer commandBuffer, VkInternalHandleNV* pHandle,
|       |                                                                                            ^~~~~~~~~~~~~~~~~~
| ninja: build stopped: subcommand failed.
| 
| WARNING: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/temp/run.do_compile.2056481:152 exit 1 from 'eval ${DESTDIR:+DESTDIR=${DESTDIR} }VERBOSE=1 cmake --build '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/build' "$@" -- ${EXTRA_OECMAKE_BUILD}'
| WARNING: Backtrace (BB generated script):
| 	#1: cmake_runcmake_build, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/temp/run.do_compile.2056481, line 152
| 	#2: cmake_do_compile, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/temp/run.do_compile.2056481, line 146
| 	#3: do_compile, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/temp/run.do_compile.2056481, line 141
| 	#4: main, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/temp/run.do_compile.2056481, line 165
NOTE: recipe vulkan-validation-layers-1.4.370.0-r0: task do_compile: Failed
NOTE: Tasks Summary: Attempted 1427 tasks of which 1416 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261216063811.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261216063811.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_compile
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/temp/log.do_compile.2056481
Summary: There was 1 ERROR message, returning a non-zero exit code.
ERROR: vulkan-validation-layers-1.4.370.0-r0 do_compile: Execution of '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/temp/run.do_compile.2056481' failed with exit code 1
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-validation-layers/1.4.370.0/temp/log.do_compile.2056481
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb:do_compile) failed with exit code '1'

--===============1588130541419692965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="vulkan-validation-layers-changelog.txt"

layers: Improve acquire semaphore error messages
layers: Fix if sre in copy descriptor is destroyed
layers: Fix sampler not used in Combined Image Sampler
layers: Add 371 VUID
layers: Better stencil image error message
layers: Fix layout check for secondary command buffer
gpuav: Fix picked desc mode for validation pipes
layers: Validate LOAD_OP_CLEAR with read-only image layouts
gpuav: Fix shader stage create info acess
gpuav: Fix pipeline robustness
layers: Add missing VK_KHR_external_fence_fd VU
sync: Enable fine-grained locking
layers: Add rendering/fb object tracking
gpuav: Fix Depth copy texel math
layers: Remove CommandBufferSubState::NotifyInvalidate
layers: Fix TransformFeedback bindingCount
gpuav: Fix Variable ID clashing
layers: Validate VkRenderingInfo in vkGetDynamicRenderingTilePropertiesQCOM
gpuav: Spelling nit fixes
layers: Fix implicit command buffer reset
gpuav: Handle vkCreateFence failing
gpuav: Handle empty DSL in Descriptor Buffer
layers: Move registered acceleration structure into state map
layers: Track acceleration structure addresses at creation
layers: Fix VUID 01069 for negative lod biases
gpuav: Handle Variable Descriptor Count
layers: Coop Mat 08985 fix
layers: Fix ShaderObject Subgroup
layers: Add VK_EXT_external_semaphore_drm_syncobj
layers: Fix GeoTess Point Size
sync: Capture secondary recordings for replay
layers: Handle destroyed image in command buffer
sync: Assign opaque image addresses at bind time
build: Workaround GN
layers: Remove VK_KHR_portability_subset
build: Update to header 1.4.370
layers: Pass LogObjectList to VkRenderingInfo validation
gpuav: Rename namespace glsl to shader
tests: Test ds resolve attachment layout
layers: Fix ds resolve attachment layout
deps: Update SPIR-V for SDK
sync: Store SyncEventState by value
tests: Fix AMD coherent memory dependency
layers: Handle destroyed pipelines
gpuav: Handle pipeline robustness
sync: Deep copy event state when validating secondary
layers: Remove ASHostGeomCacheInitializer
gpuav: Convert BDA pass to use AccessPath
layers: Redo atexit workaround
layers: Add missing object tracking for DGC
gpuav: Fix DGC with VertexAttributeFetchOob pass
sync: Lock statistics while reading them for a report
layers: Fix Heap Reserved Range locking
layers: Fix data race on queue debug labels
layers: Fix reading VkRenderingInputAttachmentIndexInfo from CB
layers: Fix vkSetLatencySleepModeNV threading
layers: Move 03357 outside pSizes check
scripts: Fix Slang compiltation
layers: Use per-mip slice counts for 3d layout transitions
layers: Refactor image mip extent helpers
layers: Fix structs in interface locations
gpuav: Fix not replacing Ids in AccessPath
tests: Remove unused DescriptorPool::CreateInfo
gpuav: Add ShaderAbort support
layers: Fix template descriptor lifetime
layers: Fix TaskPayload not handled with spec constant
layers: Check nested structs in Location decorated blocks
layers: Remove VK_AMD_draw_indirect_count
thread: Prevent leaks in threading
sync: Validate argument buffer reads for indirect count draws
gpuav: Collect indirect draw counts for syncval
layers: Handle aliased memory in DAC
layers: Add DGC note around null layout
layers: Fix DescriptorMode interaction logic
layers: Ignore BufferBlock for Uniform 8/16-bit storage checks
gpuav: Stop using VkBufferMemoryBarrier
gpuav: Fix dumped file names
layers: Better hint for 00997
layers: Revert reserved range heap offset
layers: Fix object tracker for reused oldSwapchain images
tests: Fix mimalloc memory leak
gpuav: Fix forward pointers
gpuav: BDA atomic and off-by-one
layers: Fix VUID function name for 09600
tests: Test MSAA with WSI for 01430
layers: Add maxShaderAbortMessageSize VU
gpuav: Handle global undef pointers
layers: Remove 01564
tests: Fix GPU-AV Tess tests
gpuav: Handle loop headers
layers: Add CoopMat null descriptor check
tests: Add a InitGpuAvFrameworkForRayTracing
layers: Upstream shader object EXT fixes
gpuav: Skip data race pass on Subgroup shared barriers
layers: Add missing cmd validation
gpuav: Skip opacity micromap builds in BLAS validation
spirv: Use spirv.hpp result/type helper
gpuav: Include count buffer offset in descriptor range
scripts: Update deps
tests: Test VK_NULL_HANDLE in AS reference
layers: Allow VK_NULL_HANDLE instance references
tests: Use VkDeviceQueueCreateFlags
tests: Add option to initialize vkt::Device with a protected queue
layers: Validate event 01182 VUID
layers: Update VUs for 1.4.369
layers: Breakup manual_PreCallValidateCreateGraphicsPipelines
layers: Fix pipeline stage level robustness
tests: Line rasterization with discard enable
layers: Fix 02766 with rasterizerDiscardEnable
build: Update to header 1.4.369
layers: Pass ignored attachmentCount for Windows Intel bug
layers: Fix ownership transfers for 3d images with maintenance9
layers: Cache CanTransitionDepthSlices per image
layers: Add hint for vkGetDeviceFaultReportsKHR
layers: Fix subtle off by one issues
tests: Test vkCreateRenderPass2
layers: Add missing PostCallRecordCreateRenderPass2
layers: Add missing alias functions
sync: Track semaphores and fences in vkQueueBindSparse
layers: Fix 06594 message loc
tests: Use vkt::DescriptorHeap
layers: Add new heap offset zero check
tests: Add more deferred syncval tests
Support for ARM64X builds (#13736)\
layers: Upstream ShaderObject
sync: Fix fence wait for wait-before-signal submits
tests: Test deferred syncval state tracking
layers: Nit fixes for DGC
build: Stop disabling MSVC warning 4267 in tests
layers: Normalize image layout ranges using encoder bounds
docs: Update AGENTS.md for build/testing
sync: Preserve state updates in deferred validation
sync: Add deferred full validation option
tests: Test MSRTSS with VkImageSwapchainCreateInfoKHR
layers: Update valid swapchain flags
layers: Upstream untyped pointer fixes
tests: Test ignored lineStippleFactor
layers: Fix 02767 checking wrong dynamic state
build: Stop disabling MSVC warnings 4324, 4389, 4457 and 4702
gpuav: Flush debug printf messages on device loss
dump: Improve DGC
gpuav: Try to log error buffers on device loss
gpuav: Validate OpCopyMemorySized in Sanitizer pass
tests: Use zero batches for empty queue submissions
sync: Skip repeated timeline host waits
sync: Execute queue commands
tests: DGC helper
gpuav: Document not supporting OpExpectKHR
gpuav: Handle untyped pointers and fix AccessChain searching
sync: Track when submit commands are ready for replay
gpuav: Dedicated InstrumentationError out struct
gpuav: Handle OpUndef casted
layers: Skip layout checks for unaccessed descriptor array elements
layers: Fix ci
layers: Fix 13017 location
gpuav: Add OpAssumeTrueKHR pass
sync: Update validator state for replay
sync: Keep image state for replay after view destruction
sync: Preserve semaphore, fence and event data for replay
gpuav: Fix immutable samplers handling
layers: Handle garbage pAttachments in color blend
sync: Use recordings instead of command buffer state
layers: Comment zero id partial timing report limitation
layers: Track early presentation timing completions
layers: Fix stage count validation for ordered present queries
layers: Match presentation timing reports by present id
build: Copy slang DLLs once for all test executables
layers: Synchronize access to presentation timing queries
layers: Fix present timing retirement and ignore failed queries
build: Skip the layer's import library with MSVC
layers: Add missing VK_SPARSE_MEMORY_BIND_METADATA_BIT VU
gpuav: Dont mix stringstream with printf
layers: Split 01211 by aspectMask
build: Build the layer as vvl_core plus a thin module
layers: Add FDM/FSR with ShaderObject flag
layers: Fix count-only presentation timing queries
layers: Fix 11365 VUID for TF
deps: Update SPIRV-Tools
layers: Upstream future extension fixes
sync: Account for color attachment write masks and enables
layers: Handle maxDescriptorHeapEmbeddedSamplers with unique samplers
sync: Fix assert for secondaries without debug labels
gpuav: Fix QueueSubstate destruction
layers: Move process-wide Tracy code to profiling_layer.cpp
build: Regenerate chassis.cpp without exported entry points
layers: Move exported entry points out of chassis.cpp
sync: Misc refactors and renames
sync: Store AccessLog as value
sync: Remove AlternateResourceUsage
layers: Fix StateObject::InUse deadlock
layers: Fix vkCmdCopyMemoryKHR tracking
tests: Upstream TestICD fixes
sync: Remove command buffer context self-reference
gpuav: Fix OpBitcast from OpSpecConstantComposite to BDA
ci: Add VK_KHRONOS_PROFILES_PROFILE_CACHE
layers: Fix SpecConstant for GetConstantValueById
layers: Add VK_EXT_vertex_address_binding_unrestricted
layers: Misc perf fixes for spirv parsing
sync: Keep command buffer recordings for retire-time reporting
build: Update to header 1.4.368
layers: Add VK_QCOM_data_graph_model built-in model validation
tests: Add positive test for issue 4646
layers: Add VK_VALVE_video_encode_rgb_conversion
ci: Shared TestICD Github runs
sync: Add QueueSubmitCommand
sync: Update ResolveLastBatch helper
ci: Fix Github Cache thrashing
layers: Remove StateObject::Invalid
ci: Build dependency without ASAN
ci: Seperate video runs
tests: Speedup slow sync tests
sync: Add AcquireNextImageCommand and cleanup
layers: Add VK_QCOM_data_graph_model engine validation
build: Link libnativewindow instead of libandroid
sync: Add QueuePresentCommand
sync: Add commands to replay semaphore and swapchain destruction
sync: Add ResourceDestroyedCommand
layers: Handle OpConstantSizeOf better
layers: Add more missing VK_EXT_opacity_micromap
dump: Upstream future fixes
ci: Run Min/Max core only in UBSAN
ci: Skip GPU-AV test in Github CI
ci: Fix CI cache
scripts: More misc tweaks to vendor unimplemented list
scripts: List per-vendor for remaining VUs
layers: Add VK_QCOM_data_graph_model cache validation
layers: Fix vkSetLatencyMarkerNV
settings: Update GPU-AV settings
scripts: Fix generate_source.py
scripts: Fix generate_settings.py
layers: Fix present wait retires unsynchronized batches
layers: Wait for removed submissions to finish retirement
layers: Label VUID 12543
layers: Handle ImageView destroyed in CB
layesr: Fix null VkShaderCreateInfoEXT layout
layers: Add VK_KHR_maintenance12
layers: Fix VK_VALVE_fragment_density_map_layered
layers: Fix VkRenderPassPerformanceCountersByRegionBeginInfoARM
layers: Fix VUID Churn 366
layers: Update DynamicState from 366 header
layers: Fix externalFormatResolve false positive with GPL
docs: Describe policy around ASAN issue reports
tests: Size the vector in NegativeMemory.AllocationCount
build: Update to header 1.4.367
sync: Fix timeline host wait resolves wrong signal
deps: Shallow clone deps
layers: Fix VK_DYNAMIC_STATE_COLOR_BLEND_ADVANCED_EXT null check
scripts: Improve tests.py
build: Gate in-tree settings and SPIR-V codegen behind VVL_CODEGEN
layers: Add 3D subresource checks for CopyMemoryToImageIndirect
layers: Use switch over IsValueIn
docs: Add a AGENTS.md to get better LLM issues
deps: Update SPIRV-Tools
deps: Update SPIRV-Header and use ToString helpers
layers: Handle bad descriptor sets all the way in vkUpdateDescriptorSets
gpuav: Fix RT in AccessPath
tests: Enable safe mode for RT tests
sync: Add HostResetEventCommand
sync: Add SignalSemaphoreCommand
tests: Add workaround for S24 QCOM bug
sync: Add host wait commands
sync: Add initial queue command support
tests: Restrict event test to mock icd
layers: Fix oldSwapchain created from a different VkSurface
tests: Fix Mutable Descriptor tests
layers: Handle DeviceAddressBindingReport
layers: Handle VK_EXT_metal_object image bind error
layers: Fix CoopMat int signedness
gpuav: Fix null AS assignment in instrumentation
tests: Fix MissingPresentModesCreateInfoFifoLatestReadyFeature
tests: Remove bad external memory test
gpuav: Per queue submission GpuResourcesManager
layers: Cleanup FragmentShadingRate
layers: Fix Multiview false positives
layers: Fix vkCmdClearDepthStencilImage
layers: VUID Churn 366
layers: Add new Heap range overlap check
build: Update to header 1.4.366
layers: Upstream VK_EXT_descriptor_heap fixes
tests: Fix on old Intel Mesa driver
deps: Update VUL
layers: Fix stateless render pass race condition
sync: Report prior layout transition barrier
layers: Add DAC support to Vertex Buffers
layers: Check vertex attribute alignment for vkCmdBindVertexBuffers3KHR
ci: Publish nightly builds of VVL
legacy: Handle extension promotion
sync: Add layouts and subresource range to barrier errors
layers: Add ValidateMemoryRangeBarrier and check for zero size
gpuav: Remove old DescriptorBuffer code
gpuav: Do less work when settings are not enabled
gpuav: Gate code behind GPU-AV setting
layers: Fix maxComputeSharedMemorySize
build: Add missing files to VS solution explorer
sync: Hint when external dependency misses initial transition
sync: Hint when external dependency misses final transition
layers: Fix VkPipelineRenderingCreateInfo when ignore
gpuav: Only allocate descriptor hashing when on
layers: Fixed checks for VUIDs 9734, 9883, 9721
layers: Better Depth copy comment
gpuav: Fix Copying 5 bytes for D32S8
layers: Skip 07609 for subpasses without color attachments
gpuav: Support desc heaps in buffer validation
layers: Allow more per-view render areas than views
sync: Fix semaphore host wait for cross-queue synchronization
sync: Fix compressed image range encoding
layers: Handle video with OOB queueFamilyIndex
layers: Fix shader object specialization loc
tests: Fix cooperative matrix SPIR-V subgroup requirements
layers: Fix Heap struct offset into maxPushDataSize
layers: Handle 32-bit overflow vkCmdBindDescriptorSets
layers: Catch Attachment Index OOB
layers: Handle OpConstantComposite for ConstOffsets
layers: Fix OpTypeCooperativeMatrixKHR check
layers: Fix GPU Hang with copying VK_REMAINING_ARRAY_LAYERS
bp: Fix various crashes
layers: Fix MappedMemory VK_WHOLE_SIZE
layers: Fix Win32 and Window external
layers: Fix vertexAttributeInstanceRateDivisor
layers: Small perf work for vertex/fragment draws
layers: Fix matching combined image sampler binding
layers: Skip dynamic rasterizationSamples check during custom resolve
gpuav: Add frame ID to error messages
layers: Fix dynamicRenderingUnusedAttachments false positive
layers: Validate separate stencil usage in image barriers
layers: Misc message cleanup
layers: Add missing VK_NV_framebuffer_mixed_samples
layers: Map MSRTSS swapchain flag to swapchain images
tests: Test resource type sampler mapping
layers: Fix matching sampler binding
layers: Report command in image layout messages
layers: Add DGC Heap maxPushDataSize
layers: DAC stride when queryCount is 1
layers: Handle empty Descriptor Buffer layout
layers: Fix maxDrawCount off by one
bp: Remove read-to-read barrier warnings
layers: Validate advancedBlendOp
layers: Fix Nested Secondary false positive
layers: Add Copying Descriptor with zero count
layers: Report the import VUID of the struct that was used
layers: Handle UINT32_MAX bindings
layers: Fix false positive advance blending
layers: Add misc video fixes
deps: Update SPIRV-Tools
layers: Better message for missing features
layers: Cleanup qfo_release_buffer_barrier_map
layers: Fix more misc off by one
layers: Fix Multiview off by one
sync: Keep strided entries when resolving subpass contexts
thread: Erase CB from map in DestroyCommandPool
layers: Fix IMG Filter and CustomResolve feature
layers: Better maintenance hints
layers: Make sanitizer happy
tests: Make sanitizer happy
layers: Descriptor Buffer with Inline UBO
layers: Add graphicsPipelineLibraryIndependentInterpolationDecoration
layers: Fix graphics stateless data management
layers: Erase Swapchain image debug names
scripts: Fix regex in inspect_gpuav_spirv
layers: Fix race with multithreaded deferred operations
layers: Fix false positive for nested inherited framebuffer
dump: Unify logic and misc fixes
layers: Add DGC memoryTypeIndex check
layers: Add missing Mesh DGC
sync: Add strided entries to the access map
gpuav: Handle ShaderObject with non descriptor mode
gpuav: Fix leaking instrumented shaders SPIR-V
layers: Fix stride with dynamic state and vkCmdBindVertexBuffers3KHR
layers: RT Fixes
gpuav: Rework scoped GPU-AV regex
layers: Add Win32 WSI opaque handle
layers: Allow present semaphore reuse after queue/device idle
layers: Fix Tessellation Topology
layers: Fix PointSize with Line Topology
dump: Fix DGC copy info size
dump: Remove explicit std::dec now
dump: Add Hex helper
layers: Fix OpArrayLength with PUSH_ADDRESS
layers: Fix false positive for YCbCr indexing
layers: Fix SharedMemory with multiple entry points
layers: Fix DGC false positive
layers: Fix ShaderObject not setting color blend state
layers: Add Preserve Input checks
layers: Fix false positive using null index buffer
layers: Add missing AHB ExternalResolve
layers: Fix groupCountZ being zero
layers: Too complex to add RT VU
layers: Fix Tessellation Location
tests: GPL with dynamic ms state
layers: Fix 06631 when ms state is dynamic
layers: Fix clip cull
layers: Fix using LogWarning
layers: Fix Sparse Image false positive
layers: Fix SampleMask dynamic state
layers: Reject QUEUE_FAMILY_IGNORED in ownership transfers
layers: Fix DSL ObjectLifetime
layers: Check maintenance9 feature
layers: Workaround VkImageCreateFlags2CreateInfoKHR::flag optional
build: Skip GPU-AV shader compilation when cross compiling
layers: Fix Descriptor Buffer usage
layers: Fix PushDescriptor with Embedded samplers
layers: Fix dynamic state false positives
layers: Fix custom resolve subpass count
layers: Fix RenderPass false positives
layers: Fix various misc false positives
sync: Reuse hazard detection routine
layers: Fix vkResetQueryPool
layers: Use UnwrapPnextChainHandles
layers: Create layout range generators on demand
layers: Reduce SPIRV copies and use move
layers: Remove handles from DescriptorIdPool
bp: Fix levelCount and event not clearing
layers: Move Protected VUs to table
layers: Use 32-bit subresource indices
ci: Build with Profiles Library off
docs: LLM fixes
layers: Add <cmath> for std::nextafter
layers: Add FormatProperty query cache
layers: Skip null DSLs in FDM2 pipeline layout check
layers: Comment on thread registration lifetime
layers: Handle VK_INCOMPLETE in PostCallRecordCreatePipelineBinariesKHR
bp: Track SortAndBind per command buffer
sync: Erase access entries by state or range
sync: Pass access states to hazard detectors
sync: Pass access state to barrier callbacks
ci: Up subject line length to 80
build: Fix GN dependencies
deps: Update SPIRV-Tools
bp: Fix VendorSpecificTag use after free
tests: Fix memory leaks
layers: Fix reading colorAttachment when uninitialised
tests: Fix 'validaiton' typos
layers: Fix 'validaiton' typos
docs: Fix 'validaiton' typos
sync: Simplify access state resolution
layers: Fix VK_EXT_device_memory_report handle wrapping
gpuav: Fix C4706 for older MSVC compilers
layers: Fix compute stateless data management
tests: Cover all RT SPIR-V storage classes
gpuav: Add entry point name to dumped shader files
git: Update gitignore
github: Remove `current` label on issue close
layers: Add 03592
layers: Remove VK_NV_ray_tracing
layers: Improve vkGetDeviceProcAddr perf
tests: Test in-use tracking with multiple host signals
gpuav: Call spvContextDestroy in GpuValidateShader
tests: Use explicit bad pointer in BDA test
tests: Initialize indirect copy command in DestroyOne* tests
tests: Use explicit bad pointer in GPL BDA tests
tests: Remove advanced blending multiple color attachment assumption
tests: Descriptor indexing test checks for update-after-bind
tests: Fix device local/host visible mutual exclusion assumption
tests: Ensure 1.0 instance does not use 1.1 entrypoint
tests: Include <exception> for toolchains which don't include it indirectly
tests: Clean up logic for caller-owned pnext chain
tests: Fix gtest threadsafe helper exclusion
build: Make VS test target at it was
layers: Mark some external sync/memory VUs not possible
layers: Use VUL SetCodeNoCopy
layers: Add d3d11 external memory vuids
layers: Split and rename subresource adapter
layers: Handle GPL PreRaster with null stages
layers: Fix OOB of mutable descriptor list
tests: Fix descriptor heap tests
settings: Remove GPU-AV and Core perf warning
layers: Add missing LocalRead barriers
layers: Fix build
layers: Move local DataGraph state out of vvl::Pipeline
layers: Fix memory leaking debug util names
layers: Reduce memory for non-sparse buffer/images
thread: Fix bogus CreateSharedSwapchainsKHR
layers: Reduce wasteful spirv allocations
layers: Remove VkFilterCubicImageViewImageFormatPropertiesEXT
layers: Static empty DecorationSet
layers: Ban direct heap access of data for EXT
layers: Fix memory leak of dsl_read_only_map
layers: Only register atext once
deps: Update VUL and Profiles
tests: Test GPL with dynamic rendering input attachment
layers: Fix 09652 false positive
tests: Fix CmdBuildPartitionedAccelerationStructuresNV
tests: Fix more NV RT tests
tests: Addd VK_ERROR_FULL_SCREEN_EXCLUSIVE_MODE_LOST_EXT test
tests: Use compressed texture like comment says
tests: Add FB Destroy test
layers: Better image layout message
bp: Fix ImageBarrierAccessLayout flags
scripts: Remove feature_requirements_helper from verify check
bp: Add SampleShading with FragmentShadingRate
bp: Fix sync off-by-one
build: Use PCH for VVL and tests
bp: Better ImageBarrirAccessLayout message
sync: Update all access states imported into a gap
scripts: Fix appending the VulkanObject
scripts: Add missing Dynamic State exclusiveScissorEnable
scripts: Typo and spelling fixes
scripts: Fix copying GetInstancePromotionInfoMap
scripts: Remove unused code gen
tests: Add SetVertexInput to pipeline helper
build: Update to header v1.4.365
gpuav: Use Pointer type size for coopmat stride
build: Remove needless waits 2
build: Change VVL source files compile order
build: Remove needless waits
build: Remove duplicated TUs
tests: Speed up build time when modifying a test
build: Move InitValidationObjects out of dispatch_object.cpp
gpuav: Fix spirv generation
layers: Validate memory backing of deferred swapchain images
scripts: Fix density map stage ordering
layers: Improve VUIDs file compilation
scripts: Remove dedup sType
scripts: Cleanup spirv validation
tests: Remove wsi_state.h dependency
gpuav: Fix Copy memory indirect validation
scripts: INVALID_EMPTY string OOB
legacy: Report vkEnumerateDeviceLayerProperties once
scripts: VUID churn
layers: Check dedicated export handle types at allocation
sync: Separate video resource types
gpuav: Validate BLAS are built in TLAS builds
sync: Fix secondary draw validation
gpuav: Validate mesh draws with device address commands
sync: Remove swapchain reference from PresentedImageRecord
scripts: Show where shaders are generated from
scripts: Add Slang support on Mac
tests: Add GPL vkt::Pipeline helper
tests: More nit fixes
tests: Remove InitHostVisibleWithData
tests: Rename mapping helpers
tests: Use helpers everywhere
layers: Update AS description message
tests: Misc fixes
layers: ValidateDescriptorSetAndBindingMappingEXT
sync: Fix tracking of synchronized present accesses 2
gpuav: Clamp SetMeshOutputsEXT counts in safe mode
tests: Add SetDynamicRendering helper for pipeline
sync: Move barrier code
layers: Allow color access for depth/stencil resolves in BP
layers: Finish VK_EXT_graphics_pipeline_library
docs: Cleanup debug_printf.md
layers: Add 08899 for GPL
layers: Revert heap props rename
layers: Create common dynamic state functions
layers: Validate 01586 for same-format plane views
dump: Misc fixes and improvments
tests: Fix vkGetDeviceFaultReportsKHR
sync: Remove unused tag count
dump: Fix grammar and spelling
layers: Fix && instead of & for heap warning
docs: Update syncval usage
tests: Fix SharedMemory test on RADV
build: Update to header v1.4.364

--===============1588130541419692965==--
