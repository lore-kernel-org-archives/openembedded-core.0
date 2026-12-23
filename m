Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14231.1798044369106601796
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=M8SqMr36;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=tiPG8oDg;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a2a3cbbd77-d69a0e02-8247-40fe-a9ad-932309195d5d-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044368;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=dq4nc7eD03gUCMIU8R6cEKGTYC/yUAYPoo/Xsr3MYo0=;
	b=M8SqMr36Th/hOcYMjjU1GmHCQP+Ft3ROXdTILnqRX736uXqZ7sD5D+hs60C+PDeo
	yESKxgDJlhuq+jIizSEpCT4TrkktcugdBubqREeqwZPnqGkC7d9CYSv1Ya/Ma+TRVwf
	oBm8ipQDhSHlb33RNaLO1PYPqNQ8XFNsNbggLjAc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044368;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=dq4nc7eD03gUCMIU8R6cEKGTYC/yUAYPoo/Xsr3MYo0=;
	b=tiPG8oDgh2fxA3yV/GiVOFuZwK26okj6v6qDPAf7ht2vuLmmYeDqek8rxg1JiRQB
	hdPUuTz2Yk09my6P5NkLCDJP1xcKY/HOy0BlRLn06tZzvANMoftrsJGiPPop7j/mGTn
	zxupxqOjl4hVYf7v2QfJBHiFpv5dvVgy6khuUJwg=
Content-Type: multipart/mixed; boundary="===============0165740138186860018=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libslirp: upgrading to 4.9.9 SUCCEEDED
Message-ID: <010101a2a3cbbd77-d69a0e02-8247-40fe-a9ad-932309195d5d-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:08 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253614

--===============0165740138186860018==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libslirp* to *4.9.9* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libslirp-upgrade-4.9.8-4.9.9.patch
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
From da53ce602ca7cf82a13f2a0c82b5209ab441381e Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 23 Dec 2026 14:51:43 +0000
Subject: [PATCH] libslirp: upgrade 4.9.8 -> 4.9.9

## [4.9.9] - 2026-12-22
### Security
  - tcp_input: Avoid double-free when connect() fails with ECONNREFUSED
### Fixed
  - tftp: Only agree to a blksize that fits in one packet #112

[Unreleased]:
https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.9...master
[4.9.9]: https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.8...v4.9.9
---
 .../slirp/{libslirp_4.9.8.bb => libslirp_4.9.9.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/slirp/{libslirp_4.9.8.bb => libslirp_4.9.9.bb} (92%)

diff --git a/meta/recipes-connectivity/slirp/libslirp_4.9.8.bb b/meta/recipes-connectivity/slirp/libslirp_4.9.9.bb
similarity index 92%
rename from meta/recipes-connectivity/slirp/libslirp_4.9.8.bb
rename to meta/recipes-connectivity/slirp/libslirp_4.9.9.bb
index e0db931664..710a66f288 100644
--- a/meta/recipes-connectivity/slirp/libslirp_4.9.8.bb
+++ b/meta/recipes-connectivity/slirp/libslirp_4.9.9.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=f95a9bf4a7e411164fe843697ccda59e \
                     file://LICENSE;md5=cfea6044642fd63b90ce9d79f5db64d9"
 
 SRC_URI = "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "73e7e5f592966de8cda3479869328c3dd7a13ef8"
+SRCREV = "822342ad49160b59d73de802f2b93cb9d6ed0acc"
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 DEPENDS = "glib-2.0"
-- 
2.47.1


--===============0165740138186860018==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libslirp-changelog.txt"

## [4.9.9] - 2026-12-22
### Security
  - tcp_input: Avoid double-free when connect() fails with ECONNREFUSED
### Fixed
  - tftp: Only agree to a blksize that fits in one packet #112

[Unreleased]:
https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.9...master
[4.9.9]: https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.8...v4.9.9

--===============0165740138186860018==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libslirp-upgrade-4.9.8-4.9.9.patch"

RnJvbSBkYTUzY2U2MDJjYTdjZjgyYTEzZjJhMGM4MmI1MjA5YWI0NDEzODFlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTQ6NTE6NDMgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJzbGlycDogdXBncmFkZSA0LjkuOCAtPiA0LjkuOQoKIyMgWzQuOS45XSAtIDIwMjYtMTItMjIK
IyMjIFNlY3VyaXR5CiAgLSB0Y3BfaW5wdXQ6IEF2b2lkIGRvdWJsZS1mcmVlIHdoZW4gY29ubmVj
dCgpIGZhaWxzIHdpdGggRUNPTk5SRUZVU0VECiMjIyBGaXhlZAogIC0gdGZ0cDogT25seSBhZ3Jl
ZSB0byBhIGJsa3NpemUgdGhhdCBmaXRzIGluIG9uZSBwYWNrZXQgIzExMgoKW1VucmVsZWFzZWRd
OgpodHRwczovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvc2xpcnAvbGlic2xpcnAvY29tcGFyZS92
NC45LjkuLi5tYXN0ZXIKWzQuOS45XTogaHR0cHM6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL3Ns
aXJwL2xpYnNsaXJwL2NvbXBhcmUvdjQuOS44Li4udjQuOS45Ci0tLQogLi4uL3NsaXJwL3tsaWJz
bGlycF80LjkuOC5iYiA9PiBsaWJzbGlycF80LjkuOS5iYn0gICAgICAgICAgICAgIHwgMiArLQog
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0
YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9zbGlycC97bGlic2xpcnBfNC45LjguYmIgPT4gbGlic2xp
cnBfNC45LjkuYmJ9ICg5MiUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0
eS9zbGlycC9saWJzbGlycF80LjkuOC5iYiBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvc2xp
cnAvbGlic2xpcnBfNC45LjkuYmIKc2ltaWxhcml0eSBpbmRleCA5MiUKcmVuYW1lIGZyb20gbWV0
YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9zbGlycC9saWJzbGlycF80LjkuOC5iYgpyZW5hbWUgdG8g
bWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9zbGlycC9saWJzbGlycF80LjkuOS5iYgppbmRleCBl
MGRiOTMxNjY0Li43MTBhNjZmMjg4IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtY29ubmVjdGl2
aXR5L3NsaXJwL2xpYnNsaXJwXzQuOS44LmJiCisrKyBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZp
dHkvc2xpcnAvbGlic2xpcnBfNC45LjkuYmIKQEAgLTYsNyArNiw3IEBAIExJQ19GSUxFU19DSEtT
VU0gPSAiZmlsZTovL0NPUFlSSUdIVDttZDU9Zjk1YTliZjRhN2U0MTExNjRmZTg0MzY5N2NjZGE1
OWUgXAogICAgICAgICAgICAgICAgICAgICBmaWxlOi8vTElDRU5TRTttZDU9Y2ZlYTYwNDQ2NDJm
ZDYzYjkwY2U5ZDc5ZjVkYjY0ZDkiCiAKIFNSQ19VUkkgPSAiZ2l0Oi8vZ2l0bGFiLmZyZWVkZXNr
dG9wLm9yZy9zbGlycC9saWJzbGlycC5naXQ7cHJvdG9jb2w9aHR0cHM7YnJhbmNoPW1hc3Rlcjt0
YWc9diR7UFZ9IgotU1JDUkVWID0gIjczZTdlNWY1OTI5NjZkZThjZGEzNDc5ODY5MzI4YzNkZDdh
MTNlZjgiCitTUkNSRVYgPSAiODIyMzQyYWQ0OTE2MGI1OWQ3M2RlODAyZjJiOTNjYjlkNmVkMGFj
YyIKIFVQU1RSRUFNX0NIRUNLX0dJVFRBR1JFR0VYID0gInYoP1A8cHZlcj5cZCsoXC5cZCspKyki
CiAKIERFUEVORFMgPSAiZ2xpYi0yLjAiCi0tIAoyLjQ3LjEKCg==

--===============0165740138186860018==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libslirp: PV changed from "4.9.8" to "4.9.9"
packages/x86-64-v3-poky-linux/libslirp: SRC_URI changed from "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=master;tag=v4.9.8" to "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=master;tag=v4.9.9"
packages/x86-64-v3-poky-linux/libslirp: PKGV changed from 4.9.8 [default] to 4.9.9 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-dbg: PKGSIZE changed from 609232 to 609512 (+0%)
packages/x86-64-v3-poky-linux/libslirp/libslirp-dbg: PV changed from "4.9.8" to "4.9.9"
packages/x86-64-v3-poky-linux/libslirp/libslirp-dbg: PKGV changed from 4.9.8 [default] to 4.9.9 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-dev: PV changed from "4.9.8" to "4.9.9"
packages/x86-64-v3-poky-linux/libslirp/libslirp-dev: PKGV changed from 4.9.8 [default] to 4.9.9 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-doc: PV changed from "4.9.8" to "4.9.9"
packages/x86-64-v3-poky-linux/libslirp/libslirp-doc: PKGV changed from 4.9.8 [default] to 4.9.9 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-locale: PV changed from "4.9.8" to "4.9.9"
packages/x86-64-v3-poky-linux/libslirp/libslirp-locale: PKGV changed from 4.9.8 [default] to 4.9.9 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: PKGSIZE changed from 608881 to 609114 (+0%)
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: PV changed from "4.9.8" to "4.9.9"
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: PKGV changed from 4.9.8 [default] to 4.9.9 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: FILELIST: directory renamed /usr/src/debug/libslirp/4.9.8/src -> /usr/src/debug/libslirp/4.9.9/src
packages/x86-64-v3-poky-linux/libslirp/libslirp-staticdev: PV changed from "4.9.8" to "4.9.9"
packages/x86-64-v3-poky-linux/libslirp/libslirp-staticdev: PKGV changed from 4.9.8 [default] to 4.9.9 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp: PV changed from "4.9.8" to "4.9.9"
packages/x86-64-v3-poky-linux/libslirp/libslirp: PKGV changed from 4.9.8 [default] to 4.9.9 [default]

--===============0165740138186860018==--
