Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1307.1796415489076174989
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 12:18:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=E+JqBccj;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=qyxkQ0eV;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a242b500e3-05afd6a3-a8bd-495c-91c9-1aa3fdb8dd90-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796415488;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=+w5dd5ZN7gpdL5Em+ad9CZCZKxB4oLlD2BG7qO+VaKc=;
	b=E+JqBccjeVkQBKoBv3rTR6FW/JW7Gq/h0+FT88UuICalHl83dswJo8W5OL2S5FDk
	H7V9zpcKzwgjAdLJubdVneFFLDDq8hXZlNEYlMEezsm3qlhTCBzadPd/yLX9+TWsfH6
	hl8VGE/MQMhLkoOgYf22VKDcimeBxqIE3LB5EQYU=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796415488;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=+w5dd5ZN7gpdL5Em+ad9CZCZKxB4oLlD2BG7qO+VaKc=;
	b=qyxkQ0eVVoxnqD3U2qzhL11OHdM5RCaLbA6+oRyLxcVcZfX0JzJUd4SsNaEKs3E3
	N+C11Yo+688gPyGmTAqPmthpif6NyHvrOVwcDVbg9CjgSCUippFoRnWtk9D2A8LpN2f
	XHTB9E9BJPDhBXuFohdE6wYiXLR78D2L/Hzmjn5M=
Content-Type: multipart/mixed; boundary="===============6681640113747028150=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] pango: upgrading to 1.58.3 SUCCEEDED
Message-ID: <010101a242b500e3-05afd6a3-a8bd-495c-91c9-1aa3fdb8dd90-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 20:18:08 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 20:18:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252106

--===============6681640113747028150==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *pango* to *1.58.3* has Succeeded.

Next steps:
    - apply the patch: git am 0001-pango-upgrade-1.58.2-1.58.3.patch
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
From 63e9e817bffa306e8c4bc6322adff14e4e7d37ca Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 20:18:05 +0000
Subject: [PATCH] pango: upgrade 1.58.2 -> 1.58.3

Overview of changes in 1.58.3, 04-12-2026
=========================================
---
 ...ror-on-clang-s-unused-but-set-global.patch | 33 -------------------
 .../{pango_1.58.2.bb => pango_1.58.3.bb}      |  3 +-
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 meta/recipes-graphics/pango/pango/0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch
 rename meta/recipes-graphics/pango/{pango_1.58.2.bb => pango_1.58.3.bb} (89%)

diff --git a/meta/recipes-graphics/pango/pango/0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch b/meta/recipes-graphics/pango/pango/0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch
deleted file mode 100644
index 66c5b331c3..0000000000
--- a/meta/recipes-graphics/pango/pango/0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 919d0b32c02a7d0aa9739473349c73ac5f63ec10 Mon Sep 17 00:00:00 2001
-From: Matthias Clasen <mclasen@redhat.com>
-Date: Thu, 5 Nov 2026 11:40:45 -0500
-Subject: [PATCH] build: Don't promote unused globals to errors with clang
-
-Clang 23 includes -Wunused-but-set-global in -Wunused-but-set-variable.
-GLib type macros create parent-class globals that are legitimately unused
-in some types, so Pango fails when the latter warning group is promoted
-to an error. Keep the warning visible but do not make its global variant
-fatal.
-
-Based on a patch by David Nylander (!927).
-
-Upstream-Status: Backport [https://gitlab.gnome.org/GNOME/pango/-/issues/900]
-Signed-off-by: Ross Burton <ross.burton@arm.com>
----
- meson.build | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/meson.build b/meson.build
-index 9a5dc9ed1..58faa8496 100644
---- a/meson.build
-+++ b/meson.build
-@@ -148,6 +148,7 @@ elif cc.get_id() == 'gcc' or cc.get_id() == 'clang'
-     '-Werror=empty-body',
-     '-Werror=write-strings',
-     '-Werror=unused-but-set-variable',
-+    '-Wno-error=unused-but-set-global',
-     '-Wundef', # FIXME: https://bugzilla.gnome.org/show_bug.cgi?id=792481
-   ]
- 
--- 
-GitLab
diff --git a/meta/recipes-graphics/pango/pango_1.58.2.bb b/meta/recipes-graphics/pango/pango_1.58.3.bb
similarity index 89%
rename from meta/recipes-graphics/pango/pango_1.58.2.bb
rename to meta/recipes-graphics/pango/pango_1.58.3.bb
index 597be07a0d..f1e6560f19 100644
--- a/meta/recipes-graphics/pango/pango_1.58.2.bb
+++ b/meta/recipes-graphics/pango/pango_1.58.3.bb
@@ -18,8 +18,7 @@ UPSTREAM_CHECK_REGEX = "pango-(?P<pver>\d+\.(?!9\d+)\d+\.\d+)"
 GIR_MESON_ENABLE_FLAG = "enabled"
 GIR_MESON_DISABLE_FLAG = "disabled"
 
-SRC_URI += "file://0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch"
-SRC_URI[archive.sha256sum] = "342385b6ca3b7c73455d7c80a13b7dbe4489e00bc3bd4c5bd6ed4dce421e374a"
+SRC_URI[archive.sha256sum] = "bab2411e28bfa926997be9846761ca67f6eb333f57d3bd6ef27fc576f9a38aac"
 
 DEPENDS = "glib-2.0 glib-2.0-native fontconfig freetype virtual/libiconv cairo harfbuzz fribidi"
 DEPENDS += "${@' python3-docutils-native' if d.getVar('GIDOCGEN_ENABLED') == 'True' else ''}"
-- 
2.47.1


--===============6681640113747028150==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/pango/pango: FILELIST: removed "/usr/lib/libpangoft2-1.0.so.0.5800.2 /usr/lib/libpango-1.0.so.0.5800.2 /usr/lib/libpangocairo-1.0.so.0.5800.2 /usr/lib/libpangoxft-1.0.so.0.5800.2", added "/usr/lib/libpangoft2-1.0.so.0.5800.3 /usr/lib/libpangoxft-1.0.so.0.5800.3 /usr/lib/libpango-1.0.so.0.5800.3 /usr/lib/libpangocairo-1.0.so.0.5800.3"
Changes to packages/x86-64-v3-poky-linux/pango (sysroot):
  /usr/lib/libpango-1.0.so.0 changed symlink target from libpango-1.0.so.0.5800.2 to libpango-1.0.so.0.5800.3
  /usr/lib/libpangocairo-1.0.so.0 changed symlink target from libpangocairo-1.0.so.0.5800.2 to libpangocairo-1.0.so.0.5800.3
  /usr/lib/libpangoft2-1.0.so.0 changed symlink target from libpangoft2-1.0.so.0.5800.2 to libpangoft2-1.0.so.0.5800.3
  /usr/lib/libpangoxft-1.0.so.0 changed symlink target from libpangoxft-1.0.so.0.5800.2 to libpangoxft-1.0.so.0.5800.3
  /usr/lib/libpango-1.0.so.0.5800.2 moved to /usr/lib/libpango-1.0.so.0.5800.3
  /usr/lib/libpangocairo-1.0.so.0.5800.2 moved to /usr/lib/libpangocairo-1.0.so.0.5800.3
  /usr/lib/libpangoft2-1.0.so.0.5800.2 moved to /usr/lib/libpangoft2-1.0.so.0.5800.3
  /usr/lib/libpangoxft-1.0.so.0.5800.2 moved to /usr/lib/libpangoxft-1.0.so.0.5800.3

--===============6681640113747028150==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/pango: PKGV changed from 1.58.2 [default] to 1.58.3 [default]
packages/x86-64-v3-poky-linux/pango: PV changed from "1.58.2" to "1.58.3"
packages/x86-64-v3-poky-linux/pango: SRC_URI changed from "https://download.gnome.org/sources//pango/1.58/pango-1.58.2.tar.xz;name=archive file://0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch" to "https://download.gnome.org/sources//pango/1.58/pango-1.58.3.tar.xz;name=archive"
packages/x86-64-v3-poky-linux/pango/pango-dbg: PKGSIZE changed from 2389424 to 2391512 (+0%)
packages/x86-64-v3-poky-linux/pango/pango-dbg: PKGV changed from 1.58.2 [default] to 1.58.3 [default]
packages/x86-64-v3-poky-linux/pango/pango-dbg: PV changed from "1.58.2" to "1.58.3"
packages/x86-64-v3-poky-linux/pango/pango-dbg: FILELIST: removed "/usr/lib/.debug/libpango-1.0.so.0.5800.2 /usr/lib/.debug/libpangoft2-1.0.so.0.5800.2 /usr/lib/.debug/libpangoxft-1.0.so.0.5800.2 /usr/lib/.debug/libpangocairo-1.0.so.0.5800.2", added "/usr/lib/.debug/libpango-1.0.so.0.5800.3 /usr/lib/.debug/libpangoxft-1.0.so.0.5800.3 /usr/lib/.debug/libpangoft2-1.0.so.0.5800.3 /usr/lib/.debug/libpangocairo-1.0.so.0.5800.3"
packages/x86-64-v3-poky-linux/pango/pango-dev: PKGSIZE changed from 1610697 to 1609947 (-0%)
packages/x86-64-v3-poky-linux/pango/pango-dev: PKGV changed from 1.58.2 [default] to 1.58.3 [default]
packages/x86-64-v3-poky-linux/pango/pango-dev: PV changed from "1.58.2" to "1.58.3"
packages/x86-64-v3-poky-linux/pango/pango-doc: PKGV changed from 1.58.2 [default] to 1.58.3 [default]
packages/x86-64-v3-poky-linux/pango/pango-doc: PV changed from "1.58.2" to "1.58.3"
packages/x86-64-v3-poky-linux/pango/pango-locale: PKGV changed from 1.58.2 [default] to 1.58.3 [default]
packages/x86-64-v3-poky-linux/pango/pango-locale: PV changed from "1.58.2" to "1.58.3"
packages/x86-64-v3-poky-linux/pango/pango-src: PKGSIZE changed from 2181210 to 2182404 (+0%)
packages/x86-64-v3-poky-linux/pango/pango-src: PKGV changed from 1.58.2 [default] to 1.58.3 [default]
packages/x86-64-v3-poky-linux/pango/pango-src: PV changed from "1.58.2" to "1.58.3"
packages/x86-64-v3-poky-linux/pango/pango-src: FILELIST: directory renamed /usr/src/debug/pango/1.58.2/pango -> /usr/src/debug/pango/1.58.3/pango, directory renamed /usr/src/debug/pango/1.58.2/utils -> /usr/src/debug/pango/1.58.3/utils, directory renamed /usr/src/debug/pango/1.58.2/pango/json -> /usr/src/debug/pango/1.58.3/pango/json
packages/x86-64-v3-poky-linux/pango/pango-staticdev: PKGV changed from 1.58.2 [default] to 1.58.3 [default]
packages/x86-64-v3-poky-linux/pango/pango-staticdev: PV changed from "1.58.2" to "1.58.3"
packages/x86-64-v3-poky-linux/pango/pango: PKGV changed from 1.58.2 [default] to 1.58.3 [default]
packages/x86-64-v3-poky-linux/pango/pango: PV changed from "1.58.2" to "1.58.3"
packages/x86-64-v3-poky-linux/pango/pango: FILELIST: removed "/usr/lib/libpangoxft-1.0.so.0.5800.2 /usr/lib/libpango-1.0.so.0.5800.2 /usr/lib/libpangoft2-1.0.so.0.5800.2 /usr/lib/libpangocairo-1.0.so.0.5800.2", added "/usr/lib/libpango-1.0.so.0.5800.3 /usr/lib/libpangoft2-1.0.so.0.5800.3 /usr/lib/libpangocairo-1.0.so.0.5800.3 /usr/lib/libpangoxft-1.0.so.0.5800.3"
Changes to packages/x86-64-v3-poky-linux/pango (sysroot):
  /usr/lib/libpango-1.0.so.0 changed symlink target from libpango-1.0.so.0.5800.2 to libpango-1.0.so.0.5800.3
  /usr/lib/libpangocairo-1.0.so.0 changed symlink target from libpangocairo-1.0.so.0.5800.2 to libpangocairo-1.0.so.0.5800.3
  /usr/lib/libpangoft2-1.0.so.0 changed symlink target from libpangoft2-1.0.so.0.5800.2 to libpangoft2-1.0.so.0.5800.3
  /usr/lib/libpangoxft-1.0.so.0 changed symlink target from libpangoxft-1.0.so.0.5800.2 to libpangoxft-1.0.so.0.5800.3
  /usr/lib/libpango-1.0.so.0.5800.2 moved to /usr/lib/libpango-1.0.so.0.5800.3
  /usr/lib/libpangocairo-1.0.so.0.5800.2 moved to /usr/lib/libpangocairo-1.0.so.0.5800.3
  /usr/lib/libpangoft2-1.0.so.0.5800.2 moved to /usr/lib/libpangoft2-1.0.so.0.5800.3
  /usr/lib/libpangoxft-1.0.so.0.5800.2 moved to /usr/lib/libpangoxft-1.0.so.0.5800.3

--===============6681640113747028150==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-pango-upgrade-1.58.2-1.58.3.patch"

RnJvbSA2M2U5ZTgxN2JmZmEzMDZlOGM0YmM2MzIyYWRmZjE0ZTRlN2QzN2NhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAyMDoxODowNSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHBh
bmdvOiB1cGdyYWRlIDEuNTguMiAtPiAxLjU4LjMKCk92ZXJ2aWV3IG9mIGNoYW5nZXMgaW4gMS41
OC4zLCAwNC0xMi0yMDI2Cj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
Ci0tLQogLi4ucm9yLW9uLWNsYW5nLXMtdW51c2VkLWJ1dC1zZXQtZ2xvYmFsLnBhdGNoIHwgMzMg
LS0tLS0tLS0tLS0tLS0tLS0tLQogLi4uL3twYW5nb18xLjU4LjIuYmIgPT4gcGFuZ29fMS41OC4z
LmJifSAgICAgIHwgIDMgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDM1IGRl
bGV0aW9ucygtKQogZGVsZXRlIG1vZGUgMTAwNjQ0IG1ldGEvcmVjaXBlcy1ncmFwaGljcy9wYW5n
by9wYW5nby8wMDAxLW1lc29uLWRvbi10LWVycm9yLW9uLWNsYW5nLXMtdW51c2VkLWJ1dC1zZXQt
Z2xvYmFsLnBhdGNoCiByZW5hbWUgbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BhbmdvL3twYW5nb18x
LjU4LjIuYmIgPT4gcGFuZ29fMS41OC4zLmJifSAoODklKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVj
aXBlcy1ncmFwaGljcy9wYW5nby9wYW5nby8wMDAxLW1lc29uLWRvbi10LWVycm9yLW9uLWNsYW5n
LXMtdW51c2VkLWJ1dC1zZXQtZ2xvYmFsLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3Bh
bmdvL3BhbmdvLzAwMDEtbWVzb24tZG9uLXQtZXJyb3Itb24tY2xhbmctcy11bnVzZWQtYnV0LXNl
dC1nbG9iYWwucGF0Y2gKZGVsZXRlZCBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDY2YzViMzMxYzMu
LjAwMDAwMDAwMDAKLS0tIGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BhbmdvL3BhbmdvLzAwMDEt
bWVzb24tZG9uLXQtZXJyb3Itb24tY2xhbmctcy11bnVzZWQtYnV0LXNldC1nbG9iYWwucGF0Y2gK
KysrIC9kZXYvbnVsbApAQCAtMSwzMyArMCwwIEBACi1Gcm9tIDkxOWQwYjMyYzAyYTdkMGFhOTcz
OTQ3MzM0OWM3M2FjNWY2M2VjMTAgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCi1Gcm9tOiBNYXR0
aGlhcyBDbGFzZW4gPG1jbGFzZW5AcmVkaGF0LmNvbT4KLURhdGU6IFRodSwgNSBOb3YgMjAyNiAx
MTo0MDo0NSAtMDUwMAotU3ViamVjdDogW1BBVENIXSBidWlsZDogRG9uJ3QgcHJvbW90ZSB1bnVz
ZWQgZ2xvYmFscyB0byBlcnJvcnMgd2l0aCBjbGFuZwotCi1DbGFuZyAyMyBpbmNsdWRlcyAtV3Vu
dXNlZC1idXQtc2V0LWdsb2JhbCBpbiAtV3VudXNlZC1idXQtc2V0LXZhcmlhYmxlLgotR0xpYiB0
eXBlIG1hY3JvcyBjcmVhdGUgcGFyZW50LWNsYXNzIGdsb2JhbHMgdGhhdCBhcmUgbGVnaXRpbWF0
ZWx5IHVudXNlZAotaW4gc29tZSB0eXBlcywgc28gUGFuZ28gZmFpbHMgd2hlbiB0aGUgbGF0dGVy
IHdhcm5pbmcgZ3JvdXAgaXMgcHJvbW90ZWQKLXRvIGFuIGVycm9yLiBLZWVwIHRoZSB3YXJuaW5n
IHZpc2libGUgYnV0IGRvIG5vdCBtYWtlIGl0cyBnbG9iYWwgdmFyaWFudAotZmF0YWwuCi0KLUJh
c2VkIG9uIGEgcGF0Y2ggYnkgRGF2aWQgTnlsYW5kZXIgKCE5MjcpLgotCi1VcHN0cmVhbS1TdGF0
dXM6IEJhY2twb3J0IFtodHRwczovL2dpdGxhYi5nbm9tZS5vcmcvR05PTUUvcGFuZ28vLS9pc3N1
ZXMvOTAwXQotU2lnbmVkLW9mZi1ieTogUm9zcyBCdXJ0b24gPHJvc3MuYnVydG9uQGFybS5jb20+
Ci0tLS0KLSBtZXNvbi5idWlsZCB8IDEgKwotIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigr
KQotCi1kaWZmIC0tZ2l0IGEvbWVzb24uYnVpbGQgYi9tZXNvbi5idWlsZAotaW5kZXggOWE1ZGM5
ZWQxLi41OGZhYTg0OTYgMTAwNjQ0Ci0tLS0gYS9tZXNvbi5idWlsZAotKysrIGIvbWVzb24uYnVp
bGQKLUBAIC0xNDgsNiArMTQ4LDcgQEAgZWxpZiBjYy5nZXRfaWQoKSA9PSAnZ2NjJyBvciBjYy5n
ZXRfaWQoKSA9PSAnY2xhbmcnCi0gICAgICctV2Vycm9yPWVtcHR5LWJvZHknLAotICAgICAnLVdl
cnJvcj13cml0ZS1zdHJpbmdzJywKLSAgICAgJy1XZXJyb3I9dW51c2VkLWJ1dC1zZXQtdmFyaWFi
bGUnLAotKyAgICAnLVduby1lcnJvcj11bnVzZWQtYnV0LXNldC1nbG9iYWwnLAotICAgICAnLVd1
bmRlZicsICMgRklYTUU6IGh0dHBzOi8vYnVnemlsbGEuZ25vbWUub3JnL3Nob3dfYnVnLmNnaT9p
ZD03OTI0ODEKLSAgIF0KLSAKLS0tIAotR2l0TGFiCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMt
Z3JhcGhpY3MvcGFuZ28vcGFuZ29fMS41OC4yLmJiIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3Bh
bmdvL3BhbmdvXzEuNTguMy5iYgpzaW1pbGFyaXR5IGluZGV4IDg5JQpyZW5hbWUgZnJvbSBtZXRh
L3JlY2lwZXMtZ3JhcGhpY3MvcGFuZ28vcGFuZ29fMS41OC4yLmJiCnJlbmFtZSB0byBtZXRhL3Jl
Y2lwZXMtZ3JhcGhpY3MvcGFuZ28vcGFuZ29fMS41OC4zLmJiCmluZGV4IDU5N2JlMDdhMGQuLmYx
ZTY1NjBmMTkgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9wYW5nby9wYW5nb18x
LjU4LjIuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BhbmdvL3BhbmdvXzEuNTguMy5i
YgpAQCAtMTgsOCArMTgsNyBAQCBVUFNUUkVBTV9DSEVDS19SRUdFWCA9ICJwYW5nby0oP1A8cHZl
cj5cZCtcLig/ITlcZCspXGQrXC5cZCspIgogR0lSX01FU09OX0VOQUJMRV9GTEFHID0gImVuYWJs
ZWQiCiBHSVJfTUVTT05fRElTQUJMRV9GTEFHID0gImRpc2FibGVkIgogCi1TUkNfVVJJICs9ICJm
aWxlOi8vMDAwMS1tZXNvbi1kb24tdC1lcnJvci1vbi1jbGFuZy1zLXVudXNlZC1idXQtc2V0LWds
b2JhbC5wYXRjaCIKLVNSQ19VUklbYXJjaGl2ZS5zaGEyNTZzdW1dID0gIjM0MjM4NWI2Y2EzYjdj
NzM0NTVkN2M4MGExM2I3ZGJlNDQ4OWUwMGJjM2JkNGM1YmQ2ZWQ0ZGNlNDIxZTM3NGEiCitTUkNf
VVJJW2FyY2hpdmUuc2hhMjU2c3VtXSA9ICJiYWIyNDExZTI4YmZhOTI2OTk3YmU5ODQ2NzYxY2E2
N2Y2ZWIzMzNmNTdkM2JkNmVmMjdmYzU3NmY5YTM4YWFjIgogCiBERVBFTkRTID0gImdsaWItMi4w
IGdsaWItMi4wLW5hdGl2ZSBmb250Y29uZmlnIGZyZWV0eXBlIHZpcnR1YWwvbGliaWNvbnYgY2Fp
cm8gaGFyZmJ1enogZnJpYmlkaSIKIERFUEVORFMgKz0gIiR7QCcgcHl0aG9uMy1kb2N1dGlscy1u
YXRpdmUnIGlmIGQuZ2V0VmFyKCdHSURPQ0dFTl9FTkFCTEVEJykgPT0gJ1RydWUnIGVsc2UgJyd9
IgotLSAKMi40Ny4xCgo=

--===============6681640113747028150==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="pango-changelog.txt"

Overview of changes in 1.58.3, 04-12-2026
=========================================

--===============6681640113747028150==--
