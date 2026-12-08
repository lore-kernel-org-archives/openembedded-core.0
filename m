Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6857.1796711195222335646
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:26:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=sOucWVbu;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=QRmVBmLC;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a254551f8e-d8f84202-5b23-4391-b2e8-b6260ae560a3-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796711194;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=hwseB5drEIcaEKOIKHK+hCM1XsviQwaAa+NPRdvtj3s=;
	b=sOucWVbuoDrRLeZskGhHFyeZ+PH+RYX5aUXWZ4dI1Dxcipvuh3N344SZKTPMC0kG
	5SEsYbREHuBXwHftx5z+kyRVoKv7I+Ibo0h2D/bmnfFn8W4/X6p5jY4kLuJ6Bt0hpCc
	6RcdHXATh8y+aJVP+rHHBi/v4uAWoFPHkFXvnPHw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796711194;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=hwseB5drEIcaEKOIKHK+hCM1XsviQwaAa+NPRdvtj3s=;
	b=QRmVBmLCmoDIVyRuiBUjNXXjEkoaOVnlihk8Rd81ZbfbhDCY+xokJo45rNzBYsSa
	fkqt/Fb9L05WxlAYMJqzohirgFsdnMInQmD+PfyVE+IWSLE2bvBU985i3uxh8t/4z4n
	kjZHFYTa/TOzyubJk02mPQRtq9GhLgCTTaUIejRg=
Content-Type: multipart/mixed; boundary="===============5953060461469553019=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] pango: upgrading to 1.59.0 SUCCEEDED
Message-ID: <010101a254551f8e-d8f84202-5b23-4391-b2e8-b6260ae560a3-000000@us-west-2.amazonses.com>
Date: Tue, 8 Dec 2026 06:26:34 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.08-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 06:26:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252229

--===============5953060461469553019==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *pango* to *1.59.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-pango-upgrade-1.58.2-1.59.0.patch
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
From b22f04bdfe01385e22fd45ecf4c2f3852a74a42a Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 8 Dec 2026 05:32:50 +0000
Subject: [PATCH] pango: upgrade 1.58.2 -> 1.59.0

Overview of changes in 1.59.0, 05-12-2026
=========================================
---
 ...ror-on-clang-s-unused-but-set-global.patch | 33 -------------------
 .../{pango_1.58.2.bb => pango_1.59.0.bb}      |  3 +-
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 meta/recipes-graphics/pango/pango/0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch
 rename meta/recipes-graphics/pango/{pango_1.58.2.bb => pango_1.59.0.bb} (89%)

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
diff --git a/meta/recipes-graphics/pango/pango_1.58.2.bb b/meta/recipes-graphics/pango/pango_1.59.0.bb
similarity index 89%
rename from meta/recipes-graphics/pango/pango_1.58.2.bb
rename to meta/recipes-graphics/pango/pango_1.59.0.bb
index 597be07a0d..f635aa490e 100644
--- a/meta/recipes-graphics/pango/pango_1.58.2.bb
+++ b/meta/recipes-graphics/pango/pango_1.59.0.bb
@@ -18,8 +18,7 @@ UPSTREAM_CHECK_REGEX = "pango-(?P<pver>\d+\.(?!9\d+)\d+\.\d+)"
 GIR_MESON_ENABLE_FLAG = "enabled"
 GIR_MESON_DISABLE_FLAG = "disabled"
 
-SRC_URI += "file://0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch"
-SRC_URI[archive.sha256sum] = "342385b6ca3b7c73455d7c80a13b7dbe4489e00bc3bd4c5bd6ed4dce421e374a"
+SRC_URI[archive.sha256sum] = "83e24a8cb7fa42c7a679789bd9793179c9f1777524f25e301b77efd7d1f2bbc0"
 
 DEPENDS = "glib-2.0 glib-2.0-native fontconfig freetype virtual/libiconv cairo harfbuzz fribidi"
 DEPENDS += "${@' python3-docutils-native' if d.getVar('GIDOCGEN_ENABLED') == 'True' else ''}"
-- 
2.47.1


--===============5953060461469553019==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/pango/pango: FILELIST: removed "/usr/lib/libpangoxft-1.0.so.0.5800.2 /usr/lib/libpangocairo-1.0.so.0.5800.2 /usr/lib/libpango-1.0.so.0.5800.2 /usr/lib/libpangoft2-1.0.so.0.5800.2", added "/usr/lib/libpangocairo-1.0.so.0.5900.0 /usr/lib/libpangoft2-1.0.so.0.5900.0 /usr/lib/libpangoxft-1.0.so.0.5900.0 /usr/lib/libpango-1.0.so.0.5900.0"
Changes to packages/x86-64-v3-poky-linux/pango (sysroot):
  /usr/lib/libpango-1.0.so.0 changed symlink target from libpango-1.0.so.0.5800.2 to libpango-1.0.so.0.5900.0
  /usr/lib/libpangocairo-1.0.so.0 changed symlink target from libpangocairo-1.0.so.0.5800.2 to libpangocairo-1.0.so.0.5900.0
  /usr/lib/libpangoft2-1.0.so.0 changed symlink target from libpangoft2-1.0.so.0.5800.2 to libpangoft2-1.0.so.0.5900.0
  /usr/lib/libpangoxft-1.0.so.0 changed symlink target from libpangoxft-1.0.so.0.5800.2 to libpangoxft-1.0.so.0.5900.0
  /usr/lib/libpango-1.0.so.0.5800.2 moved to /usr/lib/libpango-1.0.so.0.5900.0
  /usr/lib/libpangocairo-1.0.so.0.5800.2 moved to /usr/lib/libpangocairo-1.0.so.0.5900.0
  /usr/lib/libpangoft2-1.0.so.0.5800.2 moved to /usr/lib/libpangoft2-1.0.so.0.5900.0
  /usr/lib/libpangoxft-1.0.so.0.5800.2 moved to /usr/lib/libpangoxft-1.0.so.0.5900.0

--===============5953060461469553019==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/pango: PV changed from "1.58.2" to "1.59.0"
packages/x86-64-v3-poky-linux/pango: SRC_URI changed from "https://download.gnome.org/sources//pango/1.58/pango-1.58.2.tar.xz;name=archive file://0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch" to "https://download.gnome.org/sources//pango/1.59/pango-1.59.0.tar.xz;name=archive"
packages/x86-64-v3-poky-linux/pango: PKGV changed from 1.58.2 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-dbg: PV changed from "1.58.2" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-dbg: FILELIST: removed "/usr/lib/.debug/libpango-1.0.so.0.5800.2 /usr/lib/.debug/libpangocairo-1.0.so.0.5800.2 /usr/lib/.debug/libpangoft2-1.0.so.0.5800.2 /usr/lib/.debug/libpangoxft-1.0.so.0.5800.2", added "/usr/lib/.debug/libpangoxft-1.0.so.0.5900.0 /usr/lib/.debug/libpangocairo-1.0.so.0.5900.0 /usr/lib/.debug/libpangoft2-1.0.so.0.5900.0 /usr/lib/.debug/libpango-1.0.so.0.5900.0"
packages/x86-64-v3-poky-linux/pango/pango-dbg: PKGV changed from 1.58.2 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-dbg: PKGSIZE changed from 2389424 to 2454544 (+3%)
packages/x86-64-v3-poky-linux/pango/pango-dev: PV changed from "1.58.2" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-dev: PKGV changed from 1.58.2 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-dev: PKGSIZE changed from 1610697 to 1622236 (+1%)
packages/x86-64-v3-poky-linux/pango/pango-doc: PV changed from "1.58.2" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-doc: PKGV changed from 1.58.2 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-locale: PV changed from "1.58.2" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-locale: PKGV changed from 1.58.2 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-src: PV changed from "1.58.2" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-src: FILELIST: directory renamed /usr/src/debug/pango/1.58.2/utils -> /usr/src/debug/pango/1.59.0/utils, directory renamed /usr/src/debug/pango/1.58.2/pango/json -> /usr/src/debug/pango/1.59.0/pango/json, removed "/usr/src/debug/pango/1.58.2/pango/pango-ot-ruleset.c /usr/src/debug/pango/1.58.2/pango/pangofc-decoder.h /usr/src/debug/pango/1.58.2/pango/pangofc-decoder.c /usr/src/debug/pango/1.58.2/pango/pangofc-fontmap.h /usr/src/debug/pango/1.58.2/pango/pangocairo-fcfontmap.c /usr/src/debug/pango/1.58.2/pango/pango-coverage-private.h /usr/src/debug/pango/1.58.2/pango/pangofc-fontmap.c /usr/src/debug/pango/1.58.2/pango/pangoxft-render.h /usr/src/debug/pango/1.58.2/pango/modules.c /usr/src/debug/pango/1.58.2/pango/pango-utils-internal.h /usr/src/debug/pango/1.58.2/pango/pangoxft.h /usr/src/debug/pango/1.58.2/pango/pangoxft-render.c /usr/src/debug/pango/1.58.2/pango/pango-layout.c /usr/src/debug/pango/1.58.2/pango/glyphstring.c /usr/src/debug/pan
 go/1.58.2/pango/pango-layout.h /usr/src/debug/pango/1.58.2/pango/pango-layout-private.h /usr/src/debug/pango/1.58.2/pango/pango-attributes.c /usr/src/debug/pango/1.58.2/pango/pango-modules.h /usr/src/debug/pango/1.58.2/pango/serializer.c /usr/src/debug/pango/1.58.2/pango/pango-attributes.h /usr/src/debug/pango/1.58.2/pango/pangofc-font.c /usr/src/debug/pango/1.58.2/pango/pango-ot-private.h /usr/src/debug/pango/1.58.2/pango/pangofc-font.h /usr/src/debug/pango/1.58.2/pango/pangoxft-private.h /usr/src/debug/pango/1.58.2/pango/pango-markup.h /usr/src/debug/pango/1.58.2/pango/pango-markup.c /usr/src/debug/pango/1.58.2/pango/pango-utils-private.h /usr/src/debug/pango/1.58.2/pango/pangocairo.h /usr/src/debug/pango/1.58.2/pango/break-arabic.c /usr/src/debug/pango/1.58.2/pango/pango-attributes-private.h /usr/src/debug/pango/1.58.2/pango/pangocairo-font.c /usr/src/debug/pango/1.58.2/pango/reorder-items.c /usr/src/debug/pango/1.58.2/pango/pango-fontmap-private.h /usr/src/debug/pango/1.58.2/pan
 go/fonts.c /usr/src/debug/pango/1.58.2/pango/break.c /usr/src/debug/pango/1.58.2/pango/shape.c /usr/src/debug/pango/1.58.2/pango/pangoxft-fontmap.c /usr/src/debug/pango/1.58.2/pango/ellipsize.c /usr/src/debug/pango/1.58.2/pango/pangoxft-font.c /usr/src/debug/pango/1.58.2/pango/pango-context-private.h /usr/src/debug/pango/1.58.2/pango/pango-fontset-simple-private.h /usr/src/debug/pango/1.58.2/pango/pango-ot-info.c /usr/src/debug/pango/1.58.2/pango/itemize.c /usr/src/debug/pango/1.58.2/pango/pango-types.h /usr/src/debug/pango/1.58.2/pango/pango-tabs.c /usr/src/debug/pango/1.58.2/pango/pango-item-private.h /usr/src/debug/pango/1.58.2/pango/pango-tabs.h /usr/src/debug/pango/1.58.2/pango/pango-gravity.h /usr/src/debug/pango/1.58.2/pango/pango-context.c /usr/src/debug/pango/1.58.2/pango/pango-gravity.c /usr/src/debug/pango/1.58.2/pango/pango-context.h /usr/src/debug/pango/1.58.2/pango/pango-ot.h /usr/src/debug/pango/1.58.2/pango/pango-script.h /usr/src/debug/pango/1.58.2/pango/pango-color
 .h /usr/src/debug/pango/1.58.2/pango/pango-script.c /usr/src/debug/pango/1.58.2/pango/pango-trace.c /usr/src/debug/pango/1.58.2/pango/pango-color.c /usr/src/debug/pango/1.58.2/pango/pango-utils.h /usr/src/debug/pango/1.58.2/pango/pangoft2-render.c /usr/src/debug/pango/1.58.2/pango/pangoft2-private.h /usr/src/debug/pango/1.58.2/pango/pango-utils.c /usr/src/debug/pango/1.58.2/pango/pango-matrix.h /usr/src/debug/pango/1.58.2/pango/pango-glyph-item.c /usr/src/debug/pango/1.58.2/pango/pango-impl-utils.h /usr/src/debug/pango/1.58.2/pango/pango-glyph-item.h /usr/src/debug/pango/1.58.2/pango/pango-matrix.c /usr/src/debug/pango/1.58.2/pango/pango-item.c /usr/src/debug/pango/1.58.2/pango/pango-item.h /usr/src/debug/pango/1.58.2/pango/break-thai.c /usr/src/debug/pango/1.58.2/pango/pango-language-sample-table.h /usr/src/debug/pango/1.58.2/pango/pangocairo-fcfont.c /usr/src/debug/pango/1.58.2/pango/pangoft2.h /usr/src/debug/pango/1.58.2/pango/pangoft2.c /usr/src/debug/pango/1.58.2/pango/pango-ot
 -tag.c /usr/src/debug/pango/1.58.2/pango/pango-enum-types.c /usr/src/debug/pango/1.58.2/pango/pango-break.h /usr/src/debug/pango/1.58.2/pango/pangocairo-fc.h /usr/src/debug/pango/1.58.2/pango/pangofc-font-private.h /usr/src/debug/pango/1.58.2/pango/pango-enum-types.h /usr/src/debug/pango/1.58.2/pango/pango-font.h /usr/src/debug/pango/1.58.2/pango/pango-bidi-type.c /usr/src/debug/pango/1.58.2/pango/break-latin.c /usr/src/debug/pango/1.58.2/pango/pango-bidi-type.h /usr/src/debug/pango/1.58.2/pango/pangocairo-render.c /usr/src/debug/pango/1.58.2/pango/pango-emoji-table.h /usr/src/debug/pango/1.58.2/pango/pango-emoji-private.h /usr/src/debug/pango/1.58.2/pango/pangocairo-fc-private.h /usr/src/debug/pango/1.58.2/pango/pango-break-table.h /usr/src/debug/pango/1.58.2/pango/pango-engine.h /usr/src/debug/pango/1.58.2/pango/pango-script-private.h /usr/src/debug/pango/1.58.2/pango/pango-engine.c /usr/src/debug/pango/1.58.2/pango/pango-fontmap.h /usr/src/debug/pango/1.58.2/pango/pango-fontset.h
  /usr/src/debug/pango/1.58.2/pango/pango-fontmap.c /usr/src/debug/pango/1.58.2/pango/pango-fontset.c /usr/src/debug/pango/1.58.2/pango/pangocairo-fontmap.c /usr/src/debug/pango/1.58.2/pango/pango-emoji.c /usr/src/debug/pango/1.58.2/pango/pango-direction.h /usr/src/debug/pango/1.58.2/pango/pango-renderer.c /usr/src/debug/pango/1.58.2/pango/pango-color-table.h /usr/src/debug/pango/1.58.2/pango/pango-renderer.h /usr/src/debug/pango/1.58.2/pango/pangoft2-fontmap.c /usr/src/debug/pango/1.58.2/pango/pango-fontset-simple.h /usr/src/debug/pango/1.58.2/pango/pango-font-private.h /usr/src/debug/pango/1.58.2/pango/pango-glyph.h /usr/src/debug/pango/1.58.2/pango/pango-fontset-simple.c /usr/src/debug/pango/1.58.2/pango/pango-ot-buffer.c /usr/src/debug/pango/1.58.2/pango/pango-script-lang-table.h /usr/src/debug/pango/1.58.2/pango/pangocairo-context.c /usr/src/debug/pango/1.58.2/pango/pango-coverage.h /usr/src/debug/pango/1.58.2/pango/pango-language.h /usr/src/debug/pango/1.58.2/pango/pango-langua
 ge.c /usr/src/debug/pango/1.58.2/pango/pango-coverage.c /usr/src/debug/pango/1.58.2/pango/pangofc-private.h /usr/src/debug/pango/1.58.2/pango/pangocairo-private.h /usr/src/debug/pango/1.58.2/pango/pangofc-fontmap-private.h /usr/src/debug/pango/1.58.2/pango/break-indic.c", added "/usr/src/debug/pango/1.59.0/pango/pango-color.c /usr/src/debug/pango/1.59.0/pango/break-arabic.c /usr/src/debug/pango/1.59.0/pango/pango-utils-private.h /usr/src/debug/pango/1.59.0/pango/pango-emoji.c /usr/src/debug/pango/1.59.0/pango/pango-color.h /usr/src/debug/pango/1.59.0/pango/pangofc-font.c /usr/src/debug/pango/1.59.0/pango/pango-markup.h /usr/src/debug/pango/1.59.0/pango/pangofc-font.h /usr/src/debug/pango/1.59.0/pango/pango-markup.c /usr/src/debug/pango/1.59.0/pango/modules.c /usr/src/debug/pango/1.59.0/pango/pango-ot-ruleset.c /usr/src/debug/pango/1.59.0/pango/pango-modules.h /usr/src/debug/pango/1.59.0/pango/pangofc-fontmap.h /usr/src/debug/pango/1.59.0/pango/pangoft2-fontmap.c /usr/src/debug/pango
 /1.59.0/pango/pangofc-fontmap.c /usr/src/debug/pango/1.59.0/pango/reorder-items.c /usr/src/debug/pango/1.59.0/pango/pango-trace.c /usr/src/debug/pango/1.59.0/pango/pango-utils.c /usr/src/debug/pango/1.59.0/pango/pangocairo-fontmap.c /usr/src/debug/pango/1.59.0/pango/pango-utils.h /usr/src/debug/pango/1.59.0/pango/pango-attributes-private.h /usr/src/debug/pango/1.59.0/pango/pangoxft-fontmap.c /usr/src/debug/pango/1.59.0/pango/pangocairo.h /usr/src/debug/pango/1.59.0/pango/pango-fontset.h /usr/src/debug/pango/1.59.0/pango/pangofc-decoder.h /usr/src/debug/pango/1.59.0/pango/pango-fontset-simple.c /usr/src/debug/pango/1.59.0/pango/pangofc-decoder.c /usr/src/debug/pango/1.59.0/pango/pango-fontset-simple.h /usr/src/debug/pango/1.59.0/pango/pango-layout-private.h /usr/src/debug/pango/1.59.0/pango/pangofc-font-private.h /usr/src/debug/pango/1.59.0/pango/pango-color-table.h /usr/src/debug/pango/1.59.0/pango/pango-renderer.c /usr/src/debug/pango/1.59.0/pango/pango-renderer.h /usr/src/debug/pa
 ngo/1.59.0/pango/pango-script-private.h /usr/src/debug/pango/1.59.0/pango/pango-context-private.h /usr/src/debug/pango/1.59.0/pango/pango-language-sample-table.h /usr/src/debug/pango/1.59.0/pango/pango-ot.h /usr/src/debug/pango/1.59.0/pango/pango-context.h /usr/src/debug/pango/1.59.0/pango/pango-context.c /usr/src/debug/pango/1.59.0/pango/pango-emoji-table.h /usr/src/debug/pango/1.59.0/pango/pango-types.h /usr/src/debug/pango/1.59.0/pango/pango-gravity.c /usr/src/debug/pango/1.59.0/pango/break-indic.c /usr/src/debug/pango/1.59.0/pango/pango-impl-utils.h /usr/src/debug/pango/1.59.0/pango/pango-gravity.h /usr/src/debug/pango/1.59.0/pango/pango-ot-buffer.c /usr/src/debug/pango/1.59.0/pango/pangocairo-fcfont.c /usr/src/debug/pango/1.59.0/pango/pango-fontmap-private.h /usr/src/debug/pango/1.59.0/pango/pango-fontset-simple-private.h /usr/src/debug/pango/1.59.0/pango/pangoft2-private.h /usr/src/debug/pango/1.59.0/pango/pango-bidi-type.h /usr/src/debug/pango/1.59.0/pango/pango-ot-info.c /us
 r/src/debug/pango/1.59.0/pango/pango-bidi-type.c /usr/src/debug/pango/1.59.0/pango/pango-font-private.h /usr/src/debug/pango/1.59.0/pango/pango-layout.h /usr/src/debug/pango/1.59.0/pango/pango-glyph-item.h /usr/src/debug/pango/1.59.0/pango/pangoxft-font.c /usr/src/debug/pango/1.59.0/pango/pango-layout.c /usr/src/debug/pango/1.59.0/pango/pango-glyph-item.c /usr/src/debug/pango/1.59.0/pango/pangoft2.h /usr/src/debug/pango/1.59.0/pango/pango-engine.h /usr/src/debug/pango/1.59.0/pango/pangoft2.c /usr/src/debug/pango/1.59.0/pango/pango-engine.c /usr/src/debug/pango/1.59.0/pango/break-thai.c /usr/src/debug/pango/1.59.0/pango/pango-item-private.h /usr/src/debug/pango/1.59.0/pango/pango-break-table.h /usr/src/debug/pango/1.59.0/pango/pangoxft-render.c /usr/src/debug/pango/1.59.0/pango/glyphstring.c /usr/src/debug/pango/1.59.0/pango/pango-coverage-private.h /usr/src/debug/pango/1.59.0/pango/pangoxft-render.h /usr/src/debug/pango/1.59.0/pango/pangocairo-fc.h /usr/src/debug/pango/1.59.0/pango/
 pango-ink-private.h /usr/src/debug/pango/1.59.0/pango/ellipsize.c /usr/src/debug/pango/1.59.0/pango/pangoxft-private.h /usr/src/debug/pango/1.59.0/pango/pango-script-lang-table.h /usr/src/debug/pango/1.59.0/pango/break-latin.c /usr/src/debug/pango/1.59.0/pango/pango-ot-private.h /usr/src/debug/pango/1.59.0/pango/pango-ot-tag.c /usr/src/debug/pango/1.59.0/pango/pangofc-fontmap-private.h /usr/src/debug/pango/1.59.0/pango/pango-enum-types.h /usr/src/debug/pango/1.59.0/pango/pangocairo-context.c /usr/src/debug/pango/1.59.0/pango/pangoft2-render.c /usr/src/debug/pango/1.59.0/pango/pangoxft.h /usr/src/debug/pango/1.59.0/pango/pango-enum-types.c /usr/src/debug/pango/1.59.0/pango/itemize.c /usr/src/debug/pango/1.59.0/pango/pango-script.h /usr/src/debug/pango/1.59.0/pango/pango-item.c /usr/src/debug/pango/1.59.0/pango/pango-emoji-private.h /usr/src/debug/pango/1.59.0/pango/pango-script.c /usr/src/debug/pango/1.59.0/pango/pango-item.h /usr/src/debug/pango/1.59.0/pango/pango-coverage.h /usr/sr
 c/debug/pango/1.59.0/pango/pangofc-private.h /usr/src/debug/pango/1.59.0/pango/pango-coverage.c /usr/src/debug/pango/1.59.0/pango/pango-font.h /usr/src/debug/pango/1.59.0/pango/pango-ink.c /usr/src/debug/pango/1.59.0/pango/pango-tabs.c /usr/src/debug/pango/1.59.0/pango/pangocairo-font.c /usr/src/debug/pango/1.59.0/pango/pango-utils-internal.h /usr/src/debug/pango/1.59.0/pango/pango-direction.h /usr/src/debug/pango/1.59.0/pango/pango-break.h /usr/src/debug/pango/1.59.0/pango/pango-attributes.h /usr/src/debug/pango/1.59.0/pango/break.c /usr/src/debug/pango/1.59.0/pango/fonts.c /usr/src/debug/pango/1.59.0/pango/pangocairo-fc-private.h /usr/src/debug/pango/1.59.0/pango/shape.c /usr/src/debug/pango/1.59.0/pango/pango-attributes.c /usr/src/debug/pango/1.59.0/pango/pangocairo-render.c /usr/src/debug/pango/1.59.0/pango/pango-matrix.h /usr/src/debug/pango/1.59.0/pango/serializer.c /usr/src/debug/pango/1.59.0/pango/pango-matrix.c /usr/src/debug/pango/1.59.0/pango/pango-language.c /usr/src/deb
 ug/pango/1.59.0/pango/pangocairo-private.h /usr/src/debug/pango/1.59.0/pango/pango-glyph.h /usr/src/debug/pango/1.59.0/pango/pango-language.h /usr/src/debug/pango/1.59.0/pango/pango-fontmap.c /usr/src/debug/pango/1.59.0/pango/pango-fontset.c /usr/src/debug/pango/1.59.0/pango/pango-tabs.h /usr/src/debug/pango/1.59.0/pango/pango-fontmap.h /usr/src/debug/pango/1.59.0/pango/pangocairo-fcfontmap.c"
packages/x86-64-v3-poky-linux/pango/pango-src: PKGV changed from 1.58.2 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-src: PKGSIZE changed from 2181210 to 2229812 (+2%)
packages/x86-64-v3-poky-linux/pango/pango-staticdev: PV changed from "1.58.2" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-staticdev: PKGV changed from 1.58.2 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango: PV changed from "1.58.2" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango: FILELIST: removed "/usr/lib/libpangocairo-1.0.so.0.5800.2 /usr/lib/libpangoxft-1.0.so.0.5800.2 /usr/lib/libpango-1.0.so.0.5800.2 /usr/lib/libpangoft2-1.0.so.0.5800.2", added "/usr/lib/libpangoxft-1.0.so.0.5900.0 /usr/lib/libpango-1.0.so.0.5900.0 /usr/lib/libpangoft2-1.0.so.0.5900.0 /usr/lib/libpangocairo-1.0.so.0.5900.0"
packages/x86-64-v3-poky-linux/pango/pango: PKGV changed from 1.58.2 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango: PKGSIZE changed from 908143 to 929639 (+2%)
Changes to packages/x86-64-v3-poky-linux/pango (sysroot):
  /usr/lib/libpango-1.0.so.0 changed symlink target from libpango-1.0.so.0.5800.2 to libpango-1.0.so.0.5900.0
  /usr/lib/libpangocairo-1.0.so.0 changed symlink target from libpangocairo-1.0.so.0.5800.2 to libpangocairo-1.0.so.0.5900.0
  /usr/lib/libpangoft2-1.0.so.0 changed symlink target from libpangoft2-1.0.so.0.5800.2 to libpangoft2-1.0.so.0.5900.0
  /usr/lib/libpangoxft-1.0.so.0 changed symlink target from libpangoxft-1.0.so.0.5800.2 to libpangoxft-1.0.so.0.5900.0
  /usr/lib/libpango-1.0.so.0.5800.2 moved to /usr/lib/libpango-1.0.so.0.5900.0
  /usr/lib/libpangocairo-1.0.so.0.5800.2 moved to /usr/lib/libpangocairo-1.0.so.0.5900.0
  /usr/lib/libpangoft2-1.0.so.0.5800.2 moved to /usr/lib/libpangoft2-1.0.so.0.5900.0
  /usr/lib/libpangoxft-1.0.so.0.5800.2 moved to /usr/lib/libpangoxft-1.0.so.0.5900.0

--===============5953060461469553019==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="pango-changelog.txt"

Overview of changes in 1.59.0, 05-12-2026
=========================================

--===============5953060461469553019==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-pango-upgrade-1.58.2-1.59.0.patch"

RnJvbSBiMjJmMDRiZGZlMDEzODVlMjJmZDQ1ZWNmNGMyZjM4NTJhNzRhNDJhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgOCBEZWMgMjAyNiAwNTozMjo1MCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHBh
bmdvOiB1cGdyYWRlIDEuNTguMiAtPiAxLjU5LjAKCk92ZXJ2aWV3IG9mIGNoYW5nZXMgaW4gMS41
OS4wLCAwNS0xMi0yMDI2Cj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
Ci0tLQogLi4ucm9yLW9uLWNsYW5nLXMtdW51c2VkLWJ1dC1zZXQtZ2xvYmFsLnBhdGNoIHwgMzMg
LS0tLS0tLS0tLS0tLS0tLS0tLQogLi4uL3twYW5nb18xLjU4LjIuYmIgPT4gcGFuZ29fMS41OS4w
LmJifSAgICAgIHwgIDMgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDM1IGRl
bGV0aW9ucygtKQogZGVsZXRlIG1vZGUgMTAwNjQ0IG1ldGEvcmVjaXBlcy1ncmFwaGljcy9wYW5n
by9wYW5nby8wMDAxLW1lc29uLWRvbi10LWVycm9yLW9uLWNsYW5nLXMtdW51c2VkLWJ1dC1zZXQt
Z2xvYmFsLnBhdGNoCiByZW5hbWUgbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BhbmdvL3twYW5nb18x
LjU4LjIuYmIgPT4gcGFuZ29fMS41OS4wLmJifSAoODklKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVj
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
bmdvL3BhbmdvXzEuNTkuMC5iYgpzaW1pbGFyaXR5IGluZGV4IDg5JQpyZW5hbWUgZnJvbSBtZXRh
L3JlY2lwZXMtZ3JhcGhpY3MvcGFuZ28vcGFuZ29fMS41OC4yLmJiCnJlbmFtZSB0byBtZXRhL3Jl
Y2lwZXMtZ3JhcGhpY3MvcGFuZ28vcGFuZ29fMS41OS4wLmJiCmluZGV4IDU5N2JlMDdhMGQuLmY2
MzVhYTQ5MGUgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9wYW5nby9wYW5nb18x
LjU4LjIuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BhbmdvL3BhbmdvXzEuNTkuMC5i
YgpAQCAtMTgsOCArMTgsNyBAQCBVUFNUUkVBTV9DSEVDS19SRUdFWCA9ICJwYW5nby0oP1A8cHZl
cj5cZCtcLig/ITlcZCspXGQrXC5cZCspIgogR0lSX01FU09OX0VOQUJMRV9GTEFHID0gImVuYWJs
ZWQiCiBHSVJfTUVTT05fRElTQUJMRV9GTEFHID0gImRpc2FibGVkIgogCi1TUkNfVVJJICs9ICJm
aWxlOi8vMDAwMS1tZXNvbi1kb24tdC1lcnJvci1vbi1jbGFuZy1zLXVudXNlZC1idXQtc2V0LWds
b2JhbC5wYXRjaCIKLVNSQ19VUklbYXJjaGl2ZS5zaGEyNTZzdW1dID0gIjM0MjM4NWI2Y2EzYjdj
NzM0NTVkN2M4MGExM2I3ZGJlNDQ4OWUwMGJjM2JkNGM1YmQ2ZWQ0ZGNlNDIxZTM3NGEiCitTUkNf
VVJJW2FyY2hpdmUuc2hhMjU2c3VtXSA9ICI4M2UyNGE4Y2I3ZmE0MmM3YTY3OTc4OWJkOTc5MzE3
OWM5ZjE3Nzc1MjRmMjVlMzAxYjc3ZWZkN2QxZjJiYmMwIgogCiBERVBFTkRTID0gImdsaWItMi4w
IGdsaWItMi4wLW5hdGl2ZSBmb250Y29uZmlnIGZyZWV0eXBlIHZpcnR1YWwvbGliaWNvbnYgY2Fp
cm8gaGFyZmJ1enogZnJpYmlkaSIKIERFUEVORFMgKz0gIiR7QCcgcHl0aG9uMy1kb2N1dGlscy1u
YXRpdmUnIGlmIGQuZ2V0VmFyKCdHSURPQ0dFTl9FTkFCTEVEJykgPT0gJ1RydWUnIGVsc2UgJyd9
IgotLSAKMi40Ny4xCgo=

--===============5953060461469553019==--
