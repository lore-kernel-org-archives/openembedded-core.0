Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49128.1797139064622061634
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 21:17:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Dsi2nEoN;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=yMncVgpb;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a26dd5e29b-3e3fbdb2-20ae-4262-8d55-f25ffba07ead-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797139063;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=6uXrEMeN/m4LtFK2B4OLprNmmqSHhGtkv8XIn8tdEOk=;
	b=Dsi2nEoNRzDh+FX9gqppBFHyIaEQTk11cW5N9y5VNghw+Su2uZzUY1+Qu+bdZU8u
	syfkfj9uIIgE6yu1H1r7bzdSFUMBdEKvxeqLza237aCmRD0y1Z/5x0EYts1QrRefO3N
	KteUp/TZo7FyMjX1H1XHNa8aXZ523h7v2JLQU+/8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797139063;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=6uXrEMeN/m4LtFK2B4OLprNmmqSHhGtkv8XIn8tdEOk=;
	b=yMncVgpbFeuUc+0xQDUqyZkUzpBuSTWrhgPSHIiXAVkQyPC0bVzEyFWN6sefLh0H
	nVSQg1ekQfC1KvBzNfjngIo1O3h3HILlbo+AlsI02WzclbAl/N1hkLyPwNIji27FVp9
	c7Pv1COBeYEaHrsqZVWto7ezjljAb2T8gkHLcuyo=
Content-Type: multipart/mixed; boundary="===============7766661636086949861=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] enchant2: upgrading to 2.8.22 SUCCEEDED
Message-ID: <010101a26dd5e29b-3e3fbdb2-20ae-4262-8d55-f25ffba07ead-000000@us-west-2.amazonses.com>
Date: Sun, 13 Dec 2026 05:17:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.13-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 05:17:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252707

--===============7766661636086949861==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *enchant2* to *2.8.22* has Succeeded.

Next steps:
    - apply the patch: git am 0001-enchant2-upgrade-2.8.21-2.8.22.patch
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
From dcaf95a15316f513a910049663f0a350e16c2476 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sun, 13 Dec 2026 05:17:40 +0000
Subject: [PATCH] enchant2: upgrade 2.8.21 -> 2.8.22

2.8.22 (December 12, 2026)
--------------------------

This release fixes some memory leaks. Thanks to Christian Hergert and
Claudio Saavedra for the reports and fixes.
---
 .../enchant/{enchant2_2.8.21.bb => enchant2_2.8.22.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/enchant/{enchant2_2.8.21.bb => enchant2_2.8.22.bb} (91%)

diff --git a/meta/recipes-support/enchant/enchant2_2.8.21.bb b/meta/recipes-support/enchant/enchant2_2.8.22.bb
similarity index 91%
rename from meta/recipes-support/enchant/enchant2_2.8.21.bb
rename to meta/recipes-support/enchant/enchant2_2.8.22.bb
index 49d953a6c8..7d287fe862 100644
--- a/meta/recipes-support/enchant/enchant2_2.8.21.bb
+++ b/meta/recipes-support/enchant/enchant2_2.8.22.bb
@@ -12,7 +12,7 @@ DEPENDS = "glib-2.0 groff-native"
 inherit autotools pkgconfig github-releases
 
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/enchant-${PV}.tar.gz"
-SRC_URI[sha256sum] = "dd2a762697c463148a8f59867089a5ebf2dd1449d869f93764b76c12bcf8acc0"
+SRC_URI[sha256sum] = "f3e79415f72d9a164093fda774f38744549ce7ce8203e644e3034d858204b32d"
 
 GITHUB_BASE_URI = "https://github.com/rrthomas/enchant/releases"
 
-- 
2.47.1


--===============7766661636086949861==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/enchant2/enchant2: FILELIST: removed "/usr/lib/libenchant-2.so.2.8.21", added "/usr/lib/libenchant-2.so.2.8.22"
Changes to packages/x86-64-v3-poky-linux/enchant2 (sysroot):
  /usr/lib/libenchant-2.so.2 changed symlink target from libenchant-2.so.2.8.21 to libenchant-2.so.2.8.22
  /usr/lib/libenchant-2.so changed symlink target from libenchant-2.so.2.8.21 to libenchant-2.so.2.8.22
  /usr/lib/libenchant-2.so.2.8.21 moved to /usr/lib/libenchant-2.so.2.8.22

--===============7766661636086949861==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/enchant2/enchant2-dbg: PKGSIZE changed from 532896 to 532544 (-0%)
packages/x86-64-v3-poky-linux/enchant2/enchant2-dbg: FILELIST: removed "/usr/lib/.debug/libenchant-2.so.2.8.21", added "/usr/lib/.debug/libenchant-2.so.2.8.22"
packages/x86-64-v3-poky-linux/enchant2/enchant2-dbg: PKGV changed from 2.8.21 [default] to 2.8.22 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-dbg: PV changed from "2.8.21" to "2.8.22"
packages/x86-64-v3-poky-linux/enchant2/enchant2-dev: PKGV changed from 2.8.21 [default] to 2.8.22 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-dev: PV changed from "2.8.21" to "2.8.22"
packages/x86-64-v3-poky-linux/enchant2/enchant2-doc: PKGV changed from 2.8.21 [default] to 2.8.22 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-doc: PV changed from "2.8.21" to "2.8.22"
packages/x86-64-v3-poky-linux/enchant2/enchant2-locale: PKGV changed from 2.8.21 [default] to 2.8.22 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-locale: PV changed from "2.8.21" to "2.8.22"
packages/x86-64-v3-poky-linux/enchant2/enchant2-src: PKGSIZE changed from 626998 to 626835 (-0%)
packages/x86-64-v3-poky-linux/enchant2/enchant2-src: FILELIST: directory renamed /usr/src/debug/enchant2/2.8.21/src -> /usr/src/debug/enchant2/2.8.22/src, directory renamed /usr/src/debug/enchant2/2.8.21/providers -> /usr/src/debug/enchant2/2.8.22/providers, directory renamed /usr/src/debug/enchant2/2.8.21/libgnu -> /usr/src/debug/enchant2/2.8.22/libgnu, directory renamed /usr/src/debug/enchant2/2.8.21/lib -> /usr/src/debug/enchant2/2.8.22/lib
packages/x86-64-v3-poky-linux/enchant2/enchant2-src: PKGV changed from 2.8.21 [default] to 2.8.22 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-src: PV changed from "2.8.21" to "2.8.22"
packages/x86-64-v3-poky-linux/enchant2/enchant2-staticdev: PKGV changed from 2.8.21 [default] to 2.8.22 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-staticdev: PV changed from "2.8.21" to "2.8.22"
packages/x86-64-v3-poky-linux/enchant2/enchant2: FILELIST: removed "/usr/lib/libenchant-2.so.2.8.21", added "/usr/lib/libenchant-2.so.2.8.22"
packages/x86-64-v3-poky-linux/enchant2/enchant2: PKGV changed from 2.8.21 [default] to 2.8.22 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2: PV changed from "2.8.21" to "2.8.22"
packages/x86-64-v3-poky-linux/enchant2: SRC_URI changed from "https://github.com/rrthomas/enchant/releases/download/v2.8.21/enchant-2.8.21.tar.gz" to "https://github.com/rrthomas/enchant/releases/download/v2.8.22/enchant-2.8.22.tar.gz"
packages/x86-64-v3-poky-linux/enchant2: PKGV changed from 2.8.21 [default] to 2.8.22 [default]
packages/x86-64-v3-poky-linux/enchant2: PV changed from "2.8.21" to "2.8.22"
Changes to packages/x86-64-v3-poky-linux/enchant2 (sysroot):
  /usr/lib/libenchant-2.so.2 changed symlink target from libenchant-2.so.2.8.21 to libenchant-2.so.2.8.22
  /usr/lib/libenchant-2.so changed symlink target from libenchant-2.so.2.8.21 to libenchant-2.so.2.8.22
  /usr/lib/libenchant-2.so.2.8.21 moved to /usr/lib/libenchant-2.so.2.8.22

--===============7766661636086949861==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="enchant2-changelog.txt"

2.8.22 (December 12, 2026)
--------------------------

This release fixes some memory leaks. Thanks to Christian Hergert and
Claudio Saavedra for the reports and fixes.

--===============7766661636086949861==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-enchant2-upgrade-2.8.21-2.8.22.patch"

RnJvbSBkY2FmOTVhMTUzMTZmNTEzYTkxMDA0OTY2M2YwYTM1MGUxNmMyNDc2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFN1biwgMTMgRGVjIDIwMjYgMDU6MTc6NDAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBl
bmNoYW50MjogdXBncmFkZSAyLjguMjEgLT4gMi44LjIyCgoyLjguMjIgKERlY2VtYmVyIDEyLCAy
MDI2KQotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQoKVGhpcyByZWxlYXNlIGZpeGVzIHNvbWUg
bWVtb3J5IGxlYWtzLiBUaGFua3MgdG8gQ2hyaXN0aWFuIEhlcmdlcnQgYW5kCkNsYXVkaW8gU2Fh
dmVkcmEgZm9yIHRoZSByZXBvcnRzIGFuZCBmaXhlcy4KLS0tCiAuLi4vZW5jaGFudC97ZW5jaGFu
dDJfMi44LjIxLmJiID0+IGVuY2hhbnQyXzIuOC4yMi5iYn0gICAgICAgICAgfCAyICstCiAxIGZp
bGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3Jl
Y2lwZXMtc3VwcG9ydC9lbmNoYW50L3tlbmNoYW50Ml8yLjguMjEuYmIgPT4gZW5jaGFudDJfMi44
LjIyLmJifSAoOTElKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2VuY2hhbnQv
ZW5jaGFudDJfMi44LjIxLmJiIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvZW5jaGFudC9lbmNoYW50
Ml8yLjguMjIuYmIKc2ltaWxhcml0eSBpbmRleCA5MSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVz
LXN1cHBvcnQvZW5jaGFudC9lbmNoYW50Ml8yLjguMjEuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBl
cy1zdXBwb3J0L2VuY2hhbnQvZW5jaGFudDJfMi44LjIyLmJiCmluZGV4IDQ5ZDk1M2E2YzguLjdk
Mjg3ZmU4NjIgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2VuY2hhbnQvZW5jaGFu
dDJfMi44LjIxLmJiCisrKyBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2VuY2hhbnQvZW5jaGFudDJf
Mi44LjIyLmJiCkBAIC0xMiw3ICsxMiw3IEBAIERFUEVORFMgPSAiZ2xpYi0yLjAgZ3JvZmYtbmF0
aXZlIgogaW5oZXJpdCBhdXRvdG9vbHMgcGtnY29uZmlnIGdpdGh1Yi1yZWxlYXNlcwogCiBTUkNf
VVJJID0gIiR7R0lUSFVCX0JBU0VfVVJJfS9kb3dubG9hZC92JHtQVn0vZW5jaGFudC0ke1BWfS50
YXIuZ3oiCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiZGQyYTc2MjY5N2M0NjMxNDhhOGY1OTg2NzA4
OWE1ZWJmMmRkMTQ0OWQ4NjlmOTM3NjRiNzZjMTJiY2Y4YWNjMCIKK1NSQ19VUklbc2hhMjU2c3Vt
XSA9ICJmM2U3OTQxNWY3MmQ5YTE2NDA5M2ZkYTc3NGYzODc0NDU0OWNlN2NlODIwM2U2NDRlMzAz
NGQ4NTgyMDRiMzJkIgogCiBHSVRIVUJfQkFTRV9VUkkgPSAiaHR0cHM6Ly9naXRodWIuY29tL3Jy
dGhvbWFzL2VuY2hhbnQvcmVsZWFzZXMiCiAKLS0gCjIuNDcuMQoK

--===============7766661636086949861==--
