Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.95001.1797317274991691568
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 22:47:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=dXEGCZDs;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=PtOzOCXt;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a278752903-e09827a1-2af8-4e4a-ac96-9f7894005764-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797317274;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=K97mTHBcloVhRskS6d9GPWnFsO8uPqvtO0VU/gCKNCU=;
	b=dXEGCZDsrD1M4luJUL62AONreD3JgkBoRnw9dALwt3S++vE+H1lwrktH8AwWMBKi
	8EtlUg6sgWRrzCueXXtI4YT8wJuAag/KBi+j0Q4cW1sKIdYd3RBtMpmnS3Uv5JJD9TX
	aqi8KROUu9BzFzRXbv5uuVuKF7iZ4F46JjTGYQEM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797317274;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=K97mTHBcloVhRskS6d9GPWnFsO8uPqvtO0VU/gCKNCU=;
	b=PtOzOCXtd6quOWNImIvzIGC7kMcMi4OZVebIUg/lcjXdKSYg7nmFRSv2zmUXLllE
	7pshwcLF9JuSWp/tG0qMALbJKA1wQx4utY7HzZiK0tY5Wo89vmztvwLg10DLfUS5xod
	WPCII6ilibQZgJIs0yO7epTWEj+m0V3oAwKV/91k=
Content-Type: multipart/mixed; boundary="===============3484575236084871127=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] pango: upgrading to 1.59.0 SUCCEEDED
Message-ID: <010101a278752903-e09827a1-2af8-4e4a-ac96-9f7894005764-000000@us-west-2.amazonses.com>
Date: Tue, 15 Dec 2026 06:47:53 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.15-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 06:48:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252867

--===============3484575236084871127==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *pango* to *1.59.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-pango-upgrade-1.58.3-1.59.0.patch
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
From 76bd77c2273067d90276d59114afb045b0fa4992 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 15 Dec 2026 05:59:29 +0000
Subject: [PATCH] pango: upgrade 1.58.3 -> 1.59.0

Overview of changes in 1.59.0, 05-12-2026

  - !937 Allow shaping parts of large paragraphs
  - !941 tests: skip some macos fontmap tests
  - !942 build: add PANGO_UNAVAILABLE_ENUMERATOR
  - !943 win32: fix font matching and caching failures
  - !944 tests: Fix a -Wstring-concatenation warning in test_wrapping_reuse
  - !945 pangowin32: Fix IDWriteFont leaks
  - !947 coretext: fix incompatible pointer type error with clang
  - !951 Silence a compiler warning
  - !953 Fix up version macros
  - !954 Add ink skip support for underlines and overlines
---
 .../recipes-graphics/pango/{pango_1.58.3.bb => pango_1.59.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/pango/{pango_1.58.3.bb => pango_1.59.0.bb} (94%)

diff --git a/meta/recipes-graphics/pango/pango_1.58.3.bb b/meta/recipes-graphics/pango/pango_1.59.0.bb
similarity index 94%
rename from meta/recipes-graphics/pango/pango_1.58.3.bb
rename to meta/recipes-graphics/pango/pango_1.59.0.bb
index 1eb9851a2d..92a6eef5c8 100644
--- a/meta/recipes-graphics/pango/pango_1.58.3.bb
+++ b/meta/recipes-graphics/pango/pango_1.59.0.bb
@@ -18,7 +18,7 @@ UPSTREAM_CHECK_REGEX = "pango-(?P<pver>\d+\.(?!9\d+)\d+\.\d+)"
 GIR_MESON_ENABLE_FLAG = "enabled"
 GIR_MESON_DISABLE_FLAG = "disabled"
 
-SRC_URI[archive.sha256sum] = "bab2411e28bfa926997be9846761ca67f6eb333f57d3bd6ef27fc576f9a38aac"
+SRC_URI[archive.sha256sum] = "83e24a8cb7fa42c7a679789bd9793179c9f1777524f25e301b77efd7d1f2bbc0"
 
 DEPENDS = "glib-2.0 glib-2.0-native fontconfig freetype virtual/libiconv cairo harfbuzz fribidi"
 DEPENDS += "${@' python3-docutils-native' if d.getBool('GIDOCGEN_ENABLED') else ''}"
-- 
2.47.1


--===============3484575236084871127==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/pango: SRC_URI changed from "https://download.gnome.org/sources//pango/1.58/pango-1.58.3.tar.xz;name=archive" to "https://download.gnome.org/sources//pango/1.59/pango-1.59.0.tar.xz;name=archive"
packages/x86-64-v3-poky-linux/pango: PKGV changed from 1.58.3 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango: PV changed from "1.58.3" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-dbg: PV changed from "1.58.3" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-dbg: FILELIST: removed "/usr/lib/.debug/libpangocairo-1.0.so.0.5800.3 /usr/lib/.debug/libpango-1.0.so.0.5800.3 /usr/lib/.debug/libpangoxft-1.0.so.0.5800.3 /usr/lib/.debug/libpangoft2-1.0.so.0.5800.3", added "/usr/lib/.debug/libpango-1.0.so.0.5900.0 /usr/lib/.debug/libpangoft2-1.0.so.0.5900.0 /usr/lib/.debug/libpangoxft-1.0.so.0.5900.0 /usr/lib/.debug/libpangocairo-1.0.so.0.5900.0"
packages/x86-64-v3-poky-linux/pango/pango-dbg: PKGSIZE changed from 2391512 to 2454544 (+3%)
packages/x86-64-v3-poky-linux/pango/pango-dbg: PKGV changed from 1.58.3 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-dev: PV changed from "1.58.3" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-dev: PKGSIZE changed from 1609947 to 1622236 (+1%)
packages/x86-64-v3-poky-linux/pango/pango-dev: PKGV changed from 1.58.3 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-doc: PV changed from "1.58.3" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-doc: PKGV changed from 1.58.3 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-locale: PV changed from "1.58.3" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-locale: PKGV changed from 1.58.3 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-src: PV changed from "1.58.3" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-src: FILELIST: directory renamed /usr/src/debug/pango/1.58.3/utils -> /usr/src/debug/pango/1.59.0/utils, directory renamed /usr/src/debug/pango/1.58.3/pango/json -> /usr/src/debug/pango/1.59.0/pango/json, removed "/usr/src/debug/pango/1.58.3/pango/pango-utils-private.h /usr/src/debug/pango/1.58.3/pango/pango-tabs.h /usr/src/debug/pango/1.58.3/pango/pango-attributes-private.h /usr/src/debug/pango/1.58.3/pango/pango-tabs.c /usr/src/debug/pango/1.58.3/pango/pango-coverage-private.h /usr/src/debug/pango/1.58.3/pango/pango-layout-private.h /usr/src/debug/pango/1.58.3/pango/break-latin.c /usr/src/debug/pango/1.58.3/pango/pango-font-private.h /usr/src/debug/pango/1.58.3/pango/pangofc-font-private.h /usr/src/debug/pango/1.58.3/pango/pangocairo-render.c /usr/src/debug/pango/1.58.3/pango/pango-utils.c /usr/src/debug/pango/1.58.3/pango/break-thai.c /usr/src/debug/pango/1.58.3/pango/pango-glyph-item.h /usr/src/debug/pango/1.58.3/pango/pango-utils.h /usr/
 src/debug/pango/1.58.3/pango/pango-glyph-item.c /usr/src/debug/pango/1.58.3/pango/pango-ot-tag.c /usr/src/debug/pango/1.58.3/pango/pango-fontset-simple.c /usr/src/debug/pango/1.58.3/pango/pango-context-private.h /usr/src/debug/pango/1.58.3/pango/pango-fontset-simple.h /usr/src/debug/pango/1.58.3/pango/pango-attributes.h /usr/src/debug/pango/1.58.3/pango/pangocairo-private.h /usr/src/debug/pango/1.58.3/pango/pangoft2-fontmap.c /usr/src/debug/pango/1.58.3/pango/pango-attributes.c /usr/src/debug/pango/1.58.3/pango/break-arabic.c /usr/src/debug/pango/1.58.3/pango/pango-script.h /usr/src/debug/pango/1.58.3/pango/break.c /usr/src/debug/pango/1.58.3/pango/fonts.c /usr/src/debug/pango/1.58.3/pango/pango-script.c /usr/src/debug/pango/1.58.3/pango/shape.c /usr/src/debug/pango/1.58.3/pango/serializer.c /usr/src/debug/pango/1.58.3/pango/pango-fontmap.c /usr/src/debug/pango/1.58.3/pango/pango-fontset.c /usr/src/debug/pango/1.58.3/pango/pango-coverage.h /usr/src/debug/pango/1.58.3/pango/pango-eng
 ine.h /usr/src/debug/pango/1.58.3/pango/pango-coverage.c /usr/src/debug/pango/1.58.3/pango/pango-fontmap.h /usr/src/debug/pango/1.58.3/pango/pango-fontset.h /usr/src/debug/pango/1.58.3/pango/pango-engine.c /usr/src/debug/pango/1.58.3/pango/pangofc-private.h /usr/src/debug/pango/1.58.3/pango/pango-types.h /usr/src/debug/pango/1.58.3/pango/pango-break.h /usr/src/debug/pango/1.58.3/pango/pango-item-private.h /usr/src/debug/pango/1.58.3/pango/pango-emoji-table.h /usr/src/debug/pango/1.58.3/pango/pangocairo-fontmap.c /usr/src/debug/pango/1.58.3/pango/break-indic.c /usr/src/debug/pango/1.58.3/pango/pangocairo-font.c /usr/src/debug/pango/1.58.3/pango/ellipsize.c /usr/src/debug/pango/1.58.3/pango/pangoxft.h /usr/src/debug/pango/1.58.3/pango/pangocairo-fc.h /usr/src/debug/pango/1.58.3/pango/glyphstring.c /usr/src/debug/pango/1.58.3/pango/pangocairo-context.c /usr/src/debug/pango/1.58.3/pango/pango-break-table.h /usr/src/debug/pango/1.58.3/pango/pango-ot.h /usr/src/debug/pango/1.58.3/pango/pa
 ngo-color-table.h /usr/src/debug/pango/1.58.3/pango/pangocairo-fcfont.c /usr/src/debug/pango/1.58.3/pango/pango-markup.h /usr/src/debug/pango/1.58.3/pango/pangoxft-fontmap.c /usr/src/debug/pango/1.58.3/pango/pango-markup.c /usr/src/debug/pango/1.58.3/pango/pangoxft-render.c /usr/src/debug/pango/1.58.3/pango/pangocairo.h /usr/src/debug/pango/1.58.3/pango/pangoxft-render.h /usr/src/debug/pango/1.58.3/pango/pango-bidi-type.h /usr/src/debug/pango/1.58.3/pango/pango-script-lang-table.h /usr/src/debug/pango/1.58.3/pango/pango-language-sample-table.h /usr/src/debug/pango/1.58.3/pango/pango-direction.h /usr/src/debug/pango/1.58.3/pango/pango-bidi-type.c /usr/src/debug/pango/1.58.3/pango/pango-enum-types.h /usr/src/debug/pango/1.58.3/pango/pangoxft-private.h /usr/src/debug/pango/1.58.3/pango/pango-fontset-simple-private.h /usr/src/debug/pango/1.58.3/pango/pango-enum-types.c /usr/src/debug/pango/1.58.3/pango/pangocairo-fcfontmap.c /usr/src/debug/pango/1.58.3/pango/pangofc-fontmap.h /usr/src/d
 ebug/pango/1.58.3/pango/pango-utils-internal.h /usr/src/debug/pango/1.58.3/pango/pangofc-fontmap.c /usr/src/debug/pango/1.58.3/pango/pangofc-decoder.h /usr/src/debug/pango/1.58.3/pango/pango-impl-utils.h /usr/src/debug/pango/1.58.3/pango/pangoft2-render.c /usr/src/debug/pango/1.58.3/pango/pangofc-decoder.c /usr/src/debug/pango/1.58.3/pango/pango-ot-buffer.c /usr/src/debug/pango/1.58.3/pango/pango-gravity.c /usr/src/debug/pango/1.58.3/pango/pango-context.h /usr/src/debug/pango/1.58.3/pango/pango-item.c /usr/src/debug/pango/1.58.3/pango/pango-gravity.h /usr/src/debug/pango/1.58.3/pango/pango-item.h /usr/src/debug/pango/1.58.3/pango/pango-context.c /usr/src/debug/pango/1.58.3/pango/pango-emoji-private.h /usr/src/debug/pango/1.58.3/pango/pango-matrix.h /usr/src/debug/pango/1.58.3/pango/pango-renderer.c /usr/src/debug/pango/1.58.3/pango/pango-matrix.c /usr/src/debug/pango/1.58.3/pango/pango-renderer.h /usr/src/debug/pango/1.58.3/pango/pangoft2.h /usr/src/debug/pango/1.58.3/pango/pangocai
 ro-fc-private.h /usr/src/debug/pango/1.58.3/pango/pango-ot-info.c /usr/src/debug/pango/1.58.3/pango/pangoft2.c /usr/src/debug/pango/1.58.3/pango/pango-fontmap-private.h /usr/src/debug/pango/1.58.3/pango/pango-font.h /usr/src/debug/pango/1.58.3/pango/pangoxft-font.c /usr/src/debug/pango/1.58.3/pango/pango-trace.c /usr/src/debug/pango/1.58.3/pango/pango-language.c /usr/src/debug/pango/1.58.3/pango/pango-language.h /usr/src/debug/pango/1.58.3/pango/pango-script-private.h /usr/src/debug/pango/1.58.3/pango/itemize.c /usr/src/debug/pango/1.58.3/pango/pango-color.c /usr/src/debug/pango/1.58.3/pango/pango-color.h /usr/src/debug/pango/1.58.3/pango/reorder-items.c /usr/src/debug/pango/1.58.3/pango/modules.c /usr/src/debug/pango/1.58.3/pango/pangofc-font.c /usr/src/debug/pango/1.58.3/pango/pangofc-fontmap-private.h /usr/src/debug/pango/1.58.3/pango/pangofc-font.h /usr/src/debug/pango/1.58.3/pango/pango-layout.h /usr/src/debug/pango/1.58.3/pango/pango-glyph.h /usr/src/debug/pango/1.58.3/pango/p
 ango-layout.c /usr/src/debug/pango/1.58.3/pango/pango-ot-ruleset.c /usr/src/debug/pango/1.58.3/pango/pango-emoji.c /usr/src/debug/pango/1.58.3/pango/pango-modules.h /usr/src/debug/pango/1.58.3/pango/pango-ot-private.h /usr/src/debug/pango/1.58.3/pango/pangoft2-private.h", added "/usr/src/debug/pango/1.59.0/pango/pangocairo-fcfontmap.c /usr/src/debug/pango/1.59.0/pango/pango-emoji.c /usr/src/debug/pango/1.59.0/pango/break-arabic.c /usr/src/debug/pango/1.59.0/pango/pango-ink-private.h /usr/src/debug/pango/1.59.0/pango/modules.c /usr/src/debug/pango/1.59.0/pango/pangofc-fontmap-private.h /usr/src/debug/pango/1.59.0/pango/pango-context-private.h /usr/src/debug/pango/1.59.0/pango/break-latin.c /usr/src/debug/pango/1.59.0/pango/pangocairo-context.c /usr/src/debug/pango/1.59.0/pango/pango-ot.h /usr/src/debug/pango/1.59.0/pango/pango-emoji-table.h /usr/src/debug/pango/1.59.0/pango/pango-ot-tag.c /usr/src/debug/pango/1.59.0/pango/pango-font-private.h /usr/src/debug/pango/1.59.0/pango/pango-u
 tils.h /usr/src/debug/pango/1.59.0/pango/pango-impl-utils.h /usr/src/debug/pango/1.59.0/pango/pango-font.h /usr/src/debug/pango/1.59.0/pango/pango-utils.c /usr/src/debug/pango/1.59.0/pango/pangoxft.h /usr/src/debug/pango/1.59.0/pango/pangoxft-private.h /usr/src/debug/pango/1.59.0/pango/pango-ot-buffer.c /usr/src/debug/pango/1.59.0/pango/pangoft2.h /usr/src/debug/pango/1.59.0/pango/pango-color.h /usr/src/debug/pango/1.59.0/pango/pangoft2.c /usr/src/debug/pango/1.59.0/pango/pango-color.c /usr/src/debug/pango/1.59.0/pango/pangofc-font.c /usr/src/debug/pango/1.59.0/pango/reorder-items.c /usr/src/debug/pango/1.59.0/pango/pango-trace.c /usr/src/debug/pango/1.59.0/pango/pango-glyph.h /usr/src/debug/pango/1.59.0/pango/pangofc-font.h /usr/src/debug/pango/1.59.0/pango/pango-markup.h /usr/src/debug/pango/1.59.0/pango/pango-utils-private.h /usr/src/debug/pango/1.59.0/pango/pangoxft-fontmap.c /usr/src/debug/pango/1.59.0/pango/pango-enum-types.c /usr/src/debug/pango/1.59.0/pango/pango-color-table
 .h /usr/src/debug/pango/1.59.0/pango/pangocairo-fc.h /usr/src/debug/pango/1.59.0/pango/pango-item-private.h /usr/src/debug/pango/1.59.0/pango/pango-markup.c /usr/src/debug/pango/1.59.0/pango/pango-enum-types.h /usr/src/debug/pango/1.59.0/pango/pango-renderer.c /usr/src/debug/pango/1.59.0/pango/pangoft2-render.c /usr/src/debug/pango/1.59.0/pango/pango-renderer.h /usr/src/debug/pango/1.59.0/pango/pango-types.h /usr/src/debug/pango/1.59.0/pango/pangoxft-render.h /usr/src/debug/pango/1.59.0/pango/pango-attributes-private.h /usr/src/debug/pango/1.59.0/pango/pangoxft-render.c /usr/src/debug/pango/1.59.0/pango/pangocairo-font.c /usr/src/debug/pango/1.59.0/pango/pangocairo-fc-private.h /usr/src/debug/pango/1.59.0/pango/pangofc-fontmap.h /usr/src/debug/pango/1.59.0/pango/pangofc-fontmap.c /usr/src/debug/pango/1.59.0/pango/pangoxft-font.c /usr/src/debug/pango/1.59.0/pango/pango-direction.h /usr/src/debug/pango/1.59.0/pango/glyphstring.c /usr/src/debug/pango/1.59.0/pango/pango-break.h /usr/src
 /debug/pango/1.59.0/pango/fonts.c /usr/src/debug/pango/1.59.0/pango/pango-ot-info.c /usr/src/debug/pango/1.59.0/pango/shape.c /usr/src/debug/pango/1.59.0/pango/break.c /usr/src/debug/pango/1.59.0/pango/pango-item.c /usr/src/debug/pango/1.59.0/pango/pango-utils-internal.h /usr/src/debug/pango/1.59.0/pango/pango-fontmap-private.h /usr/src/debug/pango/1.59.0/pango/pango-item.h /usr/src/debug/pango/1.59.0/pango/pango-script-lang-table.h /usr/src/debug/pango/1.59.0/pango/pango-context.c /usr/src/debug/pango/1.59.0/pango/pango-engine.h /usr/src/debug/pango/1.59.0/pango/itemize.c /usr/src/debug/pango/1.59.0/pango/pango-engine.c /usr/src/debug/pango/1.59.0/pango/pango-context.h /usr/src/debug/pango/1.59.0/pango/pango-coverage-private.h /usr/src/debug/pango/1.59.0/pango/pango-emoji-private.h /usr/src/debug/pango/1.59.0/pango/pango-gravity.h /usr/src/debug/pango/1.59.0/pango/pango-tabs.c /usr/src/debug/pango/1.59.0/pango/pango-glyph-item.c /usr/src/debug/pango/1.59.0/pango/pango-matrix.h /usr
 /src/debug/pango/1.59.0/pango/pango-gravity.c /usr/src/debug/pango/1.59.0/pango/pango-matrix.c /usr/src/debug/pango/1.59.0/pango/pango-glyph-item.h /usr/src/debug/pango/1.59.0/pango/pango-tabs.h /usr/src/debug/pango/1.59.0/pango/pango-attributes.c /usr/src/debug/pango/1.59.0/pango/pango-language.h /usr/src/debug/pango/1.59.0/pango/pangofc-decoder.h /usr/src/debug/pango/1.59.0/pango/pango-break-table.h /usr/src/debug/pango/1.59.0/pango/pango-attributes.h /usr/src/debug/pango/1.59.0/pango/pango-layout-private.h /usr/src/debug/pango/1.59.0/pango/pango-language.c /usr/src/debug/pango/1.59.0/pango/pangofc-decoder.c /usr/src/debug/pango/1.59.0/pango/break-thai.c /usr/src/debug/pango/1.59.0/pango/pango-fontset-simple.h /usr/src/debug/pango/1.59.0/pango/pango-fontset-simple.c /usr/src/debug/pango/1.59.0/pango/pangocairo.h /usr/src/debug/pango/1.59.0/pango/pango-script.h /usr/src/debug/pango/1.59.0/pango/pango-script.c /usr/src/debug/pango/1.59.0/pango/pango-ot-ruleset.c /usr/src/debug/pango
 /1.59.0/pango/pangofc-private.h /usr/src/debug/pango/1.59.0/pango/serializer.c /usr/src/debug/pango/1.59.0/pango/pango-fontset-simple-private.h /usr/src/debug/pango/1.59.0/pango/pango-ink.c /usr/src/debug/pango/1.59.0/pango/pango-modules.h /usr/src/debug/pango/1.59.0/pango/pango-ot-private.h /usr/src/debug/pango/1.59.0/pango/pango-coverage.h /usr/src/debug/pango/1.59.0/pango/pango-coverage.c /usr/src/debug/pango/1.59.0/pango/pango-bidi-type.c /usr/src/debug/pango/1.59.0/pango/pangocairo-private.h /usr/src/debug/pango/1.59.0/pango/pango-bidi-type.h /usr/src/debug/pango/1.59.0/pango/pangocairo-fcfont.c /usr/src/debug/pango/1.59.0/pango/pango-layout.c /usr/src/debug/pango/1.59.0/pango/ellipsize.c /usr/src/debug/pango/1.59.0/pango/pango-layout.h /usr/src/debug/pango/1.59.0/pango/pangocairo-render.c /usr/src/debug/pango/1.59.0/pango/pangocairo-fontmap.c /usr/src/debug/pango/1.59.0/pango/pangoft2-private.h /usr/src/debug/pango/1.59.0/pango/pango-language-sample-table.h /usr/src/debug/pang
 o/1.59.0/pango/pango-fontmap.h /usr/src/debug/pango/1.59.0/pango/pango-fontset.h /usr/src/debug/pango/1.59.0/pango/break-indic.c /usr/src/debug/pango/1.59.0/pango/pango-script-private.h /usr/src/debug/pango/1.59.0/pango/pango-fontmap.c /usr/src/debug/pango/1.59.0/pango/pango-fontset.c /usr/src/debug/pango/1.59.0/pango/pangoft2-fontmap.c /usr/src/debug/pango/1.59.0/pango/pangofc-font-private.h"
packages/x86-64-v3-poky-linux/pango/pango-src: PKGSIZE changed from 2182404 to 2229812 (+2%)
packages/x86-64-v3-poky-linux/pango/pango-src: PKGV changed from 1.58.3 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango-staticdev: PV changed from "1.58.3" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango-staticdev: PKGV changed from 1.58.3 [default] to 1.59.0 [default]
packages/x86-64-v3-poky-linux/pango/pango: PV changed from "1.58.3" to "1.59.0"
packages/x86-64-v3-poky-linux/pango/pango: FILELIST: removed "/usr/lib/libpangocairo-1.0.so.0.5800.3 /usr/lib/libpangoxft-1.0.so.0.5800.3 /usr/lib/libpangoft2-1.0.so.0.5800.3 /usr/lib/libpango-1.0.so.0.5800.3", added "/usr/lib/libpangoft2-1.0.so.0.5900.0 /usr/lib/libpangocairo-1.0.so.0.5900.0 /usr/lib/libpango-1.0.so.0.5900.0 /usr/lib/libpangoxft-1.0.so.0.5900.0"
packages/x86-64-v3-poky-linux/pango/pango: PKGSIZE changed from 908143 to 929639 (+2%)
packages/x86-64-v3-poky-linux/pango/pango: PKGV changed from 1.58.3 [default] to 1.59.0 [default]
Changes to packages/x86-64-v3-poky-linux/pango (sysroot):
  /usr/lib/libpango-1.0.so.0 changed symlink target from libpango-1.0.so.0.5800.3 to libpango-1.0.so.0.5900.0
  /usr/lib/libpangocairo-1.0.so.0 changed symlink target from libpangocairo-1.0.so.0.5800.3 to libpangocairo-1.0.so.0.5900.0
  /usr/lib/libpangoft2-1.0.so.0 changed symlink target from libpangoft2-1.0.so.0.5800.3 to libpangoft2-1.0.so.0.5900.0
  /usr/lib/libpangoxft-1.0.so.0 changed symlink target from libpangoxft-1.0.so.0.5800.3 to libpangoxft-1.0.so.0.5900.0
  /usr/lib/libpango-1.0.so.0.5800.3 moved to /usr/lib/libpango-1.0.so.0.5900.0
  /usr/lib/libpangocairo-1.0.so.0.5800.3 moved to /usr/lib/libpangocairo-1.0.so.0.5900.0
  /usr/lib/libpangoft2-1.0.so.0.5800.3 moved to /usr/lib/libpangoft2-1.0.so.0.5900.0
  /usr/lib/libpangoxft-1.0.so.0.5800.3 moved to /usr/lib/libpangoxft-1.0.so.0.5900.0

--===============3484575236084871127==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="pango-changelog.txt"

Overview of changes in 1.59.0, 05-12-2026

  - !937 Allow shaping parts of large paragraphs
  - !941 tests: skip some macos fontmap tests
  - !942 build: add PANGO_UNAVAILABLE_ENUMERATOR
  - !943 win32: fix font matching and caching failures
  - !944 tests: Fix a -Wstring-concatenation warning in test_wrapping_reuse
  - !945 pangowin32: Fix IDWriteFont leaks
  - !947 coretext: fix incompatible pointer type error with clang
  - !951 Silence a compiler warning
  - !953 Fix up version macros
  - !954 Add ink skip support for underlines and overlines

--===============3484575236084871127==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-pango-upgrade-1.58.3-1.59.0.patch"

RnJvbSA3NmJkNzdjMjI3MzA2N2Q5MDI3NmQ1OTExNGFmYjA0NWIwZmE0OTkyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMTUgRGVjIDIwMjYgMDU6NTk6MjkgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
YW5nbzogdXBncmFkZSAxLjU4LjMgLT4gMS41OS4wCgpPdmVydmlldyBvZiBjaGFuZ2VzIGluIDEu
NTkuMCwgMDUtMTItMjAyNgoKICAtICE5MzcgQWxsb3cgc2hhcGluZyBwYXJ0cyBvZiBsYXJnZSBw
YXJhZ3JhcGhzCiAgLSAhOTQxIHRlc3RzOiBza2lwIHNvbWUgbWFjb3MgZm9udG1hcCB0ZXN0cwog
IC0gITk0MiBidWlsZDogYWRkIFBBTkdPX1VOQVZBSUxBQkxFX0VOVU1FUkFUT1IKICAtICE5NDMg
d2luMzI6IGZpeCBmb250IG1hdGNoaW5nIGFuZCBjYWNoaW5nIGZhaWx1cmVzCiAgLSAhOTQ0IHRl
c3RzOiBGaXggYSAtV3N0cmluZy1jb25jYXRlbmF0aW9uIHdhcm5pbmcgaW4gdGVzdF93cmFwcGlu
Z19yZXVzZQogIC0gITk0NSBwYW5nb3dpbjMyOiBGaXggSURXcml0ZUZvbnQgbGVha3MKICAtICE5
NDcgY29yZXRleHQ6IGZpeCBpbmNvbXBhdGlibGUgcG9pbnRlciB0eXBlIGVycm9yIHdpdGggY2xh
bmcKICAtICE5NTEgU2lsZW5jZSBhIGNvbXBpbGVyIHdhcm5pbmcKICAtICE5NTMgRml4IHVwIHZl
cnNpb24gbWFjcm9zCiAgLSAhOTU0IEFkZCBpbmsgc2tpcCBzdXBwb3J0IGZvciB1bmRlcmxpbmVz
IGFuZCBvdmVybGluZXMKLS0tCiAuLi4vcmVjaXBlcy1ncmFwaGljcy9wYW5nby97cGFuZ29fMS41
OC4zLmJiID0+IHBhbmdvXzEuNTkuMC5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNl
cnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZ3JhcGhpY3MvcGFu
Z28ve3BhbmdvXzEuNTguMy5iYiA9PiBwYW5nb18xLjU5LjAuYmJ9ICg5NCUpCgpkaWZmIC0tZ2l0
IGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BhbmdvL3BhbmdvXzEuNTguMy5iYiBiL21ldGEvcmVj
aXBlcy1ncmFwaGljcy9wYW5nby9wYW5nb18xLjU5LjAuYmIKc2ltaWxhcml0eSBpbmRleCA5NCUK
cmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BhbmdvL3BhbmdvXzEuNTguMy5iYgpy
ZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BhbmdvL3BhbmdvXzEuNTkuMC5iYgppbmRl
eCAxZWI5ODUxYTJkLi45MmE2ZWVmNWM4IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZ3JhcGhp
Y3MvcGFuZ28vcGFuZ29fMS41OC4zLmJiCisrKyBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy9wYW5n
by9wYW5nb18xLjU5LjAuYmIKQEAgLTE4LDcgKzE4LDcgQEAgVVBTVFJFQU1fQ0hFQ0tfUkVHRVgg
PSAicGFuZ28tKD9QPHB2ZXI+XGQrXC4oPyE5XGQrKVxkK1wuXGQrKSIKIEdJUl9NRVNPTl9FTkFC
TEVfRkxBRyA9ICJlbmFibGVkIgogR0lSX01FU09OX0RJU0FCTEVfRkxBRyA9ICJkaXNhYmxlZCIK
IAotU1JDX1VSSVthcmNoaXZlLnNoYTI1NnN1bV0gPSAiYmFiMjQxMWUyOGJmYTkyNjk5N2JlOTg0
Njc2MWNhNjdmNmViMzMzZjU3ZDNiZDZlZjI3ZmM1NzZmOWEzOGFhYyIKK1NSQ19VUklbYXJjaGl2
ZS5zaGEyNTZzdW1dID0gIjgzZTI0YThjYjdmYTQyYzdhNjc5Nzg5YmQ5NzkzMTc5YzlmMTc3NzUy
NGYyNWUzMDFiNzdlZmQ3ZDFmMmJiYzAiCiAKIERFUEVORFMgPSAiZ2xpYi0yLjAgZ2xpYi0yLjAt
bmF0aXZlIGZvbnRjb25maWcgZnJlZXR5cGUgdmlydHVhbC9saWJpY29udiBjYWlybyBoYXJmYnV6
eiBmcmliaWRpIgogREVQRU5EUyArPSAiJHtAJyBweXRob24zLWRvY3V0aWxzLW5hdGl2ZScgaWYg
ZC5nZXRCb29sKCdHSURPQ0dFTl9FTkFCTEVEJykgZWxzZSAnJ30iCi0tIAoyLjQ3LjEKCg==

--===============3484575236084871127==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/pango/pango: FILELIST: removed "/usr/lib/libpangocairo-1.0.so.0.5800.3 /usr/lib/libpangoft2-1.0.so.0.5800.3 /usr/lib/libpangoxft-1.0.so.0.5800.3 /usr/lib/libpango-1.0.so.0.5800.3", added "/usr/lib/libpangoft2-1.0.so.0.5900.0 /usr/lib/libpangoxft-1.0.so.0.5900.0 /usr/lib/libpango-1.0.so.0.5900.0 /usr/lib/libpangocairo-1.0.so.0.5900.0"
Changes to packages/x86-64-v3-poky-linux/pango (sysroot):
  /usr/lib/libpango-1.0.so.0 changed symlink target from libpango-1.0.so.0.5800.3 to libpango-1.0.so.0.5900.0
  /usr/lib/libpangocairo-1.0.so.0 changed symlink target from libpangocairo-1.0.so.0.5800.3 to libpangocairo-1.0.so.0.5900.0
  /usr/lib/libpangoft2-1.0.so.0 changed symlink target from libpangoft2-1.0.so.0.5800.3 to libpangoft2-1.0.so.0.5900.0
  /usr/lib/libpangoxft-1.0.so.0 changed symlink target from libpangoxft-1.0.so.0.5800.3 to libpangoxft-1.0.so.0.5900.0
  /usr/lib/libpango-1.0.so.0.5800.3 moved to /usr/lib/libpango-1.0.so.0.5900.0
  /usr/lib/libpangocairo-1.0.so.0.5800.3 moved to /usr/lib/libpangocairo-1.0.so.0.5900.0
  /usr/lib/libpangoft2-1.0.so.0.5800.3 moved to /usr/lib/libpangoft2-1.0.so.0.5900.0
  /usr/lib/libpangoxft-1.0.so.0.5800.3 moved to /usr/lib/libpangoxft-1.0.so.0.5900.0

--===============3484575236084871127==--
