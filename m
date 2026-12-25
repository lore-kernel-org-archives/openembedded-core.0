Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.22413.1798176962075520444
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 21:36:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=lCXEXs/I;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=QKCqTle4;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2abb2ff60-45bdd908-d2b1-46fc-89a4-1a4f3b18d283-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798176964;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=gZsifj4odMstK4KD2A++IaUMaBrMNemUfGvaeQDSMAo=;
	b=lCXEXs/Ir4WVaZAMjVm2TNG2TAc9a6RXLmHH0JYwLIHQeLb0ZRYneU+DM+YMI5WV
	xRnRaxiZ99MwrdnN8SFo35FSDen42eBm7vbc3n7DgD4a8FixL3+l2Kl/K3IerHufOBa
	X5jsygcFZY2wFTbdfy+eESUa3rwtvrrBFHNCIBF0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798176964;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=gZsifj4odMstK4KD2A++IaUMaBrMNemUfGvaeQDSMAo=;
	b=QKCqTle4Oo1xIaehlkFHWnyMg+ix9PTfwcoL69bNVwc6XsFfUwxcDzhbSrydE7qX
	ZzBW0+3xA1vk8tdwGgmlmZ4kk0bhLcIzl2RFfFTMkyU962bnsDyZqzAWtQBrUKM4LEf
	FXrdakBP7xJAr/b+qEiQWEPY5gq1D8pnnXdddISc=
Content-Type: multipart/mixed; boundary="===============2666677288337380963=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-rpds-py: upgrading to 2026.12.2 SUCCEEDED
Message-ID: <010101a2abb2ff60-45bdd908-d2b1-46fc-89a4-1a4f3b18d283-000000@us-west-2.amazonses.com>
Date: Fri, 25 Dec 2026 05:36:04 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.25-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 05:36:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253669

--===============2666677288337380963==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-rpds-py* to *2026.12.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-rpds-py-upgrade-2026.9.1-2026.12.2.patch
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
From 4d1e26f90b19192c8c964abab27208db1196ae3a Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 25 Dec 2026 05:24:28 +0000
Subject: [PATCH] python3-rpds-py: upgrade 2026.9.1 -> 2026.12.2

---
 .../python/python3-rpds-py-crates.inc         | 24 +++++++++----------
 ...26.9.1.bb => python3-rpds-py_2026.12.2.bb} |  2 +-
 2 files changed, 13 insertions(+), 13 deletions(-)
 rename meta/recipes-devtools/python/{python3-rpds-py_2026.9.1.bb => python3-rpds-py_2026.12.2.bb} (84%)

diff --git a/meta/recipes-devtools/python/python3-rpds-py-crates.inc b/meta/recipes-devtools/python/python3-rpds-py-crates.inc
index a5ec5a993a..330afed16a 100644
--- a/meta/recipes-devtools/python/python3-rpds-py-crates.inc
+++ b/meta/recipes-devtools/python/python3-rpds-py-crates.inc
@@ -8,15 +8,15 @@ SRC_URI += " \
     crate://crates.io/once_cell/1.21.3 \
     crate://crates.io/portable-atomic/1.11.1 \
     crate://crates.io/proc-macro2/1.0.103 \
-    crate://crates.io/pyo3/0.29.3 \
-    crate://crates.io/pyo3-build-config/0.29.3 \
-    crate://crates.io/pyo3-ffi/0.29.3 \
-    crate://crates.io/pyo3-macros/0.29.3 \
-    crate://crates.io/pyo3-macros-backend/0.29.3 \
+    crate://crates.io/pyo3/0.30.1 \
+    crate://crates.io/pyo3-build-config/0.30.1 \
+    crate://crates.io/pyo3-ffi/0.30.1 \
+    crate://crates.io/pyo3-macros/0.30.1 \
+    crate://crates.io/pyo3-macros-backend/0.30.1 \
     crate://crates.io/quote/1.0.42 \
     crate://crates.io/rpds/1.2.1 \
     crate://crates.io/smallvec/1.15.1 \
-    crate://crates.io/syn/2.0.111 \
+    crate://crates.io/syn/3.0.9 \
     crate://crates.io/target-lexicon/0.13.3 \
     crate://crates.io/triomphe/0.1.16 \
     crate://crates.io/unicode-ident/1.0.22 \
@@ -28,15 +28,15 @@ SRC_URI[libc-0.2.177.sha256sum] = "2874a2af47a2325c2001a6e6fad9b16a53b802102b528
 SRC_URI[once_cell-1.21.3.sha256sum] = "42f5e15c9953c5e4ccceeb2e7382a716482c34515315f7b03532b8b4e8393d2d"
 SRC_URI[portable-atomic-1.11.1.sha256sum] = "f84267b20a16ea918e43c6a88433c2d54fa145c92a811b5b047ccbe153674483"
 SRC_URI[proc-macro2-1.0.103.sha256sum] = "5ee95bc4ef87b8d5ba32e8b7714ccc834865276eab0aed5c9958d00ec45f49e8"
-SRC_URI[pyo3-0.29.3.sha256sum] = "700d18fa267b73b9b521fd7e13580e2f446916f176cacee1ab63fcc8191f1655"
-SRC_URI[pyo3-build-config-0.29.3.sha256sum] = "7b3fc0c4d08f6bb10e71fe39dfb9e2f59c6eb6854e22ec8092f50c69a4499adb"
-SRC_URI[pyo3-ffi-0.29.3.sha256sum] = "dfc0b8e19df29aad7086cf977bb0c2a2f143e30567eb113e9cf72b62ca698330"
-SRC_URI[pyo3-macros-0.29.3.sha256sum] = "6100e8a4b5eba53afaa5ed078364851a0b2499c553a44c31026b929049b49dc6"
-SRC_URI[pyo3-macros-backend-0.29.3.sha256sum] = "6143877a16e82b5a727b7127ff4cd86858a24a28d745d72f43e6f227c7b1bdb3"
+SRC_URI[pyo3-0.30.1.sha256sum] = "229ca13b8a15bb0d1487b81ab975bfcd97513416499a8312011b6036e42e0de4"
+SRC_URI[pyo3-build-config-0.30.1.sha256sum] = "70130e2b6dd1ee589a8788026a429561ca5c40fa7a2fa7914c2282eddae24700"
+SRC_URI[pyo3-ffi-0.30.1.sha256sum] = "5e7ff73c555c286d212d4ce7e5fbda845a973c4f61bd5f160f5f2c3c2a04d1c4"
+SRC_URI[pyo3-macros-0.30.1.sha256sum] = "c46d2e5862c7bb8207e3b639f713dda3c499933444784154c11d013c5a691b60"
+SRC_URI[pyo3-macros-backend-0.30.1.sha256sum] = "38b89f066f2ae72a2aef52d1537ca2fcd104440ebfadee06e97aa90738a25b9b"
 SRC_URI[quote-1.0.42.sha256sum] = "a338cc41d27e6cc6dce6cefc13a0729dfbb81c262b1f519331575dd80ef3067f"
 SRC_URI[rpds-1.2.1.sha256sum] = "e025feb26210bc196b908e72deb063b1b4000754304341cbc168a1e72c857ebc"
 SRC_URI[smallvec-1.15.1.sha256sum] = "67b1b7a3b5fe4f1376887184045fcf45c69e92af734b7aaddc05fb777b6fbd03"
-SRC_URI[syn-2.0.111.sha256sum] = "390cc9a294ab71bdb1aa2e99d13be9c753cd2d7bd6560c77118597410c4d2e87"
+SRC_URI[syn-3.0.9.sha256sum] = "d78c8dee4c7bf0e14673097256fed6142ce9d3b85a408189d07482442145823b"
 SRC_URI[target-lexicon-0.13.3.sha256sum] = "df7f62577c25e07834649fc3b39fafdc597c0a3527dc1c60129201ccfcbaa50c"
 SRC_URI[triomphe-0.1.16.sha256sum] = "b40688ea6389c8171614b25491f71d4a27946e0c7ce2da1c6de27e25abf1a0ae"
 SRC_URI[unicode-ident-1.0.22.sha256sum] = "9312f7c4f6ff9069b165498234ce8be658059c6728633667c526e27dc2cf1df5"
diff --git a/meta/recipes-devtools/python/python3-rpds-py_2026.9.1.bb b/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb
similarity index 84%
rename from meta/recipes-devtools/python/python3-rpds-py_2026.9.1.bb
rename to meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb
index d896e28042..1ee9800a7a 100644
--- a/meta/recipes-devtools/python/python3-rpds-py_2026.9.1.bb
+++ b/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://pypi.org/project/rpds-py/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=7767fa537c4596c54141f32882c4a984"
 
-SRC_URI[sha256sum] = "4793ef7f78268b124b73fa933440f01d258bbae01de9fa53e9080c9ab0425a12"
+SRC_URI[sha256sum] = "25ef24f80492d603a231817ccbbb31c89807cc871b4cc092f326eb16d2682f81"
 
 require ${BPN}-crates.inc
 
-- 
2.47.1


--===============2666677288337380963==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-rpds-py: PKGV changed from 2026.9.1 [default] to 2026.12.2 [default]
packages/x86-64-v3-poky-linux/python3-rpds-py: PV changed from "2026.9.1" to "2026.12.2"
packages/x86-64-v3-poky-linux/python3-rpds-py: SRC_URI changed from "https://files.pythonhosted.org/packages/source/r/rpds_py/rpds_py-2026.9.1.tar.gz crate://crates.io/archery/1.2.3 crate://crates.io/heck/0.5.0 crate://crates.io/libc/0.2.177 crate://crates.io/once_cell/1.21.3 crate://crates.io/portable-atomic/1.11.1 crate://crates.io/proc-macro2/1.0.103 crate://crates.io/pyo3/0.29.3 crate://crates.io/pyo3-build-config/0.29.3 crate://crates.io/pyo3-ffi/0.29.3 crate://crates.io/pyo3-macros/0.29.3 crate://crates.io/pyo3-macros-backend/0.29.3 crate://crates.io/quote/1.0.42 crate://crates.io/rpds/1.2.1 crate://crates.io/smallvec/1.15.1 crate://crates.io/syn/2.0.111 crate://crates.io/target-lexicon/0.13.3 crate://crates.io/triomphe/0.1.16 crate://crates.io/unicode-ident/1.0.22" to "https://files.pythonhosted.org/packages/source/r/rpds_py/rpds_py-2026.12.2.tar.gz crate://crates.io/archery/1.2.3 crate://crates.io/heck/0.5.0 crate://crates.io/libc/0.2.177 crate://crates.io/once_cell/1.21.3 cr
 ate://crates.io/portable-atomic/1.11.1 crate://crates.io/proc-macro2/1.0.103 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.42 crate://crates.io/rpds/1.2.1 crate://crates.io/smallvec/1.15.1 crate://crates.io/syn/3.0.9 crate://crates.io/target-lexicon/0.13.3 crate://crates.io/triomphe/0.1.16 crate://crates.io/unicode-ident/1.0.22"
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-dbg: PKGSIZE changed from 346216 to 338616 (-2%)
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-dbg: PKGV changed from 2026.9.1 [default] to 2026.12.2 [default]
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-dbg: PV changed from "2026.9.1" to "2026.12.2"
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-dev: PKGV changed from 2026.9.1 [default] to 2026.12.2 [default]
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-dev: PV changed from "2026.9.1" to "2026.12.2"
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-doc: PKGV changed from 2026.9.1 [default] to 2026.12.2 [default]
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-doc: PV changed from "2026.9.1" to "2026.12.2"
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-locale: PKGV changed from 2026.9.1 [default] to 2026.12.2 [default]
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-locale: PV changed from "2026.9.1" to "2026.12.2"
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-ptest: PKGSIZE changed from 33645 to 61477 (+83%)
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-ptest: PKGV changed from 2026.9.1 [default] to 2026.12.2 [default]
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-ptest: PV changed from "2026.9.1" to "2026.12.2"
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-src: PKGV changed from 2026.9.1 [default] to 2026.12.2 [default]
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-src: PV changed from "2026.9.1" to "2026.12.2"
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-staticdev: PKGV changed from 2026.9.1 [default] to 2026.12.2 [default]
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-staticdev: PV changed from "2026.9.1" to "2026.12.2"
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py: PKGSIZE changed from 727715 to 727647 (-0%)
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py: PKGV changed from 2026.9.1 [default] to 2026.12.2 [default]
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py: FILELIST: directory renamed /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info -> /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info, directory renamed /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py: PV changed from "2026.9.1" to "2026.12.2"
Changes to packages/x86-64-v3-poky-linux/python3-rpds-py (sysroot):
  /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info was added
  /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info/licenses/LICENSE was added
  /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info was removed
  /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info/licenses/LICENSE was removed
  /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info/WHEEL was removed

--===============2666677288337380963==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2017 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-00b36e102d514310d68014d222f88ea3ada27988"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:00b36e102d514310d68014d222f88ea3ada27988"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 643 Local 600 Mirrors 0 Missed 43 Current 349 (93% match, 95% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 355 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 356 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_package_qa_setscene)
NOTE: Running setscene task 384 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 387 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 397 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_qa_setscene)
NOTE: Running setscene task 408 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 413 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 416 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 418 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_qa_setscene)
NOTE: Running setscene task 430 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_create_spdx_setscene)
NOTE: Running setscene task 443 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 444 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 445 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 446 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 447 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 453 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_populate_lic_setscene)
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_qa_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_populate_lic_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe python3-3.15.3-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 456 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_rpm_setscene)
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 475 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_package_qa_setscene)
NOTE: Running setscene task 477 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 479 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_spdx_setscene)
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_package_write_deb_setscene: Succeeded
NOTE: Running setscene task 484 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.1.bb:do_create_spdx_setscene)
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: Running setscene task 488 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 495 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 503 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_recipe_qa_setscene)
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: Running setscene task 505 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 506 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 507 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.3-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 508 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pygments_2.21.0.bb:do_packagedata_setscene)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_populate_lic_setscene: Succeeded
NOTE: Running setscene task 509 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-colorama_0.4.6.bb:do_packagedata_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libstd-rs-1.100.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-packaging-26.4-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-pygments-2.21.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-colorama-0.4.6-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 511 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_packagedata_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: Running setscene task 512 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_packagedata_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pytest-9.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 515 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.5.bb:do_create_spdx_setscene)
NOTE: Running setscene task 516 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 517 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 519 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_packagedata_setscene)
NOTE: recipe libstd-rs-1.100.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 520 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-3.15.3-r0: task do_package_write_deb_setscene: Succeeded
NOTE: Running setscene task 521 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_create_spdx_setscene)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 522 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.1.bb:do_packagedata_setscene)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 523 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_create_spdx_setscene)
NOTE: Running setscene task 524 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-packaging-26.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 525 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.1.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-pygments-2.21.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 526 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_package_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_packagedata_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe python3-colorama-0.4.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe shadow-4.20.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe libstd-rs-1.100.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libcxx-23.1.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libstd-rs-1.100.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libstd-rs-1.100.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe shadow-4.20.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-pytest-9.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-pytest-9.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libcxx-23.1.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libstd-rs-1.100.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 527 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_package_setscene)
NOTE: Running setscene task 528 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 529 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_packagedata_setscene)
NOTE: Running setscene task 531 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 532 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_package_setscene)
NOTE: Running setscene task 533 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 534 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_packagedata_setscene)
NOTE: Running setscene task 535 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 536 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.5.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 537 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 539 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-locales_git.bb:do_packagedata_setscene)
NOTE: recipe libstd-rs-1.100.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 540 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-3.15.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 542 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 543 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcxx-23.1.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libcxx-23.1.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 544 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 546 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_create_spdx_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe shadow-4.20.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 547 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 548 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 553 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 554 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe compiler-rt-23.1.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 556 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 557 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 558 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: Running setscene task 559 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 563 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe compiler-rt-23.1.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 567 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 568 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 569 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 571 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 573 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_spdx_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 576 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 580 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libstd-rs-1.100.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 581 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 582 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 584 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 586 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe python3-3.15.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 588 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_package_setscene: Started
NOTE: recipe python3-packaging-26.4-r0: task do_package_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 590 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.5.bb:do_packagedata_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_package_setscene: Started
NOTE: Running setscene task 592 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 593 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 594 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_recipe_qa_setscene)
NOTE: recipe libcxx-23.1.8-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 596 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 597 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 603 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 604 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.5-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 607 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe python3-pytest-9.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe compiler-rt-23.1.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcxx-23.1.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 608 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 611 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_populate_sysroot_setscene)
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 613 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_packagedata_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 620 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 623 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 624 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-pytest-9.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 626 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe compiler-rt-23.1.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 631 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 632 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 638 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.1.bb:do_recipe_qa_setscene)
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 644 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_packagedata_setscene)
NOTE: recipe libcxx-23.1.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 645 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_package_setscene: Succeeded
NOTE: recipe shadow-4.20.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 648 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 649 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libstd-rs-1.100.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe compiler-rt-23.1.8-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 650 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_package_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 660 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 663 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-packaging-26.4-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 664 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 670 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 672 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 673 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 676 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_packagedata_setscene)
NOTE: recipe libstd-rs-1.100.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 677 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 678 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_populate_sysroot_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 679 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: recipe compiler-rt-23.1.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 681 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_packagedata_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 684 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_packagedata_setscene)
NOTE: recipe python3-packaging-26.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 687 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_packagedata_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 688 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 689 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.3-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe python3-3.15.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 694 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_packagedata_setscene)
NOTE: Running setscene task 697 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-legacy-error.bb:do_packagedata_setscene)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe python3-packaging-26.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 699 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 700 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 703 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 704 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libcxx-23.1.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 706 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_recipe_qa_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 707 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_populate_sysroot_setscene)
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 710 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_packagedata_setscene)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-packaging-26.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 712 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/curl/curl_8.24.0.bb:do_packagedata_setscene)
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libcxx-23.1.8-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 713 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe compiler-rt-23.1.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 715 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_packagedata_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 716 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-packaging-26.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Started
NOTE: recipe libcxx-23.1.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 740 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 749 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: Running setscene task 750 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 751 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 752 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 753 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 754 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_packagedata_setscene)
NOTE: recipe curl-8.24.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 755 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 756 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe compiler-rt-23.1.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 757 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 761 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe curl-8.24.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 763 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 764 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 765 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe compiler-rt-23.1.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 767 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 771 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 772 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_packagedata_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 775 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 777 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 778 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 781 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe compiler-rt-23.1.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 783 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 787 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 791 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 799 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_packagedata_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 800 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 803 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 804 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 805 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 806 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_populate_sysroot_setscene)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 807 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 810 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 811 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 813 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpsl/libpsl_0.23.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 818 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 831 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-3.15.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 833 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 839 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 840 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 841 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_packagedata_setscene)
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 842 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 843 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 847 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: Running setscene task 851 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 852 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 854 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 855 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 859 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 861 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 862 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libseccomp-2.6.2-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 863 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 870 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 875 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libidn/libidn2_2.3.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 880 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 884 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 885 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libseccomp-2.6.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 890 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 896 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 897 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 898 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 899 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 900 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 903 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 622 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_recipe_qa)
NOTE: Running task 645 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_fetch)
NOTE: Running task 646 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_fetch)
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 911 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libunistring/libunistring_1.5.bb:do_packagedata_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 723 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_fetch)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 731 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 778 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_fetch)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_fetch: Started
NOTE: recipe python3-packaging-26.4-r0: task do_fetch: Started
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_recipe_qa: Started
NOTE: Running task 849 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_fetch: Succeeded
NOTE: recipe python3-packaging-26.4-r0: task do_fetch: Succeeded
NOTE: Running task 882 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_unpack)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: Running task 900 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_unpack)
NOTE: Running task 914 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_create_recipe_spdx)
NOTE: Running task 917 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_create_recipe_spdx)
NOTE: Running task 918 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_create_recipe_spdx)
NOTE: Running task 920 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_create_recipe_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running task 921 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_fetch: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_fetch: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_fetch: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_fetch: Started
NOTE: Running task 922 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_unpack)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_fetch: Succeeded
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 923 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_unpack)
NOTE: Running setscene task 932 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 934 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_unpack: Started
NOTE: recipe python3-packaging-26.4-r0: task do_unpack: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_unpack: Succeeded
NOTE: recipe python3-packaging-26.4-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-packaging-26.4-r0: task do_unpack: Succeeded
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_fetch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running task 935 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_unpack)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_unpack: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_unpack: Succeeded
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_recipe_qa: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 936 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_fetch)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_unpack: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_unpack: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_unpack: Succeeded
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_fetch: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 942 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_fetch: Succeeded
NOTE: Running task 937 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_unpack)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-packaging-26.4-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_unpack: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_unpack: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 944 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: Running setscene task 945 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 947 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_unpack: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 949 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 950 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 951 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 953 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 954 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 959 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 962 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 963 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 966 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 970 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 972 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 979 of 992 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1809 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_patch)
NOTE: Running task 1834 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_patch)
NOTE: Running task 1835 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_patch)
NOTE: Running task 1848 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1885 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1886 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1900 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_patch)
NOTE: Running task 1907 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: Running task 1969 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1977 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1992 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_patch)
NOTE: Running task 2076 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_patch: Started
NOTE: Running task 2092 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_patch)
NOTE: recipe python3-packaging-26.4-r0: task do_patch: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-packaging-26.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2214 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_patch: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_patch: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_patch: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_patch: Succeeded
NOTE: recipe python3-packaging-26.4-r0: task do_patch: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_patch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2311 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_deploy_source_date_epoch)
NOTE: Running task 2312 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_rust_gen_targets)
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: Running task 2315 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_patch: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_patch: Succeeded
NOTE: Running task 2317 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_rust_gen_targets)
NOTE: Running task 2318 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_deploy_source_date_epoch)
NOTE: recipe python3-pretend-1.0.9-r0: task do_patch: Succeeded
NOTE: Running task 2319 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_check_backend)
NOTE: Running task 2320 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_deploy_source_date_epoch)
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_rust_gen_targets: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_rust_gen_targets: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_check_backend: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_rust_gen_targets: Started
NOTE: Running task 2321 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe python3-pretend-1.0.9-r0: task do_check_backend: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_rust_gen_targets: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: Running task 2322 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-packaging-26.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_deploy_source_date_epoch unihash changed to dd3e787a23cdcaffe020ec1f6bce3f1dfb18f92b0ac329534034b69f6e3187f6
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: Setscene tasks completed
NOTE: Running task 2323 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_configure)
NOTE: Running task 2324 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_configure)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2325 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_configure)
NOTE: recipe python3-pretend-1.0.9-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_configure: Started
NOTE: recipe python3-packaging-26.4-r0: task do_configure: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_deploy_source_date_epoch unihash changed to 3b649f485624df111cb2b1c6ec2abe3b7bca98292d7fb0f1fc7e17f05cc801f1
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_configure: Started
NOTE: Setscene tasks completed
NOTE: Running task 2326 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_configure)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_configure: Succeeded
NOTE: recipe python3-packaging-26.4-r0: task do_configure: Succeeded
NOTE: Running task 2327 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_configure_ptest_base)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_configure: Succeeded
NOTE: Running task 2328 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_configure_ptest_base)
NOTE: recipe python3-pretend-1.0.9-r0: task do_configure: Started
NOTE: Running task 2329 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_compile)
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_configure_ptest_base: Started
NOTE: Running task 2330 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe python3-packaging-26.4-r0: task do_configure_ptest_base: Started
NOTE: Running task 2331 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: Running task 2332 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_rust_create_wrappers)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_compile: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2333 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_rust_create_wrappers)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2334 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_compile)
NOTE: recipe python3-packaging-26.4-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2335 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_compile)
NOTE: Running task 2336 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_compile)
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_rust_create_wrappers: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_compile: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_rust_create_wrappers: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_compile: Started
NOTE: recipe python3-packaging-26.4-r0: task do_compile: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_rust_create_wrappers: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_rust_create_wrappers: Succeeded
NOTE: Running task 2337 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_configure)
NOTE: Running task 2338 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_configure)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_configure: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_configure: Started
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: Setscene tasks completed
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_configure: Succeeded
NOTE: Running task 2344 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_configure_ptest_base)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_configure: Succeeded
NOTE: Running task 2345 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_configure_ptest_base)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_configure_ptest_base: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_configure_ptest_base: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2346 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_compile)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2347 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_compile)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_compile: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_compile: Started
NOTE: recipe python3-packaging-26.4-r0: task do_compile: Succeeded
NOTE: Running task 2348 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_compile_ptest_base)
NOTE: recipe python3-packaging-26.4-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-packaging-26.4-r0: task do_compile_ptest_base: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_compile: Succeeded
NOTE: Running task 2349 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_install)
NOTE: Running task 2350 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_install)
NOTE: recipe python3-packaging-26.4-r0: task do_install: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_install: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_install: Succeeded
NOTE: Running task 2351 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_package)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_compile: Succeeded
NOTE: Running task 2352 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_install)
NOTE: recipe python3-packaging-26.4-r0: task do_install: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_compile: Succeeded
NOTE: Running task 2353 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_install_ptest_base)
NOTE: recipe python3-pretend-1.0.9-r0: task do_package: Started
NOTE: Running task 2354 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_compile_ptest_base)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_install: Started
NOTE: recipe python3-packaging-26.4-r0: task do_install_ptest_base: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2355 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_install)
NOTE: recipe python3-packaging-26.4-r0: task do_install_ptest_base: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: Running task 2358 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_populate_sysroot)
NOTE: Running task 2359 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_install: Started
NOTE: recipe python3-packaging-26.4-r0: task do_populate_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_install: Succeeded
NOTE: Running task 2362 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_populate_sysroot)
NOTE: Running task 2363 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_package_write_ipk)
NOTE: Running task 2364 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_package_write_deb)
NOTE: Running task 2365 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_package_write_rpm)
NOTE: Running task 2366 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_package_qa)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_populate_sysroot: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_package_write_ipk: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_package_write_deb: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_package_write_rpm: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_package_qa: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to ff2f3a31469fe7e3dfb263cf1242c09603fc78e7fc47e09b8bfcc03a7455ecb7
NOTE: Setscene tasks completed
NOTE: Running task 2369 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_install: Succeeded
NOTE: Running task 2378 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_install_ptest_base)
NOTE: recipe python3-packaging-26.4-r0: task do_populate_sysroot: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: Running task 2379 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_create_spdx)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_install_ptest_base: Started
NOTE: recipe python3-packaging-26.4-r0: task do_create_spdx: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_populate_sysroot: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2380 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_create_spdx)
NOTE: Running task 2383 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_populate_sysroot)
NOTE: Running task 2388 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_package_write_ipk)
NOTE: Running task 2389 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_package_write_deb)
NOTE: Running task 2390 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_package_write_rpm)
NOTE: Running task 2391 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_package_qa)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_create_spdx: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_populate_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_package_write_ipk: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_package_write_ipk: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_package_write_deb: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_package_write_rpm: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_package_qa: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_package_write_deb: Succeeded
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_package_qa: Succeeded
NOTE: recipe python3-packaging-26.4-r0: task do_create_spdx: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_package: Succeeded
NOTE: Running task 2393 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_packagedata)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_create_spdx: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_packagedata: Started
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_package_write_rpm: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2394 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_create_spdx)
NOTE: recipe python3-pluggy-1.7.0-r0: task do_create_spdx: Started
NOTE: recipe python3-pluggy-1.7.0-r0: task do_package_write_ipk: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_package_write_deb: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_packagedata unihash changed to 7689fb72a7bc2351fed24a5b973db6e18e940b333c7ec8dba65ebb74eae30eec
NOTE: recipe python3-pluggy-1.7.0-r0: task do_create_spdx: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe python3-pluggy-1.7.0-r0: task do_package_qa: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_package_write_rpm: Succeeded
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_compile: Succeeded
NOTE: Running task 2395 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_compile_ptest_base)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2396 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_install)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_install: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_install: Succeeded
NOTE: Running task 2397 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_install_ptest_base)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_install_ptest_base: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2398 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_package)
NOTE: Running task 2399 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_populate_sysroot)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_populate_sysroot: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_package: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_populate_sysroot: Succeeded
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_package: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_compile: Succeeded
NOTE: Running task 2400 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_compile_ptest_base)
NOTE: Running task 2401 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_packagedata)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_packagedata: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2402 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_install)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_install: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_packagedata: Succeeded
NOTE: Running task 2403 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_create_spdx)
NOTE: Running task 2404 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_package_write_ipk)
NOTE: Running task 2405 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_package_write_deb)
NOTE: Running task 2406 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_package_write_rpm)
NOTE: Running task 2407 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_package_qa)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_create_spdx: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_package_write_ipk: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_package_write_deb: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_package_write_rpm: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_package_qa: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_create_spdx: Succeeded
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_package_qa: Succeeded
NOTE: Running task 2408 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb:do_create_package_spdx)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_install: Succeeded
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_package_write_ipk: Succeeded
NOTE: Running task 2409 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_install_ptest_base)
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_create_package_spdx: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_package_write_rpm: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_install_ptest_base: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_package_write_deb: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2410 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_package)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_package: Started
NOTE: recipe python3-rpds-py-2026.12.2-r0: task do_create_package_spdx: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_package: Succeeded
NOTE: Running task 2411 of 2416 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_packagedata)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_packagedata: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_packagedata: Failed
NOTE: Tasks Summary: Attempted 2411 tasks of which 2306 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261225052353.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261225052353.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/python3-hypothesis/6.170.33/temp/log.do_packagedata.2601324
Summary: There were 9 ERROR messages, returning a non-zero exit code.
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-src went backwards which would break package feeds (from 0:6.178.0-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-dbg went backwards which would break package feeds (from 0:6.178.0-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-ptest went backwards which would break package feeds (from 0:6.178.0-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-staticdev went backwards which would break package feeds (from 0:6.178.0-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-dev went backwards which would break package feeds (from 0:6.178.0-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-doc went backwards which would break package feeds (from 0:6.178.0-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-locale went backwards which would break package feeds (from 0:6.178.0-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis went backwards which would break package feeds (from 0:6.178.0-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/python3-hypothesis/6.170.33/temp/log.do_packagedata.2601324
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_packagedata) failed with exit code '1'

--===============2666677288337380963==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-rpds-py-upgrade-2026.9.1-2026.12.2.patch"

RnJvbSA0ZDFlMjZmOTBiMTkxOTJjOGM5NjRhYmFiMjcyMDhkYjExOTZhZTNhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMjUgRGVjIDIwMjYgMDU6MjQ6MjggKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXJwZHMtcHk6IHVwZ3JhZGUgMjAyNi45LjEgLT4gMjAyNi4xMi4yCgotLS0KIC4uLi9w
eXRob24vcHl0aG9uMy1ycGRzLXB5LWNyYXRlcy5pbmMgICAgICAgICB8IDI0ICsrKysrKysrKy0t
LS0tLS0tLS0KIC4uLjI2LjkuMS5iYiA9PiBweXRob24zLXJwZHMtcHlfMjAyNi4xMi4yLmJifSB8
ICAyICstCiAyIGZpbGVzIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKyksIDEzIGRlbGV0aW9ucygt
KQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtcnBkcy1weV8y
MDI2LjkuMS5iYiA9PiBweXRob24zLXJwZHMtcHlfMjAyNi4xMi4yLmJifSAoODQlKQoKZGlmZiAt
LWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1ycGRzLXB5LWNyYXRl
cy5pbmMgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcnBkcy1weS1jcmF0
ZXMuaW5jCmluZGV4IGE1ZWM1YTk5M2EuLjMzMGFmZWQxNmEgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1ycGRzLXB5LWNyYXRlcy5pbmMKKysrIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXJwZHMtcHktY3JhdGVzLmluYwpAQCAt
OCwxNSArOCwxNSBAQCBTUkNfVVJJICs9ICIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL29uY2Vf
Y2VsbC8xLjIxLjMgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3BvcnRhYmxlLWF0b21pYy8xLjEx
LjEgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Byb2MtbWFjcm8yLzEuMC4xMDMgXAotICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3B5bzMvMC4yOS4zIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8z
LWJ1aWxkLWNvbmZpZy8wLjI5LjMgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3B5bzMtZmZpLzAu
MjkuMyBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHlvMy1tYWNyb3MvMC4yOS4zIFwKLSAgICBj
cmF0ZTovL2NyYXRlcy5pby9weW8zLW1hY3Jvcy1iYWNrZW5kLzAuMjkuMyBcCisgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vcHlvMy8wLjMwLjEgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3B5bzMtYnVp
bGQtY29uZmlnLzAuMzAuMSBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHlvMy1mZmkvMC4zMC4x
IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLW1hY3Jvcy8wLjMwLjEgXAorICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3B5bzMtbWFjcm9zLWJhY2tlbmQvMC4zMC4xIFwKICAgICBjcmF0ZTovL2Ny
YXRlcy5pby9xdW90ZS8xLjAuNDIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3JwZHMvMS4yLjEg
XAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3NtYWxsdmVjLzEuMTUuMSBcCi0gICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vc3luLzIuMC4xMTEgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3N5bi8zLjAuOSBc
CiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGFyZ2V0LWxleGljb24vMC4xMy4zIFwKICAgICBjcmF0
ZTovL2NyYXRlcy5pby90cmlvbXBoZS8wLjEuMTYgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3Vu
aWNvZGUtaWRlbnQvMS4wLjIyIFwKQEAgLTI4LDE1ICsyOCwxNSBAQCBTUkNfVVJJW2xpYmMtMC4y
LjE3Ny5zaGEyNTZzdW1dID0gIjI4NzRhMmFmNDdhMjMyNWMyMDAxYTZlNmZhZDliMTZhNTNiODAy
MTAyYjUyOAogU1JDX1VSSVtvbmNlX2NlbGwtMS4yMS4zLnNoYTI1NnN1bV0gPSAiNDJmNWUxNWM5
OTUzYzVlNGNjY2VlYjJlNzM4MmE3MTY0ODJjMzQ1MTUzMTVmN2IwMzUzMmI4YjRlODM5M2QyZCIK
IFNSQ19VUklbcG9ydGFibGUtYXRvbWljLTEuMTEuMS5zaGEyNTZzdW1dID0gImY4NDI2N2IyMGEx
NmVhOTE4ZTQzYzZhODg0MzNjMmQ1NGZhMTQ1YzkyYTgxMWI1YjA0N2NjYmUxNTM2NzQ0ODMiCiBT
UkNfVVJJW3Byb2MtbWFjcm8yLTEuMC4xMDMuc2hhMjU2c3VtXSA9ICI1ZWU5NWJjNGVmODdiOGQ1
YmEzMmU4Yjc3MTRjY2M4MzQ4NjUyNzZlYWIwYWVkNWM5OTU4ZDAwZWM0NWY0OWU4IgotU1JDX1VS
SVtweW8zLTAuMjkuMy5zaGEyNTZzdW1dID0gIjcwMGQxOGZhMjY3YjczYjliNTIxZmQ3ZTEzNTgw
ZTJmNDQ2OTE2ZjE3NmNhY2VlMWFiNjNmY2M4MTkxZjE2NTUiCi1TUkNfVVJJW3B5bzMtYnVpbGQt
Y29uZmlnLTAuMjkuMy5zaGEyNTZzdW1dID0gIjdiM2ZjMGM0ZDA4ZjZiYjEwZTcxZmUzOWRmYjll
MmY1OWM2ZWI2ODU0ZTIyZWM4MDkyZjUwYzY5YTQ0OTlhZGIiCi1TUkNfVVJJW3B5bzMtZmZpLTAu
MjkuMy5zaGEyNTZzdW1dID0gImRmYzBiOGUxOWRmMjlhYWQ3MDg2Y2Y5NzdiYjBjMmEyZjE0M2Uz
MDU2N2ViMTEzZTljZjcyYjYyY2E2OTgzMzAiCi1TUkNfVVJJW3B5bzMtbWFjcm9zLTAuMjkuMy5z
aGEyNTZzdW1dID0gIjYxMDBlOGE0YjVlYmE1M2FmYWE1ZWQwNzgzNjQ4NTFhMGIyNDk5YzU1M2E0
NGMzMTAyNmI5MjkwNDliNDlkYzYiCi1TUkNfVVJJW3B5bzMtbWFjcm9zLWJhY2tlbmQtMC4yOS4z
LnNoYTI1NnN1bV0gPSAiNjE0Mzg3N2ExNmU4MmI1YTcyN2I3MTI3ZmY0Y2Q4Njg1OGEyNGEyOGQ3
NDVkNzJmNDNlNmYyMjdjN2IxYmRiMyIKK1NSQ19VUklbcHlvMy0wLjMwLjEuc2hhMjU2c3VtXSA9
ICIyMjljYTEzYjhhMTViYjBkMTQ4N2I4MWFiOTc1YmZjZDk3NTEzNDE2NDk5YTgzMTIwMTFiNjAz
NmU0MmUwZGU0IgorU1JDX1VSSVtweW8zLWJ1aWxkLWNvbmZpZy0wLjMwLjEuc2hhMjU2c3VtXSA9
ICI3MDEzMGUyYjZkZDFlZTU4OWE4Nzg4MDI2YTQyOTU2MWNhNWM0MGZhN2EyZmE3OTE0YzIyODJl
ZGRhZTI0NzAwIgorU1JDX1VSSVtweW8zLWZmaS0wLjMwLjEuc2hhMjU2c3VtXSA9ICI1ZTdmZjcz
YzU1NWMyODZkMjEyZDRjZTdlNWZiZGE4NDVhOTczYzRmNjFiZDVmMTYwZjVmMmMzYzJhMDRkMWM0
IgorU1JDX1VSSVtweW8zLW1hY3Jvcy0wLjMwLjEuc2hhMjU2c3VtXSA9ICJjNDZkMmU1ODYyYzdi
YjgyMDdlM2I2MzlmNzEzZGRhM2M0OTk5MzM0NDQ3ODQxNTRjMTFkMDEzYzVhNjkxYjYwIgorU1JD
X1VSSVtweW8zLW1hY3Jvcy1iYWNrZW5kLTAuMzAuMS5zaGEyNTZzdW1dID0gIjM4Yjg5ZjA2NmYy
YWU3MmEyYWVmNTJkMTUzN2NhMmZjZDEwNDQ0MGViZmFkZWUwNmU5N2FhOTA3MzhhMjViOWIiCiBT
UkNfVVJJW3F1b3RlLTEuMC40Mi5zaGEyNTZzdW1dID0gImEzMzhjYzQxZDI3ZTZjYzZkY2U2Y2Vm
YzEzYTA3MjlkZmJiODFjMjYyYjFmNTE5MzMxNTc1ZGQ4MGVmMzA2N2YiCiBTUkNfVVJJW3JwZHMt
MS4yLjEuc2hhMjU2c3VtXSA9ICJlMDI1ZmViMjYyMTBiYzE5NmI5MDhlNzJkZWIwNjNiMWI0MDAw
NzU0MzA0MzQxY2JjMTY4YTFlNzJjODU3ZWJjIgogU1JDX1VSSVtzbWFsbHZlYy0xLjE1LjEuc2hh
MjU2c3VtXSA9ICI2N2IxYjdhM2I1ZmU0ZjEzNzY4ODcxODQwNDVmY2Y0NWM2OWU5MmFmNzM0Yjdh
YWRkYzA1ZmI3NzdiNmZiZDAzIgotU1JDX1VSSVtzeW4tMi4wLjExMS5zaGEyNTZzdW1dID0gIjM5
MGNjOWEyOTRhYjcxYmRiMWFhMmU5OWQxM2JlOWM3NTNjZDJkN2JkNjU2MGM3NzExODU5NzQxMGM0
ZDJlODciCitTUkNfVVJJW3N5bi0zLjAuOS5zaGEyNTZzdW1dID0gImQ3OGM4ZGVlNGM3YmYwZTE0
NjczMDk3MjU2ZmVkNjE0MmNlOWQzYjg1YTQwODE4OWQwNzQ4MjQ0MjE0NTgyM2IiCiBTUkNfVVJJ
W3RhcmdldC1sZXhpY29uLTAuMTMuMy5zaGEyNTZzdW1dID0gImRmN2Y2MjU3N2MyNWUwNzgzNDY0
OWZjM2IzOWZhZmRjNTk3YzBhMzUyN2RjMWM2MDEyOTIwMWNjZmNiYWE1MGMiCiBTUkNfVVJJW3Ry
aW9tcGhlLTAuMS4xNi5zaGEyNTZzdW1dID0gImI0MDY4OGVhNjM4OWM4MTcxNjE0YjI1NDkxZjcx
ZDRhMjc5NDZlMGM3Y2UyZGExYzZkZTI3ZTI1YWJmMWEwYWUiCiBTUkNfVVJJW3VuaWNvZGUtaWRl
bnQtMS4wLjIyLnNoYTI1NnN1bV0gPSAiOTMxMmY3YzRmNmZmOTA2OWIxNjU0OTgyMzRjZThiZTY1
ODA1OWM2NzI4NjMzNjY3YzUyNmUyN2RjMmNmMWRmNSIKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBl
cy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1ycGRzLXB5XzIwMjYuOS4xLmJiIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXJwZHMtcHlfMjAyNi4xMi4yLmJiCnNpbWlsYXJp
dHkgaW5kZXggODQlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0
aG9uMy1ycGRzLXB5XzIwMjYuOS4xLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMv
cHl0aG9uL3B5dGhvbjMtcnBkcy1weV8yMDI2LjEyLjIuYmIKaW5kZXggZDg5NmUyODA0Mi4uMWVl
OTgwMGE3YSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LXJwZHMtcHlfMjAyNi45LjEuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9w
eXRob24zLXJwZHMtcHlfMjAyNi4xMi4yLmJiCkBAIC00LDcgKzQsNyBAQCBIT01FUEFHRSA9ICJo
dHRwczovL3B5cGkub3JnL3Byb2plY3QvcnBkcy1weS8iCiBMSUNFTlNFID0gIk1JVCIKIExJQ19G
SUxFU19DSEtTVU0gPSAiZmlsZTovL0xJQ0VOU0U7bWQ1PTc3NjdmYTUzN2M0NTk2YzU0MTQxZjMy
ODgyYzRhOTg0IgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiNDc5M2VmN2Y3ODI2OGIxMjRiNzNm
YTkzMzQ0MGYwMWQyNThiYmFlMDFkZTlmYTUzZTkwODBjOWFiMDQyNWExMiIKK1NSQ19VUklbc2hh
MjU2c3VtXSA9ICIyNWVmMjRmODA0OTJkNjAzYTIzMTgxN2NjYmJiMzFjODk4MDdjYzg3MWI0Y2Mw
OTJmMzI2ZWIxNmQyNjgyZjgxIgogCiByZXF1aXJlICR7QlBOfS1jcmF0ZXMuaW5jCiAKLS0gCjIu
NDcuMQoK

--===============2666677288337380963==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py-ptest: PKGSIZE changed from 33645 to 61477 (+83%)
packages/x86-64-v3-poky-linux/python3-rpds-py/python3-rpds-py: FILELIST: directory renamed /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info -> /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info, directory renamed /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-rpds-py (sysroot):
  /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info was added
  /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info/licenses/LICENSE was added
  /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/rpds_py-2026.12.2.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info was removed
  /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info/licenses/LICENSE was removed
  /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/rpds_py-2026.9.1.dist-info/WHEEL was removed

--===============2666677288337380963==--
