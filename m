Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3055.1796407239084133006
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=dvHT82r4;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=JNGH0oNO;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a242372f23-9a5aeaa4-fa1b-492b-8cc2-80439e07e10c-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407242;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=B8VU66l9CJ78BGkLyLgCWWhSXQzsEEyZjE5HM0SYTvY=;
	b=dvHT82r4bQVXeaHCKIWrzcsqiGIjf4x9FJ32PiehtUrJLB6FuYbnX8Hl1kEMHe3b
	RKgi2jNpPgyAISDd909a1gUkoSZo0WHRwo3Up+gK3XZPoE+I/tzikHqM4ig2u/WGm8t
	TJCxCAxIGvaGNkXjCpNUAchdqzWQKX2bfKIJaGW4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407242;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=B8VU66l9CJ78BGkLyLgCWWhSXQzsEEyZjE5HM0SYTvY=;
	b=JNGH0oNOQfb+IUF0SDTWAKTV35JX7ch+M7XBmIPvaqCJjYXgivYuOgAfvUdA4nQO
	InlJbuJ8PNP4KC2q34RgA4qcvqWcAmr77dbbwSNQHHV4hlwnQlopTBGj2ZeFwZWhtuV
	oL5EznNO+kmy7/vCwYAQJfUtZqhjEL5k+Of8FUnY=
Content-Type: multipart/mixed; boundary="===============7462427449839753303=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] gn: upgrading to 7a47910abe409c182157155f733ce531710787b0
 SUCCEEDED
Message-ID: <010101a242372f23-9a5aeaa4-fa1b-492b-8cc2-80439e07e10c-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:42 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252035

--===============7462427449839753303==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *gn* to *7a47910abe409c182157155f733ce531710787b0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-gn-upgrade-to-latest-revision.patch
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
From 7fb93902d60eaf8d09cb73c3420004efb5c5f7c5 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 13:28:39 +0000
Subject: [PATCH] gn: upgrade to latest revision

Apply post-merge feedback on CompatibilityLevel.
Add CompatibilityLevel type for backwards-incompatible GN changes
Remove unused src/base/strings/string_tokenizer.h
Replace Semaphore with std::counting_semaphore
Remove ContainsKey and dead code from stl_util.h
Fix sorting imports with comments
Remove unused locals, fields, params in src/gn
Remove base::Erase{,If} and use std::erase_if
Remove redundant base::ElapsedTimer
Remove unused methods in commands, tools, writers
Replace base::span with C++20 std::span
Delete incomplete BuildSettings/Args copy ctors
Enable unused/unneeded member function warnings
Remove src/base/numerics/
Remove legacy OutputType setter from Target.
Migrate tests to use new Target constructor
Migrate target generators to use the new target overload
Remove -Wno-deprecated-copy from build/gen.py
Remove -Wno-redundant-move and fix warnings
Initialize output type in Target constructor.
Make item non-copyable and non-movable.
Remove -Wno-unused-variable and fix warnings
rust: Omit non-Rust link deps from rlib order-only deps
Allow usage of swift tool outputs in other targets' inputs
Allow expansion of {{framework_dirs}} in swift tool
Make "/C:/<source root>" source-relative on Windows
Don't pass an empty refspec to git fetch in gn trybuilds
Fix Python path handling across Windows drives
Add myself to GN owners
Remove undefined declarations in src/gn headers
Move inactive owners to last resort
Fix release stripping and test_with_scope target
Add dep_keys to generated_file()
Avoid temporary allocations in Scope and Template
Remove 15 unreferenced files in base and build
Allow script_executable in .gn to be a list of strings
Add walk_deps to generated_file()
Don't pass diagnostic switches to the regeneration command
Check headers as well as sources for generated files.
rust: Treat config inputs as implicit rebuild deps
Report programs that can't be started
---
 meta/recipes-devtools/gn/gn_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/gn/gn_git.bb b/meta/recipes-devtools/gn/gn_git.bb
index 6011ff6f12..f4f4abfed8 100644
--- a/meta/recipes-devtools/gn/gn_git.bb
+++ b/meta/recipes-devtools/gn/gn_git.bb
@@ -8,7 +8,7 @@ UPSTREAM_CHECK_COMMITS = "1"
 
 SRC_URI = "git://gn.googlesource.com/gn;protocol=https;branch=main \
 "
-SRCREV = "311003f8ea3500f8ce87c43ff61aec6f4066dac2"
+SRCREV = "7a47910abe409c182157155f733ce531710787b0"
 PV = "0+git"
 
 BB_GIT_SHALLOW = ""
-- 
2.47.1


--===============7462427449839753303==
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
DISTRO_VERSION       = "6.1.99+snapshot-a737ff1eef9c3e8569ec588f961cd28b8f5b81e6"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:a737ff1eef9c3e8569ec588f961cd28b8f5b81e6"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 83 Local 72 Mirrors 0 Missed 11 Current 271 (86% match, 96% complete)
done.
Removing 8 stale sstate objects for arch x86-64-v3...done.
Removing 1 stale sstate objects for arch qemux86_64...done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 892 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_fetch)
NOTE: recipe gn-0+git-r0: task do_fetch: Started
NOTE: recipe gn-0+git-r0: task do_fetch: Succeeded
NOTE: Running task 973 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_unpack)
NOTE: Running task 974 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_prepare_recipe_sysroot)
NOTE: recipe gn-0+git-r0: task do_unpack: Started
NOTE: recipe gn-0+git-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gn-0+git-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe gn-0+git-r0: task do_unpack: Succeeded
NOTE: Running task 975 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_patch)
NOTE: recipe gn-0+git-r0: task do_patch: Started
NOTE: recipe gn-0+git-r0: task do_patch: Succeeded
NOTE: Running task 976 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_deploy_source_date_epoch)
NOTE: Running task 977 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_populate_lic)
NOTE: recipe gn-0+git-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe gn-0+git-r0: task do_populate_lic: Started
NOTE: recipe gn-0+git-r0: task do_populate_lic: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_populate_lic unihash changed to 32e669a88727ba263a70b54286ad69cf4555b4e66cecdf2c8872bb05d50a2cf6
NOTE: recipe gn-0+git-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 978 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_configure)
NOTE: recipe gn-0+git-r0: task do_configure: Started
NOTE: recipe gn-0+git-r0: task do_configure: Succeeded
NOTE: Running task 979 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_compile)
NOTE: recipe gn-0+git-r0: task do_compile: Started
NOTE: recipe gn-0+git-r0: task do_compile: Succeeded
NOTE: Running task 980 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_install)
NOTE: recipe gn-0+git-r0: task do_install: Started
NOTE: recipe gn-0+git-r0: task do_install: Succeeded
NOTE: Running task 981 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_package)
NOTE: Running task 982 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_populate_sysroot)
NOTE: recipe gn-0+git-r0: task do_populate_sysroot: Started
NOTE: recipe gn-0+git-r0: task do_package: Started
NOTE: recipe gn-0+git-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_populate_sysroot unihash changed to 02c040e68539105a461929066484e7dca92ee531f7413b69290e1500d28860d8
NOTE: Setscene tasks completed
NOTE: recipe gn-0+git-r0: task do_package: Succeeded
NOTE: Running task 983 of 990 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_packagedata)
NOTE: recipe gn-0+git-r0: task do_packagedata: Started
NOTE: recipe gn-0+git-r0: task do_packagedata: Failed
NOTE: Tasks Summary: Attempted 983 tasks of which 971 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204132709.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204132709.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/gn/0+git/temp/log.do_packagedata.991372
Summary: There were 8 ERROR messages, returning a non-zero exit code.
ERROR: gn-0+git-r0 do_packagedata: QA Issue: Package version for package gn-src went backwards which would break package feeds (from 0:0+git0+311003f8ea-r0 to 0:0+git0+7a47910abe-r0) [version-going-backwards]
ERROR: gn-0+git-r0 do_packagedata: QA Issue: Package version for package gn-dbg went backwards which would break package feeds (from 0:0+git0+311003f8ea-r0 to 0:0+git0+7a47910abe-r0) [version-going-backwards]
ERROR: gn-0+git-r0 do_packagedata: QA Issue: Package version for package gn-staticdev went backwards which would break package feeds (from 0:0+git0+311003f8ea-r0 to 0:0+git0+7a47910abe-r0) [version-going-backwards]
ERROR: gn-0+git-r0 do_packagedata: QA Issue: Package version for package gn-dev went backwards which would break package feeds (from 0:0+git0+311003f8ea-r0 to 0:0+git0+7a47910abe-r0) [version-going-backwards]
ERROR: gn-0+git-r0 do_packagedata: QA Issue: Package version for package gn-doc went backwards which would break package feeds (from 0:0+git0+311003f8ea-r0 to 0:0+git0+7a47910abe-r0) [version-going-backwards]
ERROR: gn-0+git-r0 do_packagedata: QA Issue: Package version for package gn-locale went backwards which would break package feeds (from 0:0+git0+311003f8ea-r0 to 0:0+git0+7a47910abe-r0) [version-going-backwards]
ERROR: gn-0+git-r0 do_packagedata: QA Issue: Package version for package gn went backwards which would break package feeds (from 0:0+git0+311003f8ea-r0 to 0:0+git0+7a47910abe-r0) [version-going-backwards]
ERROR: gn-0+git-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/gn/0+git/temp/log.do_packagedata.991372
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gn/gn_git.bb:do_packagedata) failed with exit code '1'

--===============7462427449839753303==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-gn-upgrade-to-latest-revision.patch"

RnJvbSA3ZmI5MzkwMmQ2MGVhZjhkMDljYjczYzM0MjAwMDRlZmI1YzVmN2M1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMzoyODozOSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGdu
OiB1cGdyYWRlIHRvIGxhdGVzdCByZXZpc2lvbgoKQXBwbHkgcG9zdC1tZXJnZSBmZWVkYmFjayBv
biBDb21wYXRpYmlsaXR5TGV2ZWwuCkFkZCBDb21wYXRpYmlsaXR5TGV2ZWwgdHlwZSBmb3IgYmFj
a3dhcmRzLWluY29tcGF0aWJsZSBHTiBjaGFuZ2VzClJlbW92ZSB1bnVzZWQgc3JjL2Jhc2Uvc3Ry
aW5ncy9zdHJpbmdfdG9rZW5pemVyLmgKUmVwbGFjZSBTZW1hcGhvcmUgd2l0aCBzdGQ6OmNvdW50
aW5nX3NlbWFwaG9yZQpSZW1vdmUgQ29udGFpbnNLZXkgYW5kIGRlYWQgY29kZSBmcm9tIHN0bF91
dGlsLmgKRml4IHNvcnRpbmcgaW1wb3J0cyB3aXRoIGNvbW1lbnRzClJlbW92ZSB1bnVzZWQgbG9j
YWxzLCBmaWVsZHMsIHBhcmFtcyBpbiBzcmMvZ24KUmVtb3ZlIGJhc2U6OkVyYXNleyxJZn0gYW5k
IHVzZSBzdGQ6OmVyYXNlX2lmClJlbW92ZSByZWR1bmRhbnQgYmFzZTo6RWxhcHNlZFRpbWVyClJl
bW92ZSB1bnVzZWQgbWV0aG9kcyBpbiBjb21tYW5kcywgdG9vbHMsIHdyaXRlcnMKUmVwbGFjZSBi
YXNlOjpzcGFuIHdpdGggQysrMjAgc3RkOjpzcGFuCkRlbGV0ZSBpbmNvbXBsZXRlIEJ1aWxkU2V0
dGluZ3MvQXJncyBjb3B5IGN0b3JzCkVuYWJsZSB1bnVzZWQvdW5uZWVkZWQgbWVtYmVyIGZ1bmN0
aW9uIHdhcm5pbmdzClJlbW92ZSBzcmMvYmFzZS9udW1lcmljcy8KUmVtb3ZlIGxlZ2FjeSBPdXRw
dXRUeXBlIHNldHRlciBmcm9tIFRhcmdldC4KTWlncmF0ZSB0ZXN0cyB0byB1c2UgbmV3IFRhcmdl
dCBjb25zdHJ1Y3RvcgpNaWdyYXRlIHRhcmdldCBnZW5lcmF0b3JzIHRvIHVzZSB0aGUgbmV3IHRh
cmdldCBvdmVybG9hZApSZW1vdmUgLVduby1kZXByZWNhdGVkLWNvcHkgZnJvbSBidWlsZC9nZW4u
cHkKUmVtb3ZlIC1Xbm8tcmVkdW5kYW50LW1vdmUgYW5kIGZpeCB3YXJuaW5ncwpJbml0aWFsaXpl
IG91dHB1dCB0eXBlIGluIFRhcmdldCBjb25zdHJ1Y3Rvci4KTWFrZSBpdGVtIG5vbi1jb3B5YWJs
ZSBhbmQgbm9uLW1vdmFibGUuClJlbW92ZSAtV25vLXVudXNlZC12YXJpYWJsZSBhbmQgZml4IHdh
cm5pbmdzCnJ1c3Q6IE9taXQgbm9uLVJ1c3QgbGluayBkZXBzIGZyb20gcmxpYiBvcmRlci1vbmx5
IGRlcHMKQWxsb3cgdXNhZ2Ugb2Ygc3dpZnQgdG9vbCBvdXRwdXRzIGluIG90aGVyIHRhcmdldHMn
IGlucHV0cwpBbGxvdyBleHBhbnNpb24gb2Yge3tmcmFtZXdvcmtfZGlyc319IGluIHN3aWZ0IHRv
b2wKTWFrZSAiL0M6Lzxzb3VyY2Ugcm9vdD4iIHNvdXJjZS1yZWxhdGl2ZSBvbiBXaW5kb3dzCkRv
bid0IHBhc3MgYW4gZW1wdHkgcmVmc3BlYyB0byBnaXQgZmV0Y2ggaW4gZ24gdHJ5YnVpbGRzCkZp
eCBQeXRob24gcGF0aCBoYW5kbGluZyBhY3Jvc3MgV2luZG93cyBkcml2ZXMKQWRkIG15c2VsZiB0
byBHTiBvd25lcnMKUmVtb3ZlIHVuZGVmaW5lZCBkZWNsYXJhdGlvbnMgaW4gc3JjL2duIGhlYWRl
cnMKTW92ZSBpbmFjdGl2ZSBvd25lcnMgdG8gbGFzdCByZXNvcnQKRml4IHJlbGVhc2Ugc3RyaXBw
aW5nIGFuZCB0ZXN0X3dpdGhfc2NvcGUgdGFyZ2V0CkFkZCBkZXBfa2V5cyB0byBnZW5lcmF0ZWRf
ZmlsZSgpCkF2b2lkIHRlbXBvcmFyeSBhbGxvY2F0aW9ucyBpbiBTY29wZSBhbmQgVGVtcGxhdGUK
UmVtb3ZlIDE1IHVucmVmZXJlbmNlZCBmaWxlcyBpbiBiYXNlIGFuZCBidWlsZApBbGxvdyBzY3Jp
cHRfZXhlY3V0YWJsZSBpbiAuZ24gdG8gYmUgYSBsaXN0IG9mIHN0cmluZ3MKQWRkIHdhbGtfZGVw
cyB0byBnZW5lcmF0ZWRfZmlsZSgpCkRvbid0IHBhc3MgZGlhZ25vc3RpYyBzd2l0Y2hlcyB0byB0
aGUgcmVnZW5lcmF0aW9uIGNvbW1hbmQKQ2hlY2sgaGVhZGVycyBhcyB3ZWxsIGFzIHNvdXJjZXMg
Zm9yIGdlbmVyYXRlZCBmaWxlcy4KcnVzdDogVHJlYXQgY29uZmlnIGlucHV0cyBhcyBpbXBsaWNp
dCByZWJ1aWxkIGRlcHMKUmVwb3J0IHByb2dyYW1zIHRoYXQgY2FuJ3QgYmUgc3RhcnRlZAotLS0K
IG1ldGEvcmVjaXBlcy1kZXZ0b29scy9nbi9nbl9naXQuYmIgfCAyICstCiAxIGZpbGUgY2hhbmdl
ZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvZ24vZ25fZ2l0LmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2duL2duX2dp
dC5iYgppbmRleCA2MDExZmY2ZjEyLi5mNGY0YWJmZWQ4IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvZ24vZ25fZ2l0LmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9nbi9n
bl9naXQuYmIKQEAgLTgsNyArOCw3IEBAIFVQU1RSRUFNX0NIRUNLX0NPTU1JVFMgPSAiMSIKIAog
U1JDX1VSSSA9ICJnaXQ6Ly9nbi5nb29nbGVzb3VyY2UuY29tL2duO3Byb3RvY29sPWh0dHBzO2Jy
YW5jaD1tYWluIFwKICIKLVNSQ1JFViA9ICIzMTEwMDNmOGVhMzUwMGY4Y2U4N2M0M2ZmNjFhZWM2
ZjQwNjZkYWMyIgorU1JDUkVWID0gIjdhNDc5MTBhYmU0MDljMTgyMTU3MTU1ZjczM2NlNTMxNzEw
Nzg3YjAiCiBQViA9ICIwK2dpdCIKIAogQkJfR0lUX1NIQUxMT1cgPSAiIgotLSAKMi40Ny4xCgo=

--===============7462427449839753303==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="gn-changelog.txt"

Apply post-merge feedback on CompatibilityLevel.
Add CompatibilityLevel type for backwards-incompatible GN changes
Remove unused src/base/strings/string_tokenizer.h
Replace Semaphore with std::counting_semaphore
Remove ContainsKey and dead code from stl_util.h
Fix sorting imports with comments
Remove unused locals, fields, params in src/gn
Remove base::Erase{,If} and use std::erase_if
Remove redundant base::ElapsedTimer
Remove unused methods in commands, tools, writers
Replace base::span with C++20 std::span
Delete incomplete BuildSettings/Args copy ctors
Enable unused/unneeded member function warnings
Remove src/base/numerics/
Remove legacy OutputType setter from Target.
Migrate tests to use new Target constructor
Migrate target generators to use the new target overload
Remove -Wno-deprecated-copy from build/gen.py
Remove -Wno-redundant-move and fix warnings
Initialize output type in Target constructor.
Make item non-copyable and non-movable.
Remove -Wno-unused-variable and fix warnings
rust: Omit non-Rust link deps from rlib order-only deps
Allow usage of swift tool outputs in other targets' inputs
Allow expansion of {{framework_dirs}} in swift tool
Make "/C:/<source root>" source-relative on Windows
Don't pass an empty refspec to git fetch in gn trybuilds
Fix Python path handling across Windows drives
Add myself to GN owners
Remove undefined declarations in src/gn headers
Move inactive owners to last resort
Fix release stripping and test_with_scope target
Add dep_keys to generated_file()
Avoid temporary allocations in Scope and Template
Remove 15 unreferenced files in base and build
Allow script_executable in .gn to be a list of strings
Add walk_deps to generated_file()
Don't pass diagnostic switches to the regeneration command
Check headers as well as sources for generated files.
rust: Treat config inputs as implicit rebuild deps
Report programs that can't be started

--===============7462427449839753303==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/gn/gn-dbg: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-dbg: PKGSIZE changed from 120835784 to 120902760 (+0%)
packages/x86-64-v3-poky-linux/gn/gn-dev: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-dev: RRECOMMENDS: removed "gn (['= 0+git0+311003f8ea-r0'])", added "gn (['= 0+git0+7a47910abe-r0'])"
packages/x86-64-v3-poky-linux/gn/gn-doc: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-locale: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-src: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-src: FILELIST: removed "/usr/src/debug/gn/0+git/src/base/numerics/safe_conversions_impl.h /usr/src/debug/gn/0+git/src/base/numerics/safe_conversions.h /usr/src/debug/gn/0+git/src/base/containers/span.h /usr/src/debug/gn/0+git/src/base/strings/string_tokenizer.h /usr/src/debug/gn/0+git/src/base/numerics/checked_math.h /usr/src/debug/gn/0+git/src/base/timer/elapsed_timer.h /usr/src/debug/gn/0+git/src/base/timer/elapsed_timer.cc /usr/src/debug/gn/0+git/src/util/semaphore.h /usr/src/debug/gn/0+git/src/util/semaphore.cc /usr/src/debug/gn/0+git/src/base/numerics/checked_math_impl.h", added "/usr/src/debug/gn/0+git/src/gn/compatibility_level.cc /usr/src/debug/gn/0+git/src/gn/compatibility_level.h"
packages/x86-64-v3-poky-linux/gn/gn-src: PKGSIZE changed from 3442309 to 3329110 (-3%)
packages/x86-64-v3-poky-linux/gn/gn-staticdev: RDEPENDS: removed "gn-dev (['= 0+git0+311003f8ea-r0'])", added "gn-dev (['= 0+git0+7a47910abe-r0'])"
packages/x86-64-v3-poky-linux/gn/gn-staticdev: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn: PKGSIZE changed from 4403432 to 4415624 (+0%)

--===============7462427449839753303==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/gn/gn-dbg: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-dev: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-dev: RRECOMMENDS: removed "gn (['= 0+git0+311003f8ea-r0'])", added "gn (['= 0+git0+7a47910abe-r0'])"
packages/x86-64-v3-poky-linux/gn/gn-doc: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-locale: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-src: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-staticdev: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe
packages/x86-64-v3-poky-linux/gn/gn-staticdev: RDEPENDS: removed "gn-dev (['= 0+git0+311003f8ea-r0'])", added "gn-dev (['= 0+git0+7a47910abe-r0'])"
packages/x86-64-v3-poky-linux/gn/gn: PKGV changed from 0+git0+311003f8ea to 0+git0+7a47910abe

--===============7462427449839753303==--
