Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4233.1796933725726280043
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=O1ecdyYG;
 spf=pass (domain: gmail.com, ip: 209.85.128.52, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so2367545e9.1
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933724; x=1797538524; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=umgEccnocHgxhO4WmlNxVSyx1+/VwUaHcWKwOv2sZeY=;
        b=O1ecdyYGeZdGm2mKbPwG3/+JZXIT4bNEu/3R6VBkdSNcGXYplIzfCIJmfhthQLr4x6
         efxwyyw4QqIki4IbPdplscpIXkg5wAW8G/ZhzNIIpSMzLTQbjOHvJz5gt3RZ4sMS6Bq6
         dc+uL9kbUzWwNSI9O73xF+WEpWeHyluqOH7b+7cRRYbI7o8V7aqXJchueZdTRPE+N61U
         JOFCfzmvp1WAZ5Fp0tWhK3uenYwM5AYb/5+7hmncMdudsM4gnVOTcj2NAaU+1NblaVC9
         uEmY2Kom1mateLKMAvl0xfkVcfrw8VIQiVcSlWe6NO5SpMLczdk7n1/M+4MIb4SKr93A
         UVcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933724; x=1797538524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=umgEccnocHgxhO4WmlNxVSyx1+/VwUaHcWKwOv2sZeY=;
        b=Q7PIV0AwFIGNWY6zjqPZwk47GxK81XfRlcv9Xa2l/eqbQTOEzSyJvrG/0SShcaH1L3
         gYwX5wleAs9ahut68git/ycYfHoVjFQihT3rg/GHaZgvETW+P8RhLmmiXiR5iODzovI6
         LSgj9KVmhgQOYuG+kE5Xe3rmq+7Vi4hmoOLvFaeeopAVvHlvcF33OimsuOWEu5VjK0k0
         tDi6Qudanv3+i4377bujWh4qFiRHuIJ5NzcrC9MfdHRED5IWrYyJnMd+sDPS0aoJULOl
         uPkCZqSEOJ1EQhAvJEHYIHsQjhgAMv/oTwPq6BMPgZHKwog1XDVJcJ1wLstQoWJ5mOKK
         qx5g==
X-Gm-Message-State: APuU4Z8mWFblX3q4M+T0U5rszferRIK+JvAtfSDoK49LBn8q9C4ZsbWD
	0pnB6nATwH7whidHSW1mZAtMnD4x2vEt/8jDwAev3Jp0N1CIHsL1lcRzX/4eaA==
X-Gm-Gg: AZFdTZdavPUYKtbeCY2p044yLohhoqycT9zEujo76ghRjudXYdMbrVJ070S/MXCgXaF
	eWVamEDPVPLAudoy1XWCiAYakJMZKC/wMZ9gJz5h0bAc/BkeUkjMqUelQZfd/ZPR/Uoh/KhHN93
	edkzD6MzqpzvKh6hBCyGZuJnTFqe1GarXX/WGx72NO2rTQq7ubNfWG3tfqaM6HtbJDH6KxSf3BV
	4e8Lohkpm7cYFQTFv1DCAMvN8p0G81CGoHIXgQ8mtatlIY+7AP5DcEnJI1Kt48hV297AE5Hqet0
	vPauK+CNdFX2Oj2tPNX+/tqb2o8HC5RTccLvEs02/lOcTUgZZKP0oeKPIHCCIPBnHtNs/0/6Exu
	im2DiJdItxdcvVRqMg6nerAMmDgMHGmQmb2pd2ffxZgSjbKHcJLNt/L1OdpFXnMoc/PVqhy7MYx
	3uqjmwRiNYhDu9E8dzdaPNgqJ2Mbf/T6LSSnHQgO/a8fMTSXtodypduX/Z7kLLfe023zv+5axID
	AU6FcnOQ4divm3jEX9zYQcJMYzFS7Pzf0tZp1attV4Wt21ldapqcqdKL8qOoNvGkUhEc//N151e
	x4juHmBFUtwq6BGiFZKPZHmBL/38R1RwUk75VNkMYjUPCseFd2LMFdl8bxiPJMvwWmIGuBddTSo
	r0a790CW5JVE=
X-Received: by 2002:a05:600c:4f15:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bc279f9bf9mr8592855e9.8.1796933724225;
        Thu, 10 Dec 2026 12:15:24 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:23 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 06/25] pango: upgrade 1.58.2 -> 1.58.3
Date: Thu, 10 Dec 2026 21:14:56 +0100
Message-ID: <20261210201515.809939-6-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252564
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Drop backport.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 ...ror-on-clang-s-unused-but-set-global.patch | 33 -------------------
 .../{pango_1.58.2.bb => pango_1.58.3.bb}      |  3 +-
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 meta/recipes-graphics/pango/pango/0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch
 rename meta/recipes-graphics/pango/{pango_1.58.2.bb => pango_1.58.3.bb} (89%)

diff --git a/meta/recipes-graphics/pango/pango/0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch b/meta/recipes-graphics/pango/pango/0001-meson-don-t-error-on-clang-s-unused-but-set-global.patch
deleted file mode 100644
index 66c5b331c33..00000000000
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
index 597be07a0d0..f1e6560f191 100644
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
2.47.3

