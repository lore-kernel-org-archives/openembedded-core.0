Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6577.1796970923773680705
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 22:35:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=fpadfNB0;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=tbYTOXJf;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a263d04432-026704c6-41a5-4d3a-8970-6a2918844c50-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796970923;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=nywvOK3vTnWCaTy76VSp8I4I34xVcJx6p3yrJQbISNE=;
	b=fpadfNB0PhaDlei5lTtHJeewKOvxQYV62YfCxkD07QPjPsg51SX2W7Z+WBf1C7MB
	EetOvMSkU2Nr4irb+y7u7NKJAYMBldi1WXMhbqRW//g46I1kafMPwCu8U4RbqflD+hJ
	11jrIgCwEycD9jqxNV3E7T/CAT11jpcG/pBOgjUo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796970923;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=nywvOK3vTnWCaTy76VSp8I4I34xVcJx6p3yrJQbISNE=;
	b=tbYTOXJfXkTwayRcWieifiAQ/aBi01Lnm50riif6yu/GvHYEFqKncfoZH/P/LoWg
	ABlKI73c2i3I0D8SdtWg+cvkkaVZnwhD7jY/HZXyklGrYvpkrR3iAuPJFTVarOUNM9F
	vQdvy00qnW0WyVtHWsvcOm1oPYQ3TjU7Q35Z89zY=
Content-Type: multipart/mixed; boundary="===============1302543906328187426=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libksba: upgrading to 1.9.2 SUCCEEDED
Message-ID: <010101a263d04432-026704c6-41a5-4d3a-8970-6a2918844c50-000000@us-west-2.amazonses.com>
Date: Fri, 11 Dec 2026 06:35:23 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:35:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252598

--===============1302543906328187426==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libksba* to *1.9.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libksba-upgrade-1.9.1-1.9.2.patch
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
From da6ffae88dabc6ec8e1160a2e7d17888736a4fd2 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 11 Dec 2026 06:35:13 +0000
Subject: [PATCH] libksba: upgrade 1.9.1 -> 1.9.2

Release 1.9.2.
Reject CRLs with an empty revokedCertificates sequence.
Propagate an error of _ksba_asntime_to_iso correctly.
Fix possible _ksba_asntime_to_iso out-of-bounds read.
Fix _ksba_asntime_to_iso for GeneralizedTime.
---
 .../libksba/libksba/ksba-add-pkgconfig-support.patch            | 2 +-
 .../libksba/{libksba_1.9.1.bb => libksba_1.9.2.bb}              | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-support/libksba/{libksba_1.9.1.bb => libksba_1.9.2.bb} (95%)

diff --git a/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch b/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
index 2cd8effe76..a02aa44b04 100644
--- a/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
+++ b/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
@@ -1,4 +1,4 @@
-From 68044b8c19b4ce165d832f4cba2303e2206b01a9 Mon Sep 17 00:00:00 2001
+From 5aba8d4cf9ce49366955920c6dd44a7fe1613d05 Mon Sep 17 00:00:00 2001
 From: Chen Qi <Qi.Chen@windriver.com>
 Date: Mon, 3 Dec 2012 18:17:31 +0800
 Subject: [PATCH] libksba: add pkgconfig support
diff --git a/meta/recipes-support/libksba/libksba_1.9.1.bb b/meta/recipes-support/libksba/libksba_1.9.2.bb
similarity index 95%
rename from meta/recipes-support/libksba/libksba_1.9.1.bb
rename to meta/recipes-support/libksba/libksba_1.9.2.bb
index 8f66bb2329..30c09d4ed9 100644
--- a/meta/recipes-support/libksba/libksba_1.9.1.bb
+++ b/meta/recipes-support/libksba/libksba_1.9.2.bb
@@ -28,7 +28,7 @@ SRC_URI = "${GNUPG_MIRROR}/${BPN}/${BPN}-${PV}.tar.bz2 \
            file://run-ptest \
            "
 
-SRC_URI[sha256sum] = "9afdd398b4a076735e1e7fd29c7f6e7670b6c382aee2d3a55aa937b283f43e5b"
+SRC_URI[sha256sum] = "c7e7cf0fa8c556bcd80758bf2dc842bc023fd07461ea684789029db4252c1122"
 
 do_configure:prepend () {
 	# Else these could be used in preference to those in aclocal-copy
-- 
2.47.1


--===============1302543906328187426==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libksba-changelog.txt"

Release 1.9.2.
Reject CRLs with an empty revokedCertificates sequence.
Propagate an error of _ksba_asntime_to_iso correctly.
Fix possible _ksba_asntime_to_iso out-of-bounds read.
Fix _ksba_asntime_to_iso for GeneralizedTime.

--===============1302543906328187426==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libksba-upgrade-1.9.1-1.9.2.patch"

RnJvbSBkYTZmZmFlODhkYWJjNmVjOGUxMTYwYTJlN2QxNzg4ODczNmE0ZmQyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTEgRGVjIDIwMjYgMDY6MzU6MTMgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJrc2JhOiB1cGdyYWRlIDEuOS4xIC0+IDEuOS4yCgpSZWxlYXNlIDEuOS4yLgpSZWplY3QgQ1JM
cyB3aXRoIGFuIGVtcHR5IHJldm9rZWRDZXJ0aWZpY2F0ZXMgc2VxdWVuY2UuClByb3BhZ2F0ZSBh
biBlcnJvciBvZiBfa3NiYV9hc250aW1lX3RvX2lzbyBjb3JyZWN0bHkuCkZpeCBwb3NzaWJsZSBf
a3NiYV9hc250aW1lX3RvX2lzbyBvdXQtb2YtYm91bmRzIHJlYWQuCkZpeCBfa3NiYV9hc250aW1l
X3RvX2lzbyBmb3IgR2VuZXJhbGl6ZWRUaW1lLgotLS0KIC4uLi9saWJrc2JhL2xpYmtzYmEva3Ni
YS1hZGQtcGtnY29uZmlnLXN1cHBvcnQucGF0Y2ggICAgICAgICAgICB8IDIgKy0KIC4uLi9saWJr
c2JhL3tsaWJrc2JhXzEuOS4xLmJiID0+IGxpYmtzYmFfMS45LjIuYmJ9ICAgICAgICAgICAgICB8
IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQog
cmVuYW1lIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtzYmEve2xpYmtzYmFfMS45LjEuYmIgPT4g
bGlia3NiYV8xLjkuMi5iYn0gKDk1JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtc3VwcG9y
dC9saWJrc2JhL2xpYmtzYmEva3NiYS1hZGQtcGtnY29uZmlnLXN1cHBvcnQucGF0Y2ggYi9tZXRh
L3JlY2lwZXMtc3VwcG9ydC9saWJrc2JhL2xpYmtzYmEva3NiYS1hZGQtcGtnY29uZmlnLXN1cHBv
cnQucGF0Y2gKaW5kZXggMmNkOGVmZmU3Ni4uYTAyYWE0NGIwNCAxMDA2NDQKLS0tIGEvbWV0YS9y
ZWNpcGVzLXN1cHBvcnQvbGlia3NiYS9saWJrc2JhL2tzYmEtYWRkLXBrZ2NvbmZpZy1zdXBwb3J0
LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtzYmEvbGlia3NiYS9rc2JhLWFk
ZC1wa2djb25maWctc3VwcG9ydC5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gNjgwNDRiOGMx
OWI0Y2UxNjVkODMyZjRjYmEyMzAzZTIyMDZiMDFhOSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEK
K0Zyb20gNWFiYThkNGNmOWNlNDkzNjY5NTU5MjBjNmRkNDRhN2ZlMTYxM2QwNSBNb24gU2VwIDE3
IDAwOjAwOjAwIDIwMDEKIEZyb206IENoZW4gUWkgPFFpLkNoZW5Ad2luZHJpdmVyLmNvbT4KIERh
dGU6IE1vbiwgMyBEZWMgMjAxMiAxODoxNzozMSArMDgwMAogU3ViamVjdDogW1BBVENIXSBsaWJr
c2JhOiBhZGQgcGtnY29uZmlnIHN1cHBvcnQKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBw
b3J0L2xpYmtzYmEvbGlia3NiYV8xLjkuMS5iYiBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtz
YmEvbGlia3NiYV8xLjkuMi5iYgpzaW1pbGFyaXR5IGluZGV4IDk1JQpyZW5hbWUgZnJvbSBtZXRh
L3JlY2lwZXMtc3VwcG9ydC9saWJrc2JhL2xpYmtzYmFfMS45LjEuYmIKcmVuYW1lIHRvIG1ldGEv
cmVjaXBlcy1zdXBwb3J0L2xpYmtzYmEvbGlia3NiYV8xLjkuMi5iYgppbmRleCA4ZjY2YmIyMzI5
Li4zMGMwOWQ0ZWQ5IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJrc2JhL2xp
YmtzYmFfMS45LjEuYmIKKysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlia3NiYS9saWJrc2Jh
XzEuOS4yLmJiCkBAIC0yOCw3ICsyOCw3IEBAIFNSQ19VUkkgPSAiJHtHTlVQR19NSVJST1J9LyR7
QlBOfS8ke0JQTn0tJHtQVn0udGFyLmJ6MiBcCiAgICAgICAgICAgIGZpbGU6Ly9ydW4tcHRlc3Qg
XAogICAgICAgICAgICAiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI5YWZkZDM5OGI0YTA3Njcz
NWUxZTdmZDI5YzdmNmU3NjcwYjZjMzgyYWVlMmQzYTU1YWE5MzdiMjgzZjQzZTViIgorU1JDX1VS
SVtzaGEyNTZzdW1dID0gImM3ZTdjZjBmYThjNTU2YmNkODA3NThiZjJkYzg0MmJjMDIzZmQwNzQ2
MWVhNjg0Nzg5MDI5ZGI0MjUyYzExMjIiCiAKIGRvX2NvbmZpZ3VyZTpwcmVwZW5kICgpIHsKIAkj
IEVsc2UgdGhlc2UgY291bGQgYmUgdXNlZCBpbiBwcmVmZXJlbmNlIHRvIHRob3NlIGluIGFjbG9j
YWwtY29weQotLSAKMi40Ny4xCgo=

--===============1302543906328187426==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libksba: PV changed from "1.9.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba: PKGV changed from 1.9.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba: SRC_URI changed from "https://www.gnupg.org/ftp/gcrypt/libksba/libksba-1.9.1.tar.bz2 file://ksba-add-pkgconfig-support.patch file://run-ptest" to "https://www.gnupg.org/ftp/gcrypt/libksba/libksba-1.9.2.tar.bz2 file://ksba-add-pkgconfig-support.patch file://run-ptest"
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: PKGSIZE changed from 1575648 to 1575584 (-0%)
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: PV changed from "1.9.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: FILELIST: removed "/usr/lib/.debug/libksba.so.8.17.1", added "/usr/lib/.debug/libksba.so.8.17.2"
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: PKGV changed from 1.9.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-dev: PV changed from "1.9.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-dev: PKGV changed from 1.9.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-doc: PV changed from "1.9.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-doc: PKGV changed from 1.9.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-locale: PV changed from "1.9.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-locale: PKGV changed from 1.9.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: PV changed from "1.9.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: PKGV changed from 1.9.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-src: PKGSIZE changed from 1092593 to 1092909 (+0%)
packages/x86-64-v3-poky-linux/libksba/libksba-src: PV changed from "1.9.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-src: FILELIST: directory renamed /usr/src/debug/libksba/1.9.1/tests -> /usr/src/debug/libksba/1.9.2/tests, directory renamed /usr/src/debug/libksba/1.9.1/src -> /usr/src/debug/libksba/1.9.2/src
packages/x86-64-v3-poky-linux/libksba/libksba-src: PKGV changed from 1.9.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-staticdev: PV changed from "1.9.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-staticdev: PKGV changed from 1.9.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba: PV changed from "1.9.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba: FILELIST: removed "/usr/lib/libksba.so.8.17.1", added "/usr/lib/libksba.so.8.17.2"
packages/x86-64-v3-poky-linux/libksba/libksba: PKGV changed from 1.9.1 [default] to 1.9.2 [default]
Changes to packages/x86-64-v3-poky-linux/libksba (sysroot):
  /usr/lib/libksba.so.8 changed symlink target from libksba.so.8.17.1 to libksba.so.8.17.2
  /usr/lib/libksba.so changed symlink target from libksba.so.8.17.1 to libksba.so.8.17.2
  /usr/lib/libksba.so.8.17.1 moved to /usr/lib/libksba.so.8.17.2

--===============1302543906328187426==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libksba/libksba: FILELIST: removed "/usr/lib/libksba.so.8.17.1", added "/usr/lib/libksba.so.8.17.2"
Changes to packages/x86-64-v3-poky-linux/libksba (sysroot):
  /usr/lib/libksba.so.8 changed symlink target from libksba.so.8.17.1 to libksba.so.8.17.2
  /usr/lib/libksba.so changed symlink target from libksba.so.8.17.1 to libksba.so.8.17.2
  /usr/lib/libksba.so.8.17.1 moved to /usr/lib/libksba.so.8.17.2

--===============1302543906328187426==--
