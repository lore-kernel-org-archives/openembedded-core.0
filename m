Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5357.1797404084720481621
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Sa32cSUG;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=jnE+4Vke;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a27da1c6d1-f1b20392-f0ee-4dca-bee8-a578d320f039-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404084;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=zD6RaiceGgtC2jSHBco8u11+a44KuTdO6qVI3pIlFgU=;
	b=Sa32cSUGoy/EL1P5R9dbeKUIl9+J02qfR2mqscD8SGqybgGF9lSxR3OlDGRA2qQQ
	QAbY37ghf12jfak2jIgEVzwFmYIwXPuq7Rr4sbPzHRYTq3HVNpOXrk2ZSFPWwfA+Zdj
	07gXJVXIjQ9IlouS7m9ffdI1uhEVMqv2LefgVzyU=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404084;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=zD6RaiceGgtC2jSHBco8u11+a44KuTdO6qVI3pIlFgU=;
	b=jnE+4Vke+HxNPl8dnSdzr/QSZlbBc4dBOLQqtkl5kRQDz/6/hITiXm217DiA2tMP
	cZs0MAk0eMeHR9qZ1YQPb84rF8IX9ieT4xqIz5PNLzFbazAt3dctU8gQBKTGjtTa+VU
	gRKOHM/hQw08OdcIHVr/2HY/ltVoA1m7bB3pT2Xg=
Content-Type: multipart/mixed; boundary="===============6617731721041542520=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] vulkan-utility-libraries: upgrading to 1.4.370.0 FAILED
Message-ID: <010101a27da1c6d1-f1b20392-f0ee-4dca-bee8-a578d320f039-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253057

--===============6617731721041542520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *vulkan-utility-libraries* to *1.4.370.0* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-vulkan-utility-libraries-upgrade-1.4.363.0-1.4.370.0.patch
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
From e893157065b1c5bc89fe9238c54fe1931f57c201 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 06:34:35 +0000
Subject: [PATCH] vulkan-utility-libraries: upgrade 1.4.363.0 -> 1.4.370.0

build: Enable VKAPI_NODISCARD=[[nodiscard]] & fix errors
build: Update to header 1.4.370
safe: Heap allocate ASGeomKHR
safe_struct: Copy every pSampleMask word
build: Update to header 1.4.369
safe: Make VkIndirectExecutionSetCreateInfoEXT safe
build: Update to header 1.4.368
build: Update to header 1.4.367
docs: Speed up layers settings schema validation
docs: Tighten layers settings schema validation
build: Update to header 1.4.366
tests: Fix signed warnings introduced by claude
utility: Release erased elements in small::unordered_map/set
utility: Mark small::vector move operations noexcept
utility: Don't move from lvalues in small::vector::PushBackFrom
utility: Use the small store when shrink_to_fit reaches N elements
utility: Construct elements in small::vector::shrink_to_fit
utility: Handle small::vector::resize with a value from the vector
utility: Grow small::vector geometrically in emplace_back
utility: Handle small::vector::emplace_back of its own element
utility: Forward emplace_back arguments in small::vector
utility: Make vk_small_containers.hpp self-contained
install: Allow finding layer settings val files
layers: Fix uninitialized read
safe: Add a SetCodeNoCopy
safe: Fix NV RT
build: Update to header v1.4.365
safe: properly generating code for multi-dimensional arrays
format: Fix misc issues
enum: Cleanup of vk_enum_string_helper.h
build: Update to header v1.4.364
Add json schema validation script
docs: Add layers settings schema
ci: Pin the clang-format version
style: Add settings to reduce churn between clang-format versions
ci: Check every file for format errors
---
 ...aries_1.4.363.0.bb => vulkan-utility-libraries_1.4.370.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-utility-libraries_1.4.363.0.bb => vulkan-utility-libraries_1.4.370.0.bb} (95%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb
similarity index 95%
rename from meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb
index 45ffa83af1..443d7f75d9 100644
--- a/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb
@@ -10,7 +10,7 @@ LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=4ca2d6799091aaa98a8520f1b793939b"
 
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-Utility-Libraries.git;branch=main;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "57f01541b3959f2528f769043396e882851a7e75"
+SRCREV = "b4017aa3e6fed086b9147825265bd9e5616e5148"
 
 REQUIRED_DISTRO_FEATURES = "vulkan"
 
-- 
2.47.1


--===============6617731721041542520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="vulkan-utility-libraries-changelog.txt"

build: Enable VKAPI_NODISCARD=[[nodiscard]] & fix errors
build: Update to header 1.4.370
safe: Heap allocate ASGeomKHR
safe_struct: Copy every pSampleMask word
build: Update to header 1.4.369
safe: Make VkIndirectExecutionSetCreateInfoEXT safe
build: Update to header 1.4.368
build: Update to header 1.4.367
docs: Speed up layers settings schema validation
docs: Tighten layers settings schema validation
build: Update to header 1.4.366
tests: Fix signed warnings introduced by claude
utility: Release erased elements in small::unordered_map/set
utility: Mark small::vector move operations noexcept
utility: Don't move from lvalues in small::vector::PushBackFrom
utility: Use the small store when shrink_to_fit reaches N elements
utility: Construct elements in small::vector::shrink_to_fit
utility: Handle small::vector::resize with a value from the vector
utility: Grow small::vector geometrically in emplace_back
utility: Handle small::vector::emplace_back of its own element
utility: Forward emplace_back arguments in small::vector
utility: Make vk_small_containers.hpp self-contained
install: Allow finding layer settings val files
layers: Fix uninitialized read
safe: Add a SetCodeNoCopy
safe: Fix NV RT
build: Update to header v1.4.365
safe: properly generating code for multi-dimensional arrays
format: Fix misc issues
enum: Cleanup of vk_enum_string_helper.h
build: Update to header v1.4.364
Add json schema validation script
docs: Add layers settings schema
ci: Pin the clang-format version
style: Add settings to reduce churn between clang-format versions
ci: Check every file for format errors

--===============6617731721041542520==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-vulkan-utility-libraries-upgrade-1.4.363.0-1.4.370.0.patch"

RnJvbSBlODkzMTU3MDY1YjFjNWJjODlmZTkyMzhjNTRmZTE5MzFmNTdjMjAxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDY6MzQ6MzUgKzAwMDAKU3ViamVjdDogW1BBVENIXSB2
dWxrYW4tdXRpbGl0eS1saWJyYXJpZXM6IHVwZ3JhZGUgMS40LjM2My4wIC0+IDEuNC4zNzAuMAoK
YnVpbGQ6IEVuYWJsZSBWS0FQSV9OT0RJU0NBUkQ9W1tub2Rpc2NhcmRdXSAmIGZpeCBlcnJvcnMK
YnVpbGQ6IFVwZGF0ZSB0byBoZWFkZXIgMS40LjM3MApzYWZlOiBIZWFwIGFsbG9jYXRlIEFTR2Vv
bUtIUgpzYWZlX3N0cnVjdDogQ29weSBldmVyeSBwU2FtcGxlTWFzayB3b3JkCmJ1aWxkOiBVcGRh
dGUgdG8gaGVhZGVyIDEuNC4zNjkKc2FmZTogTWFrZSBWa0luZGlyZWN0RXhlY3V0aW9uU2V0Q3Jl
YXRlSW5mb0VYVCBzYWZlCmJ1aWxkOiBVcGRhdGUgdG8gaGVhZGVyIDEuNC4zNjgKYnVpbGQ6IFVw
ZGF0ZSB0byBoZWFkZXIgMS40LjM2Nwpkb2NzOiBTcGVlZCB1cCBsYXllcnMgc2V0dGluZ3Mgc2No
ZW1hIHZhbGlkYXRpb24KZG9jczogVGlnaHRlbiBsYXllcnMgc2V0dGluZ3Mgc2NoZW1hIHZhbGlk
YXRpb24KYnVpbGQ6IFVwZGF0ZSB0byBoZWFkZXIgMS40LjM2Ngp0ZXN0czogRml4IHNpZ25lZCB3
YXJuaW5ncyBpbnRyb2R1Y2VkIGJ5IGNsYXVkZQp1dGlsaXR5OiBSZWxlYXNlIGVyYXNlZCBlbGVt
ZW50cyBpbiBzbWFsbDo6dW5vcmRlcmVkX21hcC9zZXQKdXRpbGl0eTogTWFyayBzbWFsbDo6dmVj
dG9yIG1vdmUgb3BlcmF0aW9ucyBub2V4Y2VwdAp1dGlsaXR5OiBEb24ndCBtb3ZlIGZyb20gbHZh
bHVlcyBpbiBzbWFsbDo6dmVjdG9yOjpQdXNoQmFja0Zyb20KdXRpbGl0eTogVXNlIHRoZSBzbWFs
bCBzdG9yZSB3aGVuIHNocmlua190b19maXQgcmVhY2hlcyBOIGVsZW1lbnRzCnV0aWxpdHk6IENv
bnN0cnVjdCBlbGVtZW50cyBpbiBzbWFsbDo6dmVjdG9yOjpzaHJpbmtfdG9fZml0CnV0aWxpdHk6
IEhhbmRsZSBzbWFsbDo6dmVjdG9yOjpyZXNpemUgd2l0aCBhIHZhbHVlIGZyb20gdGhlIHZlY3Rv
cgp1dGlsaXR5OiBHcm93IHNtYWxsOjp2ZWN0b3IgZ2VvbWV0cmljYWxseSBpbiBlbXBsYWNlX2Jh
Y2sKdXRpbGl0eTogSGFuZGxlIHNtYWxsOjp2ZWN0b3I6OmVtcGxhY2VfYmFjayBvZiBpdHMgb3du
IGVsZW1lbnQKdXRpbGl0eTogRm9yd2FyZCBlbXBsYWNlX2JhY2sgYXJndW1lbnRzIGluIHNtYWxs
Ojp2ZWN0b3IKdXRpbGl0eTogTWFrZSB2a19zbWFsbF9jb250YWluZXJzLmhwcCBzZWxmLWNvbnRh
aW5lZAppbnN0YWxsOiBBbGxvdyBmaW5kaW5nIGxheWVyIHNldHRpbmdzIHZhbCBmaWxlcwpsYXll
cnM6IEZpeCB1bmluaXRpYWxpemVkIHJlYWQKc2FmZTogQWRkIGEgU2V0Q29kZU5vQ29weQpzYWZl
OiBGaXggTlYgUlQKYnVpbGQ6IFVwZGF0ZSB0byBoZWFkZXIgdjEuNC4zNjUKc2FmZTogcHJvcGVy
bHkgZ2VuZXJhdGluZyBjb2RlIGZvciBtdWx0aS1kaW1lbnNpb25hbCBhcnJheXMKZm9ybWF0OiBG
aXggbWlzYyBpc3N1ZXMKZW51bTogQ2xlYW51cCBvZiB2a19lbnVtX3N0cmluZ19oZWxwZXIuaApi
dWlsZDogVXBkYXRlIHRvIGhlYWRlciB2MS40LjM2NApBZGQganNvbiBzY2hlbWEgdmFsaWRhdGlv
biBzY3JpcHQKZG9jczogQWRkIGxheWVycyBzZXR0aW5ncyBzY2hlbWEKY2k6IFBpbiB0aGUgY2xh
bmctZm9ybWF0IHZlcnNpb24Kc3R5bGU6IEFkZCBzZXR0aW5ncyB0byByZWR1Y2UgY2h1cm4gYmV0
d2VlbiBjbGFuZy1mb3JtYXQgdmVyc2lvbnMKY2k6IENoZWNrIGV2ZXJ5IGZpbGUgZm9yIGZvcm1h
dCBlcnJvcnMKLS0tCiAuLi5hcmllc18xLjQuMzYzLjAuYmIgPT4gdnVsa2FuLXV0aWxpdHktbGli
cmFyaWVzXzEuNC4zNzAuMC5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24o
KyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3t2
dWxrYW4tdXRpbGl0eS1saWJyYXJpZXNfMS40LjM2My4wLmJiID0+IHZ1bGthbi11dGlsaXR5LWxp
YnJhcmllc18xLjQuMzcwLjAuYmJ9ICg5NSUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdy
YXBoaWNzL3Z1bGthbi92dWxrYW4tdXRpbGl0eS1saWJyYXJpZXNfMS40LjM2My4wLmJiIGIvbWV0
YS9yZWNpcGVzLWdyYXBoaWNzL3Z1bGthbi92dWxrYW4tdXRpbGl0eS1saWJyYXJpZXNfMS40LjM3
MC4wLmJiCnNpbWlsYXJpdHkgaW5kZXggOTUlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1ncmFw
aGljcy92dWxrYW4vdnVsa2FuLXV0aWxpdHktbGlicmFyaWVzXzEuNC4zNjMuMC5iYgpyZW5hbWUg
dG8gbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3Z1bGthbi92dWxrYW4tdXRpbGl0eS1saWJyYXJpZXNf
MS40LjM3MC4wLmJiCmluZGV4IDQ1ZmZhODNhZjEuLjQ0M2Q3Zjc1ZDkgMTAwNjQ0Ci0tLSBhL21l
dGEvcmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2FuLXV0aWxpdHktbGlicmFyaWVzXzEuNC4z
NjMuMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi11dGlsaXR5
LWxpYnJhcmllc18xLjQuMzcwLjAuYmIKQEAgLTEwLDcgKzEwLDcgQEAgTElDRU5TRSA9ICJBcGFj
aGUtMi4wIgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRS5tZDttZDU9NGNhMmQ2
Nzk5MDkxYWFhOThhODUyMGYxYjc5MzkzOWIiCiAKIFNSQ19VUkkgPSAiZ2l0Oi8vZ2l0aHViLmNv
bS9LaHJvbm9zR3JvdXAvVnVsa2FuLVV0aWxpdHktTGlicmFyaWVzLmdpdDticmFuY2g9bWFpbjtw
cm90b2NvbD1odHRwczt0YWc9dnVsa2FuLXNkay0ke1BWfSIKLVNSQ1JFViA9ICI1N2YwMTU0MWIz
OTU5ZjI1MjhmNzY5MDQzMzk2ZTg4Mjg1MWE3ZTc1IgorU1JDUkVWID0gImI0MDE3YWEzZTZmZWQw
ODZiOTE0NzgyNTI2NWJkOWU1NjE2ZTUxNDgiCiAKIFJFUVVJUkVEX0RJU1RST19GRUFUVVJFUyA9
ICJ2dWxrYW4iCiAKLS0gCjIuNDcuMQoK

--===============6617731721041542520==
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
DISTRO_VERSION       = "6.1.99+snapshot-b783af5b9f049d7cb3eedf832d71af0442dafd6e"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:b783af5b9f049d7cb3eedf832d71af0442dafd6e"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 112 Local 99 Mirrors 0 Missed 13 Current 264 (88% match, 96% complete)
done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 897 of 1014 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_recipe_qa)
NOTE: Running task 976 of 1014 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_create_recipe_spdx)
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_recipe_qa: Started
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_recipe_qa: Succeeded
NOTE: Running task 995 of 1014 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_fetch)
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_fetch: Started
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_fetch: Succeeded
NOTE: Running task 996 of 1014 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_unpack)
NOTE: Running task 997 of 1014 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_unpack: Started
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_unpack: Succeeded
NOTE: Running task 998 of 1014 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_patch)
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_patch: Started
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_patch: Succeeded
NOTE: Running task 999 of 1014 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1000 of 1014 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_generate_toolchain_file)
NOTE: Running task 1001 of 1014 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_populate_lic)
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_generate_toolchain_file: Started
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_populate_lic: Started
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_populate_lic: Succeeded
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1002 of 1014 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_configure)
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_configure: Started
Log data follows:
| DEBUG: Executing python function extend_recipe_sysroot
| NOTE: Direct dependencies are ['/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/cmake/cmake-native_4.5.1.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/quilt/quilt-native_0.69.bb:do_populate_sysroot', '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_populate_sysroot', 'virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/ninja/ninja_1.13.2.bb:do_populate_sysroot', 'virtual:native:/srv
 /pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/patch/patch_2.8.1.bb:do_populate_sysroot', 'virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb:do_populate_sysroot', 'virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo_git.bb:do_populate_sysroot']
| NOTE: Installed into sysroot: []
| NOTE: Skipping as already exists in sysroot: ['gettext-minimal-native', 'glibc', 'binutils-cross-x86_64', 'cmake-native', 'gcc-cross-x86_64', 'gcc-runtime', 'libgcc', 'libtool-native', 'm4-native', 'quilt-native', 'texinfo-dummy-native', 'vulkan-headers', 'linux-libc-headers', 'openssl-native', 'ncurses-native', 'zlib-native', 'flex-native', 'gnu-config-native', 'make-native', 'ninja-native', 'patch-native', 'perl-native', 'pkgconf-native', 'pseudo-native', 'bzip2-native', 'xz-native', 'zstd-native', 'attr-native', 'gdbm-native', 'gmp-native', 'libmpc-native', 'mpfr-native', 're2c-native', 'sqlite3-native']
| DEBUG: Python function extend_recipe_sysroot finished
| DEBUG: Executing shell function do_configure
| The no-dev option is deprecated.  Use -Wno-author instead.
| -- The CXX compiler identification is GNU 16.2.0
| -- Detecting CXX compiler ABI info
| -- Detecting CXX compiler ABI info - done
| -- Check for working CXX compiler: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/recipe-sysroot-native/usr/bin/x86_64-poky-linux/x86_64-poky-linux-g++ - skipped
| -- Detecting CXX compile features
| -- Detecting CXX compile features - done
| CMake Warning at CMakeLists.txt:27 (find_package):
|   Could not find a configuration file for package "VulkanHeaders" that is
|   compatible with requested version "1.4.370".
| 
|   The following configuration files were considered but not accepted:
| 
|     /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/recipe-sysroot/usr/share/cmake/VulkanHeaders/VulkanHeadersConfig.cmake, version: 1.4.363
|       The version found is not compatible with the version requested.
| 
| 
| 
| -- Configuring done (0.3s)
| CMake Error at src/layer/CMakeLists.txt:26 (target_link_Libraries):
|   Target "VulkanLayerSettings" links to:
| 
|     Vulkan::Headers
| 
|   but the target was not found.  Possible reasons include:
| 
|     * There is a typo in the target name.
|     * A find_package call is missing for an IMPORTED target.
|     * An ALIAS target is missing.
| 
| 
| 
| CMake Error at src/vulkan/CMakeLists.txt:26 (target_link_Libraries):
|   Target "VulkanSafeStruct" links to:
| 
|     Vulkan::Headers
| 
|   but the target was not found.  Possible reasons include:
| 
|     * There is a typo in the target name.
|     * A find_package call is missing for an IMPORTED target.
|     * An ALIAS target is missing.
| 
| 
| 
| CMake Error at include/CMakeLists.txt:38 (target_link_libraries):
|   The link interface of target "VulkanUtilityHeaders" contains:
| 
|     Vulkan::Headers
| 
|   but the target was not found.  Possible reasons include:
| 
|     * There is a typo in the target name.
|     * A find_package call is missing for an IMPORTED target.
|     * An ALIAS target is missing.
| 
| 
| 
| -- Generating done (0.0s)
| CMake Warning (unused-cli):
|   Manually-specified variables were not used by the project:
| 
|     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
|     FETCHCONTENT_FULLY_DISCONNECTED
|     LIB_SUFFIX
|     PYTHON_EXECUTABLE
|     Python3_EXECUTABLE
|     Python_EXECUTABLE
| 
| 
| CMake Generate step failed.  Build files cannot be regenerated correctly.
| WARNING: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/temp/run.do_configure.2048861:161 exit 1 from 'cmake -G 'Ninja' -DCMAKE_MAKE_PROGRAM=ninja $oecmake_sitefile /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/sources/vulkan-utility-libraries-1.4.370.0 -DCMAKE_INSTALL_PREFIX:PATH=/usr -DCMAKE_INSTALL_BINDIR:PATH=bin -DCMAKE_INSTALL_SBINDIR:PATH=sbin -DCMAKE_INSTALL_LIBEXECDIR:PATH=libexec -DCMAKE_INSTALL_SYSCONFDIR:PATH=/etc -DCMAKE_INSTALL_SHAREDSTATEDIR:PATH=../com -DCMAKE_INSTALL_LOCALSTATEDIR:PATH=/var -DCMAKE_INSTALL_LIBDIR:PATH=lib -DCMAKE_INSTALL_INCLUDEDIR:PATH=include -DCMAKE_INSTALL_DATAROOTDIR:PATH=share -DPYTHON_EXECUTABLE:PATH=/srv/pokybuild/yocto-worker/auh/build/buildtools/sysroots/x86_64-pokysdk-linux/usr/bin/python3 -DPython_EXECUTABLE:PATH=/srv/pokybuild/yocto-worker/auh/build/buildtools/sysroots/x86_64-pokysdk-linux/usr/bin/python3 -DPytho
 n3_EXECUTABLE:PATH=/srv/pokybuild/yocto-worker/auh/build/buildtools/sysroots/x86_64-pokysdk-linux/usr/bin/python3 -DLIB_SUFFIX= -DCMAKE_INSTALL_SO_NO_EXE=0 -DCMAKE_TOOLCHAIN_FILE:FILEPATH=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/toolchain.cmake -DCMAKE_NO_SYSTEM_FROM_IMPORTED=1 -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DFETCHCONTENT_FULLY_DISCONNECTED=ON -DCMAKE_EXPORT_COMPILE_COMMANDS:BOOL=ON -DBUILD_TESTS=OFF -Wno-dev'
| WARNING: Backtrace (BB generated script):
| 	#1: cmake_do_configure, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/temp/run.do_configure.2048861, line 161
| 	#2: do_configure, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/temp/run.do_configure.2048861, line 140
| 	#3: main, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/temp/run.do_configure.2048861, line 179
NOTE: recipe vulkan-utility-libraries-1.4.370.0-r0: task do_configure: Failed
NOTE: Tasks Summary: Attempted 1002 tasks of which 992 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261216063421.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261216063421.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_configure
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/temp/log.do_configure.2048861
Summary: There was 1 ERROR message, returning a non-zero exit code.
ERROR: vulkan-utility-libraries-1.4.370.0-r0 do_configure: Execution of '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/temp/run.do_configure.2048861' failed with exit code 1
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-utility-libraries/1.4.370.0/temp/log.do_configure.2048861
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb:do_configure) failed with exit code '1'

--===============6617731721041542520==--
