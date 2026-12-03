Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7752.1796275672416123434
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 21:27:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=q1CvjFCN;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=n3x1EYxx;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a23a5f91d5-65481188-f99d-4b74-a5c6-edba0eaa65d0-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796275671;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=nC4h8H4uNR5RvaSmc/wcMqQc1LIeL8MyFoa6B8/P2no=;
	b=q1CvjFCNaj+JSyBVYOaOUo81cQBMmIezvNjSibifeIDsbBXBvC576O+pFD5UwIwv
	EPj70wRs8BiSYMjaGsSLf96i+RFbf6XvC1qcFt0t3/DpQE9cyr9c1v2KxnRhUBHaWf6
	2akaXttcr4iDch43gZxxf/qldki8eQ13XFNnj1mA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796275671;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=nC4h8H4uNR5RvaSmc/wcMqQc1LIeL8MyFoa6B8/P2no=;
	b=n3x1EYxxmnnXjZB5pB+ergoLG80oagubLSFmhuvisq/zi3TgVqYGdMxD7DjFMUyy
	WMvawJKvI+qioaqaFXSnDjkWAcii6wTa+tgJwwdGDUIYyAGXUyIKQOhJFBk3RmyaER9
	s48P5a9f28AC+UFDIlti3lHHvX1Dh4IIGyn12dms=
Content-Type: multipart/mixed; boundary="===============8370766606314624904=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libslirp: upgrading to 4.9.8 SUCCEEDED
Message-ID: <010101a23a5f91d5-65481188-f99d-4b74-a5c6-edba0eaa65d0-000000@us-west-2.amazonses.com>
Date: Thu, 3 Dec 2026 05:27:51 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.03-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 05:28:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251868

--===============8370766606314624904==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libslirp* to *4.9.8* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libslirp-upgrade-4.9.7-4.9.8.patch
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
From cadfbd75abca948a92649c7df5574466f35b18a8 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 3 Dec 2026 05:15:11 +0000
Subject: [PATCH] libslirp: upgrade 4.9.7 -> 4.9.8

## [4.9.8] - 2026-12-03
### Security
  - Always enable keep alive probing for half-closed connections #110 #86
### Fixed

  - Fix freeing buffers on slirp_remove_hostfwd/slirp_remove_hostxfwd.
  - tcp_connect: Fix closing the listening socket #108

[Unreleased]:
https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.8...master
[4.9.8]: https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.7...v4.9.8
---
 .../slirp/{libslirp_4.9.7.bb => libslirp_4.9.8.bb}            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-connectivity/slirp/{libslirp_4.9.7.bb => libslirp_4.9.8.bb} (86%)

diff --git a/meta/recipes-connectivity/slirp/libslirp_4.9.7.bb b/meta/recipes-connectivity/slirp/libslirp_4.9.8.bb
similarity index 86%
rename from meta/recipes-connectivity/slirp/libslirp_4.9.7.bb
rename to meta/recipes-connectivity/slirp/libslirp_4.9.8.bb
index 11e6679dea..e0db931664 100644
--- a/meta/recipes-connectivity/slirp/libslirp_4.9.7.bb
+++ b/meta/recipes-connectivity/slirp/libslirp_4.9.8.bb
@@ -5,8 +5,8 @@ LICENSE = "BSD-3-Clause AND MIT"
 LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=f95a9bf4a7e411164fe843697ccda59e \
                     file://LICENSE;md5=cfea6044642fd63b90ce9d79f5db64d9"
 
-SRC_URI = "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=stable-4.9;tag=v${PV}"
-SRCREV = "ce12dcddf710a71dc0de6450ec95edbadf8e9f66"
+SRC_URI = "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=master;tag=v${PV}"
+SRCREV = "73e7e5f592966de8cda3479869328c3dd7a13ef8"
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 DEPENDS = "glib-2.0"
-- 
2.47.1


--===============8370766606314624904==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libslirp: PKGV changed from 4.9.7 [default] to 4.9.8 [default]
packages/x86-64-v3-poky-linux/libslirp: SRC_URI changed from "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=stable-4.9;tag=v4.9.7" to "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=master;tag=v4.9.8"
packages/x86-64-v3-poky-linux/libslirp: PV changed from "4.9.7" to "4.9.8"
packages/x86-64-v3-poky-linux/libslirp/libslirp-dbg: PKGV changed from 4.9.7 [default] to 4.9.8 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-dbg: PKGSIZE changed from 609128 to 609232 (+0%)
packages/x86-64-v3-poky-linux/libslirp/libslirp-dbg: PV changed from "4.9.7" to "4.9.8"
packages/x86-64-v3-poky-linux/libslirp/libslirp-dev: PKGV changed from 4.9.7 [default] to 4.9.8 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-dev: PV changed from "4.9.7" to "4.9.8"
packages/x86-64-v3-poky-linux/libslirp/libslirp-doc: PKGV changed from 4.9.7 [default] to 4.9.8 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-doc: PV changed from "4.9.7" to "4.9.8"
packages/x86-64-v3-poky-linux/libslirp/libslirp-locale: PKGV changed from 4.9.7 [default] to 4.9.8 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-locale: PV changed from "4.9.7" to "4.9.8"
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: PKGV changed from 4.9.7 [default] to 4.9.8 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: FILELIST: directory renamed /usr/src/debug/libslirp/4.9.7/src -> /usr/src/debug/libslirp/4.9.8/src
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: PKGSIZE changed from 607597 to 608881 (+0%)
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: PV changed from "4.9.7" to "4.9.8"
packages/x86-64-v3-poky-linux/libslirp/libslirp-staticdev: PKGV changed from 4.9.7 [default] to 4.9.8 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-staticdev: PV changed from "4.9.7" to "4.9.8"
packages/x86-64-v3-poky-linux/libslirp/libslirp: PKGV changed from 4.9.7 [default] to 4.9.8 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp: PV changed from "4.9.7" to "4.9.8"

--===============8370766606314624904==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libslirp-changelog.txt"

## [4.9.8] - 2026-12-03
### Security
  - Always enable keep alive probing for half-closed connections #110 #86
### Fixed

  - Fix freeing buffers on slirp_remove_hostfwd/slirp_remove_hostxfwd.
  - tcp_connect: Fix closing the listening socket #108

[Unreleased]:
https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.8...master
[4.9.8]: https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.7...v4.9.8

--===============8370766606314624904==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libslirp-upgrade-4.9.7-4.9.8.patch"

RnJvbSBjYWRmYmQ3NWFiY2E5NDhhOTI2NDljN2RmNTU3NDQ2NmYzNWIxOGE4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMyBEZWMgMjAyNiAwNToxNToxMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YnNsaXJwOiB1cGdyYWRlIDQuOS43IC0+IDQuOS44CgojIyBbNC45LjhdIC0gMjAyNi0xMi0wMwoj
IyMgU2VjdXJpdHkKICAtIEFsd2F5cyBlbmFibGUga2VlcCBhbGl2ZSBwcm9iaW5nIGZvciBoYWxm
LWNsb3NlZCBjb25uZWN0aW9ucyAjMTEwICM4NgojIyMgRml4ZWQKCiAgLSBGaXggZnJlZWluZyBi
dWZmZXJzIG9uIHNsaXJwX3JlbW92ZV9ob3N0ZndkL3NsaXJwX3JlbW92ZV9ob3N0eGZ3ZC4KICAt
IHRjcF9jb25uZWN0OiBGaXggY2xvc2luZyB0aGUgbGlzdGVuaW5nIHNvY2tldCAjMTA4CgpbVW5y
ZWxlYXNlZF06Cmh0dHBzOi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9zbGlycC9saWJzbGlycC9j
b21wYXJlL3Y0LjkuOC4uLm1hc3RlcgpbNC45LjhdOiBodHRwczovL2dpdGxhYi5mcmVlZGVza3Rv
cC5vcmcvc2xpcnAvbGlic2xpcnAvY29tcGFyZS92NC45LjcuLi52NC45LjgKLS0tCiAuLi4vc2xp
cnAve2xpYnNsaXJwXzQuOS43LmJiID0+IGxpYnNsaXJwXzQuOS44LmJifSAgICAgICAgICAgIHwg
NCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQog
cmVuYW1lIG1ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvc2xpcnAve2xpYnNsaXJwXzQuOS43LmJi
ID0+IGxpYnNsaXJwXzQuOS44LmJifSAoODYlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1j
b25uZWN0aXZpdHkvc2xpcnAvbGlic2xpcnBfNC45LjcuYmIgYi9tZXRhL3JlY2lwZXMtY29ubmVj
dGl2aXR5L3NsaXJwL2xpYnNsaXJwXzQuOS44LmJiCnNpbWlsYXJpdHkgaW5kZXggODYlCnJlbmFt
ZSBmcm9tIG1ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvc2xpcnAvbGlic2xpcnBfNC45LjcuYmIK
cmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvc2xpcnAvbGlic2xpcnBfNC45Ljgu
YmIKaW5kZXggMTFlNjY3OWRlYS4uZTBkYjkzMTY2NCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVz
LWNvbm5lY3Rpdml0eS9zbGlycC9saWJzbGlycF80LjkuNy5iYgorKysgYi9tZXRhL3JlY2lwZXMt
Y29ubmVjdGl2aXR5L3NsaXJwL2xpYnNsaXJwXzQuOS44LmJiCkBAIC01LDggKzUsOCBAQCBMSUNF
TlNFID0gIkJTRC0zLUNsYXVzZSBBTkQgTUlUIgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8v
Q09QWVJJR0hUO21kNT1mOTVhOWJmNGE3ZTQxMTE2NGZlODQzNjk3Y2NkYTU5ZSBcCiAgICAgICAg
ICAgICAgICAgICAgIGZpbGU6Ly9MSUNFTlNFO21kNT1jZmVhNjA0NDY0MmZkNjNiOTBjZTlkNzlm
NWRiNjRkOSIKIAotU1JDX1VSSSA9ICJnaXQ6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL3NsaXJw
L2xpYnNsaXJwLmdpdDtwcm90b2NvbD1odHRwczticmFuY2g9c3RhYmxlLTQuOTt0YWc9diR7UFZ9
IgotU1JDUkVWID0gImNlMTJkY2RkZjcxMGE3MWRjMGRlNjQ1MGVjOTVlZGJhZGY4ZTlmNjYiCitT
UkNfVVJJID0gImdpdDovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvc2xpcnAvbGlic2xpcnAuZ2l0
O3Byb3RvY29sPWh0dHBzO2JyYW5jaD1tYXN0ZXI7dGFnPXYke1BWfSIKK1NSQ1JFViA9ICI3M2U3
ZTVmNTkyOTY2ZGU4Y2RhMzQ3OTg2OTMyOGMzZGQ3YTEzZWY4IgogVVBTVFJFQU1fQ0hFQ0tfR0lU
VEFHUkVHRVggPSAidig/UDxwdmVyPlxkKyhcLlxkKykrKSIKIAogREVQRU5EUyA9ICJnbGliLTIu
MCIKLS0gCjIuNDcuMQoK

--===============8370766606314624904==--
