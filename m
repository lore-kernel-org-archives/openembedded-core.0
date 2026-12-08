Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6859.1796711195807869763
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:26:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=iROq+qbR;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=1/oAmef3;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a254552139-5ff7130d-fef8-4ec5-b9d8-a3e2dd11e4a9-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796711195;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=ASxLi2Dpd0JL04dUHgZ//BqmuwW8oKgYATwUhZ762oM=;
	b=iROq+qbRsmzCR5gWhJKiiAI02jE/rCSA7uySyRrh/LkSumKezNH7FgZuF3LVR+8/
	9+9YxmAOQsJfVb9qmzEE73LEHJ1L8ms+q+fHqWpqM6mA3s/DhLvBKicUGHXxW3gZ6Kb
	wlnbm7jFoTbTKA5YK7jK7T5daLoi4YFB+JSOnc4w=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796711195;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=ASxLi2Dpd0JL04dUHgZ//BqmuwW8oKgYATwUhZ762oM=;
	b=1/oAmef37h7FJJwnmH8vtzubDN8i0Xr7qYECyvJpZjln2cBpINPldNQFmBJRbkXy
	0H+7hM3lnCWzCrrl6m5mc8Eu1T3/0fiR/nJKd8V8FnyAz4zn5t4BlTi5aZTlXH7R0p8
	HPUBWD4APyvnKCROhPTawM7ucDSRJBkXO/dcJXFo=
Content-Type: multipart/mixed; boundary="===============1563274638233435824=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] bash-completion: upgrading to 2.19.0 SUCCEEDED
Message-ID: <010101a254552139-5ff7130d-fef8-4ec5-b9d8-a3e2dd11e4a9-000000@us-west-2.amazonses.com>
Date: Tue, 8 Dec 2026 06:26:34 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.08-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 06:26:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252234

--===============1563274638233435824==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *bash-completion* to *2.19.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-bash-completion-upgrade-2.18.0-2.19.0.patch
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
From 31a12012f324142d3fea98b793f5550fb66ff5e7 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 8 Dec 2026 05:49:35 +0000
Subject: [PATCH] bash-completion: upgrade 2.18.0 -> 2.19.0

## [2.19.0](https://github.com/scop/bash-completion/compare/2.18.0...2.19.0)
(2026-12-05)

### Features
### Bug Fixes
---
 .../{bash-completion_2.18.0.bb => bash-completion_2.19.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/bash-completion/{bash-completion_2.18.0.bb => bash-completion_2.19.0.bb} (92%)

diff --git a/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb b/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb
similarity index 92%
rename from meta/recipes-support/bash-completion/bash-completion_2.18.0.bb
rename to meta/recipes-support/bash-completion/bash-completion_2.19.0.bb
index c14681bc96..55ec126243 100644
--- a/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb
+++ b/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb
@@ -14,7 +14,7 @@ SECTION = "console/utils"
 
 SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BPN}-${PV}.tar.xz"
 
-SRC_URI[sha256sum] = "88bcf85124f77f74f2f2f8bcd16ac4382d807a827ede742a64940c7116aea33f"
+SRC_URI[sha256sum] = "2cd4103fedb5ab801d5dcee45fecc894a5452a76c9d4986039692b2f8899829f"
 GITHUB_BASE_URI = "https://github.com/scop/bash-completion/releases"
 
 PARALLEL_MAKE = ""
-- 
2.47.1


--===============1563274638233435824==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/bash-completion/bash-completion: FILELIST: added "/usr/share/bash-completion/completions-fallback/dockerfmt.bash /usr/share/bash-completion/completions-fallback/topgrade.bash /usr/share/bash-completion/completions-fallback/hermes.bash /usr/share/bash-completion/completions-fallback/awless.bash /usr/share/bash-completion/completions-fallback/go.bash /usr/share/bash-completion/completions-fallback/herdr.bash /usr/share/bash-completion/completions-fallback/sbx.bash /usr/share/bash-completion/completions-fallback/xh.bash /usr/share/bash-completion/completions-fallback/node.bash /usr/share/bash-completion/completions-fallback/nono.bash /usr/share/bash-completion/completions-fallback/pew.bash /usr/share/bash-completion/completions-fallback/taplo.bash /usr/share/bash-completion/completions-fallback/flutter.bash /usr/share/bash-completion/completions-fallback/pandoc.bash /usr/share/bash-completion/completions-fallback/pass-cli.bash /usr/share/bash-completion/com
 pletions-fallback/aws.bash /usr/share/bash-completion/completions-fallback/zizmor.bash /usr/share/bash-completion/completions-fallback/pipx.bash /usr/share/bash-completion/completions-fallback/prek.bash /usr/share/bash-completion/completions-fallback/svu.bash"

--===============1563274638233435824==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/bash-completion/bash-completion-dbg: PV changed from "2.18.0" to "2.19.0"
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-dbg: PKGV changed from 2.18.0 [default] to 2.19.0 [default]
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-dev: PV changed from "2.18.0" to "2.19.0"
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-dev: PKGV changed from 2.18.0 [default] to 2.19.0 [default]
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-doc: PV changed from "2.18.0" to "2.19.0"
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-doc: PKGV changed from 2.18.0 [default] to 2.19.0 [default]
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-extra: PV changed from "2.18.0" to "2.19.0"
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-extra: PKGV changed from 2.18.0 [default] to 2.19.0 [default]
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-locale: PV changed from "2.18.0" to "2.19.0"
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-locale: PKGV changed from 2.18.0 [default] to 2.19.0 [default]
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-src: PV changed from "2.18.0" to "2.19.0"
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-src: PKGV changed from 2.18.0 [default] to 2.19.0 [default]
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-staticdev: PV changed from "2.18.0" to "2.19.0"
packages/x86-64-v3-poky-linux/bash-completion/bash-completion-staticdev: PKGV changed from 2.18.0 [default] to 2.19.0 [default]
packages/x86-64-v3-poky-linux/bash-completion/bash-completion: PV changed from "2.18.0" to "2.19.0"
packages/x86-64-v3-poky-linux/bash-completion/bash-completion: PKGV changed from 2.18.0 [default] to 2.19.0 [default]
packages/x86-64-v3-poky-linux/bash-completion/bash-completion: FILELIST: added "/usr/share/bash-completion/completions-fallback/node.bash /usr/share/bash-completion/completions-fallback/nono.bash /usr/share/bash-completion/completions-fallback/herdr.bash /usr/share/bash-completion/completions-fallback/pew.bash /usr/share/bash-completion/completions-fallback/pass-cli.bash /usr/share/bash-completion/completions-fallback/taplo.bash /usr/share/bash-completion/completions-fallback/go.bash /usr/share/bash-completion/completions-fallback/hermes.bash /usr/share/bash-completion/completions-fallback/zizmor.bash /usr/share/bash-completion/completions-fallback/svu.bash /usr/share/bash-completion/completions-fallback/awless.bash /usr/share/bash-completion/completions-fallback/pandoc.bash /usr/share/bash-completion/completions-fallback/xh.bash /usr/share/bash-completion/completions-fallback/flutter.bash /usr/share/bash-completion/completions-fallback/prek.bash /usr/share/bash-completion/completion
 s-fallback/pipx.bash /usr/share/bash-completion/completions-fallback/topgrade.bash /usr/share/bash-completion/completions-fallback/dockerfmt.bash /usr/share/bash-completion/completions-fallback/aws.bash /usr/share/bash-completion/completions-fallback/sbx.bash"
packages/x86-64-v3-poky-linux/bash-completion/bash-completion: PKGSIZE changed from 1048173 to 1055330 (+1%)
packages/x86-64-v3-poky-linux/bash-completion: PV changed from "2.18.0" to "2.19.0"
packages/x86-64-v3-poky-linux/bash-completion: SRC_URI changed from "https://github.com/scop/bash-completion/releases/download/2.18.0/bash-completion-2.18.0.tar.xz" to "https://github.com/scop/bash-completion/releases/download/2.19.0/bash-completion-2.19.0.tar.xz"
packages/x86-64-v3-poky-linux/bash-completion: PKGV changed from 2.18.0 [default] to 2.19.0 [default]

--===============1563274638233435824==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-bash-completion-upgrade-2.18.0-2.19.0.patch"

RnJvbSAzMWExMjAxMmYzMjQxNDJkM2ZlYTk4Yjc5M2Y1NTUwZmI2NmZmNWU3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgOCBEZWMgMjAyNiAwNTo0OTozNSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGJh
c2gtY29tcGxldGlvbjogdXBncmFkZSAyLjE4LjAgLT4gMi4xOS4wCgojIyBbMi4xOS4wXShodHRw
czovL2dpdGh1Yi5jb20vc2NvcC9iYXNoLWNvbXBsZXRpb24vY29tcGFyZS8yLjE4LjAuLi4yLjE5
LjApCigyMDI2LTEyLTA1KQoKIyMjIEZlYXR1cmVzCiMjIyBCdWcgRml4ZXMKLS0tCiAuLi4ve2Jh
c2gtY29tcGxldGlvbl8yLjE4LjAuYmIgPT4gYmFzaC1jb21wbGV0aW9uXzIuMTkuMC5iYn0gICAg
fCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJl
bmFtZSBtZXRhL3JlY2lwZXMtc3VwcG9ydC9iYXNoLWNvbXBsZXRpb24ve2Jhc2gtY29tcGxldGlv
bl8yLjE4LjAuYmIgPT4gYmFzaC1jb21wbGV0aW9uXzIuMTkuMC5iYn0gKDkyJSkKCmRpZmYgLS1n
aXQgYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9iYXNoLWNvbXBsZXRpb24vYmFzaC1jb21wbGV0aW9u
XzIuMTguMC5iYiBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2Jhc2gtY29tcGxldGlvbi9iYXNoLWNv
bXBsZXRpb25fMi4xOS4wLmJiCnNpbWlsYXJpdHkgaW5kZXggOTIlCnJlbmFtZSBmcm9tIG1ldGEv
cmVjaXBlcy1zdXBwb3J0L2Jhc2gtY29tcGxldGlvbi9iYXNoLWNvbXBsZXRpb25fMi4xOC4wLmJi
CnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtc3VwcG9ydC9iYXNoLWNvbXBsZXRpb24vYmFzaC1jb21w
bGV0aW9uXzIuMTkuMC5iYgppbmRleCBjMTQ2ODFiYzk2Li41NWVjMTI2MjQzIDEwMDY0NAotLS0g
YS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9iYXNoLWNvbXBsZXRpb24vYmFzaC1jb21wbGV0aW9uXzIu
MTguMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9iYXNoLWNvbXBsZXRpb24vYmFzaC1j
b21wbGV0aW9uXzIuMTkuMC5iYgpAQCAtMTQsNyArMTQsNyBAQCBTRUNUSU9OID0gImNvbnNvbGUv
dXRpbHMiCiAKIFNSQ19VUkkgPSAiJHtHSVRIVUJfQkFTRV9VUkl9L2Rvd25sb2FkLyR7UFZ9LyR7
QlBOfS0ke1BWfS50YXIueHoiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI4OGJjZjg1MTI0Zjc3
Zjc0ZjJmMmY4YmNkMTZhYzQzODJkODA3YTgyN2VkZTc0MmE2NDk0MGM3MTE2YWVhMzNmIgorU1JD
X1VSSVtzaGEyNTZzdW1dID0gIjJjZDQxMDNmZWRiNWFiODAxZDVkY2VlNDVmZWNjODk0YTU0NTJh
NzZjOWQ0OTg2MDM5NjkyYjJmODg5OTgyOWYiCiBHSVRIVUJfQkFTRV9VUkkgPSAiaHR0cHM6Ly9n
aXRodWIuY29tL3Njb3AvYmFzaC1jb21wbGV0aW9uL3JlbGVhc2VzIgogCiBQQVJBTExFTF9NQUtF
ID0gIiIKLS0gCjIuNDcuMQoK

--===============1563274638233435824==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bash-completion-changelog.txt"

## [2.19.0](https://github.com/scop/bash-completion/compare/2.18.0...2.19.0)
(2026-12-05)

### Features
### Bug Fixes

--===============1563274638233435824==--
