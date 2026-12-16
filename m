Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5348.1797404081331718698
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=JZjZBk12;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=hJGzCThS;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a27da1ba50-7a7eb2f2-789b-4e3b-8b99-bc66499a5cb1-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404080;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=m2GPoNHRTbANubiuTCT4Uo75wHFJRtiqwZYXrmN9Ayk=;
	b=JZjZBk12PGSmZWvzpvK7ioQ2LrST9++4Yv10hcLNuYeVnpAv8rRo6o/2jGuSbJ3q
	tQn1oQRbknhOCwP0KqC6ykECaEVCcjtCWOu8XTe69h73RUc4Akt0rsC26uxvhandTa6
	xA47G66JoWIsWk2mMUj3Yxe0xLvukqK97CZYcQNk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404080;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=m2GPoNHRTbANubiuTCT4Uo75wHFJRtiqwZYXrmN9Ayk=;
	b=hJGzCThSYSQHHLMkmFrmVqbXbNhY3b0QifkEU61rhSEPZMEsT9IzyZUntu7pjr8d
	r9VLVylPaAxgwoHP5fhmthVH/POJjsr50+PMCaav6aGJflqTYytjXLyEaAk5iu8EUoG
	hhLMHp0CrqoD/2jzrUNiLJWoZFBNxrIFypcbaH0A=
Content-Type: multipart/mixed; boundary="===============8816877509384990953=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] repo: upgrading to 2.75 SUCCEEDED
Message-ID: <010101a27da1ba50-7a7eb2f2-789b-4e3b-8b99-bc66499a5cb1-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:40 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253042

--===============8816877509384990953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *repo* to *2.75* has Succeeded.

Next steps:
    - apply the patch: git am 0001-repo-upgrade-2.74.1-2.75.patch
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
From 47e4c5df1a15484d67771aa9a90b47f410414af8 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 05:49:39 +0000
Subject: [PATCH] repo: upgrade 2.74.1 -> 2.75

tests: add E2E tests for linked git worktree support
subcmds: isolate linked worktrees in sync, wipe, and upload
project: read per-worktree state for linked git worktrees
git_command: keep git from drawing progress that cannot redraw
docs: say how to tell agent sessions apart in the logs
git_command, fetch: keep git and gcloud from waiting for a person
repo: stop at the remaining questions in an agent session
gc: do not ask for confirmation with --dry-run
upload: do not ask questions in an agent session
hooks: do not ask to approve hooks in an agent session
init: do not ask setup questions in an agent session
pager: do not start a pager in an agent session
repo: detect agent sessions and print plain output in them
progress, color: print plain output on dumb terminals
progress: print messages even when no progress is drawn
tests: e2e: let tests run repo on a terminal
sync: suppress default SmartSync on standalone or local manifests
sync: skip sync.smartsync=true without manifest-server
---
 meta/recipes-devtools/repo/{repo_2.74.1.bb => repo_2.75.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/repo/{repo_2.74.1.bb => repo_2.75.bb} (94%)

diff --git a/meta/recipes-devtools/repo/repo_2.74.1.bb b/meta/recipes-devtools/repo/repo_2.75.bb
similarity index 94%
rename from meta/recipes-devtools/repo/repo_2.74.1.bb
rename to meta/recipes-devtools/repo/repo_2.75.bb
index 3ac080c119..cf260f31a3 100644
--- a/meta/recipes-devtools/repo/repo_2.74.1.bb
+++ b/meta/recipes-devtools/repo/repo_2.75.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
 SRC_URI = "git://gerrit.googlesource.com/git-repo.git;protocol=https;branch=main;tag=v${PV} \
            "
-SRCREV = "83eb32ef8758d5f89bdc7237b7513e40cadd1409"
+SRCREV = "16f1a021f00cb62b8cc8b46e60b4a62060a37dac"
 
 MIRRORS += "git://gerrit.googlesource.com/git-repo.git git://github.com/GerritCodeReview/git-repo.git"
 
-- 
2.47.1


--===============8816877509384990953==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-repo-upgrade-2.74.1-2.75.patch"

RnJvbSA0N2U0YzVkZjFhMTU0ODRkNjc3NzFhYTlhOTBiNDdmNDEwNDE0YWY4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDU6NDk6MzkgKzAwMDAKU3ViamVjdDogW1BBVENIXSBy
ZXBvOiB1cGdyYWRlIDIuNzQuMSAtPiAyLjc1Cgp0ZXN0czogYWRkIEUyRSB0ZXN0cyBmb3IgbGlu
a2VkIGdpdCB3b3JrdHJlZSBzdXBwb3J0CnN1YmNtZHM6IGlzb2xhdGUgbGlua2VkIHdvcmt0cmVl
cyBpbiBzeW5jLCB3aXBlLCBhbmQgdXBsb2FkCnByb2plY3Q6IHJlYWQgcGVyLXdvcmt0cmVlIHN0
YXRlIGZvciBsaW5rZWQgZ2l0IHdvcmt0cmVlcwpnaXRfY29tbWFuZDoga2VlcCBnaXQgZnJvbSBk
cmF3aW5nIHByb2dyZXNzIHRoYXQgY2Fubm90IHJlZHJhdwpkb2NzOiBzYXkgaG93IHRvIHRlbGwg
YWdlbnQgc2Vzc2lvbnMgYXBhcnQgaW4gdGhlIGxvZ3MKZ2l0X2NvbW1hbmQsIGZldGNoOiBrZWVw
IGdpdCBhbmQgZ2Nsb3VkIGZyb20gd2FpdGluZyBmb3IgYSBwZXJzb24KcmVwbzogc3RvcCBhdCB0
aGUgcmVtYWluaW5nIHF1ZXN0aW9ucyBpbiBhbiBhZ2VudCBzZXNzaW9uCmdjOiBkbyBub3QgYXNr
IGZvciBjb25maXJtYXRpb24gd2l0aCAtLWRyeS1ydW4KdXBsb2FkOiBkbyBub3QgYXNrIHF1ZXN0
aW9ucyBpbiBhbiBhZ2VudCBzZXNzaW9uCmhvb2tzOiBkbyBub3QgYXNrIHRvIGFwcHJvdmUgaG9v
a3MgaW4gYW4gYWdlbnQgc2Vzc2lvbgppbml0OiBkbyBub3QgYXNrIHNldHVwIHF1ZXN0aW9ucyBp
biBhbiBhZ2VudCBzZXNzaW9uCnBhZ2VyOiBkbyBub3Qgc3RhcnQgYSBwYWdlciBpbiBhbiBhZ2Vu
dCBzZXNzaW9uCnJlcG86IGRldGVjdCBhZ2VudCBzZXNzaW9ucyBhbmQgcHJpbnQgcGxhaW4gb3V0
cHV0IGluIHRoZW0KcHJvZ3Jlc3MsIGNvbG9yOiBwcmludCBwbGFpbiBvdXRwdXQgb24gZHVtYiB0
ZXJtaW5hbHMKcHJvZ3Jlc3M6IHByaW50IG1lc3NhZ2VzIGV2ZW4gd2hlbiBubyBwcm9ncmVzcyBp
cyBkcmF3bgp0ZXN0czogZTJlOiBsZXQgdGVzdHMgcnVuIHJlcG8gb24gYSB0ZXJtaW5hbApzeW5j
OiBzdXBwcmVzcyBkZWZhdWx0IFNtYXJ0U3luYyBvbiBzdGFuZGFsb25lIG9yIGxvY2FsIG1hbmlm
ZXN0cwpzeW5jOiBza2lwIHN5bmMuc21hcnRzeW5jPXRydWUgd2l0aG91dCBtYW5pZmVzdC1zZXJ2
ZXIKLS0tCiBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcmVwby97cmVwb18yLjc0LjEuYmIgPT4gcmVw
b18yLjc1LmJifSB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxl
dGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9yZXBvL3tyZXBvXzIuNzQuMS5i
YiA9PiByZXBvXzIuNzUuYmJ9ICg5NCUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3JlcG8vcmVwb18yLjc0LjEuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcmVwby9yZXBv
XzIuNzUuYmIKc2ltaWxhcml0eSBpbmRleCA5NCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3JlcG8vcmVwb18yLjc0LjEuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29s
cy9yZXBvL3JlcG9fMi43NS5iYgppbmRleCAzYWMwODBjMTE5Li5jZjI2MGYzMWEzIDEwMDY0NAot
LS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcmVwby9yZXBvXzIuNzQuMS5iYgorKysgYi9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcmVwby9yZXBvXzIuNzUuYmIKQEAgLTExLDcgKzExLDcgQEAgTElD
X0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9M2I4M2VmOTYzODdmMTQ2NTVmYzg1
NGRkYzNjNmJkNTciCiAKIFNSQ19VUkkgPSAiZ2l0Oi8vZ2Vycml0Lmdvb2dsZXNvdXJjZS5jb20v
Z2l0LXJlcG8uZ2l0O3Byb3RvY29sPWh0dHBzO2JyYW5jaD1tYWluO3RhZz12JHtQVn0gXAogICAg
ICAgICAgICAiCi1TUkNSRVYgPSAiODNlYjMyZWY4NzU4ZDVmODliZGM3MjM3Yjc1MTNlNDBjYWRk
MTQwOSIKK1NSQ1JFViA9ICIxNmYxYTAyMWYwMGNiNjJiOGNjOGI0NmU2MGI0YTYyMDYwYTM3ZGFj
IgogCiBNSVJST1JTICs9ICJnaXQ6Ly9nZXJyaXQuZ29vZ2xlc291cmNlLmNvbS9naXQtcmVwby5n
aXQgZ2l0Oi8vZ2l0aHViLmNvbS9HZXJyaXRDb2RlUmV2aWV3L2dpdC1yZXBvLmdpdCIKIAotLSAK
Mi40Ny4xCgo=

--===============8816877509384990953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/repo: PKGV changed from 2.74.1 [default] to 2.75 [default]
packages/x86-64-v3-poky-linux/repo: PV changed from "2.74.1" to "2.75"
packages/x86-64-v3-poky-linux/repo: SRC_URI changed from "git://gerrit.googlesource.com/git-repo.git;protocol=https;branch=main;tag=v2.74.1" to "git://gerrit.googlesource.com/git-repo.git;protocol=https;branch=main;tag=v2.75"
packages/x86-64-v3-poky-linux/repo/repo-dbg: PKGV changed from 2.74.1 [default] to 2.75 [default]
packages/x86-64-v3-poky-linux/repo/repo-dbg: PV changed from "2.74.1" to "2.75"
packages/x86-64-v3-poky-linux/repo/repo-dev: PKGV changed from 2.74.1 [default] to 2.75 [default]
packages/x86-64-v3-poky-linux/repo/repo-dev: PV changed from "2.74.1" to "2.75"
packages/x86-64-v3-poky-linux/repo/repo-doc: PKGV changed from 2.74.1 [default] to 2.75 [default]
packages/x86-64-v3-poky-linux/repo/repo-doc: PV changed from "2.74.1" to "2.75"
packages/x86-64-v3-poky-linux/repo/repo-locale: PKGV changed from 2.74.1 [default] to 2.75 [default]
packages/x86-64-v3-poky-linux/repo/repo-locale: PV changed from "2.74.1" to "2.75"
packages/x86-64-v3-poky-linux/repo/repo-src: PKGV changed from 2.74.1 [default] to 2.75 [default]
packages/x86-64-v3-poky-linux/repo/repo-src: PV changed from "2.74.1" to "2.75"
packages/x86-64-v3-poky-linux/repo/repo-staticdev: PKGV changed from 2.74.1 [default] to 2.75 [default]
packages/x86-64-v3-poky-linux/repo/repo-staticdev: PV changed from "2.74.1" to "2.75"
packages/x86-64-v3-poky-linux/repo/repo: PKGV changed from 2.74.1 [default] to 2.75 [default]
packages/x86-64-v3-poky-linux/repo/repo: PV changed from "2.74.1" to "2.75"
packages/x86-64-v3-poky-linux/repo/repo: PKGSIZE changed from 47958 to 52326 (+9%)

--===============8816877509384990953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="repo-changelog.txt"

tests: add E2E tests for linked git worktree support
subcmds: isolate linked worktrees in sync, wipe, and upload
project: read per-worktree state for linked git worktrees
git_command: keep git from drawing progress that cannot redraw
docs: say how to tell agent sessions apart in the logs
git_command, fetch: keep git and gcloud from waiting for a person
repo: stop at the remaining questions in an agent session
gc: do not ask for confirmation with --dry-run
upload: do not ask questions in an agent session
hooks: do not ask to approve hooks in an agent session
init: do not ask setup questions in an agent session
pager: do not start a pager in an agent session
repo: detect agent sessions and print plain output in them
progress, color: print plain output on dumb terminals
progress: print messages even when no progress is drawn
tests: e2e: let tests run repo on a terminal
sync: suppress default SmartSync on standalone or local manifests
sync: skip sync.smartsync=true without manifest-server

--===============8816877509384990953==--
