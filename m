Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3074.1796407252917648447
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=FCtYhcAC;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=AXkNrn/A;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a242375555-481c5da5-4996-4a92-ab35-c1a69c6ab65d-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407252;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=PAbyKxfNnFwN9Z3uLeN4lwY9eKaQnCKBtiz5Dnbuofs=;
	b=FCtYhcAClNZIuHyCpzLm89sJxycYkRuLTBFRYaBdn5NaKxWwJfDAFxOsQZHJfFeE
	PVylm6jgZbJCpmVugVnEm+VJizPZL98gTUjh3mcjArNiv5e6ti5Ju33VWxboFRQb4ur
	NePiOwJxN4Rveq+hp80UY6f3Tyjoju8lcuqpDGK4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407252;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=PAbyKxfNnFwN9Z3uLeN4lwY9eKaQnCKBtiz5Dnbuofs=;
	b=AXkNrn/A3EiIiaR+fQbs3j0cP4/wM1ZErSc//k2c3UvJR4noPhqgvYIQHlf3SS6/
	IirEzrXh3H/wa4HEHMdyztRFCJJMIE2enAsW1LWFv6EMCfr5W6lFqZjGbWN3DY3Wcxd
	ysxTPJok/0Gt6FFUMrq2hgXP901zARi4CWxLmBlw=
Content-Type: multipart/mixed; boundary="===============7913911390877634119=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] mesa-demos: upgrading to
 0f757c7b016a5df22fb163d7f21a73ea7db47d5b SUCCEEDED
Message-ID: <010101a242375555-481c5da5-4996-4a92-ab35-c1a69c6ab65d-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:52 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252073

--===============7913911390877634119==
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
From 2e6e283f85e385d0f94141f8180874638a7ff907 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:52:21 +0000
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


--===============7913911390877634119==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="mesa-demos-changelog.txt"

vulkan/wsi/wayland: fix keyboard handling on seat capability updates
eglut/wsi/wayland: fix keyboard handling on seat capability updates

--===============7913911390877634119==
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
DISTRO_VERSION       = "6.1.99+snapshot-3f4f1744a916393fb289fd7024197aa2237568df"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:3f4f1744a916393fb289fd7024197aa2237568df"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 142 Local 136 Mirrors 0 Missed 6 Current 915 (95% match, 99% complete)
done.
Removing 6 stale sstate objects for arch x86-64-v3...done.
Removing 1 stale sstate objects for arch qemux86_64...done.
NOTE: Executing Tasks
NOTE: Running setscene task 1053 of 1057 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_packagedata_setscene)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_packagedata_setscene: Started
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/mesa-demos/9.0.0+git/temp/log.do_packagedata_setscene.279364
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Running setscene task 1056 of 1057 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_setscene)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_setscene: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 1057 of 1057 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2512 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_fetch)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_fetch: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_fetch: Succeeded
NOTE: Running task 2513 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_unpack)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_unpack: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_unpack: Succeeded
NOTE: Running task 2515 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_patch)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_patch: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_patch: Succeeded
NOTE: Running task 2521 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_packagedata)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_packagedata: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_packagedata: Succeeded
NOTE: Running task 2524 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_create_spdx)
NOTE: Running task 2525 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_write_ipk)
NOTE: Running task 2526 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_write_deb)
NOTE: Running task 2527 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_write_rpm)
NOTE: Running task 2528 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_qa)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_create_spdx: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_ipk: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_deb: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_rpm: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_qa: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_create_spdx: Succeeded
NOTE: Running task 2529 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_create_package_spdx)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_create_package_spdx: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_ipk: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_create_package_spdx: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_qa unihash changed to c89d7a03f6254c94a065ed643f5251a1ef632cb7f598757b84895fa3b159ea42
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_rpm: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_deb: Succeeded
NOTE: Running noexec task 2530 of 2530 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_build)
NOTE: Tasks Summary: Attempted 2530 tasks of which 2519 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 9 ERROR messages, returning a non-zero exit code.
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata_setscene: QA Issue: Package version for package mesa-demos-src went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata_setscene: QA Issue: Package version for package mesa-demos-dbg went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata_setscene: QA Issue: Package version for package mesa-demos-staticdev went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata_setscene: QA Issue: Package version for package mesa-demos-dev went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata_setscene: QA Issue: Package version for package mesa-demos-doc went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata_setscene: QA Issue: Package version for package mesa-demos-locale went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata_setscene: QA Issue: Package version for package mesa-demos-info went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata_setscene: QA Issue: Package version for package mesa-demos went backwards which would break package feeds (from 0:9.0.0+git0+649baedafc-r0 to 0:9.0.0+git0+0f757c7b01-r0) [version-going-backwards]
ERROR: mesa-demos-9.0.0+git-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============7913911390877634119==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-mesa-demos-upgrade-to-latest-revision.patch"

RnJvbSAyZTZlMjgzZjg1ZTM4NWQwZjk0MTQxZjgxODA4NzQ2MzhhN2ZmOTA3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNTo1MjoyMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIG1l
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

--===============7913911390877634119==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-dbg: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-dev: RRECOMMENDS: removed "mesa-demos (['= 9.0.0+git0+649baedafc-r0'])", added "mesa-demos (['= 9.0.0+git0+0f757c7b01-r0'])"
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-dev: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-doc: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-info: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-locale: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-src: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-staticdev: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-staticdev: RDEPENDS: removed "mesa-demos-dev (['= 9.0.0+git0+649baedafc-r0'])", added "mesa-demos-dev (['= 9.0.0+git0+0f757c7b01-r0'])"
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01

--===============7913911390877634119==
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
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-staticdev: RDEPENDS: removed "mesa-demos-dev (['= 9.0.0+git0+649baedafc-r0'])", added "mesa-demos-dev (['= 9.0.0+git0+0f757c7b01-r0'])"
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos-staticdev: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01
packages/x86-64-v3-poky-linux/mesa-demos/mesa-demos: PKGV changed from 9.0.0+git0+649baedafc to 9.0.0+git0+0f757c7b01

--===============7913911390877634119==--
