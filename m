Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5195.1797574410828420227
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 22:13:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=okexkSGr;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=IZyv2exx;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a287c8bf3e-1fb85d3b-92ee-4be2-bc4e-f7e09cbb623b-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797574410;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=Bv71/Ng9D8mRSzPWCZOzsCRGPE3Hdf14w5cKrW7BdHs=;
	b=okexkSGrGTGxvCjt2QBUh6bnkgbyEXxr5quGnuB+KOlxrn6C2pY+oa1P9AxdWqnJ
	guVxO/DRA71GS718ujQT/zNge2YNj4V5KhdSg9BQF/T61e7pB3Y3VLyP1Orj0o/QLKE
	Fl/0jJEPKU4YeNZwVm9CncghHSXAE4e90RK2V4M8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797574410;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=Bv71/Ng9D8mRSzPWCZOzsCRGPE3Hdf14w5cKrW7BdHs=;
	b=IZyv2exxOAbPfUiuUsCYMZsDjjhu9rTpFMRB8uOoX/j+pYPEK20aswew4fFU1ptB
	Q7yxgQbJKoiMKP497uebDMPtb1u2p/erltrbll0s9WX0RJDM9oCtff0DPsUnZgCAKM1
	ZgIrH28TVBnczUe5tTUJECZ2tzWzoHWm/Ccx33IQ=
Content-Type: multipart/mixed; boundary="===============5041323609982587437=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] acpica: upgrading to 20261217 SUCCEEDED
Message-ID: <010101a287c8bf3e-1fb85d3b-92ee-4be2-bc4e-f7e09cbb623b-000000@us-west-2.amazonses.com>
Date: Fri, 18 Dec 2026 06:13:30 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.18-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 06:13:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253257

--===============5041323609982587437==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *acpica* to *20261217* has Succeeded.

Next steps:
    - apply the patch: git am 0001-acpica-upgrade-20260930-20261217.patch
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
From d42963722483f1cdf717e8ff24c008597e8b64f7 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 18 Dec 2026 06:07:45 +0000
Subject: [PATCH] acpica: upgrade 20260930 -> 20261217

---
 .../acpica/{acpica_20260930.bb => acpica_20261217.bb}           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/acpica/{acpica_20260930.bb => acpica_20261217.bb} (96%)

diff --git a/meta/recipes-extended/acpica/acpica_20260930.bb b/meta/recipes-extended/acpica/acpica_20261217.bb
similarity index 96%
rename from meta/recipes-extended/acpica/acpica_20260930.bb
rename to meta/recipes-extended/acpica/acpica_20261217.bb
index 374f4ce3bc..2822b69a0b 100644
--- a/meta/recipes-extended/acpica/acpica_20260930.bb
+++ b/meta/recipes-extended/acpica/acpica_20261217.bb
@@ -19,7 +19,7 @@ COMPATIBLE_HOST = "(i.86|x86_64|arm|aarch64).*-linux"
 DEPENDS = "m4-native flex-native bison-native"
 
 SRC_URI = "git://github.com/acpica/acpica;protocol=https;branch=master;tag=${PV}"
-SRCREV = "e85aa3bebaae81ed1e6d163511ac7e1eafe732cf"
+SRCREV = "d7a70376ac5de36dfbc62502c65ecb0630a904b0"
 
 inherit update-alternatives
 
-- 
2.47.1


--===============5041323609982587437==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-acpica-upgrade-20260930-20261217.patch"

RnJvbSBkNDI5NjM3MjI0ODNmMWNkZjcxN2U4ZmYyNGMwMDg1OTdlOGI2NGY3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTggRGVjIDIwMjYgMDY6MDc6NDUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBh
Y3BpY2E6IHVwZ3JhZGUgMjAyNjA5MzAgLT4gMjAyNjEyMTcKCi0tLQogLi4uL2FjcGljYS97YWNw
aWNhXzIwMjYwOTMwLmJiID0+IGFjcGljYV8yMDI2MTIxNy5iYn0gICAgICAgICAgIHwgMiArLQog
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0
YS9yZWNpcGVzLWV4dGVuZGVkL2FjcGljYS97YWNwaWNhXzIwMjYwOTMwLmJiID0+IGFjcGljYV8y
MDI2MTIxNy5iYn0gKDk2JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvYWNw
aWNhL2FjcGljYV8yMDI2MDkzMC5iYiBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9hY3BpY2EvYWNw
aWNhXzIwMjYxMjE3LmJiCnNpbWlsYXJpdHkgaW5kZXggOTYlCnJlbmFtZSBmcm9tIG1ldGEvcmVj
aXBlcy1leHRlbmRlZC9hY3BpY2EvYWNwaWNhXzIwMjYwOTMwLmJiCnJlbmFtZSB0byBtZXRhL3Jl
Y2lwZXMtZXh0ZW5kZWQvYWNwaWNhL2FjcGljYV8yMDI2MTIxNy5iYgppbmRleCAzNzRmNGNlM2Jj
Li4yODIyYjY5YTBiIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvYWNwaWNhL2Fj
cGljYV8yMDI2MDkzMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvYWNwaWNhL2FjcGlj
YV8yMDI2MTIxNy5iYgpAQCAtMTksNyArMTksNyBAQCBDT01QQVRJQkxFX0hPU1QgPSAiKGkuODZ8
eDg2XzY0fGFybXxhYXJjaDY0KS4qLWxpbnV4IgogREVQRU5EUyA9ICJtNC1uYXRpdmUgZmxleC1u
YXRpdmUgYmlzb24tbmF0aXZlIgogCiBTUkNfVVJJID0gImdpdDovL2dpdGh1Yi5jb20vYWNwaWNh
L2FjcGljYTtwcm90b2NvbD1odHRwczticmFuY2g9bWFzdGVyO3RhZz0ke1BWfSIKLVNSQ1JFViA9
ICJlODVhYTNiZWJhYWU4MWVkMWU2ZDE2MzUxMWFjN2UxZWFmZTczMmNmIgorU1JDUkVWID0gImQ3
YTcwMzc2YWM1ZGUzNmRmYmM2MjUwMmM2NWVjYjA2MzBhOTA0YjAiCiAKIGluaGVyaXQgdXBkYXRl
LWFsdGVybmF0aXZlcwogCi0tIAoyLjQ3LjEKCg==

--===============5041323609982587437==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="acpica-changelog.txt"

release: Update version to 20261217
namespace: Make AcpiEvaluateObject() free buffer on copy failure
parser: Keep WalkState->Op updated after subtree deletion
dispatcher: Check the operand count before resolving operands
dispatcher: Avoid NULL pointer dereference on empty result stack
executer: Check function return for a NULL value
namespace: Check for a parent NULL pointer in namespace lookup
parser: Harden the AmlLastWhile assignment
iASL: Add compile and disassembler support for RQSC
actbl2: Add definitions for RQSC
tables: Initialize the integer width before executing table AML
parser: Reject a negative method body length
tables: Validate the DSDT index in AcpiTbLoadNamespace
dispatcher: Copy the integer operand before removing its reference
executer: Zero the validation OEM char tables on declaration
namespace: Reject non-package type objects when parsing subpackages
utilities: Validate Aml length in AcpiUtValidateResource
utilities: Revert useless resource descriptor check
parser: Fix AcpiPsGetNextSimpleArg
namespace: Revert b35adf4 since it doesn't fix anything
events: Revert f6fc648 since local address handler type is the only one added
parser: Add missing checks to AcpiPsGetNextField
parser: Fix and refactor AcpiPsGetNextPackageEnd
parser: Guard package length decoding against Aml bigger than AmlEnd
resources: Add missing i2c LVR dump info entry
tables: Fix FADT comment inaccuracy
ci: add an aslts based workflow check for the testing branch
ASLTS: Enable the bdemo 132 check for automatic dereference of ArgX
ASLTS: bdemo 127: Stop expecting an exception that no longer occurs
ASLTS: bdemo 76: Stop expecting an exception that no longer occurs
ASLTS: bdemo 113: Stop expecting an exception the spec forbids
acpica: Fix typo in the IOVT_IOMMU table definitions
namespace: Fix memory leak around compiler alias flag
utilities: Clear NextObject so the outer loop doesn't read it
dispatcher: Fix zero size non-NULL PCC buffer pointer
executer: Fix copying PCC source buffer data
tables: Fix global table read missing mutex
tables: Fix wrong table unload and notify call order
tables: events: Revert 3212963b406e
events: Handle GPEs' Notify dispatch type
events: Fix GPE cleanup return after changing program state
events: Fix AcpiEvClearGpeDispatchByOwner handler type processing
events: Remove redundant code
events: Add missing event mutex to AcpiEvClearGpeDispatchByOwner()
IORT: Add disassembler and compiler support for Root Complex Flags
IORT: Add Root Complex PASID Flags field
parser: Fix parse tree memory leak on AML execution error unwind
tables: Fix table buffer leak when Load fails verification
Executer: Resolve package index references used as integer operands
actbl2: MPAM: adapt to MPAM ACPI spec v3.1
ci: add test build workflow for the pending branch

--===============5041323609982587437==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/acpica/acpica-dbg: PKGV changed from 20260930 [default] to 20261217 [default]
packages/x86-64-v3-poky-linux/acpica/acpica-dbg: PV changed from "20260930" to "20261217"
packages/x86-64-v3-poky-linux/acpica/acpica-dbg: PKGSIZE changed from 10896424 to 10900760 (+0%)
packages/x86-64-v3-poky-linux/acpica/acpica-dev: PKGV changed from 20260930 [default] to 20261217 [default]
packages/x86-64-v3-poky-linux/acpica/acpica-dev: PV changed from "20260930" to "20261217"
packages/x86-64-v3-poky-linux/acpica/acpica-doc: PKGV changed from 20260930 [default] to 20261217 [default]
packages/x86-64-v3-poky-linux/acpica/acpica-doc: PV changed from "20260930" to "20261217"
packages/x86-64-v3-poky-linux/acpica/acpica-locale: PKGV changed from 20260930 [default] to 20261217 [default]
packages/x86-64-v3-poky-linux/acpica/acpica-locale: PV changed from "20260930" to "20261217"
packages/x86-64-v3-poky-linux/acpica/acpica-src: FILELIST: directory renamed /usr/src/debug/acpica/20260930/source/tools/acpihelp -> /usr/src/debug/acpica/20261217/source/tools/acpihelp, directory renamed /usr/src/debug/acpica/20260930/source/components/tables -> /usr/src/debug/acpica/20261217/source/components/tables, directory renamed /usr/src/debug/acpica/20260930/source/components/parser -> /usr/src/debug/acpica/20261217/source/components/parser, directory renamed /usr/src/debug/acpica/20260930/source/components/events -> /usr/src/debug/acpica/20261217/source/components/events, directory renamed /usr/src/debug/acpica/20260930/source/tools/acpibin -> /usr/src/debug/acpica/20261217/source/tools/acpibin, directory renamed /usr/src/debug/acpica/20260930/source/include -> /usr/src/debug/acpica/20261217/source/include, directory renamed /usr/src/debug/acpica/20260930/source/os_specific/service_layers -> /usr/src/debug/acpica/20261217/source/os_specific/service_layers, directory renamed
  /usr/src/debug/acpica/20260930/generate/unix/iasl/obj -> /usr/src/debug/acpica/20261217/generate/unix/iasl/obj, directory renamed /usr/src/debug/acpica/20260930/source/common -> /usr/src/debug/acpica/20261217/source/common, directory renamed /usr/src/debug/acpica/20260930/source/tools/acpiexec -> /usr/src/debug/acpica/20261217/source/tools/acpiexec, directory renamed /usr/src/debug/acpica/20260930/source/tools/examples -> /usr/src/debug/acpica/20261217/source/tools/examples, directory renamed /usr/src/debug/acpica/20260930/source/components/resources -> /usr/src/debug/acpica/20261217/source/components/resources, directory renamed /usr/src/debug/acpica/20260930/source/components/utilities -> /usr/src/debug/acpica/20261217/source/components/utilities, directory renamed /usr/src/debug/acpica/20260930/source/tools/acpidump -> /usr/src/debug/acpica/20261217/source/tools/acpidump, directory renamed /usr/src/debug/acpica/20260930/source/components/debugger -> /usr/src/debug/acpica/2026121
 7/source/components/debugger, directory renamed /usr/src/debug/acpica/20260930/source/components/disassembler -> /usr/src/debug/acpica/20261217/source/components/disassembler, directory renamed /usr/src/debug/acpica/20260930/source/components/executer -> /usr/src/debug/acpica/20261217/source/components/executer, directory renamed /usr/src/debug/acpica/20260930/source/components/dispatcher -> /usr/src/debug/acpica/20261217/source/components/dispatcher, directory renamed /usr/src/debug/acpica/20260930/source/tools/acpisrc -> /usr/src/debug/acpica/20261217/source/tools/acpisrc, directory renamed /usr/src/debug/acpica/20260930/source/compiler -> /usr/src/debug/acpica/20261217/source/compiler, directory renamed /usr/src/debug/acpica/20260930/source/components/namespace -> /usr/src/debug/acpica/20261217/source/components/namespace, directory renamed /usr/src/debug/acpica/20260930/source/tools/acpixtract -> /usr/src/debug/acpica/20261217/source/tools/acpixtract, directory renamed /usr/src/
 debug/acpica/20260930/source/components/hardware -> /usr/src/debug/acpica/20261217/source/components/hardware
packages/x86-64-v3-poky-linux/acpica/acpica-src: PKGV changed from 20260930 [default] to 20261217 [default]
packages/x86-64-v3-poky-linux/acpica/acpica-src: PV changed from "20260930" to "20261217"
packages/x86-64-v3-poky-linux/acpica/acpica-src: PKGSIZE changed from 9193033 to 9226921 (+0%)
packages/x86-64-v3-poky-linux/acpica/acpica-staticdev: PKGV changed from 20260930 [default] to 20261217 [default]
packages/x86-64-v3-poky-linux/acpica/acpica-staticdev: PV changed from "20260930" to "20261217"
packages/x86-64-v3-poky-linux/acpica/acpica: PKGV changed from 20260930 [default] to 20261217 [default]
packages/x86-64-v3-poky-linux/acpica/acpica: PV changed from "20260930" to "20261217"
packages/x86-64-v3-poky-linux/acpica/acpica: PKGSIZE changed from 2782328 to 2787416 (+0%)
packages/x86-64-v3-poky-linux/acpica: PKGV changed from 20260930 [default] to 20261217 [default]
packages/x86-64-v3-poky-linux/acpica: SRC_URI changed from "git://github.com/acpica/acpica;protocol=https;branch=master;tag=20260930" to "git://github.com/acpica/acpica;protocol=https;branch=master;tag=20261217"
packages/x86-64-v3-poky-linux/acpica: PV changed from "20260930" to "20261217"

--===============5041323609982587437==--
