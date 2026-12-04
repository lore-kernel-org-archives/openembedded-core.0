Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2362.1796365643946323855
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:27:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Lxi9e8vG;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=c2fRgQF9;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a23fbc6d7c-1c32517e-8ef0-4af1-b2f0-b0d1de56ea58-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796365643;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=NJzsMUgz3GggDExnHgW4rV1UDMfeCKBAWI+PmbCmAhE=;
	b=Lxi9e8vGo6sjp4clSwximcHesvg1z/O59PVkbdxvS8TKodKBtDnSMEIBnE3mWN0t
	blfW/pMkBnh0oHnE6VDcrsM+fNVIDdIt6jQr+8yBZLLqkcZE9YFAdn7uBAaajJeg9Og
	KPtvE5wr4f9fiKm9NvzmFEAKBL7W5n/7QczGLuzk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796365643;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=NJzsMUgz3GggDExnHgW4rV1UDMfeCKBAWI+PmbCmAhE=;
	b=c2fRgQF9/RHUnURcGBpB8yZxeRvPqycrkMy4CO7pAAsLcq1vxu4QmD/KS8epNtQH
	xuIUKHWp2ccDNtF9K6bwGkVns2dFs+JNhhunvLt4gODL60zrKLzvhY/nquMdKkituEy
	s57Gn8xAPslq36qT4hfIuChHuUlbGhPPWC/yOE3M=
Content-Type: multipart/mixed; boundary="===============0770614696553772915=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Jose Quaresma <quaresma.jose@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] shaderc: upgrading to 2026.5 SUCCEEDED
Message-ID: <010101a23fbc6d7c-1c32517e-8ef0-4af1-b2f0-b0d1de56ea58-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 06:27:23 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:27:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251934

--===============0770614696553772915==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *shaderc* to *2026.5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-shaderc-upgrade-2026.4-2026.5.patch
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
From d331eeb52503b0fb9865fd0261325ad092d9cb94 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 06:05:53 +0000
Subject: [PATCH] shaderc: upgrade 2026.4 -> 2026.5

v2026.5-rc1 2026-12-01
 - Update dependencies:
    - Glslang 16.7.0
    - SPIRV-Tools v2026.5.rc1, plus one commit
    - SPIRV-Headers 2026-11-20 fb1379425b16e58dcbdda7be0f8604a7f5cdce78
   Supports GL_EXT_clip_cull_distance and GL_ARB_cull_distance.
 - Add options to generate NonSemantic.Shader.DebugInfo.100 debug info.
    glslc: -gV, or -gVS to also embed the shader source
 - C API: The shaderc_result_get_* functions now accept a null result,
   as returned when allocation fails.
 - Fix crash when given invalid SPIR-V assembly text
 - Fix a one-time leak of a mutex, reported by leak checkers
 - Harden against malformed or oversized input:
    - Fail compilation of sources 2GiB or larger
    - Report details of at most 3 conflicting #pragma shader_stage lines
    - Truncate long or multi-line file names in messages
    - Fix undefined behaviour when parsing non-ASCII text
 - Fix -Wundef warnings on non-Windows platforms
---
 .../0001-cmake-disable-building-external-dependencies.patch     | 2 +-
 .../shaderc/{shaderc_2026.4.bb => shaderc_2026.5.bb}            | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-graphics/shaderc/{shaderc_2026.4.bb => shaderc_2026.5.bb} (95%)

diff --git a/meta/recipes-graphics/shaderc/files/0001-cmake-disable-building-external-dependencies.patch b/meta/recipes-graphics/shaderc/files/0001-cmake-disable-building-external-dependencies.patch
index 57fff1340e..67d651784d 100644
--- a/meta/recipes-graphics/shaderc/files/0001-cmake-disable-building-external-dependencies.patch
+++ b/meta/recipes-graphics/shaderc/files/0001-cmake-disable-building-external-dependencies.patch
@@ -1,4 +1,4 @@
-From c7ebd558e5d62af7723ba804df4f0887ce7a83fd Mon Sep 17 00:00:00 2001
+From e3e6daa454f62ba5be312d805648658ed64e808b Mon Sep 17 00:00:00 2001
 From: Jose Quaresma <quaresma.jose@gmail.com>
 Date: Sat, 13 Feb 2021 00:45:56 +0000
 Subject: [PATCH] cmake: disable building external dependencies
diff --git a/meta/recipes-graphics/shaderc/shaderc_2026.4.bb b/meta/recipes-graphics/shaderc/shaderc_2026.5.bb
similarity index 95%
rename from meta/recipes-graphics/shaderc/shaderc_2026.4.bb
rename to meta/recipes-graphics/shaderc/shaderc_2026.5.bb
index 5ff3a63086..406e9783c6 100644
--- a/meta/recipes-graphics/shaderc/shaderc_2026.4.bb
+++ b/meta/recipes-graphics/shaderc/shaderc_2026.5.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://github.com/google/shaderc"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRCREV = "d393a813c9b67c709d37b329203d72beb69d719e"
+SRCREV = "a990be083b48bd2357fe0c2db553ca92ac125494"
 SRC_URI = "git://github.com/google/shaderc.git;protocol=https;branch=main;tag=v${PV} \
            file://0001-cmake-disable-building-external-dependencies.patch \
            "
-- 
2.47.1


--===============0770614696553772915==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-shaderc-upgrade-2026.4-2026.5.patch"

RnJvbSBkMzMxZWViNTI1MDNiMGZiOTg2NWZkMDI2MTMyNWFkMDkyZDljYjk0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAwNjowNTo1MyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHNo
YWRlcmM6IHVwZ3JhZGUgMjAyNi40IC0+IDIwMjYuNQoKdjIwMjYuNS1yYzEgMjAyNi0xMi0wMQog
LSBVcGRhdGUgZGVwZW5kZW5jaWVzOgogICAgLSBHbHNsYW5nIDE2LjcuMAogICAgLSBTUElSVi1U
b29scyB2MjAyNi41LnJjMSwgcGx1cyBvbmUgY29tbWl0CiAgICAtIFNQSVJWLUhlYWRlcnMgMjAy
Ni0xMS0yMCBmYjEzNzk0MjViMTZlNThkY2JkZGE3YmUwZjg2MDRhN2Y1Y2RjZTc4CiAgIFN1cHBv
cnRzIEdMX0VYVF9jbGlwX2N1bGxfZGlzdGFuY2UgYW5kIEdMX0FSQl9jdWxsX2Rpc3RhbmNlLgog
LSBBZGQgb3B0aW9ucyB0byBnZW5lcmF0ZSBOb25TZW1hbnRpYy5TaGFkZXIuRGVidWdJbmZvLjEw
MCBkZWJ1ZyBpbmZvLgogICAgZ2xzbGM6IC1nViwgb3IgLWdWUyB0byBhbHNvIGVtYmVkIHRoZSBz
aGFkZXIgc291cmNlCiAtIEMgQVBJOiBUaGUgc2hhZGVyY19yZXN1bHRfZ2V0XyogZnVuY3Rpb25z
IG5vdyBhY2NlcHQgYSBudWxsIHJlc3VsdCwKICAgYXMgcmV0dXJuZWQgd2hlbiBhbGxvY2F0aW9u
IGZhaWxzLgogLSBGaXggY3Jhc2ggd2hlbiBnaXZlbiBpbnZhbGlkIFNQSVItViBhc3NlbWJseSB0
ZXh0CiAtIEZpeCBhIG9uZS10aW1lIGxlYWsgb2YgYSBtdXRleCwgcmVwb3J0ZWQgYnkgbGVhayBj
aGVja2VycwogLSBIYXJkZW4gYWdhaW5zdCBtYWxmb3JtZWQgb3Igb3ZlcnNpemVkIGlucHV0Ogog
ICAgLSBGYWlsIGNvbXBpbGF0aW9uIG9mIHNvdXJjZXMgMkdpQiBvciBsYXJnZXIKICAgIC0gUmVw
b3J0IGRldGFpbHMgb2YgYXQgbW9zdCAzIGNvbmZsaWN0aW5nICNwcmFnbWEgc2hhZGVyX3N0YWdl
IGxpbmVzCiAgICAtIFRydW5jYXRlIGxvbmcgb3IgbXVsdGktbGluZSBmaWxlIG5hbWVzIGluIG1l
c3NhZ2VzCiAgICAtIEZpeCB1bmRlZmluZWQgYmVoYXZpb3VyIHdoZW4gcGFyc2luZyBub24tQVND
SUkgdGV4dAogLSBGaXggLVd1bmRlZiB3YXJuaW5ncyBvbiBub24tV2luZG93cyBwbGF0Zm9ybXMK
LS0tCiAuLi4vMDAwMS1jbWFrZS1kaXNhYmxlLWJ1aWxkaW5nLWV4dGVybmFsLWRlcGVuZGVuY2ll
cy5wYXRjaCAgICAgfCAyICstCiAuLi4vc2hhZGVyYy97c2hhZGVyY18yMDI2LjQuYmIgPT4gc2hh
ZGVyY18yMDI2LjUuYmJ9ICAgICAgICAgICAgfCAyICstCiAyIGZpbGVzIGNoYW5nZWQsIDIgaW5z
ZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZ3JhcGhpY3Mv
c2hhZGVyYy97c2hhZGVyY18yMDI2LjQuYmIgPT4gc2hhZGVyY18yMDI2LjUuYmJ9ICg5NSUpCgpk
aWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3NoYWRlcmMvZmlsZXMvMDAwMS1jbWFr
ZS1kaXNhYmxlLWJ1aWxkaW5nLWV4dGVybmFsLWRlcGVuZGVuY2llcy5wYXRjaCBiL21ldGEvcmVj
aXBlcy1ncmFwaGljcy9zaGFkZXJjL2ZpbGVzLzAwMDEtY21ha2UtZGlzYWJsZS1idWlsZGluZy1l
eHRlcm5hbC1kZXBlbmRlbmNpZXMucGF0Y2gKaW5kZXggNTdmZmYxMzQwZS4uNjdkNjUxNzg0ZCAx
MDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3NoYWRlcmMvZmlsZXMvMDAwMS1jbWFr
ZS1kaXNhYmxlLWJ1aWxkaW5nLWV4dGVybmFsLWRlcGVuZGVuY2llcy5wYXRjaAorKysgYi9tZXRh
L3JlY2lwZXMtZ3JhcGhpY3Mvc2hhZGVyYy9maWxlcy8wMDAxLWNtYWtlLWRpc2FibGUtYnVpbGRp
bmctZXh0ZXJuYWwtZGVwZW5kZW5jaWVzLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSBjN2Vi
ZDU1OGU1ZDYyYWY3NzIzYmE4MDRkZjRmMDg4N2NlN2E4M2ZkIE1vbiBTZXAgMTcgMDA6MDA6MDAg
MjAwMQorRnJvbSBlM2U2ZGFhNDU0ZjYyYmE1YmUzMTJkODA1NjQ4NjU4ZWQ2NGU4MDhiIE1vbiBT
ZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogSm9zZSBRdWFyZXNtYSA8cXVhcmVzbWEuam9zZUBn
bWFpbC5jb20+CiBEYXRlOiBTYXQsIDEzIEZlYiAyMDIxIDAwOjQ1OjU2ICswMDAwCiBTdWJqZWN0
OiBbUEFUQ0hdIGNtYWtlOiBkaXNhYmxlIGJ1aWxkaW5nIGV4dGVybmFsIGRlcGVuZGVuY2llcwpk
aWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3NoYWRlcmMvc2hhZGVyY18yMDI2LjQu
YmIgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvc2hhZGVyYy9zaGFkZXJjXzIwMjYuNS5iYgpzaW1p
bGFyaXR5IGluZGV4IDk1JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvc2hhZGVy
Yy9zaGFkZXJjXzIwMjYuNC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3NoYWRl
cmMvc2hhZGVyY18yMDI2LjUuYmIKaW5kZXggNWZmM2E2MzA4Ni4uNDA2ZTk3ODNjNiAxMDA2NDQK
LS0tIGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3NoYWRlcmMvc2hhZGVyY18yMDI2LjQuYmIKKysr
IGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3NoYWRlcmMvc2hhZGVyY18yMDI2LjUuYmIKQEAgLTYs
NyArNiw3IEBAIEhPTUVQQUdFID0gImh0dHBzOi8vZ2l0aHViLmNvbS9nb29nbGUvc2hhZGVyYyIK
IExJQ0VOU0UgPSAiQXBhY2hlLTIuMCIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJQ0VO
U0U7bWQ1PTg2ZDNmM2E5NWMzMjRjOTQ3OWJkODk4Njk2OGY0MzI3IgogCi1TUkNSRVYgPSAiZDM5
M2E4MTNjOWI2N2M3MDlkMzdiMzI5MjAzZDcyYmViNjlkNzE5ZSIKK1NSQ1JFViA9ICJhOTkwYmUw
ODNiNDhiZDIzNTdmZTBjMmRiNTUzY2E5MmFjMTI1NDk0IgogU1JDX1VSSSA9ICJnaXQ6Ly9naXRo
dWIuY29tL2dvb2dsZS9zaGFkZXJjLmdpdDtwcm90b2NvbD1odHRwczticmFuY2g9bWFpbjt0YWc9
diR7UFZ9IFwKICAgICAgICAgICAgZmlsZTovLzAwMDEtY21ha2UtZGlzYWJsZS1idWlsZGluZy1l
eHRlcm5hbC1kZXBlbmRlbmNpZXMucGF0Y2ggXAogICAgICAgICAgICAiCi0tIAoyLjQ3LjEKCg==

--===============0770614696553772915==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="shaderc-changelog.txt"

v2026.5-rc1 2026-12-01
 - Update dependencies:
    - Glslang 16.7.0
    - SPIRV-Tools v2026.5.rc1, plus one commit
    - SPIRV-Headers 2026-11-20 fb1379425b16e58dcbdda7be0f8604a7f5cdce78
   Supports GL_EXT_clip_cull_distance and GL_ARB_cull_distance.
 - Add options to generate NonSemantic.Shader.DebugInfo.100 debug info.
    glslc: -gV, or -gVS to also embed the shader source
 - C API: The shaderc_result_get_* functions now accept a null result,
   as returned when allocation fails.
 - Fix crash when given invalid SPIR-V assembly text
 - Fix a one-time leak of a mutex, reported by leak checkers
 - Harden against malformed or oversized input:
    - Fail compilation of sources 2GiB or larger
    - Report details of at most 3 conflicting #pragma shader_stage lines
    - Truncate long or multi-line file names in messages
    - Fix undefined behaviour when parsing non-ASCII text
 - Fix -Wundef warnings on non-Windows platforms

--===============0770614696553772915==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/shaderc: PV changed from "2026.4" to "2026.5"
packages/x86-64-v3-poky-linux/shaderc: SRC_URI changed from "git://github.com/google/shaderc.git;protocol=https;branch=main;tag=v2026.4 file://0001-cmake-disable-building-external-dependencies.patch" to "git://github.com/google/shaderc.git;protocol=https;branch=main;tag=v2026.5 file://0001-cmake-disable-building-external-dependencies.patch"
packages/x86-64-v3-poky-linux/shaderc: PKGV changed from 2026.4 [default] to 2026.5 [default]
packages/x86-64-v3-poky-linux/shaderc/shaderc-dbg: PKGSIZE changed from 5173928 to 5238864 (+1%)
packages/x86-64-v3-poky-linux/shaderc/shaderc-dbg: PV changed from "2026.4" to "2026.5"
packages/x86-64-v3-poky-linux/shaderc/shaderc-dbg: PKGV changed from 2026.4 [default] to 2026.5 [default]
packages/x86-64-v3-poky-linux/shaderc/shaderc-dev: PKGSIZE changed from 64272 to 65415 (+2%)
packages/x86-64-v3-poky-linux/shaderc/shaderc-dev: PV changed from "2026.4" to "2026.5"
packages/x86-64-v3-poky-linux/shaderc/shaderc-dev: PKGV changed from 2026.4 [default] to 2026.5 [default]
packages/x86-64-v3-poky-linux/shaderc/shaderc-doc: PV changed from "2026.4" to "2026.5"
packages/x86-64-v3-poky-linux/shaderc/shaderc-doc: PKGV changed from 2026.4 [default] to 2026.5 [default]
packages/x86-64-v3-poky-linux/shaderc/shaderc-locale: PV changed from "2026.4" to "2026.5"
packages/x86-64-v3-poky-linux/shaderc/shaderc-locale: PKGV changed from 2026.4 [default] to 2026.5 [default]
packages/x86-64-v3-poky-linux/shaderc/shaderc-src: PKGSIZE changed from 329114 to 334101 (+2%)
packages/x86-64-v3-poky-linux/shaderc/shaderc-src: PV changed from "2026.4" to "2026.5"
packages/x86-64-v3-poky-linux/shaderc/shaderc-src: FILELIST: directory renamed /usr/src/debug/shaderc/2026.4/libshaderc_util/src -> /usr/src/debug/shaderc/2026.5/libshaderc_util/src, directory renamed /usr/src/debug/shaderc/2026.4/glslc/src -> /usr/src/debug/shaderc/2026.5/glslc/src, directory renamed /usr/src/debug/shaderc/2026.4/libshaderc_util/include/libshaderc_util -> /usr/src/debug/shaderc/2026.5/libshaderc_util/include/libshaderc_util, directory renamed /usr/src/debug/shaderc/2026.4/libshaderc/src -> /usr/src/debug/shaderc/2026.5/libshaderc/src, directory renamed /usr/src/debug/shaderc/2026.4/libshaderc/include/shaderc -> /usr/src/debug/shaderc/2026.5/libshaderc/include/shaderc
packages/x86-64-v3-poky-linux/shaderc/shaderc-src: PKGV changed from 2026.4 [default] to 2026.5 [default]
packages/x86-64-v3-poky-linux/shaderc/shaderc-staticdev: PKGSIZE changed from 3813442 to 3868460 (+1%)
packages/x86-64-v3-poky-linux/shaderc/shaderc-staticdev: PV changed from "2026.4" to "2026.5"
packages/x86-64-v3-poky-linux/shaderc/shaderc-staticdev: PKGV changed from 2026.4 [default] to 2026.5 [default]
packages/x86-64-v3-poky-linux/shaderc/shaderc: PKGSIZE changed from 328096 to 340384 (+4%)
packages/x86-64-v3-poky-linux/shaderc/shaderc: PV changed from "2026.4" to "2026.5"
packages/x86-64-v3-poky-linux/shaderc/shaderc: PKGV changed from 2026.4 [default] to 2026.5 [default]

--===============0770614696553772915==--
