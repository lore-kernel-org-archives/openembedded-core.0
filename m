Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3176.1796407238320736170
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ecxxXcRb;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=cMoSfZPJ;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a2423722a0-359c68ff-3681-4f04-9e95-891978e90a00-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407239;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=wDYr4pduKJTE0MGrGKEc/yDOwU1SMOczgM7gy2VRNlI=;
	b=ecxxXcRbQ4HPObvUqQtC3aqVfzIEk2aeFBoOzsK1Kga93YIN32Swqg05spsN70cH
	qIJ3T03X3wqcRelau8An0yhf6+NNNAT/irrq2h368s+MaQ5Devuw7LA/xFvGRudtXLE
	04Rb+5MLM2gqRNprhzNCrb+tBL1kKwTqDuy7eMZg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407239;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=wDYr4pduKJTE0MGrGKEc/yDOwU1SMOczgM7gy2VRNlI=;
	b=cMoSfZPJApskyhjI73juD51NBMaj5MiMv0DwfDxcsermyHU2uGoqL4VQ38QLKjKk
	Y3Q4iga5KMp4kOJ7QdeXtUmR4y4bM2LAas2N/7mBm1hzktyfGVdaMCbfTVkNZD/LGys
	awXG9UHPeQ7LbYKhK+8a+ZuW1I7Np6aKFoqKx75o=
Content-Type: multipart/mixed; boundary="===============7378196204995161563=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Stefano Babic <sbabic@nabladev.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libubootenv: upgrading to 0.3.8 SUCCEEDED
Message-ID: <010101a2423722a0-359c68ff-3681-4f04-9e95-891978e90a00-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:39 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252022

--===============7378196204995161563==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libubootenv* to *0.3.8* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libubootenv-upgrade-0.3.7-0.3.8.patch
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
From 2baed4a20065d8edc8531caf08ec746a08b961e5 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 11:49:01 +0000
Subject: [PATCH] libubootenv: upgrade 0.3.7 -> 0.3.8

Prepare 0.3.8
change default location of lock file to /run/fw_printenv.lock
do not create lock file with access for others
extended_config: Reject YAML configs with more than two devices
uboot_env: Handle snprintf() truncation case in .flags serialization
uboot_env: Reject too small configured environment sizes
uboot_env: Fix environment read bounds check on missing NUL terminator
uboot_env: Add comment for missing MAC / IP validation
uboot_env: Fix libuboot_validate_flags() boolean type validation
uboot_env: Reject empty strings in validate_int()
uboot_env: Handle environment cannot be locked
uboot_env: Add default FreeBSD lock file path
uboot_env: Fix Wswitch compiler warnings
extended_config: Remove unused STATE_NKEY
extended_config: Fix switch-case STATE_STOP indendation
Add ENODATA #define on FreeBSD
libubootenv: fix UBI sysfs parsing
---
 .../u-boot/{libubootenv_0.3.7.bb => libubootenv_0.3.8.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-bsp/u-boot/{libubootenv_0.3.7.bb => libubootenv_0.3.8.bb} (94%)

diff --git a/meta/recipes-bsp/u-boot/libubootenv_0.3.7.bb b/meta/recipes-bsp/u-boot/libubootenv_0.3.8.bb
similarity index 94%
rename from meta/recipes-bsp/u-boot/libubootenv_0.3.7.bb
rename to meta/recipes-bsp/u-boot/libubootenv_0.3.8.bb
index 854814139e..f1a77d8f8c 100644
--- a/meta/recipes-bsp/u-boot/libubootenv_0.3.7.bb
+++ b/meta/recipes-bsp/u-boot/libubootenv_0.3.8.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://LICENSES/LGPL-2.1-or-later.txt;md5=4fbd65380cdd255951
 SECTION = "libs"
 
 SRC_URI = "git://github.com/sbabic/libubootenv;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "1e3511ed77f794ee5decc0974d54c8e5af26f64c"
+SRCREV = "cee53dc417462b5ec20a328e55cd860aef70fd25"
 
 inherit cmake lib_package
 
-- 
2.47.1


--===============7378196204995161563==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libubootenv-changelog.txt"

Prepare 0.3.8
change default location of lock file to /run/fw_printenv.lock
do not create lock file with access for others
extended_config: Reject YAML configs with more than two devices
uboot_env: Handle snprintf() truncation case in .flags serialization
uboot_env: Reject too small configured environment sizes
uboot_env: Fix environment read bounds check on missing NUL terminator
uboot_env: Add comment for missing MAC / IP validation
uboot_env: Fix libuboot_validate_flags() boolean type validation
uboot_env: Reject empty strings in validate_int()
uboot_env: Handle environment cannot be locked
uboot_env: Add default FreeBSD lock file path
uboot_env: Fix Wswitch compiler warnings
extended_config: Remove unused STATE_NKEY
extended_config: Fix switch-case STATE_STOP indendation
Add ENODATA #define on FreeBSD
libubootenv: fix UBI sysfs parsing

--===============7378196204995161563==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libubootenv-upgrade-0.3.7-0.3.8.patch"

RnJvbSAyYmFlZDRhMjAwNjVkOGVkYzg1MzFjYWYwOGVjNzQ2YTA4Yjk2MWU1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMTo0OTowMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YnVib290ZW52OiB1cGdyYWRlIDAuMy43IC0+IDAuMy44CgpQcmVwYXJlIDAuMy44CmNoYW5nZSBk
ZWZhdWx0IGxvY2F0aW9uIG9mIGxvY2sgZmlsZSB0byAvcnVuL2Z3X3ByaW50ZW52LmxvY2sKZG8g
bm90IGNyZWF0ZSBsb2NrIGZpbGUgd2l0aCBhY2Nlc3MgZm9yIG90aGVycwpleHRlbmRlZF9jb25m
aWc6IFJlamVjdCBZQU1MIGNvbmZpZ3Mgd2l0aCBtb3JlIHRoYW4gdHdvIGRldmljZXMKdWJvb3Rf
ZW52OiBIYW5kbGUgc25wcmludGYoKSB0cnVuY2F0aW9uIGNhc2UgaW4gLmZsYWdzIHNlcmlhbGl6
YXRpb24KdWJvb3RfZW52OiBSZWplY3QgdG9vIHNtYWxsIGNvbmZpZ3VyZWQgZW52aXJvbm1lbnQg
c2l6ZXMKdWJvb3RfZW52OiBGaXggZW52aXJvbm1lbnQgcmVhZCBib3VuZHMgY2hlY2sgb24gbWlz
c2luZyBOVUwgdGVybWluYXRvcgp1Ym9vdF9lbnY6IEFkZCBjb21tZW50IGZvciBtaXNzaW5nIE1B
QyAvIElQIHZhbGlkYXRpb24KdWJvb3RfZW52OiBGaXggbGlidWJvb3RfdmFsaWRhdGVfZmxhZ3Mo
KSBib29sZWFuIHR5cGUgdmFsaWRhdGlvbgp1Ym9vdF9lbnY6IFJlamVjdCBlbXB0eSBzdHJpbmdz
IGluIHZhbGlkYXRlX2ludCgpCnVib290X2VudjogSGFuZGxlIGVudmlyb25tZW50IGNhbm5vdCBi
ZSBsb2NrZWQKdWJvb3RfZW52OiBBZGQgZGVmYXVsdCBGcmVlQlNEIGxvY2sgZmlsZSBwYXRoCnVi
b290X2VudjogRml4IFdzd2l0Y2ggY29tcGlsZXIgd2FybmluZ3MKZXh0ZW5kZWRfY29uZmlnOiBS
ZW1vdmUgdW51c2VkIFNUQVRFX05LRVkKZXh0ZW5kZWRfY29uZmlnOiBGaXggc3dpdGNoLWNhc2Ug
U1RBVEVfU1RPUCBpbmRlbmRhdGlvbgpBZGQgRU5PREFUQSAjZGVmaW5lIG9uIEZyZWVCU0QKbGli
dWJvb3RlbnY6IGZpeCBVQkkgc3lzZnMgcGFyc2luZwotLS0KIC4uLi91LWJvb3Qve2xpYnVib290
ZW52XzAuMy43LmJiID0+IGxpYnVib290ZW52XzAuMy44LmJifSAgICAgICB8IDIgKy0KIDEgZmls
ZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVj
aXBlcy1ic3AvdS1ib290L3tsaWJ1Ym9vdGVudl8wLjMuNy5iYiA9PiBsaWJ1Ym9vdGVudl8wLjMu
OC5iYn0gKDk0JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtYnNwL3UtYm9vdC9saWJ1Ym9v
dGVudl8wLjMuNy5iYiBiL21ldGEvcmVjaXBlcy1ic3AvdS1ib290L2xpYnVib290ZW52XzAuMy44
LmJiCnNpbWlsYXJpdHkgaW5kZXggOTQlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1ic3AvdS1i
b290L2xpYnVib290ZW52XzAuMy43LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtYnNwL3UtYm9v
dC9saWJ1Ym9vdGVudl8wLjMuOC5iYgppbmRleCA4NTQ4MTQxMzllLi5mMWE3N2Q4ZjhjIDEwMDY0
NAotLS0gYS9tZXRhL3JlY2lwZXMtYnNwL3UtYm9vdC9saWJ1Ym9vdGVudl8wLjMuNy5iYgorKysg
Yi9tZXRhL3JlY2lwZXMtYnNwL3UtYm9vdC9saWJ1Ym9vdGVudl8wLjMuOC5iYgpAQCAtMTEsNyAr
MTEsNyBAQCBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFUy9MR1BMLTIuMS1vci1s
YXRlci50eHQ7bWQ1PTRmYmQ2NTM4MGNkZDI1NTk1MQogU0VDVElPTiA9ICJsaWJzIgogCiBTUkNf
VVJJID0gImdpdDovL2dpdGh1Yi5jb20vc2JhYmljL2xpYnVib290ZW52O3Byb3RvY29sPWh0dHBz
O2JyYW5jaD1tYXN0ZXI7dGFnPXYke1BWfSIKLVNSQ1JFViA9ICIxZTM1MTFlZDc3Zjc5NGVlNWRl
Y2MwOTc0ZDU0YzhlNWFmMjZmNjRjIgorU1JDUkVWID0gImNlZTUzZGM0MTc0NjJiNWVjMjBhMzI4
ZTU1Y2Q4NjBhZWY3MGZkMjUiCiAKIGluaGVyaXQgY21ha2UgbGliX3BhY2thZ2UKIAotLSAKMi40
Ny4xCgo=

--===============7378196204995161563==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libubootenv: PV changed from "0.3.7" to "0.3.8"
packages/x86-64-v3-poky-linux/libubootenv: SRC_URI changed from "git://github.com/sbabic/libubootenv;protocol=https;branch=master;tag=v0.3.7" to "git://github.com/sbabic/libubootenv;protocol=https;branch=master;tag=v0.3.8"
packages/x86-64-v3-poky-linux/libubootenv: PKGV changed from 0.3.7 [default] to 0.3.8 [default]
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-bin: PV changed from "0.3.7" to "0.3.8"
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-bin: PKGV changed from 0.3.7 [default] to 0.3.8 [default]
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-dbg: PV changed from "0.3.7" to "0.3.8"
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-dbg: FILELIST: removed "/usr/lib/.debug/libubootenv.so.0.3.7", added "/usr/lib/.debug/libubootenv.so.0.3.8"
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-dbg: PKGV changed from 0.3.7 [default] to 0.3.8 [default]
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-dbg: PKGSIZE changed from 116544 to 120824 (+4%)
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-dev: PV changed from "0.3.7" to "0.3.8"
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-dev: PKGV changed from 0.3.7 [default] to 0.3.8 [default]
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-doc: PV changed from "0.3.7" to "0.3.8"
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-doc: PKGV changed from 0.3.7 [default] to 0.3.8 [default]
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-locale: PV changed from "0.3.7" to "0.3.8"
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-locale: PKGV changed from 0.3.7 [default] to 0.3.8 [default]
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-src: PV changed from "0.3.7" to "0.3.8"
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-src: FILELIST: directory renamed /usr/src/debug/libubootenv/0.3.7/src -> /usr/src/debug/libubootenv/0.3.8/src
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-src: PKGV changed from 0.3.7 [default] to 0.3.8 [default]
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-src: PKGSIZE changed from 64685 to 66309 (+3%)
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-staticdev: PV changed from "0.3.7" to "0.3.8"
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-staticdev: PKGV changed from 0.3.7 [default] to 0.3.8 [default]
packages/x86-64-v3-poky-linux/libubootenv/libubootenv-staticdev: PKGSIZE changed from 148660 to 154276 (+4%)
packages/x86-64-v3-poky-linux/libubootenv/libubootenv: PV changed from "0.3.7" to "0.3.8"
packages/x86-64-v3-poky-linux/libubootenv/libubootenv: FILELIST: removed "/usr/lib/libubootenv.so.0.3.7", added "/usr/lib/libubootenv.so.0.3.8"
packages/x86-64-v3-poky-linux/libubootenv/libubootenv: PKGV changed from 0.3.7 [default] to 0.3.8 [default]
Changes to packages/x86-64-v3-poky-linux/libubootenv (sysroot):
  /usr/lib/libubootenv.so.0 changed symlink target from libubootenv.so.0.3.7 to libubootenv.so.0.3.8
  /usr/lib/libubootenv.so.0.3.7 moved to /usr/lib/libubootenv.so.0.3.8

--===============7378196204995161563==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libubootenv/libubootenv: FILELIST: removed "/usr/lib/libubootenv.so.0.3.7", added "/usr/lib/libubootenv.so.0.3.8"
Changes to packages/x86-64-v3-poky-linux/libubootenv (sysroot):
  /usr/lib/libubootenv.so.0 changed symlink target from libubootenv.so.0.3.7 to libubootenv.so.0.3.8
  /usr/lib/libubootenv.so.0.3.7 moved to /usr/lib/libubootenv.so.0.3.8

--===============7378196204995161563==--
