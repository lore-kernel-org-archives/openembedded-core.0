Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5146.1798867433514061407
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 21:23:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ZrMX/5IO;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=gZIlIpxS;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a2d4dab49d-83bc3c76-9947-45b2-819e-b84befa7b73e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798867432;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=6voWNDejLPEq71yI+HxviQjj5rAf0VPjYAfWYZIrceE=;
	b=ZrMX/5IOpmg2dja1KVxaOceh7LlQ7CxbntVPHkdgrz7SEjhptkMyTwx2TkUIYDM7
	NPGT0Hmm9cKAjMjSNQm3t0lF1D9N1QdrzeYfgBEF9bo6vZLIEic7ZO3yvgpgAK4Zp8B
	ka1bXWWm4LzOdRB0EObbKjlJFrR2YKJXw1pnBvzM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798867432;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=6voWNDejLPEq71yI+HxviQjj5rAf0VPjYAfWYZIrceE=;
	b=gZIlIpxSxdZFg1FISo99CSWRQCgj9OUAq41DAboFjC6oL2BIMoFYN5Baz6zE2rAp
	ndA1eg17B72zRURnOoCd2ExstDfmXVlS8dBw8Cuoj1YVyXm3lRhopcZHsk2yfD0o83L
	Vke0auo0UxAzwnIfMHrYwrsoRiDs1CeGY1O8jzYk=
Content-Type: multipart/mixed; boundary="===============1666053339136934124=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libslirp: upgrading to 4.9.10 SUCCEEDED
Message-ID: <010101a2d4dab49d-83bc3c76-9947-45b2-819e-b84befa7b73e-000000@us-west-2.amazonses.com>
Date: Sat, 2 Jan 2027 05:23:52 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2027.01.02-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 02 Jan 2027 05:24:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253917

--===============1666053339136934124==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libslirp* to *4.9.10* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libslirp-upgrade-4.9.9-4.9.10.patch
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
From 6b281bb6cd69d8b3a4c529b92404746a00ad0049 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 2 Jan 2027 05:07:47 +0000
Subject: [PATCH] libslirp: upgrade 4.9.9 -> 4.9.10

## [4.9.10] - 2027-01-02
### Security

  - ip_reass: Drop fragmented packets whose eventual size would overflow 16b
  - tcp_reass, tcp_input: Make sure sbuf has room for the incoming segments
  - tcp_input: Make sure ip_input/ip6_input properly truncated the buffer

[Unreleased]:
https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.10...master
[4.9.10]: https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.9...v4.9.10
---
 .../slirp/{libslirp_4.9.9.bb => libslirp_4.9.10.bb}             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/slirp/{libslirp_4.9.9.bb => libslirp_4.9.10.bb} (92%)

diff --git a/meta/recipes-connectivity/slirp/libslirp_4.9.9.bb b/meta/recipes-connectivity/slirp/libslirp_4.9.10.bb
similarity index 92%
rename from meta/recipes-connectivity/slirp/libslirp_4.9.9.bb
rename to meta/recipes-connectivity/slirp/libslirp_4.9.10.bb
index 710a66f288..a70c94f565 100644
--- a/meta/recipes-connectivity/slirp/libslirp_4.9.9.bb
+++ b/meta/recipes-connectivity/slirp/libslirp_4.9.10.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=f95a9bf4a7e411164fe843697ccda59e \
                     file://LICENSE;md5=cfea6044642fd63b90ce9d79f5db64d9"
 
 SRC_URI = "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "822342ad49160b59d73de802f2b93cb9d6ed0acc"
+SRCREV = "c9b428d7ab4ca06a3bc93b92d24b20b9b56d5fc6"
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 DEPENDS = "glib-2.0"
-- 
2.47.1


--===============1666053339136934124==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libslirp: SRC_URI changed from "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=master;tag=v4.9.9" to "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=master;tag=v4.9.10"
packages/x86-64-v3-poky-linux/libslirp: PV changed from "4.9.9" to "4.9.10"
packages/x86-64-v3-poky-linux/libslirp: PKGV changed from 4.9.9 [default] to 4.9.10 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-dbg: PKGSIZE changed from 609512 to 611736 (+0%)
packages/x86-64-v3-poky-linux/libslirp/libslirp-dbg: PV changed from "4.9.9" to "4.9.10"
packages/x86-64-v3-poky-linux/libslirp/libslirp-dbg: PKGV changed from 4.9.9 [default] to 4.9.10 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-dev: PKGSIZE changed from 16427 to 16430 (+0%)
packages/x86-64-v3-poky-linux/libslirp/libslirp-dev: PV changed from "4.9.9" to "4.9.10"
packages/x86-64-v3-poky-linux/libslirp/libslirp-dev: PKGV changed from 4.9.9 [default] to 4.9.10 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-doc: PV changed from "4.9.9" to "4.9.10"
packages/x86-64-v3-poky-linux/libslirp/libslirp-doc: PKGV changed from 4.9.9 [default] to 4.9.10 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-locale: PV changed from "4.9.9" to "4.9.10"
packages/x86-64-v3-poky-linux/libslirp/libslirp-locale: PKGV changed from 4.9.9 [default] to 4.9.10 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: FILELIST: directory renamed /usr/src/debug/libslirp/4.9.9/src -> /usr/src/debug/libslirp/4.9.10/src
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: PKGSIZE changed from 609114 to 609661 (+0%)
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: PV changed from "4.9.9" to "4.9.10"
packages/x86-64-v3-poky-linux/libslirp/libslirp-src: PKGV changed from 4.9.9 [default] to 4.9.10 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp-staticdev: PV changed from "4.9.9" to "4.9.10"
packages/x86-64-v3-poky-linux/libslirp/libslirp-staticdev: PKGV changed from 4.9.9 [default] to 4.9.10 [default]
packages/x86-64-v3-poky-linux/libslirp/libslirp: PV changed from "4.9.9" to "4.9.10"
packages/x86-64-v3-poky-linux/libslirp/libslirp: PKGV changed from 4.9.9 [default] to 4.9.10 [default]

--===============1666053339136934124==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libslirp-upgrade-4.9.9-4.9.10.patch"

RnJvbSA2YjI4MWJiNmNkNjlkOGIzYTRjNTI5YjkyNDA0NzQ2YTAwYWQwMDQ5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMiBKYW4gMjAyNyAwNTowNzo0NyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YnNsaXJwOiB1cGdyYWRlIDQuOS45IC0+IDQuOS4xMAoKIyMgWzQuOS4xMF0gLSAyMDI3LTAxLTAy
CiMjIyBTZWN1cml0eQoKICAtIGlwX3JlYXNzOiBEcm9wIGZyYWdtZW50ZWQgcGFja2V0cyB3aG9z
ZSBldmVudHVhbCBzaXplIHdvdWxkIG92ZXJmbG93IDE2YgogIC0gdGNwX3JlYXNzLCB0Y3BfaW5w
dXQ6IE1ha2Ugc3VyZSBzYnVmIGhhcyByb29tIGZvciB0aGUgaW5jb21pbmcgc2VnbWVudHMKICAt
IHRjcF9pbnB1dDogTWFrZSBzdXJlIGlwX2lucHV0L2lwNl9pbnB1dCBwcm9wZXJseSB0cnVuY2F0
ZWQgdGhlIGJ1ZmZlcgoKW1VucmVsZWFzZWRdOgpodHRwczovL2dpdGxhYi5mcmVlZGVza3RvcC5v
cmcvc2xpcnAvbGlic2xpcnAvY29tcGFyZS92NC45LjEwLi4ubWFzdGVyCls0LjkuMTBdOiBodHRw
czovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvc2xpcnAvbGlic2xpcnAvY29tcGFyZS92NC45Ljku
Li52NC45LjEwCi0tLQogLi4uL3NsaXJwL3tsaWJzbGlycF80LjkuOS5iYiA9PiBsaWJzbGlycF80
LjkuMTAuYmJ9ICAgICAgICAgICAgIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9zbGly
cC97bGlic2xpcnBfNC45LjkuYmIgPT4gbGlic2xpcnBfNC45LjEwLmJifSAoOTIlKQoKZGlmZiAt
LWdpdCBhL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvc2xpcnAvbGlic2xpcnBfNC45LjkuYmIg
Yi9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L3NsaXJwL2xpYnNsaXJwXzQuOS4xMC5iYgpzaW1p
bGFyaXR5IGluZGV4IDkyJQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L3Ns
aXJwL2xpYnNsaXJwXzQuOS45LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5
L3NsaXJwL2xpYnNsaXJwXzQuOS4xMC5iYgppbmRleCA3MTBhNjZmMjg4Li5hNzBjOTRmNTY1IDEw
MDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L3NsaXJwL2xpYnNsaXJwXzQuOS45
LmJiCisrKyBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvc2xpcnAvbGlic2xpcnBfNC45LjEw
LmJiCkBAIC02LDcgKzYsNyBAQCBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9DT1BZUklHSFQ7
bWQ1PWY5NWE5YmY0YTdlNDExMTY0ZmU4NDM2OTdjY2RhNTllIFwKICAgICAgICAgICAgICAgICAg
ICAgZmlsZTovL0xJQ0VOU0U7bWQ1PWNmZWE2MDQ0NjQyZmQ2M2I5MGNlOWQ3OWY1ZGI2NGQ5Igog
CiBTUkNfVVJJID0gImdpdDovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvc2xpcnAvbGlic2xpcnAu
Z2l0O3Byb3RvY29sPWh0dHBzO2JyYW5jaD1tYXN0ZXI7dGFnPXYke1BWfSIKLVNSQ1JFViA9ICI4
MjIzNDJhZDQ5MTYwYjU5ZDczZGU4MDJmMmI5M2NiOWQ2ZWQwYWNjIgorU1JDUkVWID0gImM5YjQy
OGQ3YWI0Y2EwNmEzYmM5M2I5MmQyNGIyMGI5YjU2ZDVmYzYiCiBVUFNUUkVBTV9DSEVDS19HSVRU
QUdSRUdFWCA9ICJ2KD9QPHB2ZXI+XGQrKFwuXGQrKSspIgogCiBERVBFTkRTID0gImdsaWItMi4w
IgotLSAKMi40Ny4xCgo=

--===============1666053339136934124==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libslirp-changelog.txt"

## [4.9.10] - 2027-01-02
### Security

  - ip_reass: Drop fragmented packets whose eventual size would overflow 16b
  - tcp_reass, tcp_input: Make sure sbuf has room for the incoming segments
  - tcp_input: Make sure ip_input/ip6_input properly truncated the buffer

[Unreleased]:
https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.10...master
[4.9.10]: https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.9...v4.9.10

--===============1666053339136934124==--
