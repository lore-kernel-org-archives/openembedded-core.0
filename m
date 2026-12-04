Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3072.1796407252321392808
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=tDGy9var;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=3/WbT49G;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a242375eb9-b0bf4bad-5ba5-4906-a9e1-67a25786be3e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407254;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=a63xBKV5STKMthP85cOzL6KZezQhuiYlBA2O2wYMi8Q=;
	b=tDGy9varDbsMckAmgfIweZVg8hxgiHXOKYtXdrJP8b7cK23W+EQOhLUXIDVcbneh
	68xnqYPE4ccmb1bmgwGXKtanB/PlUMAlzV64yT92qSjLtk3Yvgb+6gnoiY0bMNcP4+X
	vqipFdxyOmQAgZRv4OTtbh4szLKj0v6FHXguQ2j0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407254;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=a63xBKV5STKMthP85cOzL6KZezQhuiYlBA2O2wYMi8Q=;
	b=3/WbT49Gkd11n4bNS/fbwH0ryXlPrn0aD5FXrLL9Xzq0XHGx50g18tP2uZrqTpg8
	F4zqcvxQHloMh9ursxdOEhJZdAyxiQOw3uMrENrvBpDwv87j3/gCKrqbGV2D8PzzH78
	s36w352tMyrnBqTx0p7vyhuon+nPzV8Bl69MqRwI=
Content-Type: multipart/mixed; boundary="===============7565917321049596141=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] puzzles: upgrading to 8291b0109dbc5d67042dea5b280dbb9905466bc1
 SUCCEEDED
Message-ID: <010101a242375eb9-b0bf4bad-5ba5-4906-a9e1-67a25786be3e-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:54 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252081

--===============7565917321049596141==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64

SGVsbG8sCgp0aGlzIGVtYWlsIGlzIGEgbm90aWZpY2F0aW9uIGZyb20gdGhlIEF1dG8gVXBncmFk
ZSBIZWxwZXIKdGhhdCB0aGUgYXV0b21hdGljIGF0dGVtcHQgdG8gdXBncmFkZSB0aGUgcmVjaXBl
KHMpICpwdXp6bGVzKiB0byAqODI5MWIwMTA5ZGJjNWQ2NzA0MmRlYTViMjgwZGJiOTkwNTQ2NmJj
MSogaGFzIFN1Y2NlZWRlZC4KCk5leHQgc3RlcHM6CiAgICAtIGFwcGx5IHRoZSBwYXRjaDogZ2l0
IGFtIDAwMDEtcHV6emxlcy11cGdyYWRlLXRvLWxhdGVzdC1yZXZpc2lvbi5wYXRjaAogICAgLSBj
aGVjayB0aGUgY2hhbmdlcyB0byB1cHN0cmVhbSBwYXRjaGVzIGFuZCBzdW1tYXJpemUgdGhlbSBp
biB0aGUgY29tbWl0IG1lc3NhZ2UsCiAgICAtIGNvbXBpbGUgYW4gaW1hZ2UgdGhhdCBjb250YWlu
cyB0aGUgcGFja2FnZQogICAgLSBwZXJmb3JtIHNvbWUgYmFzaWMgc2FuaXR5IHRlc3RzCiAgICAt
IGFtZW5kIHRoZSBwYXRjaCBhbmQgc2lnbiBpdCBvZmY6IGdpdCBjb21taXQgLXMgLS1yZXNldC1h
dXRob3IgLS1hbWVuZAogICAgLSBzZW5kIGl0IHRvIHRoZSBhcHByb3ByaWF0ZSBtYWlsaW5nIGxp
c3QKCkFsdGVybmF0aXZlbHksIGlmIHlvdSBiZWxpZXZlIHRoZSByZWNpcGUgc2hvdWxkIG5vdCBi
ZSB1cGdyYWRlZCBhdCB0aGlzIHRpbWUsCnlvdSBjYW4gZmlsbCBSRUNJUEVfTk9fVVBEQVRFX1JF
QVNPTiBpbiByZXNwZWN0aXZlIHJlY2lwZSBmaWxlIHNvIHRoYXQKYXV0b21hdGljIHVwZ3JhZGVz
IHdvdWxkIG5vIGxvbmdlciBiZSBhdHRlbXB0ZWQuCgpQbGVhc2UgcmV2aWV3IHRoZSBhdHRhY2hl
ZCBmaWxlcyBmb3IgZnVydGhlciBpbmZvcm1hdGlvbiBhbmQgYnVpbGQvdXBkYXRlIGZhaWx1cmVz
LgpBbnkgcHJvYmxlbSBwbGVhc2UgZmlsZSBhIGJ1ZyBhdCBodHRwczovL2J1Z3ppbGxhLnlvY3Rv
cHJvamVjdC5vcmcvZW50ZXJfYnVnLmNnaT9wcm9kdWN0PUF1dG9tYXRlZCUyMFVwZGF0ZSUyMEhh
bmRsZXIKClJlZ2FyZHMsClRoZSBVcGdyYWRlIEhlbHBlcgoKLS0gPjggLS0KRnJvbSBlYzExYzI3
MjdhNDdlNDc0YmRkYmFlYWIxMzFiODhkYjAwYjY1NTZiIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAw
MQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+CkRhdGU6IEZyaSwg
NCBEZWMgMjAyNiAxNjozOToxMiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB1enpsZXM6IHVwZ3Jh
ZGUgdG8gbGF0ZXN0IHJldmlzaW9uCk1JTUUtVmVyc2lvbjogMS4wCkNvbnRlbnQtVHlwZTogdGV4
dC9wbGFpbjsgY2hhcnNldD1VVEYtOApDb250ZW50LVRyYW5zZmVyLUVuY29kaW5nOiA4Yml0CgpN
ZXJnZSBtaW5vciBmaXhlcyBmcm9tIEpvbmFzIEvDtmxrZXIuCkZpeCBhIGdyYW1tYXIgbml0IGlu
IGludGVycHJldF9tb3ZlKCkgZG9jdW1lbnRhdGlvbi4KRG9jdW1lbnQgYm91bmRzIG9mIGBcU3ti
YWNrZW5kLWZldGNoLXByZXNldH1gIGEgc2hhZGUgbW9yZSBwcmVjaXNlbHkKVGVzdCBgbWlkZW5k
X3RleHRfZm9ybWF0YCBmcm9tIGBmdXp6cHV6ei5jYApGaXggY29tcGlsZSBlcnJvciB3aGVuIGlu
Y2x1ZGluZyBgbWF0Y2hpbmcuaGAgYmVmb3JlIGBwdXp6bGVzLmhgCkZpeCBhICJjb3JyZWN0bHkg
c3BlbGxlZCIgd3Jvbmcgd29yZCBpbiBhIGNvbW1lbnQgaW4gYHNvbG8uY2AKRml4IG1lbW9yeSBs
ZWFrcyBpbiBgbmV3Z2FtZV91bmRvX2Rlc2VyaWFsaXNlX2NoZWNrYCBpbiBgbWlkZW5kLmNgCkZp
eCBtZW1vcnkgbGVhayBpbiBgZ3RrLmNgIHdoZW4gZmFpbGluZyB0byBsb2FkIHByZWZlcmVuY2Vz
CkZpeCBgTU9WRV9VTlVTRURgIHZzLiBgTU9WRV9OT19FRkZFQ1RgIGRvY3VtZW50YXRpb24gaW4g
YGRldmVsLmJ1dGAKTWluZXM6IGFkZCBhIHVzZXIgcHJlZmVyZW5jZSBmb3IgcXVlc3Rpb24gbWFy
a3MuCi0tLQogbWV0YS9yZWNpcGVzLXNhdG8vcHV6emxlcy9wdXp6bGVzX2dpdC5iYiB8IDIgKy0K
IDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL21ldGEvcmVjaXBlcy1zYXRvL3B1enpsZXMvcHV6emxlc19naXQuYmIgYi9tZXRhL3JlY2lw
ZXMtc2F0by9wdXp6bGVzL3B1enpsZXNfZ2l0LmJiCmluZGV4IGQ3MDdjZGIwYzIuLjM0ZDdhM2Uz
NGIgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1zYXRvL3B1enpsZXMvcHV6emxlc19naXQuYmIK
KysrIGIvbWV0YS9yZWNpcGVzLXNhdG8vcHV6emxlcy9wdXp6bGVzX2dpdC5iYgpAQCAtMTAsNyAr
MTAsNyBAQCBSRVFVSVJFRF9ESVNUUk9fRkVBVFVSRVMgPSAieDExIgogU1JDX1VSSSA9ICJnaXQ6
Ly9naXQudGFydGFydXMub3JnL3NpbW9uL3B1enpsZXMuZ2l0O2JyYW5jaD1tYWluO3Byb3RvY29s
PWh0dHBzIgogCiBVUFNUUkVBTV9DSEVDS19DT01NSVRTID0gIjEiCi1TUkNSRVYgPSAiZWEwOTA5
OGQ3MWRiOTQ5MzUxNDM3ZWJhMTkyMDAzM2QzYTA4ZjQ5MSIKK1NSQ1JFViA9ICI4MjkxYjAxMDlk
YmM1ZDY3MDQyZGVhNWIyODBkYmI5OTA1NDY2YmMxIgogUEUgPSAiMiIKIFBWID0gIjAuMCtnaXQi
CiAKLS0gCjIuNDcuMQoK

--===============7565917321049596141==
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
DISTRO_VERSION       = "6.1.99+snapshot-082ee5dee642489c29625388e758bfc7e51eb640"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:082ee5dee642489c29625388e758bfc7e51eb640"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 190 Local 179 Mirrors 0 Missed 11 Current 1217 (94% match, 99% complete)
done.
Removing 10 stale sstate objects for arch x86-64-v3...done.
Removing 1 stale sstate objects for arch qemux86_64...done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 2955 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_fetch)
NOTE: recipe puzzles-2_0.0+git-r0: task do_fetch: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_fetch: Succeeded
NOTE: Running task 3304 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_unpack)
NOTE: Running task 3305 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_prepare_recipe_sysroot)
NOTE: recipe puzzles-2_0.0+git-r0: task do_unpack: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe puzzles-2_0.0+git-r0: task do_unpack: Succeeded
NOTE: Running task 3306 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_patch)
NOTE: recipe puzzles-2_0.0+git-r0: task do_patch: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_patch: Succeeded
NOTE: Running task 3307 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_deploy_source_date_epoch)
NOTE: Running task 3308 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_generate_toolchain_file)
NOTE: Running task 3309 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_populate_lic)
NOTE: recipe puzzles-2_0.0+git-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_generate_toolchain_file: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_populate_lic: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe puzzles-2_0.0+git-r0: task do_populate_lic: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_populate_lic unihash changed to f2aa94df4601f692903a172b2aa609d9504a764089411efc4a365613646dde10
NOTE: recipe puzzles-2_0.0+git-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 3310 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_configure)
NOTE: recipe puzzles-2_0.0+git-r0: task do_configure: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_configure: Succeeded
NOTE: Running task 3311 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_compile)
NOTE: recipe puzzles-2_0.0+git-r0: task do_compile: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_compile: Succeeded
NOTE: Running task 3312 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_install)
NOTE: recipe puzzles-2_0.0+git-r0: task do_install: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_install: Succeeded
NOTE: Running task 3313 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_package)
NOTE: Running task 3314 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_populate_sysroot)
NOTE: recipe puzzles-2_0.0+git-r0: task do_package: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_populate_sysroot: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_populate_sysroot unihash changed to 1ce712dc25d68bd034321b34a7112cf989b1bbe9e93c6596e5b4507a03b66ed6
NOTE: Setscene tasks completed
NOTE: recipe puzzles-2_0.0+git-r0: task do_package: Succeeded
NOTE: Running task 3315 of 3322 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_packagedata)
NOTE: recipe puzzles-2_0.0+git-r0: task do_packagedata: Started
NOTE: recipe puzzles-2_0.0+git-r0: task do_packagedata: Failed
NOTE: Tasks Summary: Attempted 3315 tasks of which 3302 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204163646.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204163646.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/puzzles/0.0+git/temp/log.do_packagedata.565953
Summary: There were 8 ERROR messages, returning a non-zero exit code.
ERROR: puzzles-2_0.0+git-r0 do_packagedata: QA Issue: Package version for package puzzles-src went backwards which would break package feeds (from 2:0.0+git0+ea09098d71-r0 to 2:0.0+git0+8291b0109d-r0) [version-going-backwards]
ERROR: puzzles-2_0.0+git-r0 do_packagedata: QA Issue: Package version for package puzzles-dbg went backwards which would break package feeds (from 2:0.0+git0+ea09098d71-r0 to 2:0.0+git0+8291b0109d-r0) [version-going-backwards]
ERROR: puzzles-2_0.0+git-r0 do_packagedata: QA Issue: Package version for package puzzles-staticdev went backwards which would break package feeds (from 2:0.0+git0+ea09098d71-r0 to 2:0.0+git0+8291b0109d-r0) [version-going-backwards]
ERROR: puzzles-2_0.0+git-r0 do_packagedata: QA Issue: Package version for package puzzles-dev went backwards which would break package feeds (from 2:0.0+git0+ea09098d71-r0 to 2:0.0+git0+8291b0109d-r0) [version-going-backwards]
ERROR: puzzles-2_0.0+git-r0 do_packagedata: QA Issue: Package version for package puzzles-doc went backwards which would break package feeds (from 2:0.0+git0+ea09098d71-r0 to 2:0.0+git0+8291b0109d-r0) [version-going-backwards]
ERROR: puzzles-2_0.0+git-r0 do_packagedata: QA Issue: Package version for package puzzles-locale went backwards which would break package feeds (from 2:0.0+git0+ea09098d71-r0 to 2:0.0+git0+8291b0109d-r0) [version-going-backwards]
ERROR: puzzles-2_0.0+git-r0 do_packagedata: QA Issue: Package version for package puzzles went backwards which would break package feeds (from 2:0.0+git0+ea09098d71-r0 to 2:0.0+git0+8291b0109d-r0) [version-going-backwards]
ERROR: puzzles-2_0.0+git-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/puzzles/0.0+git/temp/log.do_packagedata.565953
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-sato/puzzles/puzzles_git.bb:do_packagedata) failed with exit code '1'

--===============7565917321049596141==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="puzzles-changelog.txt"

TWVyZ2UgbWlub3IgZml4ZXMgZnJvbSBKb25hcyBLw7Zsa2VyLgpGaXggYSBncmFtbWFyIG5pdCBp
biBpbnRlcnByZXRfbW92ZSgpIGRvY3VtZW50YXRpb24uCkRvY3VtZW50IGJvdW5kcyBvZiBgXFN7
YmFja2VuZC1mZXRjaC1wcmVzZXR9YCBhIHNoYWRlIG1vcmUgcHJlY2lzZWx5ClRlc3QgYG1pZGVu
ZF90ZXh0X2Zvcm1hdGAgZnJvbSBgZnV6enB1enouY2AKRml4IGNvbXBpbGUgZXJyb3Igd2hlbiBp
bmNsdWRpbmcgYG1hdGNoaW5nLmhgIGJlZm9yZSBgcHV6emxlcy5oYApGaXggYSAiY29ycmVjdGx5
IHNwZWxsZWQiIHdyb25nIHdvcmQgaW4gYSBjb21tZW50IGluIGBzb2xvLmNgCkZpeCBtZW1vcnkg
bGVha3MgaW4gYG5ld2dhbWVfdW5kb19kZXNlcmlhbGlzZV9jaGVja2AgaW4gYG1pZGVuZC5jYApG
aXggbWVtb3J5IGxlYWsgaW4gYGd0ay5jYCB3aGVuIGZhaWxpbmcgdG8gbG9hZCBwcmVmZXJlbmNl
cwpGaXggYE1PVkVfVU5VU0VEYCB2cy4gYE1PVkVfTk9fRUZGRUNUYCBkb2N1bWVudGF0aW9uIGlu
IGBkZXZlbC5idXRgCk1pbmVzOiBhZGQgYSB1c2VyIHByZWZlcmVuY2UgZm9yIHF1ZXN0aW9uIG1h
cmtzLgo=

--===============7565917321049596141==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-puzzles-upgrade-to-latest-revision.patch"

RnJvbSBlYzExYzI3MjdhNDdlNDc0YmRkYmFlYWIxMzFiODhkYjAwYjY1NTZiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNjozOToxMiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB1
enpsZXM6IHVwZ3JhZGUgdG8gbGF0ZXN0IHJldmlzaW9uCk1JTUUtVmVyc2lvbjogMS4wCkNvbnRl
bnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD1VVEYtOApDb250ZW50LVRyYW5zZmVyLUVuY29k
aW5nOiA4Yml0CgpNZXJnZSBtaW5vciBmaXhlcyBmcm9tIEpvbmFzIEvDtmxrZXIuCkZpeCBhIGdy
YW1tYXIgbml0IGluIGludGVycHJldF9tb3ZlKCkgZG9jdW1lbnRhdGlvbi4KRG9jdW1lbnQgYm91
bmRzIG9mIGBcU3tiYWNrZW5kLWZldGNoLXByZXNldH1gIGEgc2hhZGUgbW9yZSBwcmVjaXNlbHkK
VGVzdCBgbWlkZW5kX3RleHRfZm9ybWF0YCBmcm9tIGBmdXp6cHV6ei5jYApGaXggY29tcGlsZSBl
cnJvciB3aGVuIGluY2x1ZGluZyBgbWF0Y2hpbmcuaGAgYmVmb3JlIGBwdXp6bGVzLmhgCkZpeCBh
ICJjb3JyZWN0bHkgc3BlbGxlZCIgd3Jvbmcgd29yZCBpbiBhIGNvbW1lbnQgaW4gYHNvbG8uY2AK
Rml4IG1lbW9yeSBsZWFrcyBpbiBgbmV3Z2FtZV91bmRvX2Rlc2VyaWFsaXNlX2NoZWNrYCBpbiBg
bWlkZW5kLmNgCkZpeCBtZW1vcnkgbGVhayBpbiBgZ3RrLmNgIHdoZW4gZmFpbGluZyB0byBsb2Fk
IHByZWZlcmVuY2VzCkZpeCBgTU9WRV9VTlVTRURgIHZzLiBgTU9WRV9OT19FRkZFQ1RgIGRvY3Vt
ZW50YXRpb24gaW4gYGRldmVsLmJ1dGAKTWluZXM6IGFkZCBhIHVzZXIgcHJlZmVyZW5jZSBmb3Ig
cXVlc3Rpb24gbWFya3MuCi0tLQogbWV0YS9yZWNpcGVzLXNhdG8vcHV6emxlcy9wdXp6bGVzX2dp
dC5iYiB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigt
KQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zYXRvL3B1enpsZXMvcHV6emxlc19naXQuYmIg
Yi9tZXRhL3JlY2lwZXMtc2F0by9wdXp6bGVzL3B1enpsZXNfZ2l0LmJiCmluZGV4IGQ3MDdjZGIw
YzIuLjM0ZDdhM2UzNGIgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1zYXRvL3B1enpsZXMvcHV6
emxlc19naXQuYmIKKysrIGIvbWV0YS9yZWNpcGVzLXNhdG8vcHV6emxlcy9wdXp6bGVzX2dpdC5i
YgpAQCAtMTAsNyArMTAsNyBAQCBSRVFVSVJFRF9ESVNUUk9fRkVBVFVSRVMgPSAieDExIgogU1JD
X1VSSSA9ICJnaXQ6Ly9naXQudGFydGFydXMub3JnL3NpbW9uL3B1enpsZXMuZ2l0O2JyYW5jaD1t
YWluO3Byb3RvY29sPWh0dHBzIgogCiBVUFNUUkVBTV9DSEVDS19DT01NSVRTID0gIjEiCi1TUkNS
RVYgPSAiZWEwOTA5OGQ3MWRiOTQ5MzUxNDM3ZWJhMTkyMDAzM2QzYTA4ZjQ5MSIKK1NSQ1JFViA9
ICI4MjkxYjAxMDlkYmM1ZDY3MDQyZGVhNWIyODBkYmI5OTA1NDY2YmMxIgogUEUgPSAiMiIKIFBW
ID0gIjAuMCtnaXQiCiAKLS0gCjIuNDcuMQoK

--===============7565917321049596141==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/puzzles/puzzles-dbg: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles-dbg: PKGSIZE changed from 24208664 to 24220232 (+0%)
packages/x86-64-v3-poky-linux/puzzles/puzzles-dev: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles-dev: RRECOMMENDS: removed "puzzles (['= 2:0.0+git0+ea09098d71-r0'])", added "puzzles (['= 2:0.0+git0+8291b0109d-r0'])"
packages/x86-64-v3-poky-linux/puzzles/puzzles-doc: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles-locale: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles-src: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles-src: PKGSIZE changed from 3987240 to 3989929 (+0%)
packages/x86-64-v3-poky-linux/puzzles/puzzles-staticdev: RDEPENDS: removed "puzzles-dev (['= 2:0.0+git0+ea09098d71-r0'])", added "puzzles-dev (['= 2:0.0+git0+8291b0109d-r0'])"
packages/x86-64-v3-poky-linux/puzzles/puzzles-staticdev: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles: PKGSIZE changed from 7744666 to 7748762 (+0%)

--===============7565917321049596141==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/puzzles/puzzles-dbg: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles-dev: RRECOMMENDS: removed "puzzles (['= 2:0.0+git0+ea09098d71-r0'])", added "puzzles (['= 2:0.0+git0+8291b0109d-r0'])"
packages/x86-64-v3-poky-linux/puzzles/puzzles-dev: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles-doc: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles-locale: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles-src: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles-staticdev: RDEPENDS: removed "puzzles-dev (['= 2:0.0+git0+ea09098d71-r0'])", added "puzzles-dev (['= 2:0.0+git0+8291b0109d-r0'])"
packages/x86-64-v3-poky-linux/puzzles/puzzles-staticdev: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d
packages/x86-64-v3-poky-linux/puzzles/puzzles: PKGV changed from 0.0+git0+ea09098d71 to 0.0+git0+8291b0109d

--===============7565917321049596141==--
