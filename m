Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5354.1797404084282159593
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=NJ7FZu8l;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=N9r7bDpN;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a27da1c503-bb52484b-40ce-4571-ae86-8b780ddff71d-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404083;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=bN+Sivyibhtyat3XQK0T7m9AEyl1V05MlNyDQ7GzwS0=;
	b=NJ7FZu8lQDdAuk7cwlzofcQvjhq1+xZ97t6JReGqRT8PCeLcFcXGeRd7BxqFKp1o
	0sl0WBpUEl+q1RzgryJKn0zvC00u3c/0p9+HELJyWTxixBK+1fdItzlhdHvXkcs9vN0
	EA1sihjZu89WPBZizTJmCq1GEFJi9ZJUrowGsg98=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404083;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=bN+Sivyibhtyat3XQK0T7m9AEyl1V05MlNyDQ7GzwS0=;
	b=N9r7bDpNpGNup5NOE+Y0nWC69/Qd3dCRhCrXM/1vLh46vxEiwublQqR2xorXTY19
	ITDxJnC2U3pI3iP62jeNIkl5WEz5HGA1KpMe1eGNUMXFmfMsqqAo4uHXm+yrQlRJQ35
	Y1LmSlx8eEDdS2fkZerrPnlqFGM8PZyBKwrcBvBw=
Content-Type: multipart/mixed; boundary="===============7587784139596658836=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] vulkan-tools: upgrading to 1.4.370.0 FAILED
Message-ID: <010101a27da1c503-bb52484b-40ce-4571-ae86-8b780ddff71d-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253050

--===============7587784139596658836==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *vulkan-tools* to *1.4.370.0* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-vulkan-tools-upgrade-1.4.363.0-1.4.370.0.patch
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
From 7b188a1b9648041ace32d312ccf7dd8ae21f7b05 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 06:32:51 +0000
Subject: [PATCH] vulkan-tools: upgrade 1.4.363.0 -> 1.4.370.0

vulkaninfo: Remove usage of portability subset & enumeration extensions
build: Update to header 1.4.370
ci: Ensure cache step can find the deps
ci: Remove adding ccache to path on macos
build: Reference correct folder in local CI
ci: Remove redundant comments
ci: Add deps caching to mingw
cube: Bundle prebuilt macOS drivers and update portability handling
ci: Windows to use Ninja Multi-Config generator
build: Use multi-config generators with update_deps
ci: Enable caching in github actions
ci: Remove workaround for ASAN
ci: Format cmake commands in tools.yml
build: Download MoltenVK instead of building
build: Update update_deps.py with improvements
vulkaninfo: Write empty arrays instead of "NULL" in the JSON outputs
vulkaninfo: Fix crash in xlib when display isn't set
vulkaninfo: Format with clang-format-22
Add desktop file and icon for vkcubepp as well
Add .desktop file for vkcube
build: Update to header 1.4.369
ci: Run codegen with clang-format-22
ci: Update to newer ubuntu CI runners
build: Update to header 1.4.368
build: Update to header 1.4.367
build: Update to header 1.4.366
cube: roundtrip to ensure all globals are processed
vulkaninfo: Host Memory Types enumeration
vulkaninfo: no-date argument to omit json date field
cube: Recreate suboptimal swapchains
cube: Catch when a surfaces currentExtent is 0,0
build: Update to header v1.4.365
vulkaninfo: Error when multiple output formats are given
build: Update to header v1.4.364
---
 .../{vulkan-tools_1.4.363.0.bb => vulkan-tools_1.4.370.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-tools_1.4.363.0.bb => vulkan-tools_1.4.370.0.bb} (96%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-tools_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb
similarity index 96%
rename from meta/recipes-graphics/vulkan/vulkan-tools_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb
index b987c1af7f..b1043fadbd 100644
--- a/meta/recipes-graphics/vulkan/vulkan-tools_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb
@@ -7,7 +7,7 @@ SECTION = "libs"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-Tools.git;branch=main;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "6fe2055cf2fa921d52a4c6a31528cfc279a6977f"
+SRCREV = "3013c784b9227d953e405510c176fe6145c01da4"
 
 inherit cmake features_check pkgconfig
 ANY_OF_DISTRO_FEATURES = "x11 wayland"
-- 
2.47.1


--===============7587784139596658836==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-vulkan-tools-upgrade-1.4.363.0-1.4.370.0.patch"

RnJvbSA3YjE4OGExYjk2NDgwNDFhY2UzMmQzMTJjY2Y3ZGQ4YWUyMWY3YjA1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDY6MzI6NTEgKzAwMDAKU3ViamVjdDogW1BBVENIXSB2
dWxrYW4tdG9vbHM6IHVwZ3JhZGUgMS40LjM2My4wIC0+IDEuNC4zNzAuMAoKdnVsa2FuaW5mbzog
UmVtb3ZlIHVzYWdlIG9mIHBvcnRhYmlsaXR5IHN1YnNldCAmIGVudW1lcmF0aW9uIGV4dGVuc2lv
bnMKYnVpbGQ6IFVwZGF0ZSB0byBoZWFkZXIgMS40LjM3MApjaTogRW5zdXJlIGNhY2hlIHN0ZXAg
Y2FuIGZpbmQgdGhlIGRlcHMKY2k6IFJlbW92ZSBhZGRpbmcgY2NhY2hlIHRvIHBhdGggb24gbWFj
b3MKYnVpbGQ6IFJlZmVyZW5jZSBjb3JyZWN0IGZvbGRlciBpbiBsb2NhbCBDSQpjaTogUmVtb3Zl
IHJlZHVuZGFudCBjb21tZW50cwpjaTogQWRkIGRlcHMgY2FjaGluZyB0byBtaW5ndwpjdWJlOiBC
dW5kbGUgcHJlYnVpbHQgbWFjT1MgZHJpdmVycyBhbmQgdXBkYXRlIHBvcnRhYmlsaXR5IGhhbmRs
aW5nCmNpOiBXaW5kb3dzIHRvIHVzZSBOaW5qYSBNdWx0aS1Db25maWcgZ2VuZXJhdG9yCmJ1aWxk
OiBVc2UgbXVsdGktY29uZmlnIGdlbmVyYXRvcnMgd2l0aCB1cGRhdGVfZGVwcwpjaTogRW5hYmxl
IGNhY2hpbmcgaW4gZ2l0aHViIGFjdGlvbnMKY2k6IFJlbW92ZSB3b3JrYXJvdW5kIGZvciBBU0FO
CmNpOiBGb3JtYXQgY21ha2UgY29tbWFuZHMgaW4gdG9vbHMueW1sCmJ1aWxkOiBEb3dubG9hZCBN
b2x0ZW5WSyBpbnN0ZWFkIG9mIGJ1aWxkaW5nCmJ1aWxkOiBVcGRhdGUgdXBkYXRlX2RlcHMucHkg
d2l0aCBpbXByb3ZlbWVudHMKdnVsa2FuaW5mbzogV3JpdGUgZW1wdHkgYXJyYXlzIGluc3RlYWQg
b2YgIk5VTEwiIGluIHRoZSBKU09OIG91dHB1dHMKdnVsa2FuaW5mbzogRml4IGNyYXNoIGluIHhs
aWIgd2hlbiBkaXNwbGF5IGlzbid0IHNldAp2dWxrYW5pbmZvOiBGb3JtYXQgd2l0aCBjbGFuZy1m
b3JtYXQtMjIKQWRkIGRlc2t0b3AgZmlsZSBhbmQgaWNvbiBmb3IgdmtjdWJlcHAgYXMgd2VsbApB
ZGQgLmRlc2t0b3AgZmlsZSBmb3IgdmtjdWJlCmJ1aWxkOiBVcGRhdGUgdG8gaGVhZGVyIDEuNC4z
NjkKY2k6IFJ1biBjb2RlZ2VuIHdpdGggY2xhbmctZm9ybWF0LTIyCmNpOiBVcGRhdGUgdG8gbmV3
ZXIgdWJ1bnR1IENJIHJ1bm5lcnMKYnVpbGQ6IFVwZGF0ZSB0byBoZWFkZXIgMS40LjM2OApidWls
ZDogVXBkYXRlIHRvIGhlYWRlciAxLjQuMzY3CmJ1aWxkOiBVcGRhdGUgdG8gaGVhZGVyIDEuNC4z
NjYKY3ViZTogcm91bmR0cmlwIHRvIGVuc3VyZSBhbGwgZ2xvYmFscyBhcmUgcHJvY2Vzc2VkCnZ1
bGthbmluZm86IEhvc3QgTWVtb3J5IFR5cGVzIGVudW1lcmF0aW9uCnZ1bGthbmluZm86IG5vLWRh
dGUgYXJndW1lbnQgdG8gb21pdCBqc29uIGRhdGUgZmllbGQKY3ViZTogUmVjcmVhdGUgc3Vib3B0
aW1hbCBzd2FwY2hhaW5zCmN1YmU6IENhdGNoIHdoZW4gYSBzdXJmYWNlcyBjdXJyZW50RXh0ZW50
IGlzIDAsMApidWlsZDogVXBkYXRlIHRvIGhlYWRlciB2MS40LjM2NQp2dWxrYW5pbmZvOiBFcnJv
ciB3aGVuIG11bHRpcGxlIG91dHB1dCBmb3JtYXRzIGFyZSBnaXZlbgpidWlsZDogVXBkYXRlIHRv
IGhlYWRlciB2MS40LjM2NAotLS0KIC4uLi97dnVsa2FuLXRvb2xzXzEuNC4zNjMuMC5iYiA9PiB2
dWxrYW4tdG9vbHNfMS40LjM3MC4wLmJifSAgICB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1ncmFwaGljcy92
dWxrYW4ve3Z1bGthbi10b29sc18xLjQuMzYzLjAuYmIgPT4gdnVsa2FuLXRvb2xzXzEuNC4zNzAu
MC5iYn0gKDk2JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1
bGthbi10b29sc18xLjQuMzYzLjAuYmIgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1
bGthbi10b29sc18xLjQuMzcwLjAuYmIKc2ltaWxhcml0eSBpbmRleCA5NiUKcmVuYW1lIGZyb20g
bWV0YS9yZWNpcGVzLWdyYXBoaWNzL3Z1bGthbi92dWxrYW4tdG9vbHNfMS40LjM2My4wLmJiCnJl
bmFtZSB0byBtZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi10b29sc18xLjQuMzcw
LjAuYmIKaW5kZXggYjk4N2MxYWY3Zi4uYjEwNDNmYWRiZCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNp
cGVzLWdyYXBoaWNzL3Z1bGthbi92dWxrYW4tdG9vbHNfMS40LjM2My4wLmJiCisrKyBiL21ldGEv
cmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2FuLXRvb2xzXzEuNC4zNzAuMC5iYgpAQCAtNyw3
ICs3LDcgQEAgU0VDVElPTiA9ICJsaWJzIgogTElDRU5TRSA9ICJBcGFjaGUtMi4wIgogTElDX0ZJ
TEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRS50eHQ7bWQ1PTNiODNlZjk2Mzg3ZjE0NjU1ZmM4
NTRkZGMzYzZiZDU3IgogU1JDX1VSSSA9ICJnaXQ6Ly9naXRodWIuY29tL0tocm9ub3NHcm91cC9W
dWxrYW4tVG9vbHMuZ2l0O2JyYW5jaD1tYWluO3Byb3RvY29sPWh0dHBzO3RhZz12dWxrYW4tc2Rr
LSR7UFZ9IgotU1JDUkVWID0gIjZmZTIwNTVjZjJmYTkyMWQ1MmE0YzZhMzE1MjhjZmMyNzlhNjk3
N2YiCitTUkNSRVYgPSAiMzAxM2M3ODRiOTIyN2Q5NTNlNDA1NTEwYzE3NmZlNjE0NWMwMWRhNCIK
IAogaW5oZXJpdCBjbWFrZSBmZWF0dXJlc19jaGVjayBwa2djb25maWcKIEFOWV9PRl9ESVNUUk9f
RkVBVFVSRVMgPSAieDExIHdheWxhbmQiCi0tIAoyLjQ3LjEKCg==

--===============7587784139596658836==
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
DISTRO_VERSION       = "6.1.99+snapshot-b0735a880a7824e861d52f82bd8178ab347cf55c"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:b0735a880a7824e861d52f82bd8178ab347cf55c"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 152 Local 139 Mirrors 0 Missed 13 Current 412 (91% match, 97% complete)
done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 1271 of 1393 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_recipe_qa)
NOTE: Running task 1361 of 1393 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_create_recipe_spdx)
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_recipe_qa: Started
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1374 of 1393 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_fetch)
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_fetch: Started
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_fetch: Succeeded
NOTE: Running task 1375 of 1393 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_unpack)
NOTE: Running task 1376 of 1393 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_unpack: Started
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_unpack: Succeeded
NOTE: Running task 1377 of 1393 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_patch)
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_patch: Started
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_patch: Succeeded
NOTE: Running task 1378 of 1393 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1379 of 1393 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_generate_toolchain_file)
NOTE: Running task 1380 of 1393 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_populate_lic)
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_generate_toolchain_file: Started
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_populate_lic: Started
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_populate_lic: Succeeded
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1381 of 1393 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_configure)
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_configure: Started
Log data follows:
| DEBUG: Executing python function extend_recipe_sysroot
| NOTE: Direct dependencies are ['/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/cmake/cmake-native_4.5.1.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/quilt/quilt-native_0.69.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_populate_sysroot', '/srv/pokybuild/yocto-w
 orker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.363.0.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_populate_sysroot', 'virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/ninja/ninja_1.13.2.bb:do_populate_sysroot', 'virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/patch/patch_2.8.1.bb:do_populate_sysroot', 'virtual:native:/srv/pokybuild/yocto-worker/auh/build
 /layers/openembedded-core/meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb:do_populate_sysroot', 'virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo_git.bb:do_populate_sysroot']
| NOTE: Installed into sysroot: []
| NOTE: Skipping as already exists in sysroot: ['expat', 'gettext-minimal-native', 'glibc', 'libxml2', 'zlib', 'binutils-cross-x86_64', 'cmake-native', 'gcc-cross-x86_64', 'gcc-runtime', 'libgcc', 'libtool-native', 'm4-native', 'quilt-native', 'texinfo-dummy-native', 'vulkan-headers', 'vulkan-loader', 'vulkan-volk', 'wayland', 'libpthread-stubs', 'libx11', 'libxau', 'libxcb', 'libxdmcp', 'libxext', 'libxrandr', 'libxrender', 'xtrans', 'xcb-proto', 'xorgproto', 'linux-libc-headers', 'libffi', 'openssl-native', 'ncurses-native', 'zlib-native', 'flex-native', 'gnu-config-native', 'make-native', 'ninja-native', 'patch-native', 'perl-native', 'pkgconf-native', 'pseudo-native', 'bzip2-native', 'xz-native', 'zstd-native', 'attr-native', 'gdbm-native', 'gmp-native', 'libmpc-native', 'mpfr-native', 're2c-native', 'sqlite3-native']
| DEBUG: Python function extend_recipe_sysroot finished
| DEBUG: Executing shell function do_configure
| The no-dev option is deprecated.  Use -Wno-author instead.
| -- The C compiler identification is GNU 16.2.0
| -- The CXX compiler identification is GNU 16.2.0
| -- Detecting C compiler ABI info
| -- Detecting C compiler ABI info - done
| -- Check for working C compiler: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/recipe-sysroot-native/usr/bin/x86_64-poky-linux/x86_64-poky-linux-gcc - skipped
| -- Detecting C compile features
| -- Detecting C compile features - done
| -- Detecting CXX compiler ABI info
| -- Detecting CXX compiler ABI info - done
| -- Check for working CXX compiler: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/recipe-sysroot-native/usr/bin/x86_64-poky-linux/x86_64-poky-linux-g++ - skipped
| -- Detecting CXX compile features
| -- Detecting CXX compile features - done
| CMake Error at CMakeLists.txt:59 (find_package):
|   Could not find a configuration file for package "VulkanHeaders" that is
|   compatible with requested version "1.4.370".
| 
|   The following configuration files were considered but not accepted:
| 
|     /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/recipe-sysroot/usr/share/cmake/VulkanHeaders/VulkanHeadersConfig.cmake, version: 1.4.363
|       The version found is not compatible with the version requested.
| 
| 
| 
| -- Configuring incomplete, errors occurred!
| WARNING: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/temp/run.do_configure.2044198:161 exit 1 from 'cmake -G 'Ninja' -DCMAKE_MAKE_PROGRAM=ninja $oecmake_sitefile /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/sources/vulkan-tools-1.4.370.0 -DCMAKE_INSTALL_PREFIX:PATH=/usr -DCMAKE_INSTALL_BINDIR:PATH=bin -DCMAKE_INSTALL_SBINDIR:PATH=sbin -DCMAKE_INSTALL_LIBEXECDIR:PATH=libexec -DCMAKE_INSTALL_SYSCONFDIR:PATH=/etc -DCMAKE_INSTALL_SHAREDSTATEDIR:PATH=../com -DCMAKE_INSTALL_LOCALSTATEDIR:PATH=/var -DCMAKE_INSTALL_LIBDIR:PATH=lib -DCMAKE_INSTALL_INCLUDEDIR:PATH=include -DCMAKE_INSTALL_DATAROOTDIR:PATH=share -DPYTHON_EXECUTABLE:PATH=/srv/pokybuild/yocto-worker/auh/build/buildtools/sysroots/x86_64-pokysdk-linux/usr/bin/python3 -DPython_EXECUTABLE:PATH=/srv/pokybuild/yocto-worker/auh/build/buildtools/sysroots/x86_64-pokysdk-linux/usr/bin/python3 -DPython3_EXECUTABLE:PATH=/srv/pokybuild/yo
 cto-worker/auh/build/buildtools/sysroots/x86_64-pokysdk-linux/usr/bin/python3 -DLIB_SUFFIX= -DCMAKE_INSTALL_SO_NO_EXE=0 -DCMAKE_TOOLCHAIN_FILE:FILEPATH=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/toolchain.cmake -DCMAKE_NO_SYSTEM_FROM_IMPORTED=1 -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DFETCHCONTENT_FULLY_DISCONNECTED=ON -DCMAKE_EXPORT_COMPILE_COMMANDS:BOOL=ON -DBUILD_TESTS=OFF -DBUILD_CUBE=OFF -DPYTHON_EXECUTABLE=/srv/pokybuild/yocto-worker/auh/build/build/tmp/hosttools/python3 -DBUILD_WSI_WAYLAND_SUPPORT=ON -DBUILD_WSI_XLIB_SUPPORT=ON -DBUILD_WSI_XCB_SUPPORT=ON -Wno-dev'
| WARNING: Backtrace (BB generated script):
| 	#1: cmake_do_configure, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/temp/run.do_configure.2044198, line 161
| 	#2: do_configure, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/temp/run.do_configure.2044198, line 140
| 	#3: main, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/temp/run.do_configure.2044198, line 179
NOTE: recipe vulkan-tools-1.4.370.0-r0: task do_configure: Failed
NOTE: Tasks Summary: Attempted 1381 tasks of which 1371 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261216063235.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261216063235.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_configure
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/temp/log.do_configure.2044198
Summary: There was 1 ERROR message, returning a non-zero exit code.
ERROR: vulkan-tools-1.4.370.0-r0 do_configure: Execution of '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/temp/run.do_configure.2044198' failed with exit code 1
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-tools/1.4.370.0/temp/log.do_configure.2044198
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb:do_configure) failed with exit code '1'

--===============7587784139596658836==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="vulkan-tools-changelog.txt"

vulkaninfo: Remove usage of portability subset & enumeration extensions
build: Update to header 1.4.370
ci: Ensure cache step can find the deps
ci: Remove adding ccache to path on macos
build: Reference correct folder in local CI
ci: Remove redundant comments
ci: Add deps caching to mingw
cube: Bundle prebuilt macOS drivers and update portability handling
ci: Windows to use Ninja Multi-Config generator
build: Use multi-config generators with update_deps
ci: Enable caching in github actions
ci: Remove workaround for ASAN
ci: Format cmake commands in tools.yml
build: Download MoltenVK instead of building
build: Update update_deps.py with improvements
vulkaninfo: Write empty arrays instead of "NULL" in the JSON outputs
vulkaninfo: Fix crash in xlib when display isn't set
vulkaninfo: Format with clang-format-22
Add desktop file and icon for vkcubepp as well
Add .desktop file for vkcube
build: Update to header 1.4.369
ci: Run codegen with clang-format-22
ci: Update to newer ubuntu CI runners
build: Update to header 1.4.368
build: Update to header 1.4.367
build: Update to header 1.4.366
cube: roundtrip to ensure all globals are processed
vulkaninfo: Host Memory Types enumeration
vulkaninfo: no-date argument to omit json date field
cube: Recreate suboptimal swapchains
cube: Catch when a surfaces currentExtent is 0,0
build: Update to header v1.4.365
vulkaninfo: Error when multiple output formats are given
build: Update to header v1.4.364

--===============7587784139596658836==--
