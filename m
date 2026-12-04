Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3181.1796407243322765549
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=FqA3MJrM;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=ZsCHBjs0;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a242372ec7-d3559e08-c2a8-4b0d-b478-3a237ddd581b-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407242;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=l6ak2PW0eDqkJL0OEwoF0uo4bdyYHJ4foQ65SH0ASb0=;
	b=FqA3MJrM+tkWZqjRgAEJ6OQPHo0Mq/Yhjq03T1D1ugna+th/OzfX3vcov87Z70Uk
	ha0LneWX9o+AO5fXUIDH9ByIcxrLx+ymBORa/FODDczZtcAF4AwacvTBD7YEeSqbbb7
	xutxn4SXR9eQzHbR2tfxiqBvJIRg3t0UQq1VS7aE=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407242;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=l6ak2PW0eDqkJL0OEwoF0uo4bdyYHJ4foQ65SH0ASb0=;
	b=ZsCHBjs0QL6WLIHoy9DLX1J1PQDv+Q925XUQghtu9ZBWuH/6LAjMG6klXz1l5nUS
	bgme/KCWJm7qT8uVMXRqy72ysRBFb4KTv3uQ1//uTJLAFAbg8su1maVn1wIwKCAbPA8
	NkTLh/3udbtLdo1PnmVSZVP8VAJovN60iD+audIM=
Content-Type: multipart/mixed; boundary="===============5682932137188044329=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] pkgconf: upgrading to 3.0.11 SUCCEEDED
Message-ID: <010101a242372ec7-d3559e08-c2a8-4b0d-b478-3a237ddd581b-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:42 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252037

--===============5682932137188044329==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *pkgconf* to *3.0.11* has Succeeded.

Next steps:
    - apply the patch: git am 0001-pkgconf-upgrade-3.0.10-3.0.11.patch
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
From 0cf3988b42e08568722f593d45782009f60de53d Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 13:45:52 +0000
Subject: [PATCH] pkgconf: upgrade 3.0.10 -> 3.0.11

Changes from 3.0.10 to 3.0.11:
------------------------------
---
 .../pkgconf/{pkgconf_3.0.10.bb => pkgconf_3.0.11.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/pkgconf/{pkgconf_3.0.10.bb => pkgconf_3.0.11.bb} (97%)

diff --git a/meta/recipes-devtools/pkgconf/pkgconf_3.0.10.bb b/meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb
similarity index 97%
rename from meta/recipes-devtools/pkgconf/pkgconf_3.0.10.bb
rename to meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb
index e8746c1ceb..6e05dae2f3 100644
--- a/meta/recipes-devtools/pkgconf/pkgconf_3.0.10.bb
+++ b/meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb
@@ -20,7 +20,7 @@ SRC_URI = "\
     file://pkg-config-native.in \
     file://pkg-config-esdk.in \
 "
-SRC_URI[sha256sum] = "9371b2f6372da574d4c6dc96fe9b1463037bcf6afcb6671c1555afde7b17e2de"
+SRC_URI[sha256sum] = "d0cd841bc8e55b9da888106c00dc256d05b7d1d8e5a46f4be4eb4c5125bd2dc4"
 UPSTREAM_CHECK_REGEX = "pkgconf-(?P<pver>\d+\.\d+\.(?!9\d+)\d+)\.tar"
 
 inherit autotools pkgconfig
-- 
2.47.1


--===============5682932137188044329==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-pkgconf-upgrade-3.0.10-3.0.11.patch"

RnJvbSAwY2YzOTg4YjQyZTA4NTY4NzIyZjU5M2Q0NTc4MjAwOWY2MGRlNTNkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMzo0NTo1MiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHBr
Z2NvbmY6IHVwZ3JhZGUgMy4wLjEwIC0+IDMuMC4xMQoKQ2hhbmdlcyBmcm9tIDMuMC4xMCB0byAz
LjAuMTE6Ci0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQotLS0KIC4uLi9wa2djb25mL3tw
a2djb25mXzMuMC4xMC5iYiA9PiBwa2djb25mXzMuMC4xMS5iYn0gICAgICAgICAgICB8IDIgKy0K
IDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1l
dGEvcmVjaXBlcy1kZXZ0b29scy9wa2djb25mL3twa2djb25mXzMuMC4xMC5iYiA9PiBwa2djb25m
XzMuMC4xMS5iYn0gKDk3JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcGtn
Y29uZi9wa2djb25mXzMuMC4xMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9wa2djb25mL3Br
Z2NvbmZfMy4wLjExLmJiCnNpbWlsYXJpdHkgaW5kZXggOTclCnJlbmFtZSBmcm9tIG1ldGEvcmVj
aXBlcy1kZXZ0b29scy9wa2djb25mL3BrZ2NvbmZfMy4wLjEwLmJiCnJlbmFtZSB0byBtZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvcGtnY29uZi9wa2djb25mXzMuMC4xMS5iYgppbmRleCBlODc0NmMxY2Vi
Li42ZTA1ZGFlMmYzIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcGtnY29uZi9w
a2djb25mXzMuMC4xMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcGtnY29uZi9wa2dj
b25mXzMuMC4xMS5iYgpAQCAtMjAsNyArMjAsNyBAQCBTUkNfVVJJID0gIlwKICAgICBmaWxlOi8v
cGtnLWNvbmZpZy1uYXRpdmUuaW4gXAogICAgIGZpbGU6Ly9wa2ctY29uZmlnLWVzZGsuaW4gXAog
IgotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjkzNzFiMmY2MzcyZGE1NzRkNGM2ZGM5NmZlOWIxNDYz
MDM3YmNmNmFmY2I2NjcxYzE1NTVhZmRlN2IxN2UyZGUiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAi
ZDBjZDg0MWJjOGU1NWI5ZGE4ODgxMDZjMDBkYzI1NmQwNWI3ZDFkOGU1YTQ2ZjRiZTRlYjRjNTEy
NWJkMmRjNCIKIFVQU1RSRUFNX0NIRUNLX1JFR0VYID0gInBrZ2NvbmYtKD9QPHB2ZXI+XGQrXC5c
ZCtcLig/ITlcZCspXGQrKVwudGFyIgogCiBpbmhlcml0IGF1dG90b29scyBwa2djb25maWcKLS0g
CjIuNDcuMQoK

--===============5682932137188044329==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/pkgconf: PV changed from "3.0.10" to "3.0.11"
packages/x86-64-v3-poky-linux/pkgconf: SRC_URI changed from "https://distfiles.ariadne.space/pkgconf/pkgconf-3.0.10.tar.xz file://pkg-config-wrapper file://pkg-config-native.in file://pkg-config-esdk.in" to "https://distfiles.ariadne.space/pkgconf/pkgconf-3.0.11.tar.xz file://pkg-config-wrapper file://pkg-config-native.in file://pkg-config-esdk.in"
packages/x86-64-v3-poky-linux/pkgconf: PKGV changed from 3.0.10 [default] to 3.0.11 [default]
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-dbg: PV changed from "3.0.10" to "3.0.11"
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-dbg: PKGV changed from 3.0.10 [default] to 3.0.11 [default]
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-dbg: PKGSIZE changed from 793384 to 796464 (+0%)
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-dev: PV changed from "3.0.10" to "3.0.11"
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-dev: PKGV changed from 3.0.10 [default] to 3.0.11 [default]
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-doc: PV changed from "3.0.10" to "3.0.11"
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-doc: PKGV changed from 3.0.10 [default] to 3.0.11 [default]
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-doc: PKGSIZE changed from 68169 to 68189 (+0%)
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-locale: PV changed from "3.0.10" to "3.0.11"
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-locale: PKGV changed from 3.0.10 [default] to 3.0.11 [default]
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-src: PV changed from "3.0.10" to "3.0.11"
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-src: PKGV changed from 3.0.10 [default] to 3.0.11 [default]
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-src: PKGSIZE changed from 575605 to 578314 (+0%)
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-src: FILELIST: directory renamed /usr/src/debug/pkgconf/3.0.10/cli/spdxtool -> /usr/src/debug/pkgconf/3.0.11/cli/spdxtool, directory renamed /usr/src/debug/pkgconf/3.0.10/cli/bomtool -> /usr/src/debug/pkgconf/3.0.11/cli/bomtool, directory renamed /usr/src/debug/pkgconf/3.0.10/cli/pccritic -> /usr/src/debug/pkgconf/3.0.11/cli/pccritic, directory renamed /usr/src/debug/pkgconf/3.0.10/cli -> /usr/src/debug/pkgconf/3.0.11/cli, directory renamed /usr/src/debug/pkgconf/3.0.10/libpkgconf -> /usr/src/debug/pkgconf/3.0.11/libpkgconf
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-staticdev: PV changed from "3.0.10" to "3.0.11"
packages/x86-64-v3-poky-linux/pkgconf/pkgconf-staticdev: PKGV changed from 3.0.10 [default] to 3.0.11 [default]
packages/x86-64-v3-poky-linux/pkgconf/pkgconf: PV changed from "3.0.10" to "3.0.11"
packages/x86-64-v3-poky-linux/pkgconf/pkgconf: PKGV changed from 3.0.10 [default] to 3.0.11 [default]

--===============5682932137188044329==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="pkgconf-changelog.txt"

Changes from 3.0.10 to 3.0.11:
------------------------------

--===============5682932137188044329==--
