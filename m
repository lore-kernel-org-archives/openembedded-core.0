Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5350.1798782557870866448
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 21:49:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=O6HuGD0j;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=jH4xakMM;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2cfcb9b92-6e229f7e-6017-4535-a268-30c7823aa421-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798782557;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=VthCr8LVFr8hnCn5yANQUTqYu5niccJ58iXTS8dVz5k=;
	b=O6HuGD0j8fbUwudKA62bns43t1xNnVEHaIuOXOtvbfpbTXCzeYvqmJt89A1z7x4M
	vEYkj5L8ZhKvA3ScKU9dSrUlowFDpcrVVzGg8RPy5TB8JjftJK2u8cPfJZI1N0HeKoB
	9uAflSnZX5hKMW9LcO/4s3LtyyQYvROq8K+xxpU8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798782557;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=VthCr8LVFr8hnCn5yANQUTqYu5niccJ58iXTS8dVz5k=;
	b=jH4xakMMZ2xtd/ZB3c+7SK0RWttsHkQLQGugdNqaS7QCtRvQuyAGI0CWvJrnB6bv
	qRTr9bM6X9XzucCly5+6AZDDzqb5SAnzGwMVZdl/vLu9F7AoKD/C2zbEqTdqdWvltRj
	0ynME0FmqKwsTiNNf8rHP0kfzk8eiTbTWqH4X1B8=
Content-Type: multipart/mixed; boundary="===============3769872764649741075=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] openssh: upgrading to 10.7p2 FAILED
Message-ID: <010101a2cfcb9b92-6e229f7e-6017-4535-a268-30c7823aa421-000000@us-west-2.amazonses.com>
Date: Fri, 1 Jan 2027 05:49:17 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 05:49:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253898

--===============3769872764649741075==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *openssh* to *10.7p2* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-openssh-upgrade-10.7p1-10.7p2.patch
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
From 5c5180b4f84bbfea9d0f4bbb7333bc52ecdfd6fa Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 1 Jan 2027 05:08:32 +0000
Subject: [PATCH] openssh: upgrade 10.7p1 -> 10.7p2

---
 .../openssh/{openssh_10.7p1.bb => openssh_10.7p2.bb}              | 0
 1 file changed, 0 insertions(+), 0 deletions(-)
 rename meta/recipes-connectivity/openssh/{openssh_10.7p1.bb => openssh_10.7p2.bb} (100%)

diff --git a/meta/recipes-connectivity/openssh/openssh_10.7p1.bb b/meta/recipes-connectivity/openssh/openssh_10.7p2.bb
similarity index 100%
rename from meta/recipes-connectivity/openssh/openssh_10.7p1.bb
rename to meta/recipes-connectivity/openssh/openssh_10.7p2.bb
-- 
2.47.1


--===============3769872764649741075==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2018 targets, 42 skipped, 0 masked, 0 errors.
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
DISTRO_VERSION       = "6.1.99+snapshot-5da2a9d628c49781f873e2be94826c66de104a76"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:5da2a9d628c49781f873e2be94826c66de104a76"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 280 Local 269 Mirrors 0 Missed 11 Current 378 (96% match, 98% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 593 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 618 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running task 1209 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_create_recipe_spdx)
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe openssh-10.7p2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe openssh-10.7p2-r0: task do_create_recipe_spdx: Started
NOTE: recipe openssh-10.7p2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 648 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_recipe_qa_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 649 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 651 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe openssh-10.7p2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe openssh-10.7p2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1220 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_fetch)
NOTE: recipe openssh-10.7p2-r0: task do_fetch: Started
NOTE: recipe openssh-10.7p2-r0: task do_fetch: Succeeded
NOTE: Running task 1221 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_unpack)
NOTE: recipe openssh-10.7p2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe openssh-10.7p2-r0: task do_unpack: Started
WARNING: openssh-10.7p2-r0 do_unpack: openssh: the directory ${UNPACKDIR}/${BP} (/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/sources/openssh-10.7p2) pointed to by the S variable doesn't exist - please set S within the recipe to point to where the source has been unpacked to
NOTE: recipe openssh-10.7p2-r0: task do_unpack: Succeeded
NOTE: Running task 1222 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_patch)
NOTE: recipe openssh-10.7p2-r0: task do_patch: Started
NOTE: recipe openssh-10.7p2-r0: task do_patch: Succeeded
NOTE: Running task 1224 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_populate_lic)
NOTE: recipe openssh-10.7p2-r0: task do_populate_lic: Started
WARNING: openssh-10.7p2-r0 do_populate_lic: Could not copy license file /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/sources/openssh-10.7p2/LICENCE to /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/license-destdir/openssh/LICENCE: [Errno 2] No such file or directory: '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/sources/openssh-10.7p2/LICENCE'
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 653 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 654 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_populate_sysroot_setscene)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 658 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_recipe_qa_setscene)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_recipe_qa_setscene: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1426 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_prepare_recipe_sysroot)
NOTE: recipe openssh-10.7p2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe openssh-10.7p2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1639 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_configure)
NOTE: recipe openssh-10.7p2-r0: task do_configure: Started
NOTE: recipe openssh-10.7p2-r0: task do_populate_lic: Failed
NOTE: recipe openssh-10.7p2-r0: task do_configure: Failed
NOTE: Tasks Summary: Attempted 1639 tasks of which 1632 didn't need to be rerun and 2 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 0 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20270101050819.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20270101050819.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 2 tasks failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_populate_lic
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/temp/log.do_populate_lic.3037922
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_configure
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/temp/log.do_configure.3038116
Summary: There were 2 WARNING messages.
Summary: There were 4 ERROR messages, returning a non-zero exit code.
ERROR: openssh-10.7p2-r0 do_populate_lic: QA Issue: openssh: LIC_FILES_CHKSUM points to an invalid file: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/sources/openssh-10.7p2/LICENCE [license-checksum]
ERROR: openssh-10.7p2-r0 do_populate_lic: Fatal QA errors were found, failing task.
ERROR: openssh-10.7p2-r0 do_configure: no configure script found at ./configure
ERROR: openssh-10.7p2-r0 do_configure: Execution of '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/temp/run.do_configure.3038116' failed with exit code 1
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/temp/log.do_populate_lic.3037922
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_populate_lic) failed with exit code '1'
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/temp/log.do_configure.3038116
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_configure) failed with exit code '1'

--===============3769872764649741075==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-openssh-upgrade-10.7p1-10.7p2.patch"

RnJvbSA1YzUxODBiNGY4NGJiZmVhOWQwZjRiYmI3MzMzYmM1MmVjZGZkNmZhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMSBKYW4gMjAyNyAwNTowODozMiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIG9w
ZW5zc2g6IHVwZ3JhZGUgMTAuN3AxIC0+IDEwLjdwMgoKLS0tCiAuLi4vb3BlbnNzaC97b3BlbnNz
aF8xMC43cDEuYmIgPT4gb3BlbnNzaF8xMC43cDIuYmJ9ICAgICAgICAgICAgICB8IDAKIDEgZmls
ZSBjaGFuZ2VkLCAwIGluc2VydGlvbnMoKyksIDAgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9y
ZWNpcGVzLWNvbm5lY3Rpdml0eS9vcGVuc3NoL3tvcGVuc3NoXzEwLjdwMS5iYiA9PiBvcGVuc3No
XzEwLjdwMi5iYn0gKDEwMCUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0
eS9vcGVuc3NoL29wZW5zc2hfMTAuN3AxLmJiIGIvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9v
cGVuc3NoL29wZW5zc2hfMTAuN3AyLmJiCnNpbWlsYXJpdHkgaW5kZXggMTAwJQpyZW5hbWUgZnJv
bSBtZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L29wZW5zc2gvb3BlbnNzaF8xMC43cDEuYmIKcmVu
YW1lIHRvIG1ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvb3BlbnNzaC9vcGVuc3NoXzEwLjdwMi5i
YgotLSAKMi40Ny4xCgo=

--===============3769872764649741075==--
