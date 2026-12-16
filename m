Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5378.1797404082209978883
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=d+wwzqUT;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=i3oVk5ta;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a27da1c3aa-abe4c6e2-40f3-49bf-bb45-7f32deb6e596-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404083;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=FM9pDR1fOAbqXgf7IRcHe79sAf5h0JnPRHEFvhN0oyU=;
	b=d+wwzqUTj1sj7EUI2GPeP4mQUt+GZvvz6lfcKNWckFSZHiapAT18AMd2SVPE82nz
	qsxi1eqGV9o9GgmE9jliiOw1Bj0rFn1MPoQ0OkEzpGMhR0G0AJ5nqs8WG62QBd2NzFK
	n4Ou/bUJo4jiY+6Nw64Jm5JV4wLCtZHMwAgWOwrE=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404083;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=FM9pDR1fOAbqXgf7IRcHe79sAf5h0JnPRHEFvhN0oyU=;
	b=i3oVk5tadhQWvDZqBNXk0HWlFtEbsIwgNU7YMy8Z2ON2oUx+qoYWzWqu7tEbl6t2
	mqAJT24jhdeP3r50TIBIhGvZcOZaXOTL1KlrVhz+M3LIag36oKtevXj3uOCL0rL31n2
	P1xi7+cBXNHw0D+S2X5ytHuGRM490aHlwoKX8FIY=
Content-Type: multipart/mixed; boundary="===============5439207797862989414=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Jose Quaresma <quaresma.jose@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] spirv-headers: upgrading to 1.4.370.0 SUCCEEDED
Message-ID: <010101a27da1c3aa-abe4c6e2-40f3-49bf-bb45-7f32deb6e596-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253046

--===============5439207797862989414==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *spirv-headers* to *1.4.370.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-spirv-headers-upgrade-1.4.363.0-1.4.370.0.patch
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
From a504018203faf25b5e604425f004dc170daad287 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 06:21:35 +0000
Subject: [PATCH] spirv-headers: upgrade 1.4.363.0 -> 1.4.370.0

Add SPV_AMDX_multi_level_acceleration_structure
header updates for SPV_INTEL_fp_conversions
Rename DeviceBarrierValidINTEL to DeviceBarrierExecutionValidINTEL
Add headers for SPV_EXT_bfloat16_arithmetic extension
Add headers for SPV_INTEL_16bit_atomics extension
Remove alternative enabling capability from SER motion and current time
instructions
Add NSDI 102 new operand
Use alias names for HPP11 string helpers
Support SPV_INTEL_pause extension
Reserve 3 image operand bits for an upcoming Khronos extension
Start 1.202610.0 development
clean up SPV_INTEL_memory_access_aliasing
support for SPV_INTEL_subgroup_bitcast_shuffle
fix TaskPayloadWorkgroupEXT storage class version
update headers for SPV_INTEL_device_barrier
fix enabling capability for generic pointer instructions
Tags use a combined SemVer CalVer scheme
---
 .../{spirv-headers_1.4.363.0.bb => spirv-headers_1.4.370.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/spir/{spirv-headers_1.4.363.0.bb => spirv-headers_1.4.370.0.bb} (93%)

diff --git a/meta/recipes-graphics/spir/spirv-headers_1.4.363.0.bb b/meta/recipes-graphics/spir/spirv-headers_1.4.370.0.bb
similarity index 93%
rename from meta/recipes-graphics/spir/spirv-headers_1.4.363.0.bb
rename to meta/recipes-graphics/spir/spirv-headers_1.4.370.0.bb
index 4ad077c688..18fb59b848 100644
--- a/meta/recipes-graphics/spir/spirv-headers_1.4.363.0.bb
+++ b/meta/recipes-graphics/spir/spirv-headers_1.4.370.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://www.khronos.org/registry/spir-v"
 LICENSE = "CC-BY-4.0 AND MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a0dcaa512cc2dee95fe0fd791ee83a18"
 
-SRCREV = "496543121ce6419f23d6fa5d7194ba66c36212d2"
+SRCREV = "fb1379425b16e58dcbdda7be0f8604a7f5cdce78"
 SRC_URI = "git://github.com/KhronosGroup/SPIRV-Headers;protocol=https;branch=main;tag=vulkan-sdk-${PV}"
 PE = "1"
 # These recipes need to be updated in lockstep with each other:
-- 
2.47.1


--===============5439207797862989414==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/spirv-headers: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/spirv-headers: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/spirv-headers: SRC_URI changed from "git://github.com/KhronosGroup/SPIRV-Headers;protocol=https;branch=main;tag=vulkan-sdk-1.4.363.0" to "git://github.com/KhronosGroup/SPIRV-Headers;protocol=https;branch=main;tag=vulkan-sdk-1.4.370.0"
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-dbg: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-dbg: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-dev: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-dev: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-dev: PKGSIZE changed from 3780005 to 3815548 (+1%)
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-doc: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-doc: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-locale: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-locale: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-src: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-src: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-staticdev: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers-staticdev: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/spirv-headers/spirv-headers: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]

--===============5439207797862989414==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="spirv-headers-changelog.txt"

Add SPV_AMDX_multi_level_acceleration_structure
header updates for SPV_INTEL_fp_conversions
Rename DeviceBarrierValidINTEL to DeviceBarrierExecutionValidINTEL
Add headers for SPV_EXT_bfloat16_arithmetic extension
Add headers for SPV_INTEL_16bit_atomics extension
Remove alternative enabling capability from SER motion and current time
instructions
Add NSDI 102 new operand
Use alias names for HPP11 string helpers
Support SPV_INTEL_pause extension
Reserve 3 image operand bits for an upcoming Khronos extension
Start 1.202610.0 development
clean up SPV_INTEL_memory_access_aliasing
support for SPV_INTEL_subgroup_bitcast_shuffle
fix TaskPayloadWorkgroupEXT storage class version
update headers for SPV_INTEL_device_barrier
fix enabling capability for generic pointer instructions
Tags use a combined SemVer CalVer scheme

--===============5439207797862989414==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-spirv-headers-upgrade-1.4.363.0-1.4.370.0.patch"

RnJvbSBhNTA0MDE4MjAzZmFmMjViNWU2MDQ0MjVmMDA0ZGMxNzBkYWFkMjg3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDY6MjE6MzUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBz
cGlydi1oZWFkZXJzOiB1cGdyYWRlIDEuNC4zNjMuMCAtPiAxLjQuMzcwLjAKCkFkZCBTUFZfQU1E
WF9tdWx0aV9sZXZlbF9hY2NlbGVyYXRpb25fc3RydWN0dXJlCmhlYWRlciB1cGRhdGVzIGZvciBT
UFZfSU5URUxfZnBfY29udmVyc2lvbnMKUmVuYW1lIERldmljZUJhcnJpZXJWYWxpZElOVEVMIHRv
IERldmljZUJhcnJpZXJFeGVjdXRpb25WYWxpZElOVEVMCkFkZCBoZWFkZXJzIGZvciBTUFZfRVhU
X2JmbG9hdDE2X2FyaXRobWV0aWMgZXh0ZW5zaW9uCkFkZCBoZWFkZXJzIGZvciBTUFZfSU5URUxf
MTZiaXRfYXRvbWljcyBleHRlbnNpb24KUmVtb3ZlIGFsdGVybmF0aXZlIGVuYWJsaW5nIGNhcGFi
aWxpdHkgZnJvbSBTRVIgbW90aW9uIGFuZCBjdXJyZW50IHRpbWUKaW5zdHJ1Y3Rpb25zCkFkZCBO
U0RJIDEwMiBuZXcgb3BlcmFuZApVc2UgYWxpYXMgbmFtZXMgZm9yIEhQUDExIHN0cmluZyBoZWxw
ZXJzClN1cHBvcnQgU1BWX0lOVEVMX3BhdXNlIGV4dGVuc2lvbgpSZXNlcnZlIDMgaW1hZ2Ugb3Bl
cmFuZCBiaXRzIGZvciBhbiB1cGNvbWluZyBLaHJvbm9zIGV4dGVuc2lvbgpTdGFydCAxLjIwMjYx
MC4wIGRldmVsb3BtZW50CmNsZWFuIHVwIFNQVl9JTlRFTF9tZW1vcnlfYWNjZXNzX2FsaWFzaW5n
CnN1cHBvcnQgZm9yIFNQVl9JTlRFTF9zdWJncm91cF9iaXRjYXN0X3NodWZmbGUKZml4IFRhc2tQ
YXlsb2FkV29ya2dyb3VwRVhUIHN0b3JhZ2UgY2xhc3MgdmVyc2lvbgp1cGRhdGUgaGVhZGVycyBm
b3IgU1BWX0lOVEVMX2RldmljZV9iYXJyaWVyCmZpeCBlbmFibGluZyBjYXBhYmlsaXR5IGZvciBn
ZW5lcmljIHBvaW50ZXIgaW5zdHJ1Y3Rpb25zClRhZ3MgdXNlIGEgY29tYmluZWQgU2VtVmVyIENh
bFZlciBzY2hlbWUKLS0tCiAuLi4ve3NwaXJ2LWhlYWRlcnNfMS40LjM2My4wLmJiID0+IHNwaXJ2
LWhlYWRlcnNfMS40LjM3MC4wLmJifSAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRp
b24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvc3Bpci97
c3BpcnYtaGVhZGVyc18xLjQuMzYzLjAuYmIgPT4gc3BpcnYtaGVhZGVyc18xLjQuMzcwLjAuYmJ9
ICg5MyUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3NwaXIvc3BpcnYtaGVh
ZGVyc18xLjQuMzYzLjAuYmIgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvc3Bpci9zcGlydi1oZWFk
ZXJzXzEuNC4zNzAuMC5iYgpzaW1pbGFyaXR5IGluZGV4IDkzJQpyZW5hbWUgZnJvbSBtZXRhL3Jl
Y2lwZXMtZ3JhcGhpY3Mvc3Bpci9zcGlydi1oZWFkZXJzXzEuNC4zNjMuMC5iYgpyZW5hbWUgdG8g
bWV0YS9yZWNpcGVzLWdyYXBoaWNzL3NwaXIvc3BpcnYtaGVhZGVyc18xLjQuMzcwLjAuYmIKaW5k
ZXggNGFkMDc3YzY4OC4uMThmYjU5Yjg0OCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWdyYXBo
aWNzL3NwaXIvc3BpcnYtaGVhZGVyc18xLjQuMzYzLjAuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWdy
YXBoaWNzL3NwaXIvc3BpcnYtaGVhZGVyc18xLjQuMzcwLjAuYmIKQEAgLTQsNyArNCw3IEBAIEhP
TUVQQUdFID0gImh0dHBzOi8vd3d3Lmtocm9ub3Mub3JnL3JlZ2lzdHJ5L3NwaXItdiIKIExJQ0VO
U0UgPSAiQ0MtQlktNC4wIEFORCBNSVQiCiBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9MSUNF
TlNFO21kNT1hMGRjYWE1MTJjYzJkZWU5NWZlMGZkNzkxZWU4M2ExOCIKIAotU1JDUkVWID0gIjQ5
NjU0MzEyMWNlNjQxOWYyM2Q2ZmE1ZDcxOTRiYTY2YzM2MjEyZDIiCitTUkNSRVYgPSAiZmIxMzc5
NDI1YjE2ZTU4ZGNiZGRhN2JlMGY4NjA0YTdmNWNkY2U3OCIKIFNSQ19VUkkgPSAiZ2l0Oi8vZ2l0
aHViLmNvbS9LaHJvbm9zR3JvdXAvU1BJUlYtSGVhZGVycztwcm90b2NvbD1odHRwczticmFuY2g9
bWFpbjt0YWc9dnVsa2FuLXNkay0ke1BWfSIKIFBFID0gIjEiCiAjIFRoZXNlIHJlY2lwZXMgbmVl
ZCB0byBiZSB1cGRhdGVkIGluIGxvY2tzdGVwIHdpdGggZWFjaCBvdGhlcjoKLS0gCjIuNDcuMQoK

--===============5439207797862989414==--
