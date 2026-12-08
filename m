Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6560.1796711195277408269
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:26:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=jlG4lG5/;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=wZADA5nQ;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a254552a67-5dc23347-1893-482a-b4ae-0f6672786016-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796711197;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=V5hMhxQbox92TPzoU8wMOVS35b9YxAP5ZYbWt5miH/A=;
	b=jlG4lG5/maxqBe39omUh3CvzhCrC3NXzzzZ0ZsAZZIUu6a+fzT0iHOzUg8JZ6JzA
	1pvjW1yVnHQayZLQnhxPKfaSYpqDNWJNKLHE4O+SXR0Yhs9hLF4vz/CZpehkwD5bQi9
	Vgd1JB9HEwGOBxzFqvpXwrlzEDSiL8/RaZwHtWIk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796711197;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=V5hMhxQbox92TPzoU8wMOVS35b9YxAP5ZYbWt5miH/A=;
	b=wZADA5nQIiCe6BEYEBOzg4pOyoV/1GWaLf5e9RfUbkD0G40M6CVOyaPWSdMf3led
	TzgsPDPLR3fucWCOz+fFudY5qvgkSVHg8XoNkDYDmXYHDsmEFZ/ogE2EHFGd5jO475y
	NDeaS3ropcwzRQn0047g3B7w05cp1SdCmu7aTJwE=
Content-Type: multipart/mixed; boundary="===============5011212204716988983=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] sqlite3: upgrading to 3.55.0 SUCCEEDED
Message-ID: <010101a254552a67-5dc23347-1893-482a-b4ae-0f6672786016-000000@us-west-2.amazonses.com>
Date: Tue, 8 Dec 2026 06:26:37 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.08-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 06:26:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252235

--===============5011212204716988983==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *sqlite3* to *3.55.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-sqlite3-upgrade-3.54.1-3.55.0.patch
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
From 33206c5de3294051214bc0c9d30f1d4949c4a5e8 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 8 Dec 2026 06:19:52 +0000
Subject: [PATCH] sqlite3: upgrade 3.54.1 -> 3.55.0

---
 .../sqlite/sqlite3/0001-Add-option-to-disable-zlib.patch  | 8 ++++----
 .../sqlite/{sqlite3_3.54.1.bb => sqlite3_3.55.0.bb}       | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)
 rename meta/recipes-support/sqlite/{sqlite3_3.54.1.bb => sqlite3_3.55.0.bb} (97%)

diff --git a/meta/recipes-support/sqlite/sqlite3/0001-Add-option-to-disable-zlib.patch b/meta/recipes-support/sqlite/sqlite3/0001-Add-option-to-disable-zlib.patch
index 1aba204f6c..623b121085 100644
--- a/meta/recipes-support/sqlite/sqlite3/0001-Add-option-to-disable-zlib.patch
+++ b/meta/recipes-support/sqlite/sqlite3/0001-Add-option-to-disable-zlib.patch
@@ -1,4 +1,4 @@
-From 0e78981daf571069e1361592919a1140e895816c Mon Sep 17 00:00:00 2001
+From 8df48558fe48906d1553a3195caef3f461cec09e Mon Sep 17 00:00:00 2001
 From: Peter Marko <peter.marko@siemens.com>
 Date: Sun, 12 Oct 2025 23:32:46 +0200
 Subject: [PATCH] Add option to disable zlib
@@ -29,10 +29,10 @@ Upstream-Status: Inappropriate [oe-specific]
  1 file changed, 9 insertions(+), 1 deletion(-)
 
 diff --git a/autosetup/sqlite-config.tcl b/autosetup/sqlite-config.tcl
-index 17c1315..940171c 100644
+index d2f07c2..ca98ecb 100644
 --- a/autosetup/sqlite-config.tcl
 +++ b/autosetup/sqlite-config.tcl
-@@ -292,6 +292,14 @@ proc sqlite-configure {buildMode configScript} {
+@@ -293,6 +293,14 @@ proc sqlite-configure {buildMode configScript} {
        }
      }
  
@@ -47,7 +47,7 @@ index 17c1315..940171c 100644
      # Options for ICU: International Components for Unicode
      icu {
        {*} {
-@@ -679,7 +687,7 @@ proc sqlite-check-common-system-deps {} {
+@@ -680,7 +688,7 @@ proc sqlite-check-common-system-deps {} {
      string.h strings.h \
      inttypes.h
  
diff --git a/meta/recipes-support/sqlite/sqlite3_3.54.1.bb b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
similarity index 97%
rename from meta/recipes-support/sqlite/sqlite3_3.54.1.bb
rename to meta/recipes-support/sqlite/sqlite3_3.55.0.bb
index af8158ed2d..14cb7a7b14 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.54.1.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
@@ -22,7 +22,7 @@ B = "${WORKDIR}/build"
 SRC_URI = "http://www.sqlite.org/2026/sqlite-autoconf-${SQLITE_PV}.tar.gz"
 SRC_URI += "file://0001-Add-option-to-disable-zlib.patch"
 
-SRC_URI[sha256sum] = "926ef8d3eab93fbf6e06011901273eec076b25594a4e1cdadd50c987f4f6d64e"
+SRC_URI[sha256sum] = "1d9c4569215c99f8e8e1c4a8aa405a89105de45bb1ce010a6bfba9dfa74049e8"
 
 UPSTREAM_CHECK_URI = "http://www.sqlite.org/"
 UPSTREAM_CHECK_REGEX = "releaselog/(?P<pver>(\d+[\.\-_]*)+)\.html"
-- 
2.47.1


--===============5011212204716988983==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/sqlite3/libsqlite3: FILELIST: removed "/usr/lib/libsqlite3.so.3.54.1", added "/usr/lib/libsqlite3.so.3.55.0"
Changes to packages/x86-64-v3-poky-linux/sqlite3 (sysroot):
  /usr/lib/libsqlite3.so.0 changed symlink target from libsqlite3.so.3.54.1 to libsqlite3.so.3.55.0
  /usr/lib/libsqlite3.so changed symlink target from libsqlite3.so.3.54.1 to libsqlite3.so.3.55.0
  /usr/lib/libsqlite3.so.3.54.1 moved to /usr/lib/libsqlite3.so.3.55.0
Changes to packages/x86_64-linux/sqlite3-native (sysroot):
  /usr/lib/libsqlite3.so.0 changed symlink target from libsqlite3.so.3.54.1 to libsqlite3.so.3.55.0
  /usr/lib/libsqlite3.so changed symlink target from libsqlite3.so.3.54.1 to libsqlite3.so.3.55.0
  /usr/lib/libsqlite3.so.3.54.1 moved to /usr/lib/libsqlite3.so.3.55.0

--===============5011212204716988983==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/sqlite3: SRC_URI changed from "http://www.sqlite.org/2026/sqlite-autoconf-3540100.tar.gz file://0001-Add-option-to-disable-zlib.patch" to "http://www.sqlite.org/2026/sqlite-autoconf-3550000.tar.gz file://0001-Add-option-to-disable-zlib.patch"
packages/x86-64-v3-poky-linux/sqlite3: PV changed from "3.54.1" to "3.55.0"
packages/x86-64-v3-poky-linux/sqlite3: PKGV changed from 3.54.1 [default] to 3.55.0 [default]
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3-dev: PKGSIZE changed from 735545 to 739783 (+1%)
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3-dev: PV changed from "3.54.1" to "3.55.0"
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3-dev: PKGV changed from 3.54.1 [default] to 3.55.0 [default]
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3-doc: PV changed from "3.54.1" to "3.55.0"
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3-doc: PKGV changed from 3.54.1 [default] to 3.55.0 [default]
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3-staticdev: PV changed from "3.54.1" to "3.55.0"
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3-staticdev: PKGV changed from 3.54.1 [default] to 3.55.0 [default]
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3: PKGSIZE changed from 1619308 to 1656268 (+2%)
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3: PV changed from "3.54.1" to "3.55.0"
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3: FILELIST: removed "/usr/lib/libsqlite3.so.3.54.1", added "/usr/lib/libsqlite3.so.3.55.0"
packages/x86-64-v3-poky-linux/sqlite3/libsqlite3: PKGV changed from 3.54.1 [default] to 3.55.0 [default]
packages/x86-64-v3-poky-linux/sqlite3/sqlite3-dbg: PKGSIZE changed from 7195216 to 7373144 (+2%)
packages/x86-64-v3-poky-linux/sqlite3/sqlite3-dbg: PV changed from "3.54.1" to "3.55.0"
packages/x86-64-v3-poky-linux/sqlite3/sqlite3-dbg: FILELIST: removed "/usr/lib/.debug/libsqlite3.so.3.54.1", added "/usr/lib/.debug/libsqlite3.so.3.55.0"
packages/x86-64-v3-poky-linux/sqlite3/sqlite3-dbg: PKGV changed from 3.54.1 [default] to 3.55.0 [default]
packages/x86-64-v3-poky-linux/sqlite3/sqlite3-src: PKGSIZE changed from 11548873 to 11844729 (+3%)
packages/x86-64-v3-poky-linux/sqlite3/sqlite3-src: PV changed from "3.54.1" to "3.55.0"
packages/x86-64-v3-poky-linux/sqlite3/sqlite3-src: FILELIST: directory renamed /usr/src/debug/sqlite3/3.54.1 -> /usr/src/debug/sqlite3/3.55.0
packages/x86-64-v3-poky-linux/sqlite3/sqlite3-src: PKGV changed from 3.54.1 [default] to 3.55.0 [default]
packages/x86-64-v3-poky-linux/sqlite3/sqlite3: PKGSIZE changed from 462688 to 483168 (+4%)
packages/x86-64-v3-poky-linux/sqlite3/sqlite3: PV changed from "3.54.1" to "3.55.0"
packages/x86-64-v3-poky-linux/sqlite3/sqlite3: PKGV changed from 3.54.1 [default] to 3.55.0 [default]
Changes to packages/x86-64-v3-poky-linux/sqlite3 (sysroot):
  /usr/lib/libsqlite3.so.0 changed symlink target from libsqlite3.so.3.54.1 to libsqlite3.so.3.55.0
  /usr/lib/libsqlite3.so changed symlink target from libsqlite3.so.3.54.1 to libsqlite3.so.3.55.0
  /usr/lib/libsqlite3.so.3.54.1 moved to /usr/lib/libsqlite3.so.3.55.0
Changes to packages/x86_64-linux/sqlite3-native (sysroot):
  /usr/lib/libsqlite3.so.0 changed symlink target from libsqlite3.so.3.54.1 to libsqlite3.so.3.55.0
  /usr/lib/libsqlite3.so changed symlink target from libsqlite3.so.3.54.1 to libsqlite3.so.3.55.0
  /usr/lib/libsqlite3.so.3.54.1 moved to /usr/lib/libsqlite3.so.3.55.0

--===============5011212204716988983==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-sqlite3-upgrade-3.54.1-3.55.0.patch"

RnJvbSAzMzIwNmM1ZGUzMjk0MDUxMjE0YmMwYzlkMzBmMWQ0OTQ5YzRhNWU4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgOCBEZWMgMjAyNiAwNjoxOTo1MiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHNx
bGl0ZTM6IHVwZ3JhZGUgMy41NC4xIC0+IDMuNTUuMAoKLS0tCiAuLi4vc3FsaXRlL3NxbGl0ZTMv
MDAwMS1BZGQtb3B0aW9uLXRvLWRpc2FibGUtemxpYi5wYXRjaCAgfCA4ICsrKystLS0tCiAuLi4v
c3FsaXRlL3tzcWxpdGUzXzMuNTQuMS5iYiA9PiBzcWxpdGUzXzMuNTUuMC5iYn0gICAgICAgfCAy
ICstCiAyIGZpbGVzIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKIHJl
bmFtZSBtZXRhL3JlY2lwZXMtc3VwcG9ydC9zcWxpdGUve3NxbGl0ZTNfMy41NC4xLmJiID0+IHNx
bGl0ZTNfMy41NS4wLmJifSAoOTclKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0
L3NxbGl0ZS9zcWxpdGUzLzAwMDEtQWRkLW9wdGlvbi10by1kaXNhYmxlLXpsaWIucGF0Y2ggYi9t
ZXRhL3JlY2lwZXMtc3VwcG9ydC9zcWxpdGUvc3FsaXRlMy8wMDAxLUFkZC1vcHRpb24tdG8tZGlz
YWJsZS16bGliLnBhdGNoCmluZGV4IDFhYmEyMDRmNmMuLjYyM2IxMjEwODUgMTAwNjQ0Ci0tLSBh
L21ldGEvcmVjaXBlcy1zdXBwb3J0L3NxbGl0ZS9zcWxpdGUzLzAwMDEtQWRkLW9wdGlvbi10by1k
aXNhYmxlLXpsaWIucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvc3FsaXRlL3NxbGl0
ZTMvMDAwMS1BZGQtb3B0aW9uLXRvLWRpc2FibGUtemxpYi5wYXRjaApAQCAtMSw0ICsxLDQgQEAK
LUZyb20gMGU3ODk4MWRhZjU3MTA2OWUxMzYxNTkyOTE5YTExNDBlODk1ODE2YyBNb24gU2VwIDE3
IDAwOjAwOjAwIDIwMDEKK0Zyb20gOGRmNDg1NThmZTQ4OTA2ZDE1NTNhMzE5NWNhZWYzZjQ2MWNl
YzA5ZSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFBldGVyIE1hcmtvIDxwZXRlci5t
YXJrb0BzaWVtZW5zLmNvbT4KIERhdGU6IFN1biwgMTIgT2N0IDIwMjUgMjM6MzI6NDYgKzAyMDAK
IFN1YmplY3Q6IFtQQVRDSF0gQWRkIG9wdGlvbiB0byBkaXNhYmxlIHpsaWIKQEAgLTI5LDEwICsy
OSwxMCBAQCBVcHN0cmVhbS1TdGF0dXM6IEluYXBwcm9wcmlhdGUgW29lLXNwZWNpZmljXQogIDEg
ZmlsZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKIAogZGlmZiAtLWdp
dCBhL2F1dG9zZXR1cC9zcWxpdGUtY29uZmlnLnRjbCBiL2F1dG9zZXR1cC9zcWxpdGUtY29uZmln
LnRjbAotaW5kZXggMTdjMTMxNS4uOTQwMTcxYyAxMDA2NDQKK2luZGV4IGQyZjA3YzIuLmNhOThl
Y2IgMTAwNjQ0CiAtLS0gYS9hdXRvc2V0dXAvc3FsaXRlLWNvbmZpZy50Y2wKICsrKyBiL2F1dG9z
ZXR1cC9zcWxpdGUtY29uZmlnLnRjbAotQEAgLTI5Miw2ICsyOTIsMTQgQEAgcHJvYyBzcWxpdGUt
Y29uZmlndXJlIHtidWlsZE1vZGUgY29uZmlnU2NyaXB0fSB7CitAQCAtMjkzLDYgKzI5MywxNCBA
QCBwcm9jIHNxbGl0ZS1jb25maWd1cmUge2J1aWxkTW9kZSBjb25maWdTY3JpcHR9IHsKICAgICAg
ICB9CiAgICAgIH0KICAKQEAgLTQ3LDcgKzQ3LDcgQEAgaW5kZXggMTdjMTMxNS4uOTQwMTcxYyAx
MDA2NDQKICAgICAgIyBPcHRpb25zIGZvciBJQ1U6IEludGVybmF0aW9uYWwgQ29tcG9uZW50cyBm
b3IgVW5pY29kZQogICAgICBpY3UgewogICAgICAgIHsqfSB7Ci1AQCAtNjc5LDcgKzY4Nyw3IEBA
IHByb2Mgc3FsaXRlLWNoZWNrLWNvbW1vbi1zeXN0ZW0tZGVwcyB7fSB7CitAQCAtNjgwLDcgKzY4
OCw3IEBAIHByb2Mgc3FsaXRlLWNoZWNrLWNvbW1vbi1zeXN0ZW0tZGVwcyB7fSB7CiAgICAgIHN0
cmluZy5oIHN0cmluZ3MuaCBcCiAgICAgIGludHR5cGVzLmgKICAKZGlmZiAtLWdpdCBhL21ldGEv
cmVjaXBlcy1zdXBwb3J0L3NxbGl0ZS9zcWxpdGUzXzMuNTQuMS5iYiBiL21ldGEvcmVjaXBlcy1z
dXBwb3J0L3NxbGl0ZS9zcWxpdGUzXzMuNTUuMC5iYgpzaW1pbGFyaXR5IGluZGV4IDk3JQpyZW5h
bWUgZnJvbSBtZXRhL3JlY2lwZXMtc3VwcG9ydC9zcWxpdGUvc3FsaXRlM18zLjU0LjEuYmIKcmVu
YW1lIHRvIG1ldGEvcmVjaXBlcy1zdXBwb3J0L3NxbGl0ZS9zcWxpdGUzXzMuNTUuMC5iYgppbmRl
eCBhZjgxNThlZDJkLi4xNGNiN2E3YjE0IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtc3VwcG9y
dC9zcWxpdGUvc3FsaXRlM18zLjU0LjEuYmIKKysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvc3Fs
aXRlL3NxbGl0ZTNfMy41NS4wLmJiCkBAIC0yMiw3ICsyMiw3IEBAIEIgPSAiJHtXT1JLRElSfS9i
dWlsZCIKIFNSQ19VUkkgPSAiaHR0cDovL3d3dy5zcWxpdGUub3JnLzIwMjYvc3FsaXRlLWF1dG9j
b25mLSR7U1FMSVRFX1BWfS50YXIuZ3oiCiBTUkNfVVJJICs9ICJmaWxlOi8vMDAwMS1BZGQtb3B0
aW9uLXRvLWRpc2FibGUtemxpYi5wYXRjaCIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjkyNmVm
OGQzZWFiOTNmYmY2ZTA2MDExOTAxMjczZWVjMDc2YjI1NTk0YTRlMWNkYWRkNTBjOTg3ZjRmNmQ2
NGUiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiMWQ5YzQ1NjkyMTVjOTlmOGU4ZTFjNGE4YWE0MDVh
ODkxMDVkZTQ1YmIxY2UwMTBhNmJmYmE5ZGZhNzQwNDllOCIKIAogVVBTVFJFQU1fQ0hFQ0tfVVJJ
ID0gImh0dHA6Ly93d3cuc3FsaXRlLm9yZy8iCiBVUFNUUkVBTV9DSEVDS19SRUdFWCA9ICJyZWxl
YXNlbG9nLyg/UDxwdmVyPihcZCtbXC5cLV9dKikrKVwuaHRtbCIKLS0gCjIuNDcuMQoK

--===============5011212204716988983==--
