Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2160.1796365643799018506
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:27:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=WLQSZcfr;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=dya65Une;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a23fbc6cfd-05b33fce-c4bf-4181-8510-797cda23c62f-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796365643;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=tTZLpxuvaJQ8MJaJMN1Lr++jeFSeS5EzMyuxtO+3Y2M=;
	b=WLQSZcfrThXkzg004wTf+NMwC2rbAmNbh2/hvKDD231jRyQCzOaTc2wEk4zzx3ml
	C/GTHADlBZqrlC7vcQ6bgu4z2JjGyt5Ls79HG00V9q/ZVXKf19ubyzZBHDn4ZWHSo2S
	dHutuH973DUB+0ISpGurBp9wobNbMlCSaIpKzGbc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796365643;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=tTZLpxuvaJQ8MJaJMN1Lr++jeFSeS5EzMyuxtO+3Y2M=;
	b=dya65Uney2y9kyWnJ1WzxWPuRRcZd7UxbnegpdToOlPfHN9CdWIZHgC1tNW5Q35A
	R4K6wmMivzcbJEQaNzTzP8MeuVwi2mW+7MzAuo0tWYA2/0Kz8Oa8s5QKUDCwqthkkcc
	6HdM75zoaNNCF9VC4kypdshR8MAVyAPKLn+GWHqM=
Content-Type: multipart/mixed; boundary="===============6764255666097327432=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Vincent Davis Jr <vince@underview.tech>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] vulkan-validation-layers: upgrading to 1.4.363.1 SUCCEEDED
Message-ID: <010101a23fbc6cfd-05b33fce-c4bf-4181-8510-797cda23c62f-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 06:27:23 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:27:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251933

--===============6764255666097327432==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *vulkan-validation-layers* to *1.4.363.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-vulkan-validation-layers-upgrade-1.4.363.0-1.4.363.1.patch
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
From bc359bbd5fb17a41a1740e1264596e3319f50296 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 06:14:26 +0000
Subject: [PATCH] vulkan-validation-layers: upgrade 1.4.363.0 -> 1.4.363.1

---
 ...ayers_1.4.363.0.bb => vulkan-validation-layers_1.4.363.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-validation-layers_1.4.363.0.bb => vulkan-validation-layers_1.4.363.1.bb} (97%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
similarity index 97%
rename from meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
index 10f74b49ec..58aa70e9e4 100644
--- a/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
@@ -9,7 +9,7 @@ LICENSE = "Apache-2.0 AND BSL-1.0 AND MIT AND BSD-2-Clause AND (Apache-2.0 WITH
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=15158583155fe4efc33ea65c1370a177"
 
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-ValidationLayers.git;branch=vulkan-sdk-1.4.363;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "15c64e73db67e27ff0215708fbe48684a35c6827"
+SRCREV = "317cff060893783f96d4174f50491e6374eb3714"
 
 REQUIRED_DISTRO_FEATURES = "vulkan"
 
-- 
2.47.1


--===============6764255666097327432==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-vulkan-validation-layers-upgrade-1.4.363.0-1.4.363.1.patch"

RnJvbSBiYzM1OWJiZDVmYjE3YTQxYTE3NDBlMTI2NDU5NmUzMzE5ZjUwMjk2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAwNjoxNDoyNiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHZ1
bGthbi12YWxpZGF0aW9uLWxheWVyczogdXBncmFkZSAxLjQuMzYzLjAgLT4gMS40LjM2My4xCgot
LS0KIC4uLmF5ZXJzXzEuNC4zNjMuMC5iYiA9PiB2dWxrYW4tdmFsaWRhdGlvbi1sYXllcnNfMS40
LjM2My4xLmJifSB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxl
dGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1ncmFwaGljcy92dWxrYW4ve3Z1bGthbi12YWxp
ZGF0aW9uLWxheWVyc18xLjQuMzYzLjAuYmIgPT4gdnVsa2FuLXZhbGlkYXRpb24tbGF5ZXJzXzEu
NC4zNjMuMS5iYn0gKDk3JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVs
a2FuL3Z1bGthbi12YWxpZGF0aW9uLWxheWVyc18xLjQuMzYzLjAuYmIgYi9tZXRhL3JlY2lwZXMt
Z3JhcGhpY3MvdnVsa2FuL3Z1bGthbi12YWxpZGF0aW9uLWxheWVyc18xLjQuMzYzLjEuYmIKc2lt
aWxhcml0eSBpbmRleCA5NyUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3Z1bGth
bi92dWxrYW4tdmFsaWRhdGlvbi1sYXllcnNfMS40LjM2My4wLmJiCnJlbmFtZSB0byBtZXRhL3Jl
Y2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi12YWxpZGF0aW9uLWxheWVyc18xLjQuMzYzLjEu
YmIKaW5kZXggMTBmNzRiNDllYy4uNThhYTcwZTllNCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVz
LWdyYXBoaWNzL3Z1bGthbi92dWxrYW4tdmFsaWRhdGlvbi1sYXllcnNfMS40LjM2My4wLmJiCisr
KyBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2FuLXZhbGlkYXRpb24tbGF5ZXJz
XzEuNC4zNjMuMS5iYgpAQCAtOSw3ICs5LDcgQEAgTElDRU5TRSA9ICJBcGFjaGUtMi4wIEFORCBC
U0wtMS4wIEFORCBNSVQgQU5EIEJTRC0yLUNsYXVzZSBBTkQgKEFwYWNoZS0yLjAgV0lUSAogTElD
X0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRS50eHQ7bWQ1PTE1MTU4NTgzMTU1ZmU0ZWZj
MzNlYTY1YzEzNzBhMTc3IgogCiBTUkNfVVJJID0gImdpdDovL2dpdGh1Yi5jb20vS2hyb25vc0dy
b3VwL1Z1bGthbi1WYWxpZGF0aW9uTGF5ZXJzLmdpdDticmFuY2g9dnVsa2FuLXNkay0xLjQuMzYz
O3Byb3RvY29sPWh0dHBzO3RhZz12dWxrYW4tc2RrLSR7UFZ9IgotU1JDUkVWID0gIjE1YzY0ZTcz
ZGI2N2UyN2ZmMDIxNTcwOGZiZTQ4Njg0YTM1YzY4MjciCitTUkNSRVYgPSAiMzE3Y2ZmMDYwODkz
NzgzZjk2ZDQxNzRmNTA0OTFlNjM3NGViMzcxNCIKIAogUkVRVUlSRURfRElTVFJPX0ZFQVRVUkVT
ID0gInZ1bGthbiIKIAotLSAKMi40Ny4xCgo=

--===============6764255666097327432==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/vulkan-validation-layers: SRC_URI changed from "git://github.com/KhronosGroup/Vulkan-ValidationLayers.git;branch=vulkan-sdk-1.4.363;protocol=https;tag=vulkan-sdk-1.4.363.0" to "git://github.com/KhronosGroup/Vulkan-ValidationLayers.git;branch=vulkan-sdk-1.4.363;protocol=https;tag=vulkan-sdk-1.4.363.1"
packages/x86-64-v3-poky-linux/vulkan-validation-layers: PV changed from "1.4.363.0" to "1.4.363.1"
packages/x86-64-v3-poky-linux/vulkan-validation-layers: PKGV changed from 1.4.363.0 [default] to 1.4.363.1 [default]
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-dbg: PKGSIZE changed from 374121432 to 374157824 (+0%)
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-dbg: PV changed from "1.4.363.0" to "1.4.363.1"
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-dbg: PKGV changed from 1.4.363.0 [default] to 1.4.363.1 [default]
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-dev: PV changed from "1.4.363.0" to "1.4.363.1"
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-dev: PKGV changed from 1.4.363.0 [default] to 1.4.363.1 [default]
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-doc: PV changed from "1.4.363.0" to "1.4.363.1"
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-doc: PKGV changed from 1.4.363.0 [default] to 1.4.363.1 [default]
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-locale: PV changed from "1.4.363.0" to "1.4.363.1"
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-locale: PKGV changed from 1.4.363.0 [default] to 1.4.363.1 [default]
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-src: FILELIST: directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/core_checks -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/core_checks, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/legacy -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/legacy, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/stateless -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/stateless, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/containers -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/containers, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/object_tracker -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/object_tracker, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpuav/instrumentation -> /usr/src/debu
 g/vulkan-validation-layers/1.4.363.1/layers/gpuav/instrumentation, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpuav/shaders/setup -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/gpuav/shaders/setup, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/best_practices -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/best_practices, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpuav/descriptor_validation -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/gpuav/descriptor_validation, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpuav/shaders/validation_cmd -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/gpuav/shaders/validation_cmd, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpuav/validation_cmd -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/gpuav/validation_cmd, directory renamed /usr/s
 rc/debug/vulkan-validation-layers/1.4.363.0/layers/sync -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/sync, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpuav/spirv -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/gpuav/spirv, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/drawdispatch -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/drawdispatch, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpu_dump -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/gpu_dump, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpuav/debug_printf -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/gpuav/debug_printf, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/state_tracker -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/state_tracker, directory renamed /usr/src/debug/vulkan-validation-layers/1.4
 .363.0/layers/external/vma -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/external/vma, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpuav/core -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/gpuav/core, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/error_message -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/error_message, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpuav/shaders -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/gpuav/shaders, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/utils -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/utils, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/vulkan/generated -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/vulkan/generated, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers -> /usr/src/debug
 /vulkan-validation-layers/1.4.363.1/layers, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/external -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/external, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/chassis -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/chassis, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/thread_tracker -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/thread_tracker, directory renamed /usr/src/debug/vulkan-validation-layers/1.4.363.0/layers/gpuav/resources -> /usr/src/debug/vulkan-validation-layers/1.4.363.1/layers/gpuav/resources
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-src: PKGSIZE changed from 35929616 to 35930513 (+0%)
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-src: PV changed from "1.4.363.0" to "1.4.363.1"
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-src: PKGV changed from 1.4.363.0 [default] to 1.4.363.1 [default]
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-staticdev: PV changed from "1.4.363.0" to "1.4.363.1"
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers-staticdev: PKGV changed from 1.4.363.0 [default] to 1.4.363.1 [default]
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers: PV changed from "1.4.363.0" to "1.4.363.1"
packages/x86-64-v3-poky-linux/vulkan-validation-layers/vulkan-validation-layers: PKGV changed from 1.4.363.0 [default] to 1.4.363.1 [default]

--===============6764255666097327432==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="vulkan-validation-layers-changelog.txt"

sync: Fix semaphore host wait for cross-queue synchronization

--===============6764255666097327432==--
