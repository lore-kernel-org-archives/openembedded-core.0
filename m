Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2361.1796365643454736238
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:27:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ZJGgv6Mg;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=M8jOSxzr;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a23fbc6c3d-830f3c59-c9e9-4ed2-9fa1-db433045ff45-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796365642;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=nHod05EOeKs6ZvSoWvA7AcbIcaUUL0lkCyLO7Ja0cN4=;
	b=ZJGgv6Mg46du2tOKorEudKkKzgEV+fYEXmv2IU2PFI647FVWtTwPMRSPE6po6JwL
	Gt2jMJY4g23xsZlmI85DPXgT2ko5U5KZloPn3a8UEX9liLVB8h3d6QKVpEdiuVpsL+C
	pdLvrdeIwBORLDBR9JxlWc57k4r+MvSZ79WY6fe0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796365642;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=nHod05EOeKs6ZvSoWvA7AcbIcaUUL0lkCyLO7Ja0cN4=;
	b=M8jOSxzrizQGHGYTe7ItDotkbU1rbg+mwfcO1kZtkCp6PWCoPE0f0rOykdhuh1WJ
	4nZONfA/UnzbIe34RUl5DnRmt9ZE2v78Tdh1ChjcoOD/ct2Bp9zs2QBLuvjnyCubigv
	LKnJiBIVxmoSoihywKceToM9osEkTkVZBMLjB+S0=
Content-Type: multipart/mixed; boundary="===============2536564371183679148=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] mesa-demos: upgrading to
 0f757c7b016a5df22fb163d7f21a73ea7db47d5b SUCCEEDED
Message-ID: <010101a23fbc6c3d-830f3c59-c9e9-4ed2-9fa1-db433045ff45-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 06:27:22 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:27:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251932

--===============2536564371183679148==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *mesa-demos* to *0f757c7b016a5df22fb163d7f21a73ea7db47d5b* has Succeeded.

Next steps:
    - apply the patch: git am 0001-mesa-demos-upgrade-to-latest-revision.patch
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
From 1464ecff51591b3a012806d1911aa0e0cfab3dbb Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 06:01:29 +0000
Subject: [PATCH] mesa-demos: upgrade to latest revision

vulkan/wsi/wayland: fix keyboard handling on seat capability updates
eglut/wsi/wayland: fix keyboard handling on seat capability updates
---
 meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb b/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb
index 6c5b83f4a1..c1b0f9d28b 100644
--- a/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb
+++ b/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://src/xdemos/glxgears.c;beginline=1;endline=5;md5=2c456
 
 SRC_URI = "git://gitlab.freedesktop.org/mesa/demos.git;protocol=https;branch=main"
 
-SRCREV = "649baedafcb90313ade69909fdef1ee156ab5f8d"
+SRCREV = "0f757c7b016a5df22fb163d7f21a73ea7db47d5b"
 
 # This recipe doesn't plan to make more releases, so track upstream git commits
 PV .= "+git"
-- 
2.47.1


--===============2536564371183679148==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-dbg: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-dev: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-dev: RRECOMMENDS: removed "mesa-demos (['= 9.0.0+git0+649baedafc-r0'])", added "mesa-demos (['= 9.0.0+git0+0f757c7b01-r0'])"
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-doc: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-info: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-locale: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-src: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-staticdev: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-staticdev: RDEPENDS: removed "mesa-demos-dev (['= 9.0.0+git0+649baedafc-r0'])", added "mesa-demos-dev (['= 9.0.0+git0+0f757c7b01-r0'])"
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01

--===============2536564371183679148==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-ee6e14d2d2164e0587da97acbacd5b88eff0eba2"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:ee6e14d2d2164e0587da97acbacd5b88eff0eba2"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 208 Local 197 Mirrors 0 Missed 11 Current 849 (94% match, 98% complete)
done.
Removing 10 stale sstate objects for arch x86-64-v3...done.
Removing 1 stale sstate objects for arch qemux86_64...done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 2311 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_fetch)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_fetch: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_fetch: Succeeded
NOTE: Running task 2513 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_unpack)
NOTE: Running task 2514 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_unpack: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_unpack: Succeeded
NOTE: Running task 2515 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_patch)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_patch: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_patch: Succeeded
NOTE: Running task 2516 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 2517 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_populate_lic)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_populate_lic: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_populate_lic: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_populate_lic unihash changed to a1b2ea3938feadfad4263faf11ecb44641c697bf6630b0f4b90869836901e593
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2518 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_configure)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_configure: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_configure: Succeeded
NOTE: Running task 2519 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_compile)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_compile: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_compile: Succeeded
NOTE: Running task 2520 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_install)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_install: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_install: Succeeded
NOTE: Running task 2521 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package)
NOTE: Running task 2522 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_populate_sysroot)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_populate_sysroot: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_populate_sysroot unihash changed to 3b773e6a7fe0343dd88074e68b5341c0534d50fc47a388719d218f775fe67772
NOTE: Setscene tasks completed
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package: Succeeded
NOTE: Running task 2523 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_packagedata)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_packagedata: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_packagedata: Failed
NOTE: Tasks Summary: Attempted 2523 tasks of which 2511 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204055857.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204055857.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/mesa-demos/9.0.0+git/temp/log.do_packagedata.3519702
Summary: There were 9 ERROR messages, returning a non-zero exit code.
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata: QA Issue: Package version for package mesa-demos-src went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata: QA Issue: Package version for package mesa-demos-dbg went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata: QA Issue: Package version for package mesa-demos-staticdev went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata: QA Issue: Package version for package mesa-demos-dev went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata: QA Issue: Package version for package mesa-demos-doc went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata: QA Issue: Package version for package mesa-demos-locale went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata: QA Issue: Package version for package mesa-demos-info went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata: QA Issue: Package version for package mesa-demos went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/mesa-demos/9.0.0+git/temp/log.do_packagedata.3519702
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_packagedata) failed with exit code '1'

--===============2536564371183679148==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="mesa-demos-changelog.txt"

vulkan/wsi/wayland: fix keyboard handling on seat capability updates
eglut/wsi/wayland: fix keyboard handling on seat capability updates

--===============2536564371183679148==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-dbg: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-dev: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-dev: RRECOMMENDS: removed "mesa-demos (['= 9.0.0+git0+649baedafc-r0'])", added "mesa-demos (['= 9.0.0+git0+0f757c7b01-r0'])"
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-doc: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-info: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-locale: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-src: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-staticdev: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-staticdev: RDEPENDS: removed "mesa-demos-dev (['= 9.0.0+git0+649baedafc-r0'])", added "mesa-demos-dev (['= 9.0.0+git0+0f757c7b01-r0'])"
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01

--===============2536564371183679148==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-mesa-demos-upgrade-to-latest-revision.patch"

RnJvbSAxNDY0ZWNmZjUxNTkxYjNhMDEyODA2ZDE5MTFhYTBlMGNmYWIzZGJiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAwNjowMToyOSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIG1l
c2EtZGVtb3M6IHVwZ3JhZGUgdG8gbGF0ZXN0IHJldmlzaW9uCgp2dWxrYW4vd3NpL3dheWxhbmQ6
IGZpeCBrZXlib2FyZCBoYW5kbGluZyBvbiBzZWF0IGNhcGFiaWxpdHkgdXBkYXRlcwplZ2x1dC93
c2kvd2F5bGFuZDogZml4IGtleWJvYXJkIGhhbmRsaW5nIG9uIHNlYXQgY2FwYWJpbGl0eSB1cGRh
dGVzCi0tLQogbWV0YS9yZWNpcGVzLWdyYXBoaWNzL21lc2EvbWVzYS1kZW1vc185LjAuMC5iYiB8
IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9tZXNhL21lc2EtZGVtb3NfOS4wLjAuYmIg
Yi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvbWVzYS9tZXNhLWRlbW9zXzkuMC4wLmJiCmluZGV4IDZj
NWI4M2Y0YTEuLmMxYjBmOWQyOGIgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9t
ZXNhL21lc2EtZGVtb3NfOS4wLjAuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL21lc2Ev
bWVzYS1kZW1vc185LjAuMC5iYgpAQCAtMTEsNyArMTEsNyBAQCBMSUNfRklMRVNfQ0hLU1VNID0g
ImZpbGU6Ly9zcmMveGRlbW9zL2dseGdlYXJzLmM7YmVnaW5saW5lPTE7ZW5kbGluZT01O21kNT0y
YzQ1NgogCiBTUkNfVVJJID0gImdpdDovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvbWVzYS9kZW1v
cy5naXQ7cHJvdG9jb2w9aHR0cHM7YnJhbmNoPW1haW4iCiAKLVNSQ1JFViA9ICI2NDliYWVkYWZj
YjkwMzEzYWRlNjk5MDlmZGVmMWVlMTU2YWI1ZjhkIgorU1JDUkVWID0gIjBmNzU3YzdiMDE2YTVk
ZjIyZmIxNjNkN2YyMWE3M2VhN2RiNDdkNWIiCiAKICMgVGhpcyByZWNpcGUgZG9lc24ndCBwbGFu
IHRvIG1ha2UgbW9yZSByZWxlYXNlcywgc28gdHJhY2sgdXBzdHJlYW0gZ2l0IGNvbW1pdHMKIFBW
IC49ICIrZ2l0IgotLSAKMi40Ny4xCgo=

--===============2536564371183679148==--
