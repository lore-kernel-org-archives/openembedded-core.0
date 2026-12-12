Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29269.1797055143683530507
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 21:59:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Sq8eNk/U;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=UzCb9Qj3;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a268d55b5d-b91e82a2-0aa7-4e32-9a99-8064a3a79f9d-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797055143;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=oJt1t/DldvnR+BB2AYVceOmVw2s3vE3Fd7uTDqN4nuI=;
	b=Sq8eNk/UGt/Xl++78huLSohxwqGWBKoPNAUhcOoeEmNnu7eeyKS9/J7ZtuvcgpbW
	4tv0LtdVQurEcmJXrM6tA5ttCANmyOphngwvhc4YK05+v+52rMpq0/PqTETkFWwJ/b2
	b1QyVpdyIWWCDRwIPVsuomXFK0ukVj+Kl3t7+fHk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797055143;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=oJt1t/DldvnR+BB2AYVceOmVw2s3vE3Fd7uTDqN4nuI=;
	b=UzCb9Qj3TuB/buFQlYKZdrToh9hfioFb5X4d71F/tzsRAHJSMig5N/KT1piMIGwI
	OX4QdnmLGAMajdRRA9smBTN+78sgrLo0vbI9ODYk3e98eFdlh0tcpm3hgYW0z2iQ1UN
	Ovs2gxe/yv2VGv6h0zOQ/3LEOB1/TFXxw7DOwzeQ=
Content-Type: multipart/mixed; boundary="===============5963949922175989885=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Joshua Watt <JPEWhacker@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] diffoscope: upgrading to 342 SUCCEEDED
Message-ID: <010101a268d55b5d-b91e82a2-0aa7-4e32-9a99-8064a3a79f9d-000000@us-west-2.amazonses.com>
Date: Sat, 12 Dec 2026 05:59:02 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.12-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 05:59:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252690

--===============5963949922175989885==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *diffoscope* to *342* has Succeeded.

Next steps:
    - apply the patch: git am 0001-diffoscope-upgrade-341-342.patch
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
From 638aee80fbbe57511fcad4f378042d1a0443216a Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 12 Dec 2026 05:58:56 +0000
Subject: [PATCH] diffoscope: upgrade 341 -> 342

---
 .../diffoscope/{diffoscope_341.bb => diffoscope_342.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/diffoscope/{diffoscope_341.bb => diffoscope_342.bb} (93%)

diff --git a/meta/recipes-support/diffoscope/diffoscope_341.bb b/meta/recipes-support/diffoscope/diffoscope_342.bb
similarity index 93%
rename from meta/recipes-support/diffoscope/diffoscope_341.bb
rename to meta/recipes-support/diffoscope/diffoscope_342.bb
index bd9d36e363..f18446a54c 100644
--- a/meta/recipes-support/diffoscope/diffoscope_341.bb
+++ b/meta/recipes-support/diffoscope/diffoscope_342.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "36639483205251f3f2b8ff94c2dc9da25f91d009c1004d3d42b48474ebb6b2db"
+SRC_URI[sha256sum] = "46eff3ae757d6eaae79c88d64db67796cdbb094dca0b516dc93972f0a0d924c1"
 
 RDEPENDS:${PN} += "\
         binutils \
-- 
2.47.1


--===============5963949922175989885==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/diffoscope/diffoscope: FILELIST: directory renamed /usr/lib/python3.15/site-packages/diffoscope-341.dist-info -> /usr/lib/python3.15/site-packages/diffoscope-342.dist-info, directory renamed /usr/lib/python3.15/site-packages/diffoscope-341.dist-info/licenses -> /usr/lib/python3.15/site-packages/diffoscope-342.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/diffoscope (sysroot):
  /usr/lib/python3.15/site-packages/diffoscope-341.dist-info moved to /usr/lib/python3.15/site-packages/diffoscope-342.dist-info

--===============5963949922175989885==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dbg: PV changed from "341" to "342"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dbg: PKGV changed from 341 [default] to 342 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dev: PV changed from "341" to "342"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-dev: PKGV changed from 341 [default] to 342 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-doc: PV changed from "341" to "342"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-doc: PKGV changed from 341 [default] to 342 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-locale: PV changed from "341" to "342"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-locale: PKGV changed from 341 [default] to 342 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-src: PV changed from "341" to "342"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-src: PKGV changed from 341 [default] to 342 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-staticdev: PV changed from "341" to "342"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope-staticdev: PKGV changed from 341 [default] to 342 [default]
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: PKGSIZE changed from 1452372 to 1452347 (-0%)
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: PV changed from "341" to "342"
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: FILELIST: directory renamed /usr/lib/python3.15/site-packages/diffoscope-341.dist-info/licenses -> /usr/lib/python3.15/site-packages/diffoscope-342.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/diffoscope-341.dist-info -> /usr/lib/python3.15/site-packages/diffoscope-342.dist-info
packages/x86-64-v3-poky-linux/diffoscope/diffoscope: PKGV changed from 341 [default] to 342 [default]
packages/x86-64-v3-poky-linux/diffoscope: PV changed from "341" to "342"
packages/x86-64-v3-poky-linux/diffoscope: PKGV changed from 341 [default] to 342 [default]
packages/x86-64-v3-poky-linux/diffoscope: SRC_URI changed from "https://files.pythonhosted.org/packages/source/d/diffoscope/diffoscope-341.tar.gz" to "https://files.pythonhosted.org/packages/source/d/diffoscope/diffoscope-342.tar.gz"
Changes to packages/x86-64-v3-poky-linux/diffoscope (sysroot):
  /usr/lib/python3.15/site-packages/diffoscope-341.dist-info moved to /usr/lib/python3.15/site-packages/diffoscope-342.dist-info

--===============5963949922175989885==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-diffoscope-upgrade-341-342.patch"

RnJvbSA2MzhhZWU4MGZiYmU1NzUxMWZjYWQ0ZjM3ODA0MmQxYTA0NDMyMTZhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMTIgRGVjIDIwMjYgMDU6NTg6NTYgKzAwMDAKU3ViamVjdDogW1BBVENIXSBk
aWZmb3Njb3BlOiB1cGdyYWRlIDM0MSAtPiAzNDIKCi0tLQogLi4uL2RpZmZvc2NvcGUve2RpZmZv
c2NvcGVfMzQxLmJiID0+IGRpZmZvc2NvcGVfMzQyLmJifSAgICAgICAgIHwgMiArLQogMSBmaWxl
IGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNp
cGVzLXN1cHBvcnQvZGlmZm9zY29wZS97ZGlmZm9zY29wZV8zNDEuYmIgPT4gZGlmZm9zY29wZV8z
NDIuYmJ9ICg5MyUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvZGlmZm9zY29w
ZS9kaWZmb3Njb3BlXzM0MS5iYiBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2RpZmZvc2NvcGUvZGlm
Zm9zY29wZV8zNDIuYmIKc2ltaWxhcml0eSBpbmRleCA5MyUKcmVuYW1lIGZyb20gbWV0YS9yZWNp
cGVzLXN1cHBvcnQvZGlmZm9zY29wZS9kaWZmb3Njb3BlXzM0MS5iYgpyZW5hbWUgdG8gbWV0YS9y
ZWNpcGVzLXN1cHBvcnQvZGlmZm9zY29wZS9kaWZmb3Njb3BlXzM0Mi5iYgppbmRleCBiZDlkMzZl
MzYzLi5mMTg0NDZhNTRjIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9kaWZmb3Nj
b3BlL2RpZmZvc2NvcGVfMzQxLmJiCisrKyBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2RpZmZvc2Nv
cGUvZGlmZm9zY29wZV8zNDIuYmIKQEAgLTEwLDcgKzEwLDcgQEAgTElDX0ZJTEVTX0NIS1NVTSA9
ICJmaWxlOi8vQ09QWUlORzttZDU9ZDMyMjM5YmNiNjczNDYzYWI4NzRlODBkNDdmYWU1MDQiCiAK
IGluaGVyaXQgcHlwaSBzZXR1cHRvb2xzMwogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiMzY2Mzk0
ODMyMDUyNTFmM2YyYjhmZjk0YzJkYzlkYTI1ZjkxZDAwOWMxMDA0ZDNkNDJiNDg0NzRlYmI2YjJk
YiIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICI0NmVmZjNhZTc1N2Q2ZWFhZTc5Yzg4ZDY0ZGI2Nzc5
NmNkYmIwOTRkY2EwYjUxNmRjOTM5NzJmMGEwZDkyNGMxIgogCiBSREVQRU5EUzoke1BOfSArPSAi
XAogICAgICAgICBiaW51dGlscyBcCi0tIAoyLjQ3LjEKCg==

--===============5963949922175989885==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2020 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-242c3df127acecd39056e1401558373cd91a6bac"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:242c3df127acecd39056e1401558373cd91a6bac"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 743 Local 628 Mirrors 0 Missed 115 Current 322 (84% match, 89% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 339 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_populate_lic_setscene)
NOTE: Running setscene task 379 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_qa_setscene)
NOTE: Running setscene task 390 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 401 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 402 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 462 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 464 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 470 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgpg-error/libgpg-error_1.61.bb:do_create_spdx_setscene)
NOTE: Running setscene task 473 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 480 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 483 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 484 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_spdx_setscene)
NOTE: Running setscene task 488 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-legacy-error.bb:do_create_spdx_setscene)
NOTE: Running setscene task 497 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_spdx_setscene)
NOTE: Running setscene task 504 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 515 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe diffoscope-342-r0: task do_populate_lic_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-legacy-error-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe lua-5.5.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgpg-error-1.61-r0: task do_create_spdx_setscene: Started
NOTE: recipe perl-5.44.0-r0: task do_packagedata_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Started
NOTE: recipe popt-1.19-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe diffoscope-342-r0: task do_populate_lic_setscene: Succeeded
NOTE: Running setscene task 518 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_spdx_setscene)
NOTE: recipe musl-legacy-error-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 520 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 523 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_populate_sysroot_setscene)
NOTE: recipe libgpg-error-1.61-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 526 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe python3-3.15.2-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 527 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_recipe_qa_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe popt-1.19-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 529 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 533 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 534 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/curl/curl_8.23.0.bb:do_create_spdx_setscene)
NOTE: recipe python3-pytest-9.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcrypt-1.12.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 540 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 541 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 543 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 546 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_recipe_qa_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe popt-1.19-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe debugedit-5.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe lua-5.5.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe lua-5.5.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe curl-8.23.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 547 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_spdx_setscene)
NOTE: recipe squashfs-tools-4.7.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 551 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_recipe_qa_setscene)
NOTE: recipe elfutils-0.197-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-libarchive-c-5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 554 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgpg-error/libgpg-error_1.61.bb:do_packagedata_setscene)
NOTE: Running setscene task 556 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_packagedata_setscene)
NOTE: recipe lua-5.5.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe debugedit-5.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 557 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 558 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_recipe_qa_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 559 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 560 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_create_recipe_spdx_setscene)
NOTE: recipe curl-8.23.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 561 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_spdx_setscene)
NOTE: recipe python3-3.15.2-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe popt-1.19-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 562 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgpg-error/libgpg-error_1.61.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 565 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_create_spdx_setscene)
NOTE: recipe libgcrypt-1.12.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 566 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgpg-error/libgpg-error_1.61.bb:do_populate_sysroot_setscene)
NOTE: recipe lua-5.5.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 567 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_recipe_spdx_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe xxhash-0.8.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe lua-5.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libgpg-error-1.61-r0: task do_packagedata_setscene: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 568 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-legacy-error.bb:do_create_recipe_spdx_setscene)
NOTE: recipe json-c-0.19-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgpg-error-1.61-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 569 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgpg-error-1.61-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-magic-0.4.27-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 570 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpsl/libpsl_0.23.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 574 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 575 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_create_recipe_spdx_setscene)
NOTE: recipe lua-5.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-legacy-error-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe json-c-0.19-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 576 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 578 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 579 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_populate_sysroot_setscene)
NOTE: recipe readline-8.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgpg-error-1.61-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xxhash-0.8.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 580 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 581 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 582 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 584 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_packagedata_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgpg-error-1.61-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 585 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 588 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe musl-legacy-error-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpsl-0.23.3-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 589 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_recipe_qa_setscene)
NOTE: recipe libarchive-3.8.11-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgpg-error-1.61-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 590 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe fts-1.2.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 593 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe argp-standalone-1.4.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libarchive-3.8.11-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpsl-0.23.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 594 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_create_recipe_spdx_setscene)
NOTE: recipe debugedit-5.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 596 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 597 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_packagedata_setscene)
NOTE: Running setscene task 598 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_packagedata_setscene)
NOTE: recipe fts-1.2.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libgcrypt-1.12.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 599 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 600 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 601 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe argp-standalone-1.4.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 602 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_populate_sysroot_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe debugedit-5.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 603 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libidn/libidn2_2.3.8.bb:do_create_spdx_setscene)
NOTE: Running setscene task 604 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 607 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 608 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcrypt-1.12.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 609 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 610 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xxhash-0.8.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Started
NOTE: recipe readline-8.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libidn2-2.3.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe popt-1.19-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 611 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_spdx_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata_setscene: Started
NOTE: recipe xxhash-0.8.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 612 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 614 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe file-5.48-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 616 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_spdx_setscene)
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 617 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_recipe_qa_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 618 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_packagedata_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libidn2-2.3.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe popt-1.19-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 620 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 621 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 622 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe file-5.48-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 623 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 624 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe lua-5.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 625 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_packagedata_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gnutls-3.8.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 626 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 627 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 628 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_recipe_qa_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 629 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-locales_git.bb:do_packagedata_setscene)
NOTE: Running setscene task 630 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_spdx_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 631 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_spdx_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 632 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_spdx_setscene)
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 634 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_recipe_qa_setscene)
NOTE: recipe xxhash-0.8.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 635 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_packagedata_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 636 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_create_spdx_setscene)
NOTE: recipe libxt-1_1.3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 638 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 639 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/unzip/unzip_6.0.bb:do_packagedata_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xxhash-0.8.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 640 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_spdx_setscene)
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 641 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_spdx_setscene)
NOTE: recipe libxt-1_1.3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 642 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_packagedata_setscene)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 643 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_recipe_qa_setscene)
NOTE: recipe unzip-1_6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 644 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgcrypt-1.12.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 645 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 646 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 647 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/curl/curl_8.23.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 650 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_populate_sysroot_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 651 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgpg-error/libgpg-error_1.61.bb:do_recipe_qa_setscene)
NOTE: recipe desktop-file-utils-0.29-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 652 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 654 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_create_spdx_setscene)
NOTE: recipe unzip-1_6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 655 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe curl-8.23.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 656 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: Running setscene task 658 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_packagedata_setscene)
NOTE: recipe desktop-file-utils-0.29-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 659 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_populate_sysroot_setscene)
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 660 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libgpg-error-1.61-r0: task do_recipe_qa_setscene: Started
NOTE: recipe readline-8.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 662 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libunistring/libunistring_1.5.bb:do_create_spdx_setscene)
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 663 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 664 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe nettle-4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 665 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 668 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: recipe curl-8.23.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 669 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libgpg-error-1.61-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 670 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_recipe_qa_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 671 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpsl/libpsl_0.23.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libunistring-1.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 673 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_spdx_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 674 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 675 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 676 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 677 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 678 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: recipe libunistring-1.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpsl-0.23.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 679 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 682 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 685 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 686 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx_setscene: Started
NOTE: recipe popt-1.19-r0: task do_recipe_qa_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 690 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 691 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 695 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 696 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpsl-0.23.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 697 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_packagedata_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe popt-1.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 698 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_packagedata_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 699 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_populate_sysroot_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 700 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 701 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bash-completion-2.19.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 702 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 705 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 706 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 707 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 708 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 709 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 710 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 711 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 713 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libseccomp-2.6.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 714 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 720 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_recipe_qa_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 723 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 727 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_package_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libseccomp-2.6.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 728 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 731 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 732 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 733 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libidn/libidn2_2.3.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 734 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 736 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 739 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 740 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 743 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 746 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 752 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 755 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 756 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_recipe_qa_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 757 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libidn2-2.3.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 758 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 759 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe libidn2-2.3.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 760 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 761 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 762 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 765 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 767 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 770 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 771 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 772 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_recipe_qa_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 774 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 775 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 776 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_packagedata_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 778 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libunistring/libunistring_1.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe perl-5.44.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 781 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 782 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_recipe_qa_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 783 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 784 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_recipe_qa_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 785 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 786 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_recipe_qa_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 787 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 788 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 797 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libunistring-1.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 798 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_packagedata_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 799 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_recipe_qa_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 807 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 809 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_packagedata_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 811 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libunistring-1.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 813 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_recipe_qa_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe binutils-2.47-r0: task do_package_setscene: Started
NOTE: Running setscene task 815 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 816 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 817 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 820 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_recipe_qa_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 822 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_recipe_qa_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 823 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 824 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 826 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 827 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 828 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: Running setscene task 829 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 831 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 832 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 833 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 835 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 836 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 837 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 838 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 840 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 841 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_populate_sysroot_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 842 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 843 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 844 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_recipe_qa_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 845 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 846 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 850 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 853 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 855 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 856 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 963 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_fetch)
NOTE: Running task 964 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_fetch)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: Running task 966 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_fetch)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 859 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe bash-completion-2.19.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 861 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 863 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 865 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe popt-1.19-r0: task do_fetch: Started
NOTE: Running setscene task 866 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: recipe libgcrypt-1.12.4-r0: task do_fetch: Started
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 867 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: recipe popt-1.19-r0: task do_fetch: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcrypt-1.12.4-r0: task do_fetch: Succeeded
NOTE: Running setscene task 868 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: recipe lz4-1_1.11.1-r0: task do_fetch: Started
NOTE: Running setscene task 869 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 870 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 871 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: recipe bash-completion-2.19.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 874 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 876 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running task 992 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_unpack)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1003 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_unpack)
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1019 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_fetch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running task 1094 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_fetch)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1095 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_fetch)
NOTE: Running task 1106 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_recipe_qa)
NOTE: Running task 1109 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_fetch)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running task 1110 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_fetch)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe popt-1.19-r0: task do_unpack: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 878 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 879 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 880 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 881 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libgcrypt-1.12.4-r0: task do_unpack: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_fetch: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe popt-1.19-r0: task do_unpack: Succeeded
NOTE: Running setscene task 884 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_recipe_qa_setscene)
NOTE: Running task 1130 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_patch)
NOTE: recipe python3-libarchive-c-5.1-r0: task do_fetch: Succeeded
NOTE: recipe libxt-1_1.3.1-r0: task do_fetch: Started
NOTE: recipe desktop-file-utils-0.29-r0: task do_fetch: Started
NOTE: Running task 1131 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_unpack)
NOTE: recipe diffoscope-342-r0: task do_recipe_qa: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_fetch: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_fetch: Started
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe desktop-file-utils-0.29-r0: task do_fetch: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 886 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: recipe libxt-1_1.3.1-r0: task do_fetch: Succeeded
NOTE: Running task 1132 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_unpack)
NOTE: recipe python3-magic-0.4.27-r0: task do_fetch: Succeeded
NOTE: Running task 1133 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_unpack)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running task 1146 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_recipe_qa)
NOTE: recipe libpam-1.7.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe popt-1.19-r0: task do_patch: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_unpack: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 1149 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_fetch)
NOTE: Running task 1150 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_unpack)
NOTE: Running task 1153 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_unpack: Succeeded
NOTE: recipe desktop-file-utils-0.29-r0: task do_unpack: Started
NOTE: recipe libxt-1_1.3.1-r0: task do_unpack: Started
NOTE: Running task 1163 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_patch)
NOTE: recipe vim-9.2.1470-r0: task do_recipe_qa: Started
NOTE: Running task 1184 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_write_config)
NOTE: recipe libpam-1.7.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe desktop-file-utils-0.29-r0: task do_unpack: Succeeded
NOTE: Running task 1205 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_fetch)
NOTE: Running task 1206 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_patch)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe squashfs-tools-4.7.5-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_unpack: Started
NOTE: recipe libxt-1_1.3.1-r0: task do_unpack: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running task 1245 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_patch)
NOTE: recipe python3-magic-0.4.27-r0: task do_unpack: Succeeded
NOTE: Running task 1251 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: Running task 1256 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_patch)
NOTE: recipe python3-libarchive-c-5.1-r0: task do_patch: Started
NOTE: Running task 1257 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe desktop-file-utils-0.29-r0: task do_write_config: Started
NOTE: recipe xxhash-0.8.4-r0: task do_fetch: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_fetch: Succeeded
NOTE: recipe desktop-file-utils-0.29-r0: task do_patch: Started
NOTE: Running task 1258 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_unpack)
NOTE: recipe desktop-file-utils-0.29-r0: task do_write_config: Succeeded
NOTE: recipe vim-9.2.1470-r0: task do_recipe_qa: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe libxt-1_1.3.1-r0: task do_patch: Started
NOTE: Running task 1281 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_fetch)
NOTE: Running task 1284 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_fetch)
NOTE: recipe python3-magic-0.4.27-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe diffoscope-342-r0: task do_recipe_qa: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running task 1285 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_fetch)
NOTE: Running task 1286 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe rpm-1_6.1.0-r0: task do_unpack: Started
NOTE: recipe desktop-file-utils-0.29-r0: task do_patch: Succeeded
NOTE: Running task 1287 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_deploy_source_date_epoch)
NOTE: recipe debugedit-5.4-r0: task do_fetch: Started
NOTE: recipe vim-9.2.1470-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe debugedit-5.4-r0: task do_fetch: Succeeded
NOTE: recipe python3-magic-0.4.27-r0: task do_patch: Succeeded
NOTE: Running task 1320 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_unpack)
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: Running task 1332 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_deploy_source_date_epoch)
NOTE: Running task 1333 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_check_backend)
NOTE: recipe diffoscope-342-r0: task do_fetch: Started
NOTE: recipe diffoscope-342-r0: task do_fetch: Succeeded
NOTE: Running task 1334 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_unpack)
NOTE: recipe desktop-file-utils-0.29-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: recipe libxt-1_1.3.1-r0: task do_patch: Succeeded
NOTE: recipe xxhash-0.8.4-r0: task do_fetch: Succeeded
NOTE: Running task 1336 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: Running task 1337 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 1338 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_unpack)
NOTE: recipe libgcrypt-1.12.4-r0: task do_unpack: Succeeded
NOTE: Running task 1339 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_patch)
NOTE: recipe debugedit-5.4-r0: task do_unpack: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_check_backend: Started
NOTE: recipe binutils-2.47-r0: task do_package_setscene: Succeeded
NOTE: recipe python3-libarchive-c-5.1-r0: task do_patch: Succeeded
NOTE: recipe python3-magic-0.4.27-r0: task do_check_backend: Succeeded
NOTE: Running task 1340 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_deploy_source_date_epoch)
NOTE: Running setscene task 887 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 888 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe diffoscope-342-r0: task do_unpack: Started
NOTE: recipe debugedit-5.4-r0: task do_unpack: Succeeded
NOTE: Running setscene task 889 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_packagedata_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe popt-1.19-r0: task do_patch: Succeeded
NOTE: recipe xxhash-0.8.4-r0: task do_unpack: Started
NOTE: Running task 1342 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_check_backend)
NOTE: recipe libxt-1_1.3.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_patch: Started
NOTE: recipe diffoscope-342-r0: task do_unpack: Succeeded
NOTE: recipe python3-libarchive-c-5.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: Running task 1343 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_patch)
NOTE: recipe elfutils-0.197-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe binutils-2.47-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running task 1344 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_check_backend: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_check_backend: Succeeded
NOTE: Running task 1345 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_patch)
NOTE: recipe binutils-2.47-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe desktop-file-utils-0.29-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running setscene task 890 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_recipe_qa_setscene)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_deploy_source_date_epoch unihash changed to 06e3dac88ad77f48f093565934d6d47f4377a5ac66eacb60c458f3464bc98084
NOTE: recipe diffoscope-342-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: Running task 1384 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe debugedit-5.4-r0: task do_patch: Started
NOTE: recipe elfutils-0.197-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe binutils-2.47-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1442 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_create_recipe_spdx)
NOTE: Running task 1443 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_create_recipe_spdx)
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 891 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_package_setscene)
NOTE: recipe diffoscope-342-r0: task do_patch: Succeeded
NOTE: Running task 1444 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_deploy_source_date_epoch)
NOTE: recipe binutils-2.47-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: Running task 1446 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_fetch)
NOTE: recipe libxt-1_1.3.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe desktop-file-utils-0.29-r0: task do_create_recipe_spdx: Started
NOTE: recipe diffoscope-342-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe elfutils-0.197-r0: task do_package_setscene: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libxt-1_1.3.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_deploy_source_date_epoch unihash changed to ce714d761deda8f0ec742f8fcbbc87d3a56768b76cb146d90bcd2d36c80a822c
NOTE: recipe python3-libarchive-c-5.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe binutils-2.47-r0: task do_fetch: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_deploy_source_date_epoch unihash changed to 5d777dd3a841efbdde7d2c97c82b9f69e402650819abe0b83f6ede472364f3da
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_deploy_source_date_epoch unihash changed to 53d173f8cc453f31495214e0910f712ee7455189b8f5ff06cff9a80153f9a846
NOTE: recipe binutils-2.47-r0: task do_fetch: Succeeded
NOTE: recipe libgcrypt-1.12.4-r0: task do_patch: Succeeded
NOTE: recipe debugedit-5.4-r0: task do_patch: Succeeded
NOTE: recipe rpm-1_6.1.0-r0: task do_unpack: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_fetch: Succeeded
NOTE: Running task 1447 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_unpack)
NOTE: Running task 1449 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_patch)
NOTE: Running task 1450 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_unpack)
NOTE: Running task 1451 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_check_backend)
NOTE: Running task 1453 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_create_recipe_spdx)
NOTE: Running task 1455 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_create_recipe_spdx)
NOTE: Running task 1459 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_create_recipe_spdx)
NOTE: Running task 1460 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_create_recipe_spdx)
NOTE: recipe libxt-1_1.3.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe diffoscope-342-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1461 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_create_recipe_spdx)
NOTE: Running task 1462 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_create_recipe_spdx)
NOTE: recipe lz4-1_1.11.1-r0: task do_unpack: Started
NOTE: recipe diffoscope-342-r0: task do_check_backend: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_patch: Started
NOTE: recipe diffoscope-342-r0: task do_create_recipe_spdx: Started
NOTE: recipe binutils-2.47-r0: task do_unpack: Started
NOTE: recipe diffoscope-342-r0: task do_check_backend: Succeeded
NOTE: recipe rpm-1_6.1.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe binutils-2.47-r0: task do_create_recipe_spdx: Started
NOTE: recipe xxhash-0.8.4-r0: task do_unpack: Succeeded
NOTE: Running task 1464 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: Running task 1466 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe python3-libarchive-c-5.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_create_recipe_spdx: Started
NOTE: recipe desktop-file-utils-0.29-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe xxhash-0.8.4-r0: task do_patch: Started
NOTE: Running task 1467 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_create_recipe_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe vim-9.2.1470-r0: task do_create_recipe_spdx: Started
NOTE: recipe xxhash-0.8.4-r0: task do_patch: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe diffoscope-342-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1469 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_create_recipe_spdx)
NOTE: recipe binutils-2.47-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-magic-0.4.27-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-libarchive-c-5.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe rpm-1_6.1.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe squashfs-tools-4.7.5-r0: task do_create_recipe_spdx: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_unpack: Succeeded
NOTE: Running task 1470 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_patch)
NOTE: recipe lz4-1_1.11.1-r0: task do_patch: Started
NOTE: recipe vim-9.2.1470-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_patch: Succeeded
NOTE: Running task 1471 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_deploy_source_date_epoch)
NOTE: recipe squashfs-tools-4.7.5-r0: task do_fetch: Succeeded
NOTE: Running task 1472 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_unpack)
NOTE: recipe lz4-1_1.11.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_unpack: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_deploy_source_date_epoch unihash changed to 9e6271ff4026f329bfd04aad18ae5d5825c11f8ec417ab4cf04e3d78ddfa6a3f
NOTE: recipe rpm-1_6.1.0-r0: task do_patch: Succeeded
NOTE: Running task 1473 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1474 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_generate_toolchain_file)
NOTE: recipe rpm-1_6.1.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_generate_toolchain_file: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe rpm-1_6.1.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_deploy_source_date_epoch unihash changed to ebdf22abebc6f3f2c1d51f20adeaeff385b129507471f82129eb9e4943b1fe01
NOTE: recipe squashfs-tools-4.7.5-r0: task do_unpack: Succeeded
NOTE: Running task 1475 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_patch)
NOTE: recipe elfutils-0.197-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 892 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 893 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 894 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_packagedata_setscene)
NOTE: Running setscene task 895 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-legacy-error.bb:do_packagedata_setscene)
NOTE: Running setscene task 896 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 897 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 898 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_packagedata_setscene)
NOTE: Running setscene task 899 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 900 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_packagedata_setscene)
NOTE: Running setscene task 901 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 902 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_packagedata_setscene)
NOTE: Running setscene task 903 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe squashfs-tools-4.7.5-r0: task do_patch: Started
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe argp-standalone-1.4.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_packagedata_setscene: Started
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Started
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Started
NOTE: recipe json-c-0.19-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_patch: Succeeded
NOTE: Running setscene task 904 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_packagedata_setscene)
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 905 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-legacy-error.bb:do_populate_sysroot_setscene)
NOTE: recipe elfutils-0.197-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 906 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_recipe_qa_setscene)
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 907 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_populate_sysroot_setscene)
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 908 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 909 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_packagedata_setscene)
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 912 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_package_setscene)
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe argp-standalone-1.4.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 913 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_package_setscene)
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 914 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_package_setscene)
NOTE: Running setscene task 915 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_package_setscene)
NOTE: Running setscene task 917 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_recipe_qa_setscene)
NOTE: recipe libarchive-3.8.11-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe json-c-0.19-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1476 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_deploy_source_date_epoch)
NOTE: recipe musl-legacy-error-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe fts-1.2.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 918 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_package_setscene)
NOTE: recipe squashfs-tools-4.7.5-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe fts-1.2.7-r0: task do_package_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_package_setscene: Started
NOTE: recipe json-c-0.19-r0: task do_package_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_package_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1478 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_fetch)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-legacy-error-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 920 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-legacy-error.bb:do_recipe_qa_setscene)
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 921 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_package_setscene)
NOTE: recipe musl-obstack-1.2.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe fts-1.2.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe argp-standalone-1.4.1-r0: task do_package_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_fetch: Started
NOTE: recipe musl-legacy-error-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_fetch: Succeeded
NOTE: Running task 1484 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_unpack)
NOTE: recipe musl-obstack-1.2.3-r0: task do_package_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: recipe musl-legacy-error-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe squashfs-tools-4.7.5-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_deploy_source_date_epoch unihash changed to 18994a5d3bba6cb7ca4247bf91b55caf05944d5b8dfe61f9b03f212600d6cd0f
NOTE: recipe elfutils-0.197-r0: task do_unpack: Started
NOTE: Running task 1498 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe fts-1.2.7-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 922 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 923 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 924 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/curl/curl_8.23.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 925 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 926 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_packagedata_setscene)
NOTE: Running setscene task 927 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/curl/curl_8.23.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 928 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 929 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_packagedata_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe argp-standalone-1.4.1-r0: task do_package_setscene: Succeeded
NOTE: recipe fts-1.2.7-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe json-c-0.19-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 930 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 931 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe file-5.48-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe curl-8.23.0-r0: task do_packagedata_setscene: Started
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Started
NOTE: recipe fts-1.2.7-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Started
NOTE: recipe curl-8.23.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 932 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_recipe_qa_setscene)
NOTE: recipe musl-obstack-1.2.3-r0: task do_package_setscene: Succeeded
NOTE: recipe argp-standalone-1.4.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 933 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe json-c-0.19-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 934 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_recipe_qa_setscene)
NOTE: recipe argp-standalone-1.4.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe fts-1.2.7-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 935 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_recipe_qa_setscene)
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 936 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_package_setscene)
NOTE: recipe json-c-0.19-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe curl-8.23.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 937 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_recipe_qa_setscene)
NOTE: recipe musl-obstack-1.2.3-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 939 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpsl/libpsl_0.23.3.bb:do_packagedata_setscene)
NOTE: recipe gnutls-3.8.14-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe curl-8.23.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 940 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 941 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpsl/libpsl_0.23.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 943 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_populate_sysroot_setscene)
NOTE: recipe fts-1.2.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 944 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/curl/curl_8.23.0.bb:do_recipe_qa_setscene)
NOTE: recipe argp-standalone-1.4.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-obstack-1.2.3-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Running setscene task 945 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_package_setscene)
NOTE: Running setscene task 946 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_recipe_qa_setscene)
NOTE: recipe json-c-0.19-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Started
NOTE: recipe file-5.48-r0: task do_package_setscene: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1500 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_fetch)
NOTE: Running task 1502 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_fetch)
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libpsl-0.23.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe argp-standalone-1.4.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1504 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_fetch)
NOTE: recipe curl-8.23.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe json-c-0.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1506 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_fetch)
NOTE: recipe musl-obstack-1.2.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe fts-1.2.7-r0: task do_fetch: Started
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_fetch: Started
NOTE: recipe gnutls-3.8.14-r0: task do_package_setscene: Started
NOTE: recipe curl-8.23.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_fetch: Succeeded
NOTE: recipe argp-standalone-1.4.1-r0: task do_fetch: Started
NOTE: Running task 1512 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_unpack)
NOTE: recipe musl-obstack-1.2.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1514 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_fetch)
NOTE: recipe libpsl-0.23.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe json-c-0.19-r0: task do_fetch: Started
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 949 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpsl/libpsl_0.23.3.bb:do_recipe_qa_setscene)
NOTE: recipe json-c-0.19-r0: task do_fetch: Succeeded
NOTE: Running task 1516 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_unpack)
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_unpack: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_fetch: Started
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpsl-0.23.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 952 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_recipe_qa_setscene)
NOTE: recipe json-c-0.19-r0: task do_unpack: Started
NOTE: recipe json-c-0.19-r0: task do_unpack: Succeeded
NOTE: recipe libpsl-0.23.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1517 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_patch)
NOTE: recipe fts-1.2.7-r0: task do_fetch: Succeeded
NOTE: Running task 1523 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_unpack)
NOTE: recipe file-5.48-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 953 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 954 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 955 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_packagedata_setscene)
NOTE: recipe argp-standalone-1.4.1-r0: task do_fetch: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1524 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_unpack)
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe json-c-0.19-r0: task do_patch: Started
NOTE: recipe fts-1.2.7-r0: task do_unpack: Started
NOTE: recipe lzlib-1.16-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_unpack: Succeeded
NOTE: recipe file-5.48-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running task 1530 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_patch)
NOTE: recipe argp-standalone-1.4.1-r0: task do_unpack: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_fetch: Succeeded
NOTE: Running task 1531 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_unpack)
NOTE: recipe file-5.48-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 956 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_recipe_qa_setscene)
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_patch: Started
NOTE: Running setscene task 957 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_package_setscene)
NOTE: recipe musl-obstack-1.2.3-r0: task do_unpack: Started
NOTE: recipe lzlib-1.16-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe json-c-0.19-r0: task do_patch: Succeeded
NOTE: recipe file-5.48-r0: task do_recipe_qa_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_unpack: Succeeded
NOTE: recipe lzlib-1.16-r0: task do_package_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_patch: Succeeded
NOTE: Running task 1534 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_patch)
NOTE: recipe file-5.48-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1537 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_fetch)
NOTE: recipe libarchive-3.8.11-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 958 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 959 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 960 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 961 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 962 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 963 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 964 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe elfutils-0.197-r0: task do_patch: Started
NOTE: recipe file-5.48-r0: task do_fetch: Started
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 965 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_populate_sysroot_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 966 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 967 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 968 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe lzlib-1.16-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 969 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 973 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 974 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: recipe file-5.48-r0: task do_fetch: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 976 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: Running task 1538 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_unpack)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_recipe_qa_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe fts-1.2.7-r0: task do_unpack: Succeeded
NOTE: Running task 1539 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_patch)
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe argp-standalone-1.4.1-r0: task do_unpack: Succeeded
NOTE: Running task 1540 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_patch)
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_unpack: Started
NOTE: Running task 1542 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_fetch)
NOTE: recipe lzlib-1.16-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 978 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 981 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe fts-1.2.7-r0: task do_patch: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe argp-standalone-1.4.1-r0: task do_patch: Started
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-obstack-1.2.3-r0: task do_unpack: Succeeded
NOTE: Running setscene task 983 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 984 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 986 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_recipe_qa_setscene)
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1553 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_patch)
NOTE: Running setscene task 988 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_recipe_qa_setscene)
NOTE: recipe lzlib-1.16-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_fetch: Started
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_fetch: Succeeded
NOTE: Running task 1554 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_unpack)
NOTE: recipe fts-1.2.7-r0: task do_patch: Succeeded
NOTE: recipe lzlib-1.16-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1557 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_fetch)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_patch: Started
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_patch: Succeeded
NOTE: recipe libarchive-3.8.11-r0: task do_unpack: Started
NOTE: recipe argp-standalone-1.4.1-r0: task do_patch: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe lzlib-1.16-r0: task do_fetch: Started
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe lzlib-1.16-r0: task do_fetch: Succeeded
NOTE: Running task 1575 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_unpack)
NOTE: recipe musl-obstack-1.2.3-r0: task do_patch: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 991 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 992 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 993 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: recipe binutils-2.47-r0: task do_unpack: Succeeded
NOTE: Running task 1577 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_patch)
NOTE: recipe lzlib-1.16-r0: task do_unpack: Started
NOTE: recipe lzlib-1.16-r0: task do_unpack: Succeeded
NOTE: Running task 1578 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_patch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_unpack: Succeeded
NOTE: recipe binutils-2.47-r0: task do_patch: Started
NOTE: recipe lzlib-1.16-r0: task do_patch: Started
NOTE: Running task 1579 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_patch)
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 996 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe libarchive-3.8.11-r0: task do_patch: Started
NOTE: recipe lzlib-1.16-r0: task do_patch: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_unpack: Succeeded
NOTE: Running task 1591 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_patch)
NOTE: recipe file-5.48-r0: task do_patch: Started
NOTE: recipe file-5.48-r0: task do_patch: Succeeded
NOTE: recipe libarchive-3.8.11-r0: task do_patch: Succeeded
NOTE: recipe gnutls-3.8.14-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 997 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 998 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 999 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1000 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1001 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 1002 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1003 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1004 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libidn/libidn2_2.3.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 1005 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libidn/libidn2_2.3.8.bb:do_populate_sysroot_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libseccomp-2.6.1-r0: task do_packagedata_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Started
NOTE: recipe libidn2-2.3.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libseccomp-2.6.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 1006 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_recipe_qa_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1007 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_package_setscene)
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libseccomp-2.6.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1008 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_package_setscene)
NOTE: Running setscene task 1009 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_package_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libidn2-2.3.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe nettle-4.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libseccomp-2.6.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gnutls-3.8.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1012 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libunistring/libunistring_1.5.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1013 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libidn/libidn2_2.3.8.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1014 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libunistring/libunistring_1.5.bb:do_packagedata_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_package_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_package_setscene: Started
NOTE: recipe libseccomp-2.6.1-r0: task do_package_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1595 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_fetch)
NOTE: recipe libunistring-1.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libidn2-2.3.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libidn2-2.3.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gnutls-3.8.14-r0: task do_fetch: Started
NOTE: recipe gnutls-3.8.14-r0: task do_fetch: Succeeded
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1601 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_unpack)
NOTE: recipe libunistring-1.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1017 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libunistring/libunistring_1.5.bb:do_recipe_qa_setscene)
NOTE: recipe gnutls-3.8.14-r0: task do_unpack: Started
NOTE: recipe libunistring-1.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe binutils-2.47-r0: task do_patch: Succeeded
NOTE: recipe libunistring-1.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libtasn1-4.21.0-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 1018 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 1019 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_recipe_qa_setscene)
NOTE: recipe libseccomp-2.6.1-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 1020 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libseccomp-2.6.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1609 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_fetch)
NOTE: recipe libseccomp-2.6.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 1021 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_recipe_qa_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_fetch: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_fetch: Succeeded
NOTE: Running task 1610 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_unpack)
NOTE: recipe libseccomp-2.6.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 1022 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1023 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 1024 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_packagedata_setscene)
NOTE: recipe libseccomp-2.6.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1612 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_fetch)
NOTE: recipe libtasn1-4.21.0-r0: task do_unpack: Started
NOTE: recipe gmp-6.3.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libseccomp-2.6.1-r0: task do_fetch: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_unpack: Succeeded
NOTE: recipe gnutls-3.8.14-r0: task do_unpack: Succeeded
NOTE: Running task 1613 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_patch)
NOTE: Running task 1614 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_patch)
NOTE: recipe nettle-4.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 1025 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_recipe_qa_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1026 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_package_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_patch: Started
NOTE: recipe gnutls-3.8.14-r0: task do_patch: Started
NOTE: recipe gmp-6.3.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe nettle-4.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_package_setscene: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_patch: Succeeded
NOTE: recipe nettle-4.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libseccomp-2.6.1-r0: task do_fetch: Succeeded
NOTE: Running task 1617 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_fetch)
NOTE: Running task 1618 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_unpack)
NOTE: recipe nettle-4.0-r0: task do_fetch: Started
NOTE: recipe libseccomp-2.6.1-r0: task do_unpack: Started
NOTE: recipe nettle-4.0-r0: task do_fetch: Succeeded
NOTE: Running task 1619 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_unpack)
NOTE: recipe gnutls-3.8.14-r0: task do_patch: Succeeded
NOTE: recipe nettle-4.0-r0: task do_unpack: Started
NOTE: recipe nettle-4.0-r0: task do_unpack: Succeeded
NOTE: Running task 1621 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_patch)
NOTE: recipe nettle-4.0-r0: task do_patch: Started
NOTE: recipe gmp-6.3.0-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 1027 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1028 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 1029 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_patch: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 1030 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_recipe_qa_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1031 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1033 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: recipe libseccomp-2.6.1-r0: task do_unpack: Succeeded
NOTE: Running task 1623 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_patch)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1035 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libseccomp-2.6.1-r0: task do_patch: Started
NOTE: Running task 1625 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_fetch)
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_fetch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_fetch: Succeeded
NOTE: recipe libseccomp-2.6.1-r0: task do_patch: Succeeded
NOTE: Running setscene task 1037 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: Running task 1631 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_unpack)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_unpack: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1039 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: Running setscene task 1040 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 1041 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1042 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1044 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_unpack: Succeeded
NOTE: Running task 1633 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_patch)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_patch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1048 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1050 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1051 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1052 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1053 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1055 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_patch: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1061 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1063 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1065 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2049 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2050 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2052 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2117 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2198 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2199 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2237 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_prepare_recipe_sysroot)
NOTE: recipe popt-1.19-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2255 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_prepare_recipe_sysroot)
NOTE: recipe libgcrypt-1.12.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2256 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2265 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-libarchive-c-5.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2309 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_create_spdx)
NOTE: recipe desktop-file-utils-0.29-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2315 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_create_spdx)
NOTE: recipe libxt-1_1.3.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2353 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_create_spdx)
NOTE: Running task 2359 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_create_spdx)
NOTE: recipe binutils-2.47-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe diffoscope-342-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe xxhash-0.8.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2360 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_create_spdx)
NOTE: recipe gmp-6.3.0-r0: task do_create_spdx: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libarchive-3.8.11-r0: task do_create_spdx: Started
NOTE: recipe lzlib-1.16-r0: task do_create_spdx: Started
NOTE: Running task 2361 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_configure)
NOTE: recipe libseccomp-2.6.1-r0: task do_create_spdx: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_create_spdx: Started
NOTE: recipe xxhash-0.8.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe popt-1.19-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_configure: Started
NOTE: Running task 2362 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_configure)
NOTE: recipe libgcrypt-1.12.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2363 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_configure)
NOTE: Running task 2364 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_configure)
NOTE: recipe xxhash-0.8.4-r0: task do_configure: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_configure: Succeeded
NOTE: recipe popt-1.19-r0: task do_configure: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_configure: Started
NOTE: Running task 2365 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_configure_ptest_base)
NOTE: recipe libxt-1_1.3.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2366 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_configure)
NOTE: recipe xxhash-0.8.4-r0: task do_configure: Succeeded
NOTE: Running task 2367 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_compile)
NOTE: recipe lzlib-1.16-r0: task do_create_spdx: Succeeded
NOTE: Running task 2368 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_create_spdx)
NOTE: recipe lz4-1_1.11.1-r0: task do_configure_ptest_base: Started
NOTE: recipe libxt-1_1.3.1-r0: task do_configure: Started
NOTE: recipe xxhash-0.8.4-r0: task do_compile: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_configure_ptest_base: Succeeded
NOTE: recipe binutils-2.47-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-libarchive-c-5.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2369 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_configure)
NOTE: recipe file-5.48-r0: task do_create_spdx: Started
NOTE: Running task 2370 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_compile)
NOTE: recipe libtasn1-4.21.0-r0: task do_create_spdx: Succeeded
NOTE: Running task 2371 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_configure)
NOTE: recipe diffoscope-342-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2374 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_create_spdx)
NOTE: recipe python3-magic-0.4.27-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2375 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_configure)
NOTE: Running task 2376 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_configure)
NOTE: recipe desktop-file-utils-0.29-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_compile: Started
NOTE: recipe binutils-2.47-r0: task do_configure: Started
NOTE: Running task 2377 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_configure)
NOTE: recipe python3-libarchive-c-5.1-r0: task do_configure: Started
NOTE: recipe json-c-0.19-r0: task do_create_spdx: Started
NOTE: recipe diffoscope-342-r0: task do_configure: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_configure: Started
NOTE: recipe gmp-6.3.0-r0: task do_create_spdx: Succeeded
NOTE: Running task 2378 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_create_spdx)
NOTE: recipe desktop-file-utils-0.29-r0: task do_configure: Started
NOTE: recipe diffoscope-342-r0: task do_configure: Succeeded
NOTE: recipe python3-libarchive-c-5.1-r0: task do_configure: Succeeded
NOTE: Running task 2379 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_compile)
NOTE: recipe libseccomp-2.6.1-r0: task do_create_spdx: Succeeded
NOTE: recipe python3-magic-0.4.27-r0: task do_configure: Succeeded
NOTE: Running task 2380 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_create_spdx)
NOTE: Running task 2381 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_configure_ptest_base)
NOTE: recipe nettle-4.0-r0: task do_create_spdx: Started
NOTE: Running task 2382 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_compile)
NOTE: recipe file-5.48-r0: task do_create_spdx: Succeeded
NOTE: Running task 2383 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_create_spdx)
NOTE: recipe diffoscope-342-r0: task do_compile: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_create_spdx: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_configure_ptest_base: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_compile: Started
NOTE: recipe fts-1.2.7-r0: task do_create_spdx: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2384 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_compile)
NOTE: recipe json-c-0.19-r0: task do_create_spdx: Succeeded
NOTE: Running task 2385 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_create_spdx)
NOTE: recipe python3-libarchive-c-5.1-r0: task do_compile: Started
NOTE: recipe argp-standalone-1.4.1-r0: task do_create_spdx: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_create_spdx: Succeeded
NOTE: recipe fts-1.2.7-r0: task do_create_spdx: Succeeded
NOTE: recipe argp-standalone-1.4.1-r0: task do_create_spdx: Succeeded
NOTE: recipe libarchive-3.8.11-r0: task do_create_spdx: Succeeded
NOTE: recipe nettle-4.0-r0: task do_create_spdx: Succeeded
NOTE: Running task 2395 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_create_spdx)
NOTE: recipe gnutls-3.8.14-r0: task do_create_spdx: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_compile: Succeeded
NOTE: Running task 2396 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_install)
NOTE: recipe diffoscope-342-r0: task do_compile: Succeeded
NOTE: Running task 2397 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_install)
NOTE: recipe python3-magic-0.4.27-r0: task do_install: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_compile: Succeeded
NOTE: Running task 2398 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_compile_ptest_base)
NOTE: recipe diffoscope-342-r0: task do_install: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2399 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_install)
NOTE: recipe desktop-file-utils-0.29-r0: task do_configure: Succeeded
NOTE: Running task 2400 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_compile)
NOTE: recipe python3-libarchive-c-5.1-r0: task do_install: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_install: Succeeded
NOTE: recipe desktop-file-utils-0.29-r0: task do_compile: Started
NOTE: Running task 2401 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_package)
NOTE: Running task 2402 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_populate_sysroot)
NOTE: recipe python3-magic-0.4.27-r0: task do_populate_sysroot: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_package: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_install: Succeeded
NOTE: recipe diffoscope-342-r0: task do_install: Succeeded
NOTE: Running task 2403 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_install_ptest_base)
NOTE: Running task 2404 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_package)
NOTE: Running task 2405 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_populate_sysroot)
NOTE: recipe python3-magic-0.4.27-r0: task do_populate_sysroot: Succeeded
NOTE: recipe diffoscope-342-r0: task do_populate_sysroot: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_install_ptest_base: Started
NOTE: recipe diffoscope-342-r0: task do_package: Started
NOTE: recipe binutils-2.47-r0: task do_configure: Succeeded
NOTE: Running task 2406 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_compile)
NOTE: recipe python3-libarchive-c-5.1-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2407 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_package)
NOTE: Running task 2408 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_populate_sysroot)
NOTE: recipe binutils-2.47-r0: task do_compile: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_package: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_populate_sysroot: Started
NOTE: recipe desktop-file-utils-0.29-r0: task do_compile: Succeeded
NOTE: Running task 2409 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_install)
NOTE: recipe desktop-file-utils-0.29-r0: task do_install: Started
NOTE: recipe diffoscope-342-r0: task do_populate_sysroot: Succeeded
NOTE: recipe python3-libarchive-c-5.1-r0: task do_populate_sysroot: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_compile: Succeeded
NOTE: Running task 2410 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_compile_ptest_base)
NOTE: recipe python3-magic-0.4.27-r0: task do_package: Succeeded
NOTE: Running task 2411 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_packagedata)
NOTE: recipe lz4-1_1.11.1-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_packagedata: Started
NOTE: recipe desktop-file-utils-0.29-r0: task do_install: Succeeded
NOTE: Running task 2412 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_package)
NOTE: Running task 2413 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_populate_sysroot)
NOTE: recipe gnutls-3.8.14-r0: task do_create_spdx: Succeeded
NOTE: Running task 2414 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_create_spdx)
NOTE: recipe desktop-file-utils-0.29-r0: task do_populate_sysroot: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_packagedata: Succeeded
NOTE: recipe desktop-file-utils-0.29-r0: task do_package: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_packagedata unihash changed to 58c90ea9642e0a7197ae8f431d0ee6b7bbbed98ec0695d5dec79186242782d9b
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_create_spdx: Started
NOTE: Setscene tasks completed
NOTE: Running task 2415 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_create_spdx)
NOTE: Running task 2416 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_package_write_ipk)
NOTE: Running task 2417 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_package_write_deb)
NOTE: Running task 2418 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_package_write_rpm)
NOTE: recipe python3-magic-0.4.27-r0: task do_create_spdx: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_package_write_deb: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_package_write_ipk: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_package_write_rpm: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_create_spdx: Succeeded
NOTE: Running task 2419 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_create_spdx)
NOTE: recipe desktop-file-utils-0.29-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2420 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_package_qa)
NOTE: recipe python3-magic-0.4.27-r0: task do_create_spdx: Succeeded
NOTE: recipe elfutils-0.197-r0: task do_create_spdx: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_package_qa: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_package: Succeeded
NOTE: recipe diffoscope-342-r0: task do_package: Succeeded
NOTE: Running task 2421 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_packagedata)
NOTE: Running task 2422 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_packagedata)
NOTE: recipe python3-libarchive-c-5.1-r0: task do_packagedata: Started
NOTE: recipe python3-magic-0.4.27-r0: task do_package_write_ipk: Succeeded
NOTE: recipe diffoscope-342-r0: task do_packagedata: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_package_write_ipk unihash changed to d05f4f4995b654a5851d9f822802dbc0531a686c4b4667d164c84fd164b0c790
NOTE: recipe python3-magic-0.4.27-r0: task do_package_write_deb: Succeeded
NOTE: recipe python3-magic-0.4.27-r0: task do_package_qa: Succeeded
NOTE: recipe python3-magic-0.4.27-r0: task do_package_write_rpm: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_package_write_deb unihash changed to f28e2d8d3a1b2e08538565f9c6e64eee97bab09abda6515e73b58a7f39805c9f
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_package_write_rpm unihash changed to 37776e085c3e1f75a9f08ea5b174c1b2a9632afeb42c46960bab4630360b8d77
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-magic_0.4.27.bb:do_package_qa unihash changed to 7ceb649fbc7307a9704ab47c9b22946dbf2fa99ad54d04973df717931e1876ff
NOTE: recipe xxhash-0.8.4-r0: task do_compile: Succeeded
NOTE: Running task 2423 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_install)
NOTE: recipe python3-libarchive-c-5.1-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_packagedata unihash changed to ea01b4b7fad53cf78cde3a9e7776797cdeeea8c5302127ba50d5c1d6c696ff34
NOTE: recipe diffoscope-342-r0: task do_packagedata: Succeeded
NOTE: recipe xxhash-0.8.4-r0: task do_install: Started
NOTE: Setscene tasks completed
NOTE: Running task 2424 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/diffoscope/diffoscope_342.bb:do_create_spdx)
NOTE: Running task 2425 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_create_spdx)
NOTE: Running task 2426 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_package_write_ipk)
NOTE: Running task 2427 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_package_write_deb)
NOTE: Running task 2428 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_package_write_rpm)
NOTE: Running task 2429 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_package_qa)
NOTE: recipe diffoscope-342-r0: task do_create_spdx: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_create_spdx: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_package_write_ipk: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_package_write_deb: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_package_write_rpm: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_package_qa: Started
NOTE: recipe xxhash-0.8.4-r0: task do_install: Succeeded
NOTE: Running task 2431 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2432 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_package)
NOTE: recipe debugedit-5.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe xxhash-0.8.4-r0: task do_package: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_create_spdx: Succeeded
NOTE: recipe diffoscope-342-r0: task do_create_spdx: Succeeded
NOTE: recipe python3-libarchive-c-5.1-r0: task do_package_qa: Succeeded
NOTE: recipe debugedit-5.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-libarchive-c-5.1-r0: task do_package_write_ipk: Succeeded
NOTE: Running task 2433 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_configure)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_package_qa unihash changed to 67bc61448f8b5bf74fa0dd981412438834ea51a3e04d5abbd873f7b2a6524bb2
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_package_write_ipk unihash changed to 22e3a7922c22030cc202d69b45c316fc97940900adb6a465334f1181769f6b4c
NOTE: recipe python3-libarchive-c-5.1-r0: task do_package_write_deb: Succeeded
NOTE: recipe desktop-file-utils-0.29-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_package_write_deb unihash changed to 500d3826c6aa26958cb02cd326fc285b771a782f992028863b0409888cc5677b
NOTE: Running task 2434 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_packagedata)
NOTE: recipe debugedit-5.4-r0: task do_configure: Started
NOTE: recipe python3-libarchive-c-5.1-r0: task do_package_write_rpm: Succeeded
NOTE: recipe desktop-file-utils-0.29-r0: task do_packagedata: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb:do_package_write_rpm unihash changed to 00222a40fb946fbaaaf41c7e6a8636be7eb40ee879d5e43f181d4bee9e32c798
NOTE: recipe desktop-file-utils-0.29-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_packagedata unihash changed to 73b29343bc96722edc6f83060e4bfd599cddc794e80bf69788fc032a85a4d796
NOTE: Setscene tasks completed
NOTE: Running task 2435 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb:do_create_spdx)
NOTE: recipe desktop-file-utils-0.29-r0: task do_create_spdx: Started
NOTE: recipe desktop-file-utils-0.29-r0: task do_create_spdx: Succeeded
NOTE: recipe elfutils-0.197-r0: task do_create_spdx: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2436 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_install)
NOTE: recipe xxhash-0.8.4-r0: task do_package: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_install: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_package unihash changed to 0b7872f4cdf28618032f2f3beec31c88880491ebd9b4c5d8a3576d16e3c9b04b
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_packagedata became valid
NOTE: Running setscene task 1061 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/xxhash/xxhash_0.8.4.bb:do_packagedata_setscene)
NOTE: recipe xxhash-0.8.4-r0: task do_packagedata_setscene: Started
NOTE: recipe xxhash-0.8.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe popt-1.19-r0: task do_configure: Succeeded
NOTE: Running task 2438 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_configure_ptest_base)
NOTE: recipe popt-1.19-r0: task do_configure_ptest_base: Started
NOTE: recipe popt-1.19-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2439 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_compile)
NOTE: recipe popt-1.19-r0: task do_compile: Started
NOTE: recipe vim-9.2.1470-r0: task do_fetch: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2440 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_unpack)
NOTE: recipe vim-9.2.1470-r0: task do_unpack: Started
NOTE: recipe libxt-1_1.3.1-r0: task do_configure: Succeeded
NOTE: Running task 2441 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_compile)
NOTE: recipe libxt-1_1.3.1-r0: task do_compile: Started
NOTE: recipe popt-1.19-r0: task do_compile: Succeeded
NOTE: Running task 2442 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_compile_ptest_base)
NOTE: recipe popt-1.19-r0: task do_compile_ptest_base: Started
NOTE: recipe popt-1.19-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2443 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_install)
NOTE: recipe popt-1.19-r0: task do_install: Started
NOTE: recipe vim-9.2.1470-r0: task do_unpack: Succeeded
NOTE: Running task 2444 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_patch)
NOTE: recipe vim-9.2.1470-r0: task do_patch: Started
NOTE: recipe vim-9.2.1470-r0: task do_patch: Succeeded
NOTE: Running task 2445 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_deploy_source_date_epoch)
NOTE: recipe popt-1.19-r0: task do_install: Succeeded
NOTE: Running task 2446 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_install_ptest_base)
NOTE: recipe vim-9.2.1470-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe popt-1.19-r0: task do_install_ptest_base: Started
NOTE: recipe vim-9.2.1470-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe debugedit-5.4-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2447 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_compile)
NOTE: recipe debugedit-5.4-r0: task do_compile: Started
NOTE: recipe libxt-1_1.3.1-r0: task do_compile: Succeeded
NOTE: Running task 2448 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_install)
NOTE: recipe libxt-1_1.3.1-r0: task do_install: Started
NOTE: recipe popt-1.19-r0: task do_install_ptest_base: Succeeded
NOTE: recipe libgcrypt-1.12.4-r0: task do_configure: Succeeded
NOTE: Running task 2449 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_package)
NOTE: Running task 2451 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_configure_ptest_base)
NOTE: recipe lz4-1_1.11.1-r0: task do_install: Succeeded
NOTE: Running task 2452 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_install_ptest_base)
NOTE: recipe popt-1.19-r0: task do_package: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_configure_ptest_base: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_configure_ptest_base: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_install_ptest_base: Started
NOTE: Running task 2453 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_compile)
NOTE: recipe libgcrypt-1.12.4-r0: task do_compile: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2454 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_package)
NOTE: Running task 2455 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_populate_sysroot)
NOTE: recipe libxt-1_1.3.1-r0: task do_install: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_populate_sysroot: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_package: Started
NOTE: Running task 2456 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_package)
NOTE: Running task 2457 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_populate_sysroot)
NOTE: recipe libxt-1_1.3.1-r0: task do_package: Started
NOTE: recipe libxt-1_1.3.1-r0: task do_populate_sysroot: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2458 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_prepare_recipe_sysroot)
NOTE: recipe squashfs-tools-4.7.5-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxt-1_1.3.1-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2459 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe squashfs-tools-4.7.5-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2460 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_configure)
NOTE: recipe vim-9.2.1470-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_configure: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_configure: Succeeded
NOTE: Running task 2461 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_compile)
NOTE: recipe squashfs-tools-4.7.5-r0: task do_compile: Started
NOTE: recipe vim-9.2.1470-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2462 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_configure)
NOTE: recipe vim-9.2.1470-r0: task do_configure: Started
NOTE: recipe debugedit-5.4-r0: task do_compile: Succeeded
NOTE: Running task 2463 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_install)
NOTE: recipe debugedit-5.4-r0: task do_install: Started
NOTE: recipe debugedit-5.4-r0: task do_install: Succeeded
NOTE: Running task 2464 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_package)
NOTE: recipe debugedit-5.4-r0: task do_package: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_package: Succeeded
NOTE: Running task 2465 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_packagedata)
NOTE: recipe lz4-1_1.11.1-r0: task do_packagedata: Started
NOTE: recipe lz4-1_1.11.1-r0: task do_packagedata: Succeeded
NOTE: Running task 2466 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.11.1.bb:do_create_spdx)
NOTE: recipe lz4-1_1.11.1-r0: task do_create_spdx: Started
NOTE: recipe libxt-1_1.3.1-r0: task do_package: Succeeded
NOTE: recipe lz4-1_1.11.1-r0: task do_create_spdx: Succeeded
NOTE: Running task 2467 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_packagedata)
NOTE: recipe libxt-1_1.3.1-r0: task do_packagedata: Started
NOTE: recipe popt-1.19-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_package unihash changed to 538ca008dbcb2bc9b0f5113b626900b707505bd67ab0c7fd2df9ac999c4abd9f
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_packagedata became valid
NOTE: Running setscene task 1065 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_packagedata_setscene)
NOTE: recipe popt-1.19-r0: task do_packagedata_setscene: Started
NOTE: recipe libxt-1_1.3.1-r0: task do_packagedata: Succeeded
NOTE: Running task 2468 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb:do_create_spdx)
NOTE: recipe libxt-1_1.3.1-r0: task do_create_spdx: Started
NOTE: recipe popt-1.19-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2470 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/popt/popt_1.19.bb:do_create_spdx)
NOTE: recipe popt-1.19-r0: task do_create_spdx: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_compile: Succeeded
NOTE: Running task 2471 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_install)
NOTE: recipe libxt-1_1.3.1-r0: task do_create_spdx: Succeeded
NOTE: recipe squashfs-tools-4.7.5-r0: task do_install: Started
NOTE: recipe popt-1.19-r0: task do_create_spdx: Succeeded
NOTE: recipe squashfs-tools-4.7.5-r0: task do_install: Succeeded
NOTE: Running task 2472 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_package)
NOTE: Running task 2473 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_populate_sysroot)
NOTE: recipe squashfs-tools-4.7.5-r0: task do_populate_sysroot: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_package: Started
NOTE: recipe debugedit-5.4-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_package unihash changed to 1265684b62422557373b6bc4b3ba5ef9abf18c84227740bda2a25247e03cb39f
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_packagedata became valid
NOTE: Running setscene task 1065 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/debugedit/debugedit_5.4.bb:do_packagedata_setscene)
NOTE: recipe debugedit-5.4-r0: task do_packagedata_setscene: Started
NOTE: recipe debugedit-5.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe squashfs-tools-4.7.5-r0: task do_populate_sysroot: Succeeded
NOTE: recipe squashfs-tools-4.7.5-r0: task do_package: Succeeded
NOTE: Running task 2475 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_packagedata)
NOTE: recipe squashfs-tools-4.7.5-r0: task do_packagedata: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_packagedata: Succeeded
NOTE: Running task 2476 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_create_spdx)
NOTE: Running task 2477 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_package_write_ipk)
NOTE: Running task 2478 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_package_write_deb)
NOTE: Running task 2479 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_package_write_rpm)
NOTE: Running task 2480 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_package_qa)
NOTE: recipe squashfs-tools-4.7.5-r0: task do_create_spdx: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_package_write_ipk: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_package_write_deb: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_package_write_rpm: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_package_qa: Started
NOTE: recipe squashfs-tools-4.7.5-r0: task do_create_spdx: Succeeded
NOTE: recipe squashfs-tools-4.7.5-r0: task do_package_write_ipk: Succeeded
NOTE: recipe squashfs-tools-4.7.5-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/squashfs-tools/squashfs-tools_4.7.5.bb:do_package_qa unihash changed to f10d97e7505915eebdfd099523dad18f8c0f1b78854a69bc151e3167132b82fb
NOTE: recipe squashfs-tools-4.7.5-r0: task do_package_write_rpm: Succeeded
NOTE: recipe squashfs-tools-4.7.5-r0: task do_package_write_deb: Succeeded
NOTE: recipe libgcrypt-1.12.4-r0: task do_compile: Succeeded
NOTE: Running task 2481 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_compile_ptest_base)
NOTE: recipe libgcrypt-1.12.4-r0: task do_compile_ptest_base: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2482 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_install)
NOTE: recipe libgcrypt-1.12.4-r0: task do_install: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_install: Succeeded
NOTE: Running task 2483 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_install_ptest_base)
NOTE: recipe libgcrypt-1.12.4-r0: task do_install_ptest_base: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2484 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_package)
NOTE: Running task 2486 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe vim-9.2.1470-r0: task do_configure: Succeeded
NOTE: Running task 2487 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_compile)
NOTE: recipe libgcrypt-1.12.4-r0: task do_package: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vim-9.2.1470-r0: task do_compile: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2488 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_configure)
NOTE: recipe rpm-1_6.1.0-r0: task do_configure: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_package unihash changed to 3f0095252d2cdecbbfa871d236bce2a406e61c9097d1b1c59270e5d67a395c8f
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_packagedata became valid
NOTE: Running setscene task 1065 of 1065 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_packagedata_setscene)
NOTE: recipe libgcrypt-1.12.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2490 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb:do_create_spdx)
NOTE: recipe libgcrypt-1.12.4-r0: task do_create_spdx: Started
NOTE: recipe libgcrypt-1.12.4-r0: task do_create_spdx: Succeeded
NOTE: recipe rpm-1_6.1.0-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2491 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_compile)
NOTE: recipe rpm-1_6.1.0-r0: task do_compile: Started
NOTE: recipe vim-9.2.1470-r0: task do_compile: Succeeded
NOTE: Running task 2492 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_install)
NOTE: recipe vim-9.2.1470-r0: task do_install: Started
NOTE: recipe vim-9.2.1470-r0: task do_install: Succeeded
NOTE: Running task 2493 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_package)
NOTE: Running task 2494 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_populate_sysroot)
NOTE: recipe vim-9.2.1470-r0: task do_package: Started
NOTE: recipe vim-9.2.1470-r0: task do_populate_sysroot: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_compile: Succeeded
NOTE: Running task 2495 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_install)
NOTE: recipe rpm-1_6.1.0-r0: task do_install: Started
NOTE: recipe vim-9.2.1470-r0: task do_populate_sysroot: Succeeded
NOTE: recipe rpm-1_6.1.0-r0: task do_install: Succeeded
NOTE: Running task 2496 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_package)
NOTE: Running task 2497 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_populate_sysroot)
NOTE: recipe rpm-1_6.1.0-r0: task do_package: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_populate_sysroot: Started
NOTE: recipe rpm-1_6.1.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe rpm-1_6.1.0-r0: task do_package: Succeeded
NOTE: Running task 2498 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_packagedata)
NOTE: recipe rpm-1_6.1.0-r0: task do_packagedata: Started
NOTE: recipe vim-9.2.1470-r0: task do_package: Succeeded
NOTE: Running task 2499 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_packagedata)
NOTE: recipe vim-9.2.1470-r0: task do_packagedata: Started
NOTE: recipe vim-9.2.1470-r0: task do_packagedata: Succeeded
NOTE: Running task 2500 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_create_spdx)
NOTE: Running task 2501 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_package_write_ipk)
NOTE: Running task 2502 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_package_write_deb)
NOTE: Running task 2503 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_package_write_rpm)
NOTE: Running task 2504 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/vim/vim_9.2.bb:do_package_qa)
NOTE: recipe vim-9.2.1470-r0: task do_create_spdx: Started
NOTE: recipe vim-9.2.1470-r0: task do_package_write_ipk: Started
NOTE: recipe vim-9.2.1470-r0: task do_package_write_deb: Started
NOTE: recipe vim-9.2.1470-r0: task do_package_write_rpm: Started
NOTE: recipe vim-9.2.1470-r0: task do_package_qa: Started
NOTE: recipe binutils-2.47-r0: task do_compile: Succeeded
NOTE: Running task 2505 of 2528 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_install)
NOTE: recipe binutils-2.47-r0: task do_install: Started
NOTE: recipe vim-9.2.1470-r0: task do_package_write_ipk: Succeeded
NOTE: recipe vim-9.2.1470-r0: task do_create_spdx: Succeeded
NOTE: recipe vim-9.2.1470-r0: task do_package_qa: Succeeded
NOTE: recipe rpm-1_6.1.0-r0: task do_packagedata: Failed
NOTE: recipe vim-9.2.1470-r0: task do_package_write_rpm: Succeeded
NOTE: recipe vim-9.2.1470-r0: task do_package_write_deb: Succeeded
NOTE: recipe binutils-2.47-r0: task do_install: Succeeded
NOTE: Tasks Summary: Attempted 2505 tasks of which 2247 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261212055751.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261212055751.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/rpm/6.1.0/temp/log.do_packagedata.3754377
Summary: There were 12 ERROR messages, returning a non-zero exit code.
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package rpm-src went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package rpm-dbg went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package rpm-staticdev went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package rpm-dev went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package rpm-doc went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package rpm-locale went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package rpm-build went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package rpm-sign went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package rpm-archive went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package rpm went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: QA Issue: Package version for package python3-rpm went backwards which would break package feeds (from 1:6.1.1-r0 to 1:6.1.0-r0) [version-going-backwards]
ERROR: rpm-1_6.1.0-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/rpm/6.1.0/temp/log.do_packagedata.3754377
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.0.bb:do_packagedata) failed with exit code '1'

--===============5963949922175989885==--
