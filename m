Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3066.1796407244603859123
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=MfhjyGAa;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=aIwhzPVG;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a2423752c7-3c79a6cf-418d-4fe1-b0d9-caf8214bccae-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407251;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=CgKmOigqVQmocxg5P4r64/ZgwieBKLk7/7fEnPVNwa8=;
	b=MfhjyGAaVTFoxAHlPgWC0BMj3EWNTo3ULkSMwoY5WXF1rzv1mCQV6zbELU4Fjw4S
	bG0mGxNmg/Ut9y4rv9ncoTq1b0RoCWrYoJtTuNVfAnHozZC2QzEBEM6nyd6AA/rN4mB
	xsodD9bakDIFJ9PhEp9MBWCFKXp0KqwFD3WYfpZA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407251;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=CgKmOigqVQmocxg5P4r64/ZgwieBKLk7/7fEnPVNwa8=;
	b=aIwhzPVGri/MZSiYSGDIK//juu+Ua1KF8d/BO5a9M7tmCDe6mSbwo625RfCryG0/
	auSr+DPnZL6L37eev6Q4E54wQN2pMPF38U6pJv/BKSvbEHavLcPoZiizQdIziFSFUQi
	OMEQCEbFlGnUqy6aLd1voTkXqzMyqByq2aKJcd9I=
Content-Type: multipart/mixed; boundary="===============3896395536940366497=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libpam: upgrading to 1.7.4 SUCCEEDED
Message-ID: <010101a2423752c7-3c79a6cf-418d-4fe1-b0d9-caf8214bccae-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:51 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252069

--===============3896395536940366497==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libpam* to *1.7.4* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libpam-upgrade-1.7.3-1.7.4.patch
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
From 0d30c3d891dbfc6ee1876244447ac868b41a34b9 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:32:31 +0000
Subject: [PATCH] libpam: upgrade 1.7.3 -> 1.7.4

Release 1.7.4
---
 meta/recipes-extended/pam/{libpam_1.7.3.bb => libpam_1.7.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/pam/{libpam_1.7.3.bb => libpam_1.7.4.bb} (98%)

diff --git a/meta/recipes-extended/pam/libpam_1.7.3.bb b/meta/recipes-extended/pam/libpam_1.7.4.bb
similarity index 98%
rename from meta/recipes-extended/pam/libpam_1.7.3.bb
rename to meta/recipes-extended/pam/libpam_1.7.4.bb
index 31e14a724a..e9d66edb4d 100644
--- a/meta/recipes-extended/pam/libpam_1.7.3.bb
+++ b/meta/recipes-extended/pam/libpam_1.7.4.bb
@@ -24,7 +24,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/Linux-PAM-${PV}.tar.xz \
            file://pam-volatiles.conf \
            "
 
-SRC_URI[sha256sum] = "2ce4765fd49df6693771ef2941f81e33d8ee14b94a81a5c7b369aa3b137b85a5"
+SRC_URI[sha256sum] = "c343f85891c6fbdd039599612a63144a4c6ebc1b74cad7cfd1e49315d67c0ab2"
 
 DEPENDS = "bison-native flex-native libxml2-native virtual/crypt"
 
-- 
2.47.1


--===============3896395536940366497==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libpam-upgrade-1.7.3-1.7.4.patch"

RnJvbSAwZDMwYzNkODkxZGJmYzZlZTE4NzYyNDQ0NDdhYzg2OGI0MWEzNGI5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNTozMjozMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YnBhbTogdXBncmFkZSAxLjcuMyAtPiAxLjcuNAoKUmVsZWFzZSAxLjcuNAotLS0KIG1ldGEvcmVj
aXBlcy1leHRlbmRlZC9wYW0ve2xpYnBhbV8xLjcuMy5iYiA9PiBsaWJwYW1fMS43LjQuYmJ9IHwg
MiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5h
bWUgbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3BhbS97bGlicGFtXzEuNy4zLmJiID0+IGxpYnBhbV8x
LjcuNC5iYn0gKDk4JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGFtL2xp
YnBhbV8xLjcuMy5iYiBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9wYW0vbGlicGFtXzEuNy40LmJi
CnNpbWlsYXJpdHkgaW5kZXggOTglCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1leHRlbmRlZC9w
YW0vbGlicGFtXzEuNy4zLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGFtL2xp
YnBhbV8xLjcuNC5iYgppbmRleCAzMWUxNGE3MjRhLi5lOWQ2NmVkYjRkIDEwMDY0NAotLS0gYS9t
ZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGFtL2xpYnBhbV8xLjcuMy5iYgorKysgYi9tZXRhL3JlY2lw
ZXMtZXh0ZW5kZWQvcGFtL2xpYnBhbV8xLjcuNC5iYgpAQCAtMjQsNyArMjQsNyBAQCBTUkNfVVJJ
ID0gIiR7R0lUSFVCX0JBU0VfVVJJfS9kb3dubG9hZC92JHtQVn0vTGludXgtUEFNLSR7UFZ9LnRh
ci54eiBcCiAgICAgICAgICAgIGZpbGU6Ly9wYW0tdm9sYXRpbGVzLmNvbmYgXAogICAgICAgICAg
ICAiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICIyY2U0NzY1ZmQ0OWRmNjY5Mzc3MWVmMjk0MWY4
MWUzM2Q4ZWUxNGI5NGE4MWE1YzdiMzY5YWEzYjEzN2I4NWE1IgorU1JDX1VSSVtzaGEyNTZzdW1d
ID0gImMzNDNmODU4OTFjNmZiZGQwMzk1OTk2MTJhNjMxNDRhNGM2ZWJjMWI3NGNhZDdjZmQxZTQ5
MzE1ZDY3YzBhYjIiCiAKIERFUEVORFMgPSAiYmlzb24tbmF0aXZlIGZsZXgtbmF0aXZlIGxpYnht
bDItbmF0aXZlIHZpcnR1YWwvY3J5cHQiCiAKLS0gCjIuNDcuMQoK

--===============3896395536940366497==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libpam-changelog.txt"

Release 1.7.4

--===============3896395536940366497==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-30937ac5efc87b0b8894b0bce75a13e46479aa5c"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:30937ac5efc87b0b8894b0bce75a13e46479aa5c"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 319 Local 278 Mirrors 0 Missed 41 Current 323 (87% match, 93% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 328 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 331 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 347 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_qa_setscene)
NOTE: Running setscene task 352 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_populate_lic_setscene)
NOTE: Running setscene task 369 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 382 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_packagedata_setscene)
NOTE: Running setscene task 385 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 386 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 387 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/findutils/findutils_4.11.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 389 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 391 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 393 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 397 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 398 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 400 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 401 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_populate_sysroot_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe readline-8.3-r0: task do_packagedata_setscene: Started
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_populate_lic_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe findutils-4.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe gawk-5.4.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Started
NOTE: recipe perl-5.44.0-r0: task do_packagedata_setscene: Started
NOTE: recipe readline-8.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 402 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: Running setscene task 404 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Succeeded
NOTE: Running setscene task 405 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_populate_sysroot_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 406 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata_setscene)
NOTE: recipe gawk-5.4.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_populate_lic_setscene: Succeeded
NOTE: Running setscene task 407 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 413 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_packagedata_setscene)
NOTE: recipe bash-5.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 414 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: recipe readline-8.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 415 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 417 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_recipe_qa_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 420 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe readline-8.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 422 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 426 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 432 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_recipe_qa_setscene)
NOTE: recipe findutils-4.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 438 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 439 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: recipe gawk-5.4.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 440 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: recipe bash-5.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 441 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_packagedata_setscene)
NOTE: recipe coreutils-9.12-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 444 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 446 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 447 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 450 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 451 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 452 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_packagedata_setscene)
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-5.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 453 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 455 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_populate_sysroot_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 456 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: Running setscene task 457 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_recipe_qa_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 458 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 460 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 461 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_populate_sysroot_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 462 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_packagedata_setscene)
NOTE: recipe coreutils-9.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 463 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_packagedata_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 464 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 465 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 471 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 472 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 474 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 476 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 478 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 479 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 480 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 482 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 490 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 495 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 503 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 510 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 513 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 516 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 518 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 519 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 526 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 527 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 529 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 532 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 539 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 540 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 541 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 542 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 543 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 544 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 545 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_recipe_qa_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 550 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 553 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 554 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 555 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_recipe_qa_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 556 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 557 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 558 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 704 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_fetch)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running task 840 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_write_config)
NOTE: Running task 863 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_fetch)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 561 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_recipe_qa_setscene)
NOTE: Running task 926 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_fetch)
NOTE: Running task 957 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_fetch)
NOTE: Running task 959 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: Running task 987 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_fetch)
NOTE: recipe bash-5.3-r0: task do_package_setscene: Started
NOTE: Running task 989 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_fetch)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_fetch: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 562 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 563 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_fetch: Succeeded
NOTE: Running task 1071 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_unpack)
NOTE: recipe libcap-2.78-r0: task do_fetch: Started
NOTE: recipe libpam-1.7.4-r0: task do_write_config: Started
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_fetch: Succeeded
NOTE: Running task 1093 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_unpack)
NOTE: recipe coreutils-9.12-r0: task do_fetch: Started
NOTE: recipe shadow-4.20.4-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe gawk-5.4.1-r0: task do_fetch: Started
NOTE: recipe coreutils-9.12-r0: task do_fetch: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_write_config: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running task 1094 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_unpack)
NOTE: recipe shadow-4.20.4-r0: task do_fetch: Succeeded
NOTE: Running task 1095 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: Running task 1096 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe gawk-5.4.1-r0: task do_fetch: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_fetch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running task 1097 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_unpack)
NOTE: Running task 1098 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_unpack)
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_fetch: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_unpack: Started
NOTE: Running task 1104 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_unpack)
NOTE: recipe libcap-2.78-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 564 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_unpack: Succeeded
NOTE: Running setscene task 565 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe coreutils-9.12-r0: task do_unpack: Started
NOTE: recipe shadow-4.20.4-r0: task do_unpack: Started
NOTE: Running task 1105 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_patch)
NOTE: recipe gawk-5.4.1-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running task 1106 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe libpam-1.7.4-r0: task do_unpack: Succeeded
NOTE: Running task 1107 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_patch)
NOTE: recipe util-linux-2.42.4-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe libpam-1.7.4-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: Running task 1109 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 566 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 567 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 568 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 569 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 570 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_patch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_patch: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: Running task 1113 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_unpack: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running task 1114 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_patch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 571 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 572 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 573 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 574 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gawk-5.4.1-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: Running task 1115 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 1127 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_recipe_spdx)
NOTE: recipe coreutils-9.12-r0: task do_unpack: Succeeded
NOTE: Running task 1134 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx: Started
NOTE: recipe coreutils-9.12-r0: task do_patch: Started
NOTE: recipe gawk-5.4.1-r0: task do_patch: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_unpack: Succeeded
NOTE: Running task 1136 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_patch)
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_patch: Started
NOTE: Running task 1137 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_recipe_spdx)
NOTE: recipe coreutils-9.12-r0: task do_patch: Succeeded
NOTE: Running task 1138 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_recipe_spdx)
NOTE: recipe util-linux-2.42.4-r0: task do_unpack: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1140 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_patch)
NOTE: Running setscene task 576 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 577 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: Running setscene task 581 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 582 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: Running task 1146 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: Running task 1147 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx: Started
NOTE: recipe shadow-4.20.4-r0: task do_patch: Succeeded
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 589 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1159 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_create_recipe_spdx)
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_create_recipe_spdx: Started
NOTE: recipe bash-5.3-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 593 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 594 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: Running setscene task 595 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_patch: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe bash-5.3-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 596 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 599 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 600 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 601 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 602 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: recipe bash-5.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-5.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 604 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 606 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 607 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 609 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 611 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 613 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 614 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 615 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 618 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 619 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 620 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 621 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 622 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 627 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 629 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 631 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 636 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 638 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 640 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 642 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1226 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1284 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1450 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe libpam-1.7.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gawk-5.4.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: Setscene tasks completed
NOTE: Running task 1548 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: recipe gawk-5.4.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1549 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_configure)
NOTE: recipe gawk-5.4.1-r0: task do_configure: Started
NOTE: recipe libpam-1.7.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1550 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_configure)
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_configure: Started
NOTE: recipe libpam-1.7.4-r0: task do_configure: Succeeded
NOTE: Running task 1551 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_configure_ptest_base)
NOTE: recipe libpam-1.7.4-r0: task do_configure_ptest_base: Started
NOTE: recipe libpam-1.7.4-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1552 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_compile)
NOTE: recipe libpam-1.7.4-r0: task do_compile: Started
NOTE: recipe libpam-1.7.4-r0: task do_compile: Succeeded
NOTE: Running task 1553 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_compile_ptest_base)
NOTE: recipe libpam-1.7.4-r0: task do_compile_ptest_base: Started
NOTE: recipe libpam-1.7.4-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1554 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_install)
NOTE: recipe libpam-1.7.4-r0: task do_install: Started
NOTE: recipe libpam-1.7.4-r0: task do_install: Succeeded
NOTE: Running task 1555 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_install_ptest_base)
NOTE: recipe libpam-1.7.4-r0: task do_install_ptest_base: Started
NOTE: recipe libpam-1.7.4-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1556 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_populate_sysroot)
NOTE: Running task 1557 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_package)
NOTE: recipe libpam-1.7.4-r0: task do_populate_sysroot: Started
NOTE: recipe libpam-1.7.4-r0: task do_package: Started
NOTE: recipe libpam-1.7.4-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1558 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1559 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1560 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_prepare_recipe_sysroot)
NOTE: recipe libcap-2.78-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe shadow-4.20.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe util-linux-2.42.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libcap-2.78-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1561 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_configure)
NOTE: recipe libcap-2.78-r0: task do_configure: Started
NOTE: recipe shadow-4.20.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1562 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_configure)
NOTE: recipe shadow-4.20.4-r0: task do_configure: Started
NOTE: recipe libcap-2.78-r0: task do_configure: Succeeded
NOTE: Running task 1563 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_configure_ptest_base)
NOTE: recipe libcap-2.78-r0: task do_configure_ptest_base: Started
NOTE: recipe util-linux-2.42.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1564 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_configure)
NOTE: recipe libcap-2.78-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1565 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_compile)
NOTE: recipe libcap-2.78-r0: task do_compile: Started
NOTE: recipe util-linux-2.42.4-r0: task do_configure: Started
NOTE: recipe libcap-2.78-r0: task do_compile: Succeeded
NOTE: Running task 1566 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_compile_ptest_base)
NOTE: recipe libcap-2.78-r0: task do_compile_ptest_base: Started
NOTE: recipe libcap-2.78-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1567 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_install)
NOTE: recipe libcap-2.78-r0: task do_install: Started
NOTE: recipe libcap-2.78-r0: task do_install: Succeeded
NOTE: Running task 1568 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_install_ptest_base)
NOTE: recipe libcap-2.78-r0: task do_install_ptest_base: Started
NOTE: recipe libcap-2.78-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1569 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_populate_sysroot)
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot: Started
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1570 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_prepare_recipe_sysroot)
NOTE: recipe coreutils-9.12-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe coreutils-9.12-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1571 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_configure)
NOTE: recipe coreutils-9.12-r0: task do_configure: Started
NOTE: recipe libpam-1.7.4-r0: task do_package: Succeeded
NOTE: Running task 1572 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_packagedata)
NOTE: recipe libpam-1.7.4-r0: task do_packagedata: Started
NOTE: recipe libpam-1.7.4-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_packagedata unihash changed to c4b35221df429c6d822f77c7e4dae97274e93e1a6c4ad31684a59ce6759c4480
NOTE: Setscene tasks completed
NOTE: Running task 1573 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_package)
NOTE: Running task 1574 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_spdx)
NOTE: recipe libcap-2.78-r0: task do_package: Started
NOTE: recipe libpam-1.7.4-r0: task do_create_spdx: Started
NOTE: recipe libpam-1.7.4-r0: task do_create_spdx: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_configure: Succeeded
NOTE: Running task 1575 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_configure_ptest_base)
NOTE: recipe gawk-5.4.1-r0: task do_configure_ptest_base: Started
NOTE: recipe gawk-5.4.1-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1576 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_compile)
NOTE: recipe gawk-5.4.1-r0: task do_compile: Started
NOTE: recipe libcap-2.78-r0: task do_package: Succeeded
NOTE: Running task 1577 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata)
NOTE: recipe libcap-2.78-r0: task do_packagedata: Started
NOTE: recipe libcap-2.78-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata unihash changed to 6d137db82d27777e390a1aa22b97cddba80794fd84b73350167ac3a1a4307695
NOTE: Setscene tasks completed
NOTE: Running task 1578 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_spdx)
NOTE: recipe libcap-2.78-r0: task do_create_spdx: Started
NOTE: recipe libcap-2.78-r0: task do_create_spdx: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1579 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_compile)
NOTE: recipe shadow-4.20.4-r0: task do_compile: Started
NOTE: recipe shadow-4.20.4-r0: task do_compile: Succeeded
NOTE: Running task 1580 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_install)
NOTE: recipe shadow-4.20.4-r0: task do_install: Started
NOTE: recipe gawk-5.4.1-r0: task do_compile: Succeeded
NOTE: Running task 1581 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_compile_ptest_base)
NOTE: recipe gawk-5.4.1-r0: task do_compile_ptest_base: Started
NOTE: recipe gawk-5.4.1-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1582 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_install)
NOTE: recipe gawk-5.4.1-r0: task do_install: Started
NOTE: recipe shadow-4.20.4-r0: task do_install: Succeeded
NOTE: Running task 1583 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_package)
NOTE: Running task 1584 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_populate_sysroot)
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot: Started
NOTE: recipe shadow-4.20.4-r0: task do_package: Started
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_install: Succeeded
NOTE: Running task 1590 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_install_ptest_base)
NOTE: recipe gawk-5.4.1-r0: task do_install_ptest_base: Started
NOTE: recipe shadow-4.20.4-r0: task do_package: Succeeded
NOTE: Running task 1591 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata)
NOTE: recipe shadow-4.20.4-r0: task do_packagedata: Started
NOTE: recipe gawk-5.4.1-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1592 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_package)
NOTE: recipe gawk-5.4.1-r0: task do_package: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata unihash changed to 133610a6b8fe159162a85ad5d50617b94551889b7e67b6438bcc223881e022d3
NOTE: Setscene tasks completed
NOTE: Running task 1595 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_spdx)
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx: Started
NOTE: recipe util-linux-2.42.4-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1600 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_configure_ptest_base)
NOTE: recipe util-linux-2.42.4-r0: task do_configure_ptest_base: Started
NOTE: recipe util-linux-2.42.4-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1601 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_compile)
NOTE: recipe util-linux-2.42.4-r0: task do_compile: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_package unihash changed to 90adc0b9508f7834f8428f9261f3cc2ba577565246e131fab36a653044a7d45e
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_packagedata became valid
NOTE: Running setscene task 642 of 642 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_packagedata_setscene)
NOTE: recipe gawk-5.4.1-r0: task do_packagedata_setscene: Started
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/gawk/5.4.1/temp/log.do_packagedata_setscene.4005079
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Setscene tasks completed
NOTE: Running task 1603 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_packagedata)
NOTE: recipe gawk-5.4.1-r0: task do_packagedata: Started
NOTE: recipe gawk-5.4.1-r0: task do_packagedata: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_compile: Succeeded
NOTE: Running task 1604 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_compile_ptest_base)
NOTE: recipe util-linux-2.42.4-r0: task do_compile_ptest_base: Started
NOTE: recipe util-linux-2.42.4-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1605 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_install)
NOTE: recipe util-linux-2.42.4-r0: task do_install: Started
NOTE: recipe util-linux-2.42.4-r0: task do_install: Succeeded
NOTE: Running task 1606 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_install_ptest_base)
NOTE: recipe util-linux-2.42.4-r0: task do_install_ptest_base: Started
NOTE: recipe util-linux-2.42.4-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1607 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_package)
NOTE: recipe util-linux-2.42.4-r0: task do_package: Started
NOTE: recipe coreutils-9.12-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1608 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_configure_ptest_base)
NOTE: recipe coreutils-9.12-r0: task do_configure_ptest_base: Started
NOTE: recipe coreutils-9.12-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1609 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_compile)
NOTE: recipe coreutils-9.12-r0: task do_compile: Started
NOTE: recipe coreutils-9.12-r0: task do_compile: Succeeded
NOTE: Running task 1610 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_compile_ptest_base)
NOTE: recipe coreutils-9.12-r0: task do_compile_ptest_base: Started
NOTE: recipe coreutils-9.12-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1611 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_install)
NOTE: recipe coreutils-9.12-r0: task do_install: Started
NOTE: recipe util-linux-2.42.4-r0: task do_package: Succeeded
NOTE: Running task 1612 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata)
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata: Started
NOTE: recipe coreutils-9.12-r0: task do_install: Succeeded
NOTE: Running task 1613 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_install_ptest_base)
NOTE: recipe coreutils-9.12-r0: task do_install_ptest_base: Started
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1614 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_package)
NOTE: Running task 1615 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_populate_sysroot)
NOTE: recipe coreutils-9.12-r0: task do_package: Started
NOTE: recipe coreutils-9.12-r0: task do_populate_sysroot: Started
NOTE: recipe coreutils-9.12-r0: task do_populate_sysroot: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_package: Succeeded
NOTE: Running task 1616 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_packagedata)
NOTE: recipe coreutils-9.12-r0: task do_packagedata: Started
NOTE: recipe coreutils-9.12-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_packagedata unihash changed to d68d3f8bba17d156251019895e95eb402a30f6ccd89497a3450c29eb17872901
NOTE: Setscene tasks completed
NOTE: Running task 1617 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_create_spdx)
NOTE: Running task 1618 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_package_write_ipk)
NOTE: Running task 1619 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_package_write_deb)
NOTE: Running task 1620 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_package_write_rpm)
NOTE: Running task 1621 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_package_qa)
NOTE: Running task 1622 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_ipk)
NOTE: recipe coreutils-9.12-r0: task do_create_spdx: Started
NOTE: Running task 1623 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_deb)
NOTE: Running task 1624 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_rpm)
NOTE: Running task 1625 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_qa)
NOTE: recipe coreutils-9.12-r0: task do_package_write_ipk: Started
NOTE: Running task 1626 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_package_write_ipk)
NOTE: recipe coreutils-9.12-r0: task do_package_write_deb: Started
NOTE: Running task 1627 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_package_write_deb)
NOTE: recipe coreutils-9.12-r0: task do_package_write_rpm: Started
NOTE: Running task 1628 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_package_write_rpm)
NOTE: Running task 1629 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_package_qa)
NOTE: recipe coreutils-9.12-r0: task do_package_qa: Started
NOTE: recipe bash-5.3-r0: task do_package_write_deb: Started
NOTE: recipe bash-5.3-r0: task do_package_write_ipk: Started
NOTE: recipe bash-5.3-r0: task do_package_write_rpm: Started
NOTE: recipe bash-5.3-r0: task do_package_qa: Started
NOTE: recipe libpam-1.7.4-r0: task do_package_write_deb: Started
NOTE: recipe libpam-1.7.4-r0: task do_package_write_ipk: Started
NOTE: recipe libpam-1.7.4-r0: task do_package_write_rpm: Started
NOTE: recipe libpam-1.7.4-r0: task do_package_qa: Started
NOTE: recipe coreutils-9.12-r0: task do_package_write_ipk: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_package_write_ipk unihash changed to 40a03dca8525e16045a53a265de22400264cf56f125b9974e585470240a97616
NOTE: recipe bash-5.3-r0: task do_package_write_ipk: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_ipk unihash changed to ca0afb16e297c7455b305b4c4c877210879590ab18a804074813b5d671fab492
NOTE: recipe libpam-1.7.4-r0: task do_package_write_rpm: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_package_write_ipk: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_create_spdx: Succeeded
NOTE: Running task 1630 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_package_spdx)
NOTE: recipe libpam-1.7.4-r0: task do_create_package_spdx: Started
NOTE: recipe libpam-1.7.4-r0: task do_package_write_deb: Succeeded
NOTE: recipe bash-5.3-r0: task do_package_write_deb: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_deb unihash changed to e0b2ecd8924eb061508166874ba0d4692bab800b99abe8eedea4657a97ec735f
NOTE: recipe bash-5.3-r0: task do_package_write_rpm: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_rpm unihash changed to f22862b1a8bcc39c4a412bfb30c955e88626e68df00de2f203c021da2eb3b701
NOTE: recipe libpam-1.7.4-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_package_qa unihash changed to 9bcbafe9fe108dfe0a558e59a1797de93f334198e7a69bbc1f1f099e03d4dbae
NOTE: recipe libpam-1.7.4-r0: task do_create_package_spdx: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_package_write_rpm: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_package_write_rpm unihash changed to 0bbadd96395b62cb449f177d433b815960b38d77dbc9f6d0c96e8da456b377e3
NOTE: recipe bash-5.3-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_qa unihash changed to 835d774fe9c4778ded279851940c9bd37261b89fcacc398807e9afc99cf891e4
NOTE: recipe coreutils-9.12-r0: task do_package_write_deb: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_package_write_deb unihash changed to 404dc03a99d7fe06f9380c3ec5a0d77df731e985dacbc35ae48c07f143ba1285
NOTE: recipe coreutils-9.12-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_package_qa unihash changed to d03045dcf0e2508fc47513d929bbd88723fb60ab9217e7ac80886de71f305f17
NOTE: Running noexec task 1631 of 1631 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_build)
NOTE: Tasks Summary: Attempted 1631 tasks of which 1524 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 29 ERROR messages, returning a non-zero exit code.
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-src went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-dbg went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-ptest went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-gawkbug went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-staticdev went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-dev went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-doc went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-ar went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-bg went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-de went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-es went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-fr went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-he went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-id went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-it went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-ka went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-ko went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-nl went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-pl went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-pt went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-pt-br went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-ro went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-sr went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-sv went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-tr went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-uk went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk-locale-zh-cn went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: QA Issue: Package version for package gawk went backwards which would break package feeds (from 0:5.4.2-r0 to 0:5.4.1-r0) [version-going-backwards]
ERROR: gawk-5.4.1-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============3896395536940366497==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libpam: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam: SRC_URI changed from "https://github.com/linux-pam/linux-pam/releases/download/v1.7.3/Linux-PAM-1.7.3.tar.xz file://99_pam file://pam.d/common-account file://pam.d/common-auth file://pam.d/common-password file://pam.d/common-session file://pam.d/common-session-noninteractive file://pam.d/other file://run-ptest file://pam-volatiles.conf" to "https://github.com/linux-pam/linux-pam/releases/download/v1.7.4/Linux-PAM-1.7.4.tar.xz file://99_pam file://pam.d/common-account file://pam.d/common-auth file://pam.d/common-password file://pam.d/common-session file://pam.d/common-session-noninteractive file://pam.d/other file://run-ptest file://pam-volatiles.conf"
packages/x86-64-v3-poky-linux/libpam: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-dbg: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-dbg: FILELIST: added "/usr/lib/libpam/ptest/tests/.debug/tst-pam_modutil_ingroup"
packages/x86-64-v3-poky-linux/libpam/libpam-dbg: PKGSIZE changed from 2189184 to 2235448 (+2%)
packages/x86-64-v3-poky-linux/libpam/libpam-dbg: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-dev: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-dev: PKGSIZE changed from 51193 to 51384 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-dev: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-doc: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-doc: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-af: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-af: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-am: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-am: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ar: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ar: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-as: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-as: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-az: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-az: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-be: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-be: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bg: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bg: PKGSIZE changed from 12278 to 13101 (+7%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bg: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bn-in: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bn-in: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bs: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bs: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ca: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ca: PKGSIZE changed from 10180 to 10672 (+5%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ca: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-cs: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-cs: PKGSIZE changed from 10615 to 10617 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-cs: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-cy: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-cy: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-da: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-da: PKGSIZE changed from 10041 to 10043 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-da: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-de-ch: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-de-ch: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-de: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-de: PKGSIZE changed from 10462 to 10464 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-de: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-el: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-el: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-eo: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-eo: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-es: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-es: PKGSIZE changed from 10642 to 10644 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-es: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-et: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-et: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-eu: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-eu: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fa: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fa: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fi: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fi: PKGSIZE changed from 10323 to 10325 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fi: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fr: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fr: PKGSIZE changed from 10838 to 10840 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fr: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ga: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ga: PKGSIZE changed from 11140 to 11142 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ga: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-gl: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-gl: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-gu: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-gu: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-he: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-he: PKGSIZE changed from 11101 to 11103 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-he: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hi: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hi: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hr: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hr: PKGSIZE changed from 10194 to 10196 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hr: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hu: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hu: PKGSIZE changed from 10695 to 10697 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hu: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ia: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ia: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-id: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-id: PKGSIZE changed from 9997 to 9999 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-id: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-is: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-is: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-it: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-it: PKGSIZE changed from 10286 to 10288 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-it: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ja: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ja: PKGSIZE changed from 11150 to 11152 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ja: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ka: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ka: PKGSIZE changed from 15696 to 15698 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ka: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kab: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kab: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kk: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kk: PKGSIZE changed from 12932 to 12934 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kk: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-km: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-km: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ko: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ko: PKGSIZE changed from 10765 to 10767 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ko: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kw-gb: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kw-gb: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ky: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ky: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-lt: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-lt: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-lv: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-lv: PKGSIZE changed from 527 to 10808 (+1951%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-lv: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mk: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mk: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ml: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ml: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mr: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mr: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ms: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ms: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-my: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-my: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nb: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nb: PKGSIZE changed from 9296 to 9298 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nb: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ne: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ne: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nl: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nl: PKGSIZE changed from 9802 to 9804 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nl: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nn: PKGSIZE changed from 9942 to 9944 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-or: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-or: PKGSIZE changed from 15425 to 15427 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-or: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pa: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pa: PKGSIZE changed from 14846 to 14848 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pa: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pl: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pl: PKGSIZE changed from 10498 to 10500 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pl: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt-br: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt-br: PKGSIZE changed from 10056 to 10058 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt-br: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt: PKGSIZE changed from 10150 to 10152 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ro: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ro: PKGSIZE changed from 10775 to 10777 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ro: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ru: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ru: PKGSIZE changed from 13691 to 13693 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ru: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-si: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-si: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sk: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sk: PKGSIZE changed from 10266 to 10268 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sk: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sl: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sl: PKGSIZE changed from 10364 to 10366 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sl: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sq: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sq: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sr+latin: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sr+latin: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sr: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sr: PKGSIZE changed from 13147 to 13149 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sr: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sv: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sv: PKGSIZE changed from 10117 to 10119 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sv: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ta: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ta: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-te: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-te: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-tg: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-tg: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-th: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-th: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-tr: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-tr: PKGSIZE changed from 10215 to 10217 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-tr: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-uk: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-uk: PKGSIZE changed from 13604 to 13606 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-uk: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ur: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ur: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-vi: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-vi: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-yo: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-yo: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-cn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-cn: PKGSIZE changed from 9479 to 9481 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-cn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-hk: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-hk: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-tw: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-tw: PKGSIZE changed from 8846 to 8848 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-tw: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zu: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zu: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-ptest: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-ptest: FILELIST: added "/usr/lib/libpam/ptest/tests/tst-pam_modutil_ingroup"
packages/x86-64-v3-poky-linux/libpam/libpam-ptest: PKGSIZE changed from 274195 to 288787 (+5%)
packages/x86-64-v3-poky-linux/libpam/libpam-ptest: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-runtime: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-runtime: PKGSIZE changed from 149709 to 149757 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-runtime: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-src: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-src: FILELIST: directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_rootok -> /usr/src/debug/libpam/1.7.4/modules/pam_rootok, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_setquota -> /usr/src/debug/libpam/1.7.4/modules/pam_setquota, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_keyinit -> /usr/src/debug/libpam/1.7.4/modules/pam_keyinit, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_filter -> /usr/src/debug/libpam/1.7.4/modules/pam_filter, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_faillock -> /usr/src/debug/libpam/1.7.4/modules/pam_faillock, directory renamed /usr/src/debug/libpam/1.7.3/libpamc/include/security -> /usr/src/debug/libpam/1.7.4/libpamc/include/security, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_unix -> /usr/src/debug/libpam/1.7.4/modules/pam_unix, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_usertype -> /usr/src/debug/libpam/1.7.4/modules/pam
 _usertype, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_deny -> /usr/src/debug/libpam/1.7.4/modules/pam_deny, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_umask -> /usr/src/debug/libpam/1.7.4/modules/pam_umask, directory renamed /usr/src/debug/libpam/1.7.3/libpamc -> /usr/src/debug/libpam/1.7.4/libpamc, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_access -> /usr/src/debug/libpam/1.7.4/modules/pam_access, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_stress -> /usr/src/debug/libpam/1.7.4/modules/pam_stress, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_limits -> /usr/src/debug/libpam/1.7.4/modules/pam_limits, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_nologin -> /usr/src/debug/libpam/1.7.4/modules/pam_nologin, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_securetty -> /usr/src/debug/libpam/1.7.4/modules/pam_securetty, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_shells -> /usr/src/d
 ebug/libpam/1.7.4/modules/pam_shells, directory renamed /usr/src/debug/libpam/1.7.3/libpam -> /usr/src/debug/libpam/1.7.4/libpam, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_namespace -> /usr/src/debug/libpam/1.7.4/modules/pam_namespace, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_xauth -> /usr/src/debug/libpam/1.7.4/modules/pam_xauth, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_localuser -> /usr/src/debug/libpam/1.7.4/modules/pam_localuser, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_env -> /usr/src/debug/libpam/1.7.4/modules/pam_env, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_rhosts -> /usr/src/debug/libpam/1.7.4/modules/pam_rhosts, directory renamed /usr/src/debug/libpam/1.7.3/libpam_misc -> /usr/src/debug/libpam/1.7.4/libpam_misc, directory renamed /usr/src/debug/libpam/1.7.3/libpam_internal -> /usr/src/debug/libpam/1.7.4/libpam_internal, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_wheel -> /usr
 /src/debug/libpam/1.7.4/modules/pam_wheel, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_mail -> /usr/src/debug/libpam/1.7.4/modules/pam_mail, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_time -> /usr/src/debug/libpam/1.7.4/modules/pam_time, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_exec -> /usr/src/debug/libpam/1.7.4/modules/pam_exec, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_filter/upperLOWER -> /usr/src/debug/libpam/1.7.4/modules/pam_filter/upperLOWER, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_canonicalize_user -> /usr/src/debug/libpam/1.7.4/modules/pam_canonicalize_user, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_faildelay -> /usr/src/debug/libpam/1.7.4/modules/pam_faildelay, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_listfile -> /usr/src/debug/libpam/1.7.4/modules/pam_listfile, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_succeed_if -> /usr/src/debug/libpam/1.7.4/
 modules/pam_succeed_if, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_warn -> /usr/src/debug/libpam/1.7.4/modules/pam_warn, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_group -> /usr/src/debug/libpam/1.7.4/modules/pam_group, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_timestamp -> /usr/src/debug/libpam/1.7.4/modules/pam_timestamp, directory renamed /usr/src/debug/libpam/1.7.3/libpam/include/security -> /usr/src/debug/libpam/1.7.4/libpam/include/security, directory renamed /usr/src/debug/libpam/1.7.3/libpam_internal/include -> /usr/src/debug/libpam/1.7.4/libpam_internal/include, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_mkhomedir -> /usr/src/debug/libpam/1.7.4/modules/pam_mkhomedir, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_debug -> /usr/src/debug/libpam/1.7.4/modules/pam_debug, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_ftp -> /usr/src/debug/libpam/1.7.4/modules/pam_ftp, directory renamed /usr/src/
 debug/libpam/1.7.3/modules/pam_issue -> /usr/src/debug/libpam/1.7.4/modules/pam_issue, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_motd -> /usr/src/debug/libpam/1.7.4/modules/pam_motd, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_loginuid -> /usr/src/debug/libpam/1.7.4/modules/pam_loginuid, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_permit -> /usr/src/debug/libpam/1.7.4/modules/pam_permit, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_echo -> /usr/src/debug/libpam/1.7.4/modules/pam_echo, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_pwhistory -> /usr/src/debug/libpam/1.7.4/modules/pam_pwhistory, directory renamed /usr/src/debug/libpam/1.7.3/libpam/include -> /usr/src/debug/libpam/1.7.4/libpam/include, directory renamed /usr/src/debug/libpam/1.7.3/libpam_misc/include/security -> /usr/src/debug/libpam/1.7.4/libpam_misc/include/security, removed "/usr/src/debug/libpam/1.7.3/tests/tst-pam_chauthtok.c /usr/src/debug/libpam
 /1.7.3/tests/tst-pam_getenvlist.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_close_session.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_mkargv.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_get_item.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_set_item.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_start_confdir.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_get_user.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_authenticate.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_setcred.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_start.c /usr/src/debug/libpam/1.7.3/tests/tst-dlopen.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_open_session.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_acct_mgmt.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_get_data.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_set_data.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_get_authtok.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_end.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_fail_delay.c", added "/usr/src/debug/libpam/1.7.4/tests/tst-pam_chau
 thtok.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_getenvlist.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_close_session.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_mkargv.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_get_item.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_set_item.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_start_confdir.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_get_user.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_authenticate.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_setcred.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_start.c /usr/src/debug/libpam/1.7.4/tests/tst-dlopen.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_open_session.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_acct_mgmt.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_get_data.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_set_data.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_get_authtok.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_end.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_modutil_ingroup.c /usr/src/debug/libpam
 /1.7.4/tests/tst-pam_fail_delay.c"
packages/x86-64-v3-poky-linux/libpam/libpam-src: PKGSIZE changed from 1067204 to 1079809 (+1%)
packages/x86-64-v3-poky-linux/libpam/libpam-src: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-staticdev: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-staticdev: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-xtests: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-xtests: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-filter-upperlower: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-filter-upperlower: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-access: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-access: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-canonicalize-user: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-canonicalize-user: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-debug: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-debug: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-deny: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-deny: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-echo: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-echo: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-env: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-env: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-exec: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-exec: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-faildelay: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-faildelay: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-faillock: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-faillock: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-filter: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-filter: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-ftp: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-ftp: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-group: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-group: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-issue: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-issue: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-keyinit: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-keyinit: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-limits: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-limits: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-listfile: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-listfile: PKGSIZE changed from 14224 to 18320 (+29%)
packages/x86-64-v3-poky-linux/libpam/pam-plugin-listfile: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-localuser: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-localuser: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-loginuid: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-loginuid: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-mail: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-mail: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-mkhomedir: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-mkhomedir: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-motd: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-motd: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-namespace: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-namespace: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-nologin: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-nologin: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-permit: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-permit: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-pwhistory: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-pwhistory: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-rhosts: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-rhosts: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-rootok: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-rootok: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-securetty: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-securetty: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-setquota: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-setquota: PKGSIZE changed from 14224 to 18320 (+29%)
packages/x86-64-v3-poky-linux/libpam/pam-plugin-setquota: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-shells: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-shells: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-stress: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-stress: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-succeed-if: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-succeed-if: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-time: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-time: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-timestamp: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-timestamp: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-umask: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-umask: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-unix: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-unix: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-usertype: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-usertype: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-warn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-warn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-wheel: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-wheel: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-xauth: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-xauth: PKGV changed from 1.7.3 [default] to 1.7.4 [default]

--===============3896395536940366497==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libpam/libpam-locale-lv: PKGSIZE changed from 527 to 10808 (+1951%)
packages/x86-64-v3-poky-linux/libpam/libpam-ptest: FILELIST: added "/usr/lib/libpam/ptest/tests/tst-pam_modutil_ingroup"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-listfile: PKGSIZE changed from 14224 to 18320 (+29%)
packages/x86-64-v3-poky-linux/libpam/pam-plugin-setquota: PKGSIZE changed from 14224 to 18320 (+29%)

--===============3896395536940366497==--
