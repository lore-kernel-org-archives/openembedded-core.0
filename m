Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3058.1796407240315300647
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=SBBiQ+Ad;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=fx296BoA;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a2423723f9-6af0515d-bf88-49b5-8338-65003331c9b0-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407239;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=ZJQPGSdZ5WIuPeGJi4vRbGs0tUFpSJOg2d6+jr4n3go=;
	b=SBBiQ+Ad2QaDJX4+C7nr9sb3GttMQG461ESwC88mSJyQlmkqADVY4svWwLyQw7JP
	cJTzdPljjg9w5sANMyaSgpFFKs+1hOKyMcE3oxdtoDScHKyg0u3hyMWP1k0POk9RH6V
	4pTl461JVnVJPrO5FeqOG6tkHnivjt053HOMye6U=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407239;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=ZJQPGSdZ5WIuPeGJi4vRbGs0tUFpSJOg2d6+jr4n3go=;
	b=fx296BoA4waWSKWAITo4DGe8FQwzjaLZ3deLxxFPiM+wxZjvU8pgtOs4diSAuvs4
	SJ+MUvME5eRXA0oOcEtk42B5yCCqhm4qFWQy/S+5GOJ2F7zUyuqylQ9NetGgRWOVr4T
	pFOywnoB4bhlOKWotRT56cRhWZBItaAn5WD6rsI0=
Content-Type: multipart/mixed; boundary="===============8476264886674355032=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] dhcpcd: upgrading to 10.5.3 SUCCEEDED
Message-ID: <010101a2423723f9-6af0515d-bf88-49b5-8338-65003331c9b0-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:39 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252025

--===============8476264886674355032==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *dhcpcd* to *10.5.3* has Succeeded.

Next steps:
    - apply the patch: git am 0001-dhcpcd-upgrade-10.5.2-10.5.3.patch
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
From aaecdd56d028232067385cbc89f1ef3c98b7de9c Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 11:51:45 +0000
Subject: [PATCH] dhcpcd: upgrade 10.5.2 -> 10.5.3

Release dhcpcd-10.5.3
Fix 64-bit type casting and truncation issues
privsep: add TCGETS2 used by glibc >= 2.42
privsep: close stdout and stderr when daemonising
privsep: avoid hangup on invalid control messages
auth: Fix potential Reconfigure Key Leak and misc improvements
auth: fix serial number arithmetic for replay detection
dev: handle an empty udev receive queue
BOOTP: Ensure vendor is always zero padded if needed
DHCP: Improve IP/UDP validation for raw messages
DHCP: in dhcp_handlebootp, check that the bootp struct fits
Improve DHCPv6 release condition checks
privsep: Allow accept4(2) through SECCOMP on s390x
Filter route messages for tables dhcpcd ignores, so foreign-table churn can't
overflow netlink
if-options: fix NULL dereference on missing variable name
DHCP6: Fix DAD decline check in dhcp6_dadcallback
privsep: Check path separator on DBDIR and RUNDIR access
privsep: Fix daemonising broken by RLIMIT_NOFILE of 0
dhcpcd: size the escaped-SSID buffers for the worst case
ipv6nd: a zero Router Lifetime must not expire Route Information routes
ND: Don't reject messages if we are just removing options
---
 .../dhcpcd/{dhcpcd_10.5.2.bb => dhcpcd_10.5.3.bb}           | 2 +-
 ...-resolv.conf-improve-the-sitation-of-working-with-.patch | 2 +-
 ...1-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch | 2 +-
 .../0001-remove-INCLUDEDIR-to-prevent-build-issues.patch    | 6 +++---
 4 files changed, 6 insertions(+), 6 deletions(-)
 rename meta/recipes-connectivity/dhcpcd/{dhcpcd_10.5.2.bb => dhcpcd_10.5.3.bb} (97%)

diff --git a/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.2.bb b/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb
similarity index 97%
rename from meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.2.bb
rename to meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb
index d8017693e7..7ff3bfd2fe 100644
--- a/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.2.bb
+++ b/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb
@@ -17,7 +17,7 @@ SRC_URI = "git://github.com/NetworkConfiguration/dhcpcd;protocol=https;branch=ma
            file://0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch \
            "
 
-SRCREV = "7c50b51a142ca5e8cbbf8f65cd8111d6f200608a"
+SRCREV = "3d62ba74108e0c84d54c3c7b2b7d34ef7c86d321"
 
 # Doesn't use automake so we can't do out-of-tree builds
 inherit pkgconfig autotools-brokensep systemd useradd
diff --git a/meta/recipes-connectivity/dhcpcd/files/0001-20-resolv.conf-improve-the-sitation-of-working-with-.patch b/meta/recipes-connectivity/dhcpcd/files/0001-20-resolv.conf-improve-the-sitation-of-working-with-.patch
index e5483c747d..db7dbb70e0 100644
--- a/meta/recipes-connectivity/dhcpcd/files/0001-20-resolv.conf-improve-the-sitation-of-working-with-.patch
+++ b/meta/recipes-connectivity/dhcpcd/files/0001-20-resolv.conf-improve-the-sitation-of-working-with-.patch
@@ -1,4 +1,4 @@
-From 5f9b3c4aa7965cf9edf7d6adc8626f50462ad979 Mon Sep 17 00:00:00 2001
+From 910938001e600fd276076fd15c3c0c0cccbc535f Mon Sep 17 00:00:00 2001
 From: Chen Qi <Qi.Chen@windriver.com>
 Date: Wed, 9 Nov 2022 16:33:18 +0800
 Subject: [PATCH] 20-resolv.conf: improve the sitation of working with systemd
diff --git a/meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch b/meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch
index 17d5685334..9823d0580e 100644
--- a/meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch
+++ b/meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch
@@ -1,4 +1,4 @@
-From e9b462a5b3fe875effc05a246948533da1c5baaf Mon Sep 17 00:00:00 2001
+From c952f7b3fdd9bc4c7133a02245346cf68ac44605 Mon Sep 17 00:00:00 2001
 From: Lei Maohui <leimaohui@fujitsu.com>
 Date: Fri, 10 Mar 2023 03:48:46 +0000
 Subject: [PATCH] dhcpcd.8: Fix conflict error when enable multilib.
diff --git a/meta/recipes-connectivity/dhcpcd/files/0001-remove-INCLUDEDIR-to-prevent-build-issues.patch b/meta/recipes-connectivity/dhcpcd/files/0001-remove-INCLUDEDIR-to-prevent-build-issues.patch
index ed412c3d94..c2eeca2421 100644
--- a/meta/recipes-connectivity/dhcpcd/files/0001-remove-INCLUDEDIR-to-prevent-build-issues.patch
+++ b/meta/recipes-connectivity/dhcpcd/files/0001-remove-INCLUDEDIR-to-prevent-build-issues.patch
@@ -1,4 +1,4 @@
-From ab9ae52e0b7cf53266c99fd00d23d9c2f9cb308e Mon Sep 17 00:00:00 2001
+From 9437056d56240af1fad3e04a7d315a0965e05438 Mon Sep 17 00:00:00 2001
 From: Stefano Cappa <stefano.cappa.ks89@gmail.com>
 Date: Sun, 13 Jan 2019 01:50:52 +0100
 Subject: [PATCH] remove INCLUDEDIR to prevent build issues
@@ -11,7 +11,7 @@ Signed-off-by: Stefano Cappa <stefano.cappa.ks89@gmail.com>
  1 file changed, 5 deletions(-)
 
 diff --git a/configure b/configure
-index 43a40a7d..71707073 100755
+index e90c30b6..2cae67f1 100755
 --- a/configure
 +++ b/configure
 @@ -29,7 +29,6 @@ BUILD=
@@ -30,7 +30,7 @@ index 43a40a7d..71707073 100755
  	CC) CC=$var;;
  	CPPFLAGS) CPPFLAGS=$var;;
  	PKG_CONFIG) PKG_CONFIG=$var;;
-@@ -356,9 +354,6 @@ if [ -n "$CPPFLAGS" ]; then
+@@ -358,9 +356,6 @@ if [ -n "$CPPFLAGS" ]; then
  	echo "CPPFLAGS=" >>$CONFIG_MK
  	echo "CPPFLAGS+=	$CPPFLAGS" >>$CONFIG_MK
  fi
-- 
2.47.1


--===============8476264886674355032==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="dhcpcd-changelog.txt"

Release dhcpcd-10.5.3
Fix 64-bit type casting and truncation issues
privsep: add TCGETS2 used by glibc >= 2.42
privsep: close stdout and stderr when daemonising
privsep: avoid hangup on invalid control messages
auth: Fix potential Reconfigure Key Leak and misc improvements
auth: fix serial number arithmetic for replay detection
dev: handle an empty udev receive queue
BOOTP: Ensure vendor is always zero padded if needed
DHCP: Improve IP/UDP validation for raw messages
DHCP: in dhcp_handlebootp, check that the bootp struct fits
Improve DHCPv6 release condition checks
privsep: Allow accept4(2) through SECCOMP on s390x
Filter route messages for tables dhcpcd ignores, so foreign-table churn can't
overflow netlink
if-options: fix NULL dereference on missing variable name
DHCP6: Fix DAD decline check in dhcp6_dadcallback
privsep: Check path separator on DBDIR and RUNDIR access
privsep: Fix daemonising broken by RLIMIT_NOFILE of 0
dhcpcd: size the escaped-SSID buffers for the worst case
ipv6nd: a zero Router Lifetime must not expire Route Information routes
ND: Don't reject messages if we are just removing options

--===============8476264886674355032==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-dbg: PV changed from "10.5.2" to "10.5.3"
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-dbg: PKGSIZE changed from 1424160 to 1427128 (+0%)
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-dbg: PKGV changed from 10.5.2 [default] to 10.5.3 [default]
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-dev: PV changed from "10.5.2" to "10.5.3"
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-dev: PKGV changed from 10.5.2 [default] to 10.5.3 [default]
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-doc: PV changed from "10.5.2" to "10.5.3"
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-doc: PKGV changed from 10.5.2 [default] to 10.5.3 [default]
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-locale: PV changed from "10.5.2" to "10.5.3"
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-locale: PKGV changed from 10.5.2 [default] to 10.5.3 [default]
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-src: PV changed from "10.5.2" to "10.5.3"
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-src: FILELIST: directory renamed /usr/src/debug/dhcpcd/10.5.2/src -> /usr/src/debug/dhcpcd/10.5.3/src, directory renamed /usr/src/debug/dhcpcd/10.5.2/src/dev -> /usr/src/debug/dhcpcd/10.5.3/src/dev, directory renamed /usr/src/debug/dhcpcd/10.5.2/compat/crypt_openssl -> /usr/src/debug/dhcpcd/10.5.3/compat/crypt_openssl, directory renamed /usr/src/debug/dhcpcd/10.5.2/compat -> /usr/src/debug/dhcpcd/10.5.3/compat, directory renamed /usr/src/debug/dhcpcd/10.5.2/vendor -> /usr/src/debug/dhcpcd/10.5.3/vendor
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-src: PKGSIZE changed from 1160554 to 1166454 (+1%)
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-src: PKGV changed from 10.5.2 [default] to 10.5.3 [default]
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-staticdev: PV changed from "10.5.2" to "10.5.3"
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd-staticdev: PKGV changed from 10.5.2 [default] to 10.5.3 [default]
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd: PV changed from "10.5.2" to "10.5.3"
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd: PKGSIZE changed from 482996 to 487236 (+1%)
packages/x86-64-v3-poky-linux/dhcpcd/dhcpcd: PKGV changed from 10.5.2 [default] to 10.5.3 [default]
packages/x86-64-v3-poky-linux/dhcpcd: SRC_URI changed from "git://github.com/NetworkConfiguration/dhcpcd;protocol=https;branch=master;tag=v10.5.2 file://0001-remove-INCLUDEDIR-to-prevent-build-issues.patch file://0001-20-resolv.conf-improve-the-sitation-of-working-with-.patch file://dhcpcd.service file://dhcpcd@.service file://0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch" to "git://github.com/NetworkConfiguration/dhcpcd;protocol=https;branch=master;tag=v10.5.3 file://0001-remove-INCLUDEDIR-to-prevent-build-issues.patch file://0001-20-resolv.conf-improve-the-sitation-of-working-with-.patch file://dhcpcd.service file://dhcpcd@.service file://0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch"
packages/x86-64-v3-poky-linux/dhcpcd: PV changed from "10.5.2" to "10.5.3"
packages/x86-64-v3-poky-linux/dhcpcd: PKGV changed from 10.5.2 [default] to 10.5.3 [default]

--===============8476264886674355032==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-dhcpcd-upgrade-10.5.2-10.5.3.patch"

RnJvbSBhYWVjZGQ1NmQwMjgyMzIwNjczODVjYmM4OWYxZWYzYzk4YjdkZTljIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMTo1MTo0NSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGRo
Y3BjZDogdXBncmFkZSAxMC41LjIgLT4gMTAuNS4zCgpSZWxlYXNlIGRoY3BjZC0xMC41LjMKRml4
IDY0LWJpdCB0eXBlIGNhc3RpbmcgYW5kIHRydW5jYXRpb24gaXNzdWVzCnByaXZzZXA6IGFkZCBU
Q0dFVFMyIHVzZWQgYnkgZ2xpYmMgPj0gMi40Mgpwcml2c2VwOiBjbG9zZSBzdGRvdXQgYW5kIHN0
ZGVyciB3aGVuIGRhZW1vbmlzaW5nCnByaXZzZXA6IGF2b2lkIGhhbmd1cCBvbiBpbnZhbGlkIGNv
bnRyb2wgbWVzc2FnZXMKYXV0aDogRml4IHBvdGVudGlhbCBSZWNvbmZpZ3VyZSBLZXkgTGVhayBh
bmQgbWlzYyBpbXByb3ZlbWVudHMKYXV0aDogZml4IHNlcmlhbCBudW1iZXIgYXJpdGhtZXRpYyBm
b3IgcmVwbGF5IGRldGVjdGlvbgpkZXY6IGhhbmRsZSBhbiBlbXB0eSB1ZGV2IHJlY2VpdmUgcXVl
dWUKQk9PVFA6IEVuc3VyZSB2ZW5kb3IgaXMgYWx3YXlzIHplcm8gcGFkZGVkIGlmIG5lZWRlZApE
SENQOiBJbXByb3ZlIElQL1VEUCB2YWxpZGF0aW9uIGZvciByYXcgbWVzc2FnZXMKREhDUDogaW4g
ZGhjcF9oYW5kbGVib290cCwgY2hlY2sgdGhhdCB0aGUgYm9vdHAgc3RydWN0IGZpdHMKSW1wcm92
ZSBESENQdjYgcmVsZWFzZSBjb25kaXRpb24gY2hlY2tzCnByaXZzZXA6IEFsbG93IGFjY2VwdDQo
MikgdGhyb3VnaCBTRUNDT01QIG9uIHMzOTB4CkZpbHRlciByb3V0ZSBtZXNzYWdlcyBmb3IgdGFi
bGVzIGRoY3BjZCBpZ25vcmVzLCBzbyBmb3JlaWduLXRhYmxlIGNodXJuIGNhbid0Cm92ZXJmbG93
IG5ldGxpbmsKaWYtb3B0aW9uczogZml4IE5VTEwgZGVyZWZlcmVuY2Ugb24gbWlzc2luZyB2YXJp
YWJsZSBuYW1lCkRIQ1A2OiBGaXggREFEIGRlY2xpbmUgY2hlY2sgaW4gZGhjcDZfZGFkY2FsbGJh
Y2sKcHJpdnNlcDogQ2hlY2sgcGF0aCBzZXBhcmF0b3Igb24gREJESVIgYW5kIFJVTkRJUiBhY2Nl
c3MKcHJpdnNlcDogRml4IGRhZW1vbmlzaW5nIGJyb2tlbiBieSBSTElNSVRfTk9GSUxFIG9mIDAK
ZGhjcGNkOiBzaXplIHRoZSBlc2NhcGVkLVNTSUQgYnVmZmVycyBmb3IgdGhlIHdvcnN0IGNhc2UK
aXB2Nm5kOiBhIHplcm8gUm91dGVyIExpZmV0aW1lIG11c3Qgbm90IGV4cGlyZSBSb3V0ZSBJbmZv
cm1hdGlvbiByb3V0ZXMKTkQ6IERvbid0IHJlamVjdCBtZXNzYWdlcyBpZiB3ZSBhcmUganVzdCBy
ZW1vdmluZyBvcHRpb25zCi0tLQogLi4uL2RoY3BjZC97ZGhjcGNkXzEwLjUuMi5iYiA9PiBkaGNw
Y2RfMTAuNS4zLmJifSAgICAgICAgICAgfCAyICstCiAuLi4tcmVzb2x2LmNvbmYtaW1wcm92ZS10
aGUtc2l0YXRpb24tb2Ytd29ya2luZy13aXRoLS5wYXRjaCB8IDIgKy0KIC4uLjEtZGhjcGNkLjgt
Rml4LWNvbmZsaWN0LWVycm9yLXdoZW4tZW5hYmxlLW11bHRpbGliLnBhdGNoIHwgMiArLQogLi4u
LzAwMDEtcmVtb3ZlLUlOQ0xVREVESVItdG8tcHJldmVudC1idWlsZC1pc3N1ZXMucGF0Y2ggICAg
fCA2ICsrKy0tLQogNCBmaWxlcyBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25z
KC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9kaGNwY2Qve2RoY3BjZF8xMC41
LjIuYmIgPT4gZGhjcGNkXzEwLjUuMy5iYn0gKDk3JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lw
ZXMtY29ubmVjdGl2aXR5L2RoY3BjZC9kaGNwY2RfMTAuNS4yLmJiIGIvbWV0YS9yZWNpcGVzLWNv
bm5lY3Rpdml0eS9kaGNwY2QvZGhjcGNkXzEwLjUuMy5iYgpzaW1pbGFyaXR5IGluZGV4IDk3JQpy
ZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L2RoY3BjZC9kaGNwY2RfMTAuNS4y
LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L2RoY3BjZC9kaGNwY2RfMTAu
NS4zLmJiCmluZGV4IGQ4MDE3NjkzZTcuLjdmZjNiZmQyZmUgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1jb25uZWN0aXZpdHkvZGhjcGNkL2RoY3BjZF8xMC41LjIuYmIKKysrIGIvbWV0YS9yZWNp
cGVzLWNvbm5lY3Rpdml0eS9kaGNwY2QvZGhjcGNkXzEwLjUuMy5iYgpAQCAtMTcsNyArMTcsNyBA
QCBTUkNfVVJJID0gImdpdDovL2dpdGh1Yi5jb20vTmV0d29ya0NvbmZpZ3VyYXRpb24vZGhjcGNk
O3Byb3RvY29sPWh0dHBzO2JyYW5jaD1tYQogICAgICAgICAgICBmaWxlOi8vMDAwMS1kaGNwY2Qu
OC1GaXgtY29uZmxpY3QtZXJyb3Itd2hlbi1lbmFibGUtbXVsdGlsaWIucGF0Y2ggXAogICAgICAg
ICAgICAiCiAKLVNSQ1JFViA9ICI3YzUwYjUxYTE0MmNhNWU4Y2JiZjhmNjVjZDgxMTFkNmYyMDA2
MDhhIgorU1JDUkVWID0gIjNkNjJiYTc0MTA4ZTBjODRkNTRjM2M3YjJiN2QzNGVmN2M4NmQzMjEi
CiAKICMgRG9lc24ndCB1c2UgYXV0b21ha2Ugc28gd2UgY2FuJ3QgZG8gb3V0LW9mLXRyZWUgYnVp
bGRzCiBpbmhlcml0IHBrZ2NvbmZpZyBhdXRvdG9vbHMtYnJva2Vuc2VwIHN5c3RlbWQgdXNlcmFk
ZApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9kaGNwY2QvZmlsZXMvMDAw
MS0yMC1yZXNvbHYuY29uZi1pbXByb3ZlLXRoZS1zaXRhdGlvbi1vZi13b3JraW5nLXdpdGgtLnBh
dGNoIGIvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9kaGNwY2QvZmlsZXMvMDAwMS0yMC1yZXNv
bHYuY29uZi1pbXByb3ZlLXRoZS1zaXRhdGlvbi1vZi13b3JraW5nLXdpdGgtLnBhdGNoCmluZGV4
IGU1NDgzYzc0N2QuLmRiN2RiYjcwZTAgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1jb25uZWN0
aXZpdHkvZGhjcGNkL2ZpbGVzLzAwMDEtMjAtcmVzb2x2LmNvbmYtaW1wcm92ZS10aGUtc2l0YXRp
b24tb2Ytd29ya2luZy13aXRoLS5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5
L2RoY3BjZC9maWxlcy8wMDAxLTIwLXJlc29sdi5jb25mLWltcHJvdmUtdGhlLXNpdGF0aW9uLW9m
LXdvcmtpbmctd2l0aC0ucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDVmOWIzYzRhYTc5NjVj
ZjllZGY3ZDZhZGM4NjI2ZjUwNDYyYWQ5NzkgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9t
IDkxMDkzODAwMWU2MDBmZDI3NjA3NmZkMTVjM2MwYzBjY2NiYzUzNWYgTW9uIFNlcCAxNyAwMDow
MDowMCAyMDAxCiBGcm9tOiBDaGVuIFFpIDxRaS5DaGVuQHdpbmRyaXZlci5jb20+CiBEYXRlOiBX
ZWQsIDkgTm92IDIwMjIgMTY6MzM6MTggKzA4MDAKIFN1YmplY3Q6IFtQQVRDSF0gMjAtcmVzb2x2
LmNvbmY6IGltcHJvdmUgdGhlIHNpdGF0aW9uIG9mIHdvcmtpbmcgd2l0aCBzeXN0ZW1kCmRpZmYg
LS1naXQgYS9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L2RoY3BjZC9maWxlcy8wMDAxLWRoY3Bj
ZC44LUZpeC1jb25mbGljdC1lcnJvci13aGVuLWVuYWJsZS1tdWx0aWxpYi5wYXRjaCBiL21ldGEv
cmVjaXBlcy1jb25uZWN0aXZpdHkvZGhjcGNkL2ZpbGVzLzAwMDEtZGhjcGNkLjgtRml4LWNvbmZs
aWN0LWVycm9yLXdoZW4tZW5hYmxlLW11bHRpbGliLnBhdGNoCmluZGV4IDE3ZDU2ODUzMzQuLjk4
MjNkMDU4MGUgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvZGhjcGNkL2Zp
bGVzLzAwMDEtZGhjcGNkLjgtRml4LWNvbmZsaWN0LWVycm9yLXdoZW4tZW5hYmxlLW11bHRpbGli
LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvZGhjcGNkL2ZpbGVzLzAwMDEt
ZGhjcGNkLjgtRml4LWNvbmZsaWN0LWVycm9yLXdoZW4tZW5hYmxlLW11bHRpbGliLnBhdGNoCkBA
IC0xLDQgKzEsNCBAQAotRnJvbSBlOWI0NjJhNWIzZmU4NzVlZmZjMDVhMjQ2OTQ4NTMzZGExYzVi
YWFmIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSBjOTUyZjdiM2ZkZDliYzRjNzEzM2Ew
MjI0NTM0NmNmNjhhYzQ0NjA1IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogTGVpIE1h
b2h1aSA8bGVpbWFvaHVpQGZ1aml0c3UuY29tPgogRGF0ZTogRnJpLCAxMCBNYXIgMjAyMyAwMzo0
ODo0NiArMDAwMAogU3ViamVjdDogW1BBVENIXSBkaGNwY2QuODogRml4IGNvbmZsaWN0IGVycm9y
IHdoZW4gZW5hYmxlIG11bHRpbGliLgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rp
dml0eS9kaGNwY2QvZmlsZXMvMDAwMS1yZW1vdmUtSU5DTFVERURJUi10by1wcmV2ZW50LWJ1aWxk
LWlzc3Vlcy5wYXRjaCBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvZGhjcGNkL2ZpbGVzLzAw
MDEtcmVtb3ZlLUlOQ0xVREVESVItdG8tcHJldmVudC1idWlsZC1pc3N1ZXMucGF0Y2gKaW5kZXgg
ZWQ0MTJjM2Q5NC4uYzJlZWNhMjQyMSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rp
dml0eS9kaGNwY2QvZmlsZXMvMDAwMS1yZW1vdmUtSU5DTFVERURJUi10by1wcmV2ZW50LWJ1aWxk
LWlzc3Vlcy5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L2RoY3BjZC9maWxl
cy8wMDAxLXJlbW92ZS1JTkNMVURFRElSLXRvLXByZXZlbnQtYnVpbGQtaXNzdWVzLnBhdGNoCkBA
IC0xLDQgKzEsNCBAQAotRnJvbSBhYjlhZTUyZTBiN2NmNTMyNjZjOTlmZDAwZDIzZDljMmY5Y2Iz
MDhlIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA5NDM3MDU2ZDU2MjQwYWYxZmFkM2Uw
NGE3ZDMxNWEwOTY1ZTA1NDM4IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogU3RlZmFu
byBDYXBwYSA8c3RlZmFuby5jYXBwYS5rczg5QGdtYWlsLmNvbT4KIERhdGU6IFN1biwgMTMgSmFu
IDIwMTkgMDE6NTA6NTIgKzAxMDAKIFN1YmplY3Q6IFtQQVRDSF0gcmVtb3ZlIElOQ0xVREVESVIg
dG8gcHJldmVudCBidWlsZCBpc3N1ZXMKQEAgLTExLDcgKzExLDcgQEAgU2lnbmVkLW9mZi1ieTog
U3RlZmFubyBDYXBwYSA8c3RlZmFuby5jYXBwYS5rczg5QGdtYWlsLmNvbT4KICAxIGZpbGUgY2hh
bmdlZCwgNSBkZWxldGlvbnMoLSkKIAogZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZSBiL2NvbmZpZ3Vy
ZQotaW5kZXggNDNhNDBhN2QuLjcxNzA3MDczIDEwMDc1NQoraW5kZXggZTkwYzMwYjYuLjJjYWU2
N2YxIDEwMDc1NQogLS0tIGEvY29uZmlndXJlCiArKysgYi9jb25maWd1cmUKIEBAIC0yOSw3ICsy
OSw2IEBAIEJVSUxEPQpAQCAtMzAsNyArMzAsNyBAQCBpbmRleCA0M2E0MGE3ZC4uNzE3MDcwNzMg
MTAwNzU1CiAgCUNDKSBDQz0kdmFyOzsKICAJQ1BQRkxBR1MpIENQUEZMQUdTPSR2YXI7OwogIAlQ
S0dfQ09ORklHKSBQS0dfQ09ORklHPSR2YXI7OwotQEAgLTM1Niw5ICszNTQsNiBAQCBpZiBbIC1u
ICIkQ1BQRkxBR1MiIF07IHRoZW4KK0BAIC0zNTgsOSArMzU2LDYgQEAgaWYgWyAtbiAiJENQUEZM
QUdTIiBdOyB0aGVuCiAgCWVjaG8gIkNQUEZMQUdTPSIgPj4kQ09ORklHX01LCiAgCWVjaG8gIkNQ
UEZMQUdTKz0JJENQUEZMQUdTIiA+PiRDT05GSUdfTUsKICBmaQotLSAKMi40Ny4xCgo=

--===============8476264886674355032==--
