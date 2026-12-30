Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10153.1798607927805067172
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:18:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=EdR+Zno+;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=gXrRFR6a;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a2c562f68c-fc581159-8dd5-4663-a8ad-03acecb5efa7-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798607927;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=/sgs9azHkbrcxIQOUohHZZSre0m2Ryf9q5/rMlT+JpM=;
	b=EdR+Zno+pK6iigCd4tokfBTqKJReynrzEbSkoFa8TbVQx+0+MEFFBz2xwZ+gJI5s
	LXIUqCaUrKWQKUUvy6MVu5AcVXzcbhI1Iq9vFkWqDVpmvNOKqXaU/LJOuLUPetM5UH0
	AfokYdgEiqZrq1MI9G0pPwT/f+A7FaSSWEUv62lc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798607927;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=/sgs9azHkbrcxIQOUohHZZSre0m2Ryf9q5/rMlT+JpM=;
	b=gXrRFR6a4O//Ynil/Bht46YQlS53FF2z9l5n33BoUaWDJ+cplD1cqe5YvKvdosqC
	HNB/Wqq4RrXQeBJR8okInbDBdwPNeUuTlE65M/fhwnGHRtxDIrLzCai4BUn7L9sNNAT
	1fjENh2rN6SVEj/kuAMzQGsGNBZ3AgKMyX9kjsQc=
Content-Type: multipart/mixed; boundary="===============6099336691978772199=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] enchant2: upgrading to 2.8.23 SUCCEEDED
Message-ID: <010101a2c562f68c-fc581159-8dd5-4663-a8ad-03acecb5efa7-000000@us-west-2.amazonses.com>
Date: Wed, 30 Dec 2026 05:18:46 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.30-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:18:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253806

--===============6099336691978772199==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *enchant2* to *2.8.23* has Succeeded.

Next steps:
    - apply the patch: git am 0001-enchant2-upgrade-2.8.21-2.8.23.patch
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
From fde5a80c6703ca17082cfe6a2de75d2802cd62cf Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 30 Dec 2026 05:14:18 +0000
Subject: [PATCH] enchant2: upgrade 2.8.21 -> 2.8.23

2.8.23 (December 14, 2026)
--------------------------

This release improves tag normalization, by making it less eager. This means
that only tags where the part after the language looks like a region (either
two letters or three digits) is normalized; but e.g. `ca-valencia` is not
converted to `ca_VALENCIA`, and `en-my-novel` is not converted to
`en_MY-novel`. Many thanks to Stefan Zipproth for the analysis and suggested
fix, plus new tests.

2.8.22 (December 12, 2026)
--------------------------

This release fixes some memory leaks. Thanks to Christian Hergert and
Claudio Saavedra for the reports and fixes.
---
 .../enchant/{enchant2_2.8.21.bb => enchant2_2.8.23.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/enchant/{enchant2_2.8.21.bb => enchant2_2.8.23.bb} (91%)

diff --git a/meta/recipes-support/enchant/enchant2_2.8.21.bb b/meta/recipes-support/enchant/enchant2_2.8.23.bb
similarity index 91%
rename from meta/recipes-support/enchant/enchant2_2.8.21.bb
rename to meta/recipes-support/enchant/enchant2_2.8.23.bb
index 49d953a6c8..110eb010a1 100644
--- a/meta/recipes-support/enchant/enchant2_2.8.21.bb
+++ b/meta/recipes-support/enchant/enchant2_2.8.23.bb
@@ -12,7 +12,7 @@ DEPENDS = "glib-2.0 groff-native"
 inherit autotools pkgconfig github-releases
 
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/enchant-${PV}.tar.gz"
-SRC_URI[sha256sum] = "dd2a762697c463148a8f59867089a5ebf2dd1449d869f93764b76c12bcf8acc0"
+SRC_URI[sha256sum] = "aa9a4947d0eba335424ac8ea8710c233dd72de0c4c8bceaec59de2a12389e7fc"
 
 GITHUB_BASE_URI = "https://github.com/rrthomas/enchant/releases"
 
-- 
2.47.1


--===============6099336691978772199==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/enchant2/enchant2-dbg: PKGSIZE changed from 532896 to 537288 (+1%)
packages/x86-64-v3-poky-linux/enchant2/enchant2-dbg: PV changed from "2.8.21" to "2.8.23"
packages/x86-64-v3-poky-linux/enchant2/enchant2-dbg: PKGV changed from 2.8.21 [default] to 2.8.23 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-dbg: FILELIST: removed "/usr/lib/.debug/libenchant-2.so.2.8.21", added "/usr/lib/.debug/libenchant-2.so.2.8.23"
packages/x86-64-v3-poky-linux/enchant2/enchant2-dev: PV changed from "2.8.21" to "2.8.23"
packages/x86-64-v3-poky-linux/enchant2/enchant2-dev: PKGV changed from 2.8.21 [default] to 2.8.23 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-doc: PV changed from "2.8.21" to "2.8.23"
packages/x86-64-v3-poky-linux/enchant2/enchant2-doc: PKGV changed from 2.8.21 [default] to 2.8.23 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-locale: PV changed from "2.8.21" to "2.8.23"
packages/x86-64-v3-poky-linux/enchant2/enchant2-locale: PKGV changed from 2.8.21 [default] to 2.8.23 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-src: PKGSIZE changed from 626998 to 629866 (+0%)
packages/x86-64-v3-poky-linux/enchant2/enchant2-src: PV changed from "2.8.21" to "2.8.23"
packages/x86-64-v3-poky-linux/enchant2/enchant2-src: PKGV changed from 2.8.21 [default] to 2.8.23 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2-src: FILELIST: directory renamed /usr/src/debug/enchant2/2.8.21/src -> /usr/src/debug/enchant2/2.8.23/src, directory renamed /usr/src/debug/enchant2/2.8.21/libgnu -> /usr/src/debug/enchant2/2.8.23/libgnu, directory renamed /usr/src/debug/enchant2/2.8.21/providers -> /usr/src/debug/enchant2/2.8.23/providers, directory renamed /usr/src/debug/enchant2/2.8.21/lib -> /usr/src/debug/enchant2/2.8.23/lib
packages/x86-64-v3-poky-linux/enchant2/enchant2-staticdev: PV changed from "2.8.21" to "2.8.23"
packages/x86-64-v3-poky-linux/enchant2/enchant2-staticdev: PKGV changed from 2.8.21 [default] to 2.8.23 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2: PKGSIZE changed from 152003 to 156099 (+3%)
packages/x86-64-v3-poky-linux/enchant2/enchant2: PV changed from "2.8.21" to "2.8.23"
packages/x86-64-v3-poky-linux/enchant2/enchant2: PKGV changed from 2.8.21 [default] to 2.8.23 [default]
packages/x86-64-v3-poky-linux/enchant2/enchant2: FILELIST: removed "/usr/lib/libenchant-2.so.2.8.21", added "/usr/lib/libenchant-2.so.2.8.23"
packages/x86-64-v3-poky-linux/enchant2: SRC_URI changed from "https://github.com/rrthomas/enchant/releases/download/v2.8.21/enchant-2.8.21.tar.gz" to "https://github.com/rrthomas/enchant/releases/download/v2.8.23/enchant-2.8.23.tar.gz"
packages/x86-64-v3-poky-linux/enchant2: PKGV changed from 2.8.21 [default] to 2.8.23 [default]
packages/x86-64-v3-poky-linux/enchant2: PV changed from "2.8.21" to "2.8.23"
Changes to packages/x86-64-v3-poky-linux/enchant2 (sysroot):
  /usr/lib/libenchant-2.so.2 changed symlink target from libenchant-2.so.2.8.21 to libenchant-2.so.2.8.23
  /usr/lib/libenchant-2.so changed symlink target from libenchant-2.so.2.8.21 to libenchant-2.so.2.8.23
  /usr/lib/libenchant-2.so.2.8.21 moved to /usr/lib/libenchant-2.so.2.8.23

--===============6099336691978772199==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/enchant2/enchant2: FILELIST: removed "/usr/lib/libenchant-2.so.2.8.21", added "/usr/lib/libenchant-2.so.2.8.23"
Changes to packages/x86-64-v3-poky-linux/enchant2 (sysroot):
  /usr/lib/libenchant-2.so.2 changed symlink target from libenchant-2.so.2.8.21 to libenchant-2.so.2.8.23
  /usr/lib/libenchant-2.so changed symlink target from libenchant-2.so.2.8.21 to libenchant-2.so.2.8.23
  /usr/lib/libenchant-2.so.2.8.21 moved to /usr/lib/libenchant-2.so.2.8.23

--===============6099336691978772199==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-enchant2-upgrade-2.8.21-2.8.23.patch"

RnJvbSBmZGU1YTgwYzY3MDNjYTE3MDgyY2ZlNmEyZGU3NWQyODAyY2Q2MmNmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMzAgRGVjIDIwMjYgMDU6MTQ6MTggKzAwMDAKU3ViamVjdDogW1BBVENIXSBl
bmNoYW50MjogdXBncmFkZSAyLjguMjEgLT4gMi44LjIzCgoyLjguMjMgKERlY2VtYmVyIDE0LCAy
MDI2KQotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQoKVGhpcyByZWxlYXNlIGltcHJvdmVzIHRh
ZyBub3JtYWxpemF0aW9uLCBieSBtYWtpbmcgaXQgbGVzcyBlYWdlci4gVGhpcyBtZWFucwp0aGF0
IG9ubHkgdGFncyB3aGVyZSB0aGUgcGFydCBhZnRlciB0aGUgbGFuZ3VhZ2UgbG9va3MgbGlrZSBh
IHJlZ2lvbiAoZWl0aGVyCnR3byBsZXR0ZXJzIG9yIHRocmVlIGRpZ2l0cykgaXMgbm9ybWFsaXpl
ZDsgYnV0IGUuZy4gYGNhLXZhbGVuY2lhYCBpcyBub3QKY29udmVydGVkIHRvIGBjYV9WQUxFTkNJ
QWAsIGFuZCBgZW4tbXktbm92ZWxgIGlzIG5vdCBjb252ZXJ0ZWQgdG8KYGVuX01ZLW5vdmVsYC4g
TWFueSB0aGFua3MgdG8gU3RlZmFuIFppcHByb3RoIGZvciB0aGUgYW5hbHlzaXMgYW5kIHN1Z2dl
c3RlZApmaXgsIHBsdXMgbmV3IHRlc3RzLgoKMi44LjIyIChEZWNlbWJlciAxMiwgMjAyNikKLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KClRoaXMgcmVsZWFzZSBmaXhlcyBzb21lIG1lbW9yeSBs
ZWFrcy4gVGhhbmtzIHRvIENocmlzdGlhbiBIZXJnZXJ0IGFuZApDbGF1ZGlvIFNhYXZlZHJhIGZv
ciB0aGUgcmVwb3J0cyBhbmQgZml4ZXMuCi0tLQogLi4uL2VuY2hhbnQve2VuY2hhbnQyXzIuOC4y
MS5iYiA9PiBlbmNoYW50Ml8yLjguMjMuYmJ9ICAgICAgICAgIHwgMiArLQogMSBmaWxlIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLXN1
cHBvcnQvZW5jaGFudC97ZW5jaGFudDJfMi44LjIxLmJiID0+IGVuY2hhbnQyXzIuOC4yMy5iYn0g
KDkxJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9lbmNoYW50L2VuY2hhbnQy
XzIuOC4yMS5iYiBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2VuY2hhbnQvZW5jaGFudDJfMi44LjIz
LmJiCnNpbWlsYXJpdHkgaW5kZXggOTElCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1zdXBwb3J0
L2VuY2hhbnQvZW5jaGFudDJfMi44LjIxLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtc3VwcG9y
dC9lbmNoYW50L2VuY2hhbnQyXzIuOC4yMy5iYgppbmRleCA0OWQ5NTNhNmM4Li4xMTBlYjAxMGEx
IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9lbmNoYW50L2VuY2hhbnQyXzIuOC4y
MS5iYgorKysgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9lbmNoYW50L2VuY2hhbnQyXzIuOC4yMy5i
YgpAQCAtMTIsNyArMTIsNyBAQCBERVBFTkRTID0gImdsaWItMi4wIGdyb2ZmLW5hdGl2ZSIKIGlu
aGVyaXQgYXV0b3Rvb2xzIHBrZ2NvbmZpZyBnaXRodWItcmVsZWFzZXMKIAogU1JDX1VSSSA9ICIk
e0dJVEhVQl9CQVNFX1VSSX0vZG93bmxvYWQvdiR7UFZ9L2VuY2hhbnQtJHtQVn0udGFyLmd6Igot
U1JDX1VSSVtzaGEyNTZzdW1dID0gImRkMmE3NjI2OTdjNDYzMTQ4YThmNTk4NjcwODlhNWViZjJk
ZDE0NDlkODY5ZjkzNzY0Yjc2YzEyYmNmOGFjYzAiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiYWE5
YTQ5NDdkMGViYTMzNTQyNGFjOGVhODcxMGMyMzNkZDcyZGUwYzRjOGJjZWFlYzU5ZGUyYTEyMzg5
ZTdmYyIKIAogR0lUSFVCX0JBU0VfVVJJID0gImh0dHBzOi8vZ2l0aHViLmNvbS9ycnRob21hcy9l
bmNoYW50L3JlbGVhc2VzIgogCi0tIAoyLjQ3LjEKCg==

--===============6099336691978772199==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="enchant2-changelog.txt"

2.8.23 (December 14, 2026)
--------------------------

This release improves tag normalization, by making it less eager. This means
that only tags where the part after the language looks like a region (either
two letters or three digits) is normalized; but e.g. `ca-valencia` is not
converted to `ca_VALENCIA`, and `en-my-novel` is not converted to
`en_MY-novel`. Many thanks to Stefan Zipproth for the analysis and suggested
fix, plus new tests.

2.8.22 (December 12, 2026)
--------------------------

This release fixes some memory leaks. Thanks to Christian Hergert and
Claudio Saavedra for the reports and fixes.

--===============6099336691978772199==--
