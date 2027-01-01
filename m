Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5354.1798782560812212972
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 21:49:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=uYyk86/L;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=14uSGqdW;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a2cfcba685-6b29b839-8e3e-4030-9e7b-b7dbcd6623e5-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798782560;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=LRrl75eitThSCTM+NscQGGN+pauwA1iTCVOsN+8xTcY=;
	b=uYyk86/L2QSx08RyiDMBTh44JcsgS553Gw09/zCczhaAP1yFRf9OoZEq9l0ZFg7T
	aXevGzo8K7kS9cNiaxIEy2Zu3xZwGo3crAzbsO2TkXwzHd5TCnZtaPFCFsJdNAhW7eX
	gsdBNsmNQMVPvW8PEDdeouKkGM14GmTOgSJMfSCU=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798782560;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=LRrl75eitThSCTM+NscQGGN+pauwA1iTCVOsN+8xTcY=;
	b=14uSGqdWxWGvCHUlQ1o0SKEnZXPIHPxcnn7Ai0tzSNeafIcafOt5NVSlzYfQ2u5Z
	1oBARcpe6Cfb0RQFHf4sWPNsg+Kz6Spjl426IRltkLuq/jX2rOoaZEJYGm3TBlKNlO8
	n214LQJwhDXa68HKe3P9VcBIfqkTGA8I7jrD6Vmc=
Content-Type: multipart/mixed; boundary="===============7678230835902948896=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] spirv-llvm-translator: upgrading to 23.1.5 SUCCEEDED
Message-ID: <010101a2cfcba685-6b29b839-8e3e-4030-9e7b-b7dbcd6623e5-000000@us-west-2.amazonses.com>
Date: Fri, 1 Jan 2027 05:49:19 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 05:49:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253901

--===============7678230835902948896==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *spirv-llvm-translator* to *23.1.5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-spirv-llvm-translator-upgrade-23.1.2-23.1.5.patch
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
From 10b1f6a210acb489eb374182d01ed3413824d998 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 1 Jan 2027 05:42:47 +0000
Subject: [PATCH] spirv-llvm-translator: upgrade 23.1.2 -> 23.1.5

[Backport to 23] Emit NonSemantic.IGCA TargetArchitecture (#4215)
[llvm_release_23][CI] Disable Debug builds and in-tree Linux build
[Backport to 23] Allow OpCompositeConstruct of a vector from one constituent
with SPV_EXT_long_vector (#4194)
[Backport to 23] Fix reverse translation of OpCompositeConstruct with vector
constituents (#4195)
[Backport to 23] Lower struct-returning __spirv_ builtins to sret for all source
versions (#4213)
[Backport to 23] Reject FPRoundingMode on SPV_INTEL_fp_conversions opcodes
(#4031)
[Backport to 23] Emit SPV_EXT_bfloat16_arithmetic instead of
SPV_INTEL_bfloat16_arithmetic (#3966)
[Backport to 23] Translate branch weight metadata to and from
`OpBranchConditional` (#4010)
[Backport to 23] Add support for SPV_INTEL_subgroup_bitcast_shuffle (#4022)
[CI] Pin SPIRV-Tools to v2026.3 on llvm_release_230
[Backport to 23] Rework translation of memset to restore better performance
(#4062)
[Backport to 23] Emit FPFastMathMode for Call (#3912)
---
 ...lvm-translator_23.1.2.bb => spirv-llvm-translator_23.1.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/spir/{spirv-llvm-translator_23.1.2.bb => spirv-llvm-translator_23.1.5.bb} (94%)

diff --git a/meta/recipes-graphics/spir/spirv-llvm-translator_23.1.2.bb b/meta/recipes-graphics/spir/spirv-llvm-translator_23.1.5.bb
similarity index 94%
rename from meta/recipes-graphics/spir/spirv-llvm-translator_23.1.2.bb
rename to meta/recipes-graphics/spir/spirv-llvm-translator_23.1.5.bb
index a428d559bf..7b49bde0be 100644
--- a/meta/recipes-graphics/spir/spirv-llvm-translator_23.1.2.bb
+++ b/meta/recipes-graphics/spir/spirv-llvm-translator_23.1.5.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.TXT;md5=47e311aa9caedd1b3abf098bd7814d1d"
 
 # pattern: llvm_branch_200, currently there are no minor releases, so, no llvm_branch_201
 SPIRV_BRANCH = "llvm_release_230"
-SRCREV = "e65dde28ce8f12ef7245914fa2850260328669e4"
+SRCREV = "0b5caf07c36ca31404344460e658a0c0be0669b6"
 SRC_URI = " \
     git://github.com/KhronosGroup/SPIRV-LLVM-Translator;protocol=https;branch=${SPIRV_BRANCH};tag=v${PV} \
 "
-- 
2.47.1


--===============7678230835902948896==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="spirv-llvm-translator-changelog.txt"

[Backport to 23] Emit NonSemantic.IGCA TargetArchitecture (#4215)
[llvm_release_23][CI] Disable Debug builds and in-tree Linux build
[Backport to 23] Allow OpCompositeConstruct of a vector from one constituent
with SPV_EXT_long_vector (#4194)
[Backport to 23] Fix reverse translation of OpCompositeConstruct with vector
constituents (#4195)
[Backport to 23] Lower struct-returning __spirv_ builtins to sret for all source
versions (#4213)
[Backport to 23] Reject FPRoundingMode on SPV_INTEL_fp_conversions opcodes
(#4031)
[Backport to 23] Emit SPV_EXT_bfloat16_arithmetic instead of
SPV_INTEL_bfloat16_arithmetic (#3966)
[Backport to 23] Translate branch weight metadata to and from
`OpBranchConditional` (#4010)
[Backport to 23] Add support for SPV_INTEL_subgroup_bitcast_shuffle (#4022)
[CI] Pin SPIRV-Tools to v2026.3 on llvm_release_230
[Backport to 23] Rework translation of memset to restore better performance
(#4062)
[Backport to 23] Emit FPFastMathMode for Call (#3912)

--===============7678230835902948896==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-spirv-llvm-translator-upgrade-23.1.2-23.1.5.patch"

RnJvbSAxMGIxZjZhMjEwYWNiNDg5ZWIzNzQxODJkMDFlZDM0MTM4MjRkOTk4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMSBKYW4gMjAyNyAwNTo0Mjo0NyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHNw
aXJ2LWxsdm0tdHJhbnNsYXRvcjogdXBncmFkZSAyMy4xLjIgLT4gMjMuMS41CgpbQmFja3BvcnQg
dG8gMjNdIEVtaXQgTm9uU2VtYW50aWMuSUdDQSBUYXJnZXRBcmNoaXRlY3R1cmUgKCM0MjE1KQpb
bGx2bV9yZWxlYXNlXzIzXVtDSV0gRGlzYWJsZSBEZWJ1ZyBidWlsZHMgYW5kIGluLXRyZWUgTGlu
dXggYnVpbGQKW0JhY2twb3J0IHRvIDIzXSBBbGxvdyBPcENvbXBvc2l0ZUNvbnN0cnVjdCBvZiBh
IHZlY3RvciBmcm9tIG9uZSBjb25zdGl0dWVudAp3aXRoIFNQVl9FWFRfbG9uZ192ZWN0b3IgKCM0
MTk0KQpbQmFja3BvcnQgdG8gMjNdIEZpeCByZXZlcnNlIHRyYW5zbGF0aW9uIG9mIE9wQ29tcG9z
aXRlQ29uc3RydWN0IHdpdGggdmVjdG9yCmNvbnN0aXR1ZW50cyAoIzQxOTUpCltCYWNrcG9ydCB0
byAyM10gTG93ZXIgc3RydWN0LXJldHVybmluZyBfX3NwaXJ2XyBidWlsdGlucyB0byBzcmV0IGZv
ciBhbGwgc291cmNlCnZlcnNpb25zICgjNDIxMykKW0JhY2twb3J0IHRvIDIzXSBSZWplY3QgRlBS
b3VuZGluZ01vZGUgb24gU1BWX0lOVEVMX2ZwX2NvbnZlcnNpb25zIG9wY29kZXMKKCM0MDMxKQpb
QmFja3BvcnQgdG8gMjNdIEVtaXQgU1BWX0VYVF9iZmxvYXQxNl9hcml0aG1ldGljIGluc3RlYWQg
b2YKU1BWX0lOVEVMX2JmbG9hdDE2X2FyaXRobWV0aWMgKCMzOTY2KQpbQmFja3BvcnQgdG8gMjNd
IFRyYW5zbGF0ZSBicmFuY2ggd2VpZ2h0IG1ldGFkYXRhIHRvIGFuZCBmcm9tCmBPcEJyYW5jaENv
bmRpdGlvbmFsYCAoIzQwMTApCltCYWNrcG9ydCB0byAyM10gQWRkIHN1cHBvcnQgZm9yIFNQVl9J
TlRFTF9zdWJncm91cF9iaXRjYXN0X3NodWZmbGUgKCM0MDIyKQpbQ0ldIFBpbiBTUElSVi1Ub29s
cyB0byB2MjAyNi4zIG9uIGxsdm1fcmVsZWFzZV8yMzAKW0JhY2twb3J0IHRvIDIzXSBSZXdvcmsg
dHJhbnNsYXRpb24gb2YgbWVtc2V0IHRvIHJlc3RvcmUgYmV0dGVyIHBlcmZvcm1hbmNlCigjNDA2
MikKW0JhY2twb3J0IHRvIDIzXSBFbWl0IEZQRmFzdE1hdGhNb2RlIGZvciBDYWxsICgjMzkxMikK
LS0tCiAuLi5sdm0tdHJhbnNsYXRvcl8yMy4xLjIuYmIgPT4gc3BpcnYtbGx2bS10cmFuc2xhdG9y
XzIzLjEuNS5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvc3Bpci97c3BpcnYtbGx2bS10
cmFuc2xhdG9yXzIzLjEuMi5iYiA9PiBzcGlydi1sbHZtLXRyYW5zbGF0b3JfMjMuMS41LmJifSAo
OTQlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9zcGlyL3NwaXJ2LWxsdm0t
dHJhbnNsYXRvcl8yMy4xLjIuYmIgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvc3Bpci9zcGlydi1s
bHZtLXRyYW5zbGF0b3JfMjMuMS41LmJiCnNpbWlsYXJpdHkgaW5kZXggOTQlCnJlbmFtZSBmcm9t
IG1ldGEvcmVjaXBlcy1ncmFwaGljcy9zcGlyL3NwaXJ2LWxsdm0tdHJhbnNsYXRvcl8yMy4xLjIu
YmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1ncmFwaGljcy9zcGlyL3NwaXJ2LWxsdm0tdHJhbnNs
YXRvcl8yMy4xLjUuYmIKaW5kZXggYTQyOGQ1NTliZi4uN2I0OWJkZTBiZSAxMDA2NDQKLS0tIGEv
bWV0YS9yZWNpcGVzLWdyYXBoaWNzL3NwaXIvc3BpcnYtbGx2bS10cmFuc2xhdG9yXzIzLjEuMi5i
YgorKysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvc3Bpci9zcGlydi1sbHZtLXRyYW5zbGF0b3Jf
MjMuMS41LmJiCkBAIC02LDcgKzYsNyBAQCBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9MSUNF
TlNFLlRYVDttZDU9NDdlMzExYWE5Y2FlZGQxYjNhYmYwOThiZDc4MTRkMWQiCiAKICMgcGF0dGVy
bjogbGx2bV9icmFuY2hfMjAwLCBjdXJyZW50bHkgdGhlcmUgYXJlIG5vIG1pbm9yIHJlbGVhc2Vz
LCBzbywgbm8gbGx2bV9icmFuY2hfMjAxCiBTUElSVl9CUkFOQ0ggPSAibGx2bV9yZWxlYXNlXzIz
MCIKLVNSQ1JFViA9ICJlNjVkZGUyOGNlOGYxMmVmNzI0NTkxNGZhMjg1MDI2MDMyODY2OWU0Igor
U1JDUkVWID0gIjBiNWNhZjA3YzM2Y2EzMTQwNDM0NDQ2MGU2NThhMGMwYmUwNjY5YjYiCiBTUkNf
VVJJID0gIiBcCiAgICAgZ2l0Oi8vZ2l0aHViLmNvbS9LaHJvbm9zR3JvdXAvU1BJUlYtTExWTS1U
cmFuc2xhdG9yO3Byb3RvY29sPWh0dHBzO2JyYW5jaD0ke1NQSVJWX0JSQU5DSH07dGFnPXYke1BW
fSBcCiAiCi0tIAoyLjQ3LjEKCg==

--===============7678230835902948896==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/spirv-llvm-translator: SRC_URI changed from "git://github.com/KhronosGroup/SPIRV-LLVM-Translator;protocol=https;branch=llvm_release_230;tag=v23.1.2" to "git://github.com/KhronosGroup/SPIRV-LLVM-Translator;protocol=https;branch=llvm_release_230;tag=v23.1.5"
packages/x86-64-v3-poky-linux/spirv-llvm-translator: PV changed from "23.1.2" to "23.1.5"
packages/x86-64-v3-poky-linux/spirv-llvm-translator: PKGV changed from 23.1.2 [default] to 23.1.5 [default]
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-bin: PV changed from "23.1.2" to "23.1.5"
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-bin: PKGV changed from 23.1.2 [default] to 23.1.5 [default]
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-dbg: PKGSIZE changed from 137770384 to 138925952 (+1%)
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-dbg: PV changed from "23.1.2" to "23.1.5"
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-dbg: PKGV changed from 23.1.2 [default] to 23.1.5 [default]
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-dev: PKGSIZE changed from 29448 to 29820 (+1%)
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-dev: PV changed from "23.1.2" to "23.1.5"
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-dev: PKGV changed from 23.1.2 [default] to 23.1.5 [default]
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-doc: PV changed from "23.1.2" to "23.1.5"
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-doc: PKGV changed from 23.1.2 [default] to 23.1.5 [default]
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-locale: PV changed from "23.1.2" to "23.1.5"
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-locale: PKGV changed from 23.1.2 [default] to 23.1.5 [default]
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-src: PKGSIZE changed from 2508804 to 2522954 (+1%)
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-src: PV changed from "23.1.2" to "23.1.5"
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-src: PKGV changed from 23.1.2 [default] to 23.1.5 [default]
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-src: FILELIST: directory renamed /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV -> /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV, directory renamed /usr/src/debug/spirv-llvm-translator/23.1.2/tools/llvm-spirv -> /usr/src/debug/spirv-llvm-translator/23.1.5/tools/llvm-spirv, directory renamed /usr/src/debug/spirv-llvm-translator/23.1.2/include -> /usr/src/debug/spirv-llvm-translator/23.1.5/include, directory renamed /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/Mangler -> /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/Mangler, removed "/usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVType.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVError.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVModule.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVFnVar.h /usr/src/debug/spirv-llvm-translator/23.1.2/li
 b/SPIRV/libSPIRV/SPIRVStream.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVEnum.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVInstruction.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVStream.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVType.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVUtil.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVLLVMUtil.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/OpenCL.std.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVEntry.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVAsm.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVOpCodeEnumInternal.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVFunction.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVExtInst.h /usr/src/debug/spirv-llvm-t
 ranslator/23.1.2/lib/SPIRV/libSPIRV/SPIRVFunction.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVDebug.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVMemAliasingINTEL.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVModule.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVDebug.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVValue.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/NonSemantic.AuxData.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVOpCode.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVValue.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVIsValidEnum.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVOpCodeEnum.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVFnVar.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVEr
 ror.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVDecorate.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVBasicBlock.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVEntry.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVNameMapEnum.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/spirv_internal.hpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVErrorEnum.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVBasicBlock.h /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVInstruction.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRVDecorate.cpp /usr/src/debug/spirv-llvm-translator/23.1.2/lib/SPIRV/libSPIRV/SPIRV.debug.h", added "/usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/NonSemantic.IGCA.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVType.cpp /usr/src/debug
 /spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVError.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVModule.cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVFnVar.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVStream.cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVEnum.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVInstruction.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVStream.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVType.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVUtil.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVLLVMUtil.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/OpenCL.std.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVEntry.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVAsm.h /usr/src/deb
 ug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVOpCodeEnumInternal.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVFunction.cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVExtInst.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVFunction.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVDebug.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVMemAliasingINTEL.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVModule.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVDebug.cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVValue.cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/NonSemantic.AuxData.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVOpCode.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVValue.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/
 SPIRV/libSPIRV/SPIRVIsValidEnum.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVOpCodeEnum.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVFnVar.cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVError.cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVDecorate.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVBasicBlock.cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVEntry.cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVNameMapEnum.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/spirv_internal.hpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVErrorEnum.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVBasicBlock.h /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVInstruction.cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRVDecorate.
 cpp /usr/src/debug/spirv-llvm-translator/23.1.5/lib/SPIRV/libSPIRV/SPIRV.debug.h"
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-staticdev: PV changed from "23.1.2" to "23.1.5"
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator-staticdev: PKGV changed from 23.1.2 [default] to 23.1.5 [default]
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator: PKGSIZE changed from 6131184 to 6163952 (+1%)
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator: PV changed from "23.1.2" to "23.1.5"
packages/x86-64-v3-poky-linux/spirv-llvm-translator/spirv-llvm-translator: PKGV changed from 23.1.2 [default] to 23.1.5 [default]

--===============7678230835902948896==--
