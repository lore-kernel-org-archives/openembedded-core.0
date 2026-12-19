Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10947.1797661073258506579
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 22:17:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=m5tsEyW7;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=cGRKxW4M;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a28cf32743-53736bf2-7d3f-4fc1-a669-3093c0586033-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797661075;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=bzUCC7gEUUCpgzjO5T8kAsqDQe+LFfqzsEXnmnxhglI=;
	b=m5tsEyW7JDNcIE+65jnTTiq5ubtSc3ao6b/Tg2wS3OykxwM5fxb1WMP/lVLwpMTP
	XxxnCLYr2fLCNB2+9Dq8KAh+3slbCnipPIQN5YzenalJfkN8u4kcAJV7rlIsR4sxIFM
	XxFt7logHmC7T89Li7SsKcwnB8mnYvIdDxa6JPDs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797661075;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=bzUCC7gEUUCpgzjO5T8kAsqDQe+LFfqzsEXnmnxhglI=;
	b=cGRKxW4MgCzomAmfj5BRf8K2k3vdf5cMAVNOrcI+bJvcPa2rDSc9roIACRskMbOd
	qdFz7DOVyhRHdnw3qdSblNiwtNPNP5Kukp++/CFMelnoLad4frY7MZN5mEyIh/c5t4e
	NKzrfCQVqOrXTxfUmNfVvY0B2AtkEHjMYfTTqB8s=
Content-Type: multipart/mixed; boundary="===============4334494439080964592=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libpwquality: upgrading to 1.5.0 FAILED
Message-ID: <010101a28cf32743-53736bf2-7d3f-4fc1-a669-3093c0586033-000000@us-west-2.amazonses.com>
Date: Sat, 19 Dec 2026 06:17:55 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.19-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 06:18:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253358

--===============4334494439080964592==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libpwquality* to *1.5.0* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-libpwquality-upgrade-1.4.5-1.5.0.patch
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
From 8896827b36e32b840c8fbf31d82f4ea0dc4a91b6 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 19 Dec 2026 06:04:24 +0000
Subject: [PATCH] libpwquality: upgrade 1.4.5 -> 1.5.0

Release 1.5.0
---
 .../{libpwquality_1.4.5.bb => libpwquality_1.5.0.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/libpwquality/{libpwquality_1.4.5.bb => libpwquality_1.5.0.bb} (96%)

diff --git a/meta/recipes-extended/libpwquality/libpwquality_1.4.5.bb b/meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb
similarity index 96%
rename from meta/recipes-extended/libpwquality/libpwquality_1.4.5.bb
rename to meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb
index 707f789164..57f3bb5b04 100644
--- a/meta/recipes-extended/libpwquality/libpwquality_1.4.5.bb
+++ b/meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/libpwquality/libpwquality;branch=master;protocol=htt
     file://0001-Use-setuptools-instead-of-distutils.patch \
     file://0002-Makefile.am-respect-PYTHONSITEDIR.patch \
 "
-SRCREV = "5490e96a3dd6ed7371435ca5b3ccef98bdb48b5a"
+SRCREV = "f4ba75ed64b48aac90828eaf0fa605e1eb38e026"
 
 
 inherit autotools-brokensep gettext
-- 
2.47.1


--===============4334494439080964592==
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
DISTRO_VERSION       = "6.1.99+snapshot-4c0ff2239ff385938340e7c25727e43918d462e5"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:4c0ff2239ff385938340e7c25727e43918d462e5"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 159 Local 145 Mirrors 0 Missed 14 Current 550 (91% match, 98% complete)
done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 1442 of 1816 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb:do_recipe_qa)
NOTE: Running task 1793 of 1816 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb:do_create_recipe_spdx)
NOTE: recipe libpwquality-1.5.0-r0: task do_recipe_qa: Started
NOTE: recipe libpwquality-1.5.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libpwquality-1.5.0-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1798 of 1816 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb:do_fetch)
NOTE: recipe libpwquality-1.5.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libpwquality-1.5.0-r0: task do_fetch: Started
NOTE: recipe libpwquality-1.5.0-r0: task do_fetch: Succeeded
NOTE: Running task 1799 of 1816 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb:do_unpack)
NOTE: Running task 1800 of 1816 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe libpwquality-1.5.0-r0: task do_unpack: Started
NOTE: recipe libpwquality-1.5.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libpwquality-1.5.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libpwquality-1.5.0-r0: task do_unpack: Succeeded
NOTE: Running task 1801 of 1816 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb:do_patch)
NOTE: recipe libpwquality-1.5.0-r0: task do_patch: Started
NOTE: recipe libpwquality-1.5.0-r0: task do_patch: Failed
NOTE: Tasks Summary: Attempted 1801 tasks of which 1795 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261219060411.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261219060411.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb:do_patch
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/libpwquality/1.5.0/temp/log.do_patch.539226
Summary: There was 1 ERROR message, returning a non-zero exit code.
ERROR: libpwquality-1.5.0-r0 do_patch: Applying patch '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libpwquality/files/0001-Use-setuptools-instead-of-distutils.patch' on target directory '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/libpwquality/1.5.0/sources/libpwquality-1.5.0'
CmdError('quilt --quiltrc /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/libpwquality/1.5.0/recipe-sysroot-native/etc/quiltrc push', 1, 'stdout: Applying patch 0001-Use-setuptools-instead-of-distutils.patch
patching file libpwquality.spec.in
Hunk #1 FAILED at 33.
Hunk #2 FAILED at 103.
2 out of 2 hunks FAILED -- rejects in file libpwquality.spec.in
patching file python/Makefile.am
Hunk #1 FAILED at 14.
1 out of 1 hunk FAILED -- rejects in file python/Makefile.am
patching file python/setup.py.in
Hunk #1 FAILED at 6.
1 out of 1 hunk FAILED -- rejects in file python/setup.py.in
Patch 0001-Use-setuptools-instead-of-distutils.patch does not apply (enforce with -f)

stderr: ')
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/libpwquality/1.5.0/temp/log.do_patch.539226
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libpwquality/libpwquality_1.5.0.bb:do_patch) failed with exit code '1'

--===============4334494439080964592==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libpwquality-upgrade-1.4.5-1.5.0.patch"

RnJvbSA4ODk2ODI3YjM2ZTMyYjg0MGM4ZmJmMzFkODJmNGVhMGRjNGE5MWI2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMTkgRGVjIDIwMjYgMDY6MDQ6MjQgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJwd3F1YWxpdHk6IHVwZ3JhZGUgMS40LjUgLT4gMS41LjAKClJlbGVhc2UgMS41LjAKLS0tCiAu
Li4ve2xpYnB3cXVhbGl0eV8xLjQuNS5iYiA9PiBsaWJwd3F1YWxpdHlfMS41LjAuYmJ9ICAgICAg
ICAgICAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24o
LSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvbGlicHdxdWFsaXR5L3tsaWJwd3F1YWxp
dHlfMS40LjUuYmIgPT4gbGlicHdxdWFsaXR5XzEuNS4wLmJifSAoOTYlKQoKZGlmZiAtLWdpdCBh
L21ldGEvcmVjaXBlcy1leHRlbmRlZC9saWJwd3F1YWxpdHkvbGlicHdxdWFsaXR5XzEuNC41LmJi
IGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2xpYnB3cXVhbGl0eS9saWJwd3F1YWxpdHlfMS41LjAu
YmIKc2ltaWxhcml0eSBpbmRleCA5NiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWV4dGVuZGVk
L2xpYnB3cXVhbGl0eS9saWJwd3F1YWxpdHlfMS40LjUuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBl
cy1leHRlbmRlZC9saWJwd3F1YWxpdHkvbGlicHdxdWFsaXR5XzEuNS4wLmJiCmluZGV4IDcwN2Y3
ODkxNjQuLjU3ZjNiYjViMDQgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1leHRlbmRlZC9saWJw
d3F1YWxpdHkvbGlicHdxdWFsaXR5XzEuNC41LmJiCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRl
ZC9saWJwd3F1YWxpdHkvbGlicHdxdWFsaXR5XzEuNS4wLmJiCkBAIC0xMiw3ICsxMiw3IEBAIFNS
Q19VUkkgPSAiZ2l0Oi8vZ2l0aHViLmNvbS9saWJwd3F1YWxpdHkvbGlicHdxdWFsaXR5O2JyYW5j
aD1tYXN0ZXI7cHJvdG9jb2w9aHR0CiAgICAgZmlsZTovLzAwMDEtVXNlLXNldHVwdG9vbHMtaW5z
dGVhZC1vZi1kaXN0dXRpbHMucGF0Y2ggXAogICAgIGZpbGU6Ly8wMDAyLU1ha2VmaWxlLmFtLXJl
c3BlY3QtUFlUSE9OU0lURURJUi5wYXRjaCBcCiAiCi1TUkNSRVYgPSAiNTQ5MGU5NmEzZGQ2ZWQ3
MzcxNDM1Y2E1YjNjY2VmOThiZGI0OGI1YSIKK1NSQ1JFViA9ICJmNGJhNzVlZDY0YjQ4YWFjOTA4
MjhlYWYwZmE2MDVlMWViMzhlMDI2IgogCiAKIGluaGVyaXQgYXV0b3Rvb2xzLWJyb2tlbnNlcCBn
ZXR0ZXh0Ci0tIAoyLjQ3LjEKCg==

--===============4334494439080964592==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libpwquality-changelog.txt"

Release 1.5.0

--===============4334494439080964592==--
