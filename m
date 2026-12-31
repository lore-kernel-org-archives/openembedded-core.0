Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30144.1798694804012639236
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:26:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Bw70JJv9;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=JM1LBH0A;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a2ca9096e1-44e99e7a-1a82-4a1b-a836-04d83d31716a-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798694803;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=qaHJ4R1oitEqKRQaWA2bUT7z9Q8+K2mCMJekZ5ICqXA=;
	b=Bw70JJv95xh8+PDdT7WzxjZaUvmsmjrCZKVoOHBLixbZVjnfUcZHCUezAmQvFtwG
	UBUlVuLmTwzO4xa7bGUxeGt1C6uS3iAyqQHuGD/2MFmI7gq/LN5w9Q/8ecXaXZh8JXg
	SQj67iuX728vbrdT/iaKN+/ET1rX/9lz1togcrNs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798694803;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=qaHJ4R1oitEqKRQaWA2bUT7z9Q8+K2mCMJekZ5ICqXA=;
	b=JM1LBH0AQ/ncOEr0gXswf/ncGCoym5+dRdaoyZfYM03cn7nOjGOuDIYGNbHt+E0u
	XjDZ2W5efUCu8RTjiD2CG5j1xcyhgLn1Xq8TkMJ4aCw/Vyfxc94BGsWbWeXSGaDOTST
	sJetBD4AWJU4NyoYTP69T1Z07QllF16XxLFjE+9Y=
Content-Type: multipart/mixed; boundary="===============5831071312487440711=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-wcwidth: upgrading to 0.9.7 FAILED
Message-ID: <010101a2ca9096e1-44e99e7a-1a82-4a1b-a836-04d83d31716a-000000@us-west-2.amazonses.com>
Date: Thu, 31 Dec 2026 05:26:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.31-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 05:26:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253870

--===============5831071312487440711==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-wcwidth* to *0.9.7* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-python3-wcwidth-upgrade-0.9.6-0.9.7.patch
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
From 5d3958389098cf5ed6a5d623a6d9609c2ac1e5cb Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 31 Dec 2026 05:19:27 +0000
Subject: [PATCH] python3-wcwidth: upgrade 0.9.6 -> 0.9.7

0.9.7 *2026-12-30*
---
 .../{python3-wcwidth_0.9.6.bb => python3-wcwidth_0.9.7.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-wcwidth_0.9.6.bb => python3-wcwidth_0.9.7.bb} (88%)

diff --git a/meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb b/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb
similarity index 88%
rename from meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb
rename to meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb
index a489b5923c..9502145115 100644
--- a/meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb
+++ b/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/jquast/wcwidth"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b15979c39a2543892fca8cd86b4b52cb"
 
-SRC_URI[sha256sum] = "17ed780897b9dcc95eb71324425b2bc0500a6f4d4f2461db6ac4fd212daa3f3c"
+SRC_URI[sha256sum] = "162be8bf3bde0e5400e0bac6de3ae27a2b817d9fe6c64f31586b1c6a3cf7d17a"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-- 
2.47.1


--===============5831071312487440711==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-wcwidth-changelog.txt"

0.9.7 *2026-12-30*

--===============5831071312487440711==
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
DISTRO_VERSION       = "6.1.99+snapshot-94e43b0a88b0069a4cb3d21266278688da5fef93"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:94e43b0a88b0069a4cb3d21266278688da5fef93"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 286 Local 273 Mirrors 0 Missed 13 Current 519 (95% match, 98% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 804 of 805 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running task 1094 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_recipe_qa)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 1465 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_create_recipe_spdx)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_recipe_qa: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1478 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_fetch)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_fetch: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_fetch: Succeeded
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1479 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_unpack)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_unpack: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_unpack: Succeeded
NOTE: Running task 1480 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_patch)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_patch: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_patch: Succeeded
NOTE: Running task 1481 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_deploy_source_date_epoch)
NOTE: Running task 1482 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_populate_lic)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_populate_lic: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_populate_lic: Succeeded
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1747 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2028 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_configure)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_configure: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_configure: Succeeded
NOTE: Running task 2029 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_configure_ptest_base)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_configure_ptest_base: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2030 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_compile)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_compile: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_compile: Succeeded
NOTE: Running task 2031 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_compile_ptest_base)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2032 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_install)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_install: Started
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_install: Succeeded
NOTE: Running task 2033 of 2043 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_install_ptest_base)
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_install_ptest_base: Started
Log data follows:
| DEBUG: Executing shell function do_install_ptest_base
| rm: cannot remove '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-wcwidth/0.9.7/image/usr/lib/python3-wcwidth/ptest/tests/test_check_release.py': No such file or directory
| WARNING: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-wcwidth/0.9.7/temp/run.do_install_ptest_base.2113608:216 exit 1 from 'rm /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-wcwidth/0.9.7/image/usr/lib/python3-wcwidth/ptest/tests/test_check_release.py'
| WARNING: Backtrace (BB generated script):
| 	#1: do_install_ptest, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-wcwidth/0.9.7/temp/run.do_install_ptest_base.2113608, line 216
| 	#2: do_install_ptest_base, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-wcwidth/0.9.7/temp/run.do_install_ptest_base.2113608, line 155
| 	#3: main, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-wcwidth/0.9.7/temp/run.do_install_ptest_base.2113608, line 246
NOTE: recipe python3-wcwidth-0.9.7-r0: task do_install_ptest_base: Failed
NOTE: Tasks Summary: Attempted 2033 tasks of which 2019 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261231051910.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261231051910.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_install_ptest_base
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-wcwidth/0.9.7/temp/log.do_install_ptest_base.2113608
Summary: There was 1 ERROR message, returning a non-zero exit code.
ERROR: python3-wcwidth-0.9.7-r0 do_install_ptest_base: Execution of '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-wcwidth/0.9.7/temp/run.do_install_ptest_base.2113608' failed with exit code 1
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-wcwidth/0.9.7/temp/log.do_install_ptest_base.2113608
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb:do_install_ptest_base) failed with exit code '1'

--===============5831071312487440711==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-wcwidth-upgrade-0.9.6-0.9.7.patch"

RnJvbSA1ZDM5NTgzODkwOThjZjVlZDZhNWQ2MjNhNmQ5NjA5YzJhYzFlNWNiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMzEgRGVjIDIwMjYgMDU6MTk6MjcgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXdjd2lkdGg6IHVwZ3JhZGUgMC45LjYgLT4gMC45LjcKCjAuOS43ICoyMDI2LTEyLTMw
KgotLS0KIC4uLi97cHl0aG9uMy13Y3dpZHRoXzAuOS42LmJiID0+IHB5dGhvbjMtd2N3aWR0aF8w
LjkuNy5iYn0gICAgICB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMt
d2N3aWR0aF8wLjkuNi5iYiA9PiBweXRob24zLXdjd2lkdGhfMC45LjcuYmJ9ICg4OCUpCgpkaWZm
IC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXdjd2lkdGhfMC45
LjYuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtd2N3aWR0aF8wLjku
Ny5iYgpzaW1pbGFyaXR5IGluZGV4IDg4JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtd2N3aWR0aF8wLjkuNi5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLXdjd2lkdGhfMC45LjcuYmIKaW5kZXggYTQ4OWI1OTIz
Yy4uOTUwMjE0NTExNSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9w
eXRob24zLXdjd2lkdGhfMC45LjYuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhv
bi9weXRob24zLXdjd2lkdGhfMC45LjcuYmIKQEAgLTQsNyArNCw3IEBAIEhPTUVQQUdFID0gImh0
dHBzOi8vZ2l0aHViLmNvbS9qcXVhc3Qvd2N3aWR0aCIKIExJQ0VOU0UgPSAiTUlUIgogTElDX0ZJ
TEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9YjE1OTc5YzM5YTI1NDM4OTJmY2E4Y2Q4
NmI0YjUyY2IiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICIxN2VkNzgwODk3YjlkY2M5NWViNzEz
MjQ0MjViMmJjMDUwMGE2ZjRkNGYyNDYxZGI2YWM0ZmQyMTJkYWEzZjNjIgorU1JDX1VSSVtzaGEy
NTZzdW1dID0gIjE2MmJlOGJmM2JkZTBlNTQwMGUwYmFjNmRlM2FlMjdhMmI4MTdkOWZlNmM2NGYz
MTU4NmIxYzZhM2NmN2QxN2EiCiAKIGluaGVyaXQgcHlwaSBweXRob25fc2V0dXB0b29sc19idWls
ZF9tZXRhIHB0ZXN0LXB5dGhvbi1weXRlc3QKIAotLSAKMi40Ny4xCgo=

--===============5831071312487440711==--
