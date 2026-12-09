Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8378.1796855568938017370
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=dUWUjy3R;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so12186675e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855567; x=1797460367; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/S+Maft/jJL/PlmA3kT70L0z7rtiNdhB+IMHy9RtMQU=;
        b=dUWUjy3RA0r0x1GDtn9Atfom1FguP9FxEKH9w9MNL20N8T/6Ro2BbZUwXoTu+mq6ro
         xStcyKhBzInD93DrXlLtFWCl90NJUW/cKsckVLUpgHnVkb1e4dkO5fC86qxMCxQDyELJ
         lmBfJkqh1B3aaC2ybXF8liDULmNlym8HhbNSBYrlm4zgXEZMr94aR135v+RmQ43uP0iT
         f9NXTCHPDKZABUer35b4gdX7gEzOYisSyVB7zQ/It8etx3FE7TPZUH1zGxL7X7LNzcXn
         hkZG3y9s8jYF2A2/oWGOw9dObB/yCDrNJ5ilNoG060Q/iSpn7FCNNBotuhXOpgRj5Z4A
         1YYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855567; x=1797460367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/S+Maft/jJL/PlmA3kT70L0z7rtiNdhB+IMHy9RtMQU=;
        b=vTur2S3l86FLoOJrJnk8iHPPL72bUb3DE/pg2GmWVuFcLLJLhT1nNPi9oYuufL8LuA
         r0mZ54Sjse9D1rzv+K99pUbIhvQBKaSj6VEr7V/zX5kkCpg3UOub1KeOhshLg30DaMUl
         Pnl8FvlFMNJU7f3zPXFINcW5j9V9j3GHxeSbnY1wFb7kGBgjjjCORsx6eGK/D6/n7aqU
         trs+8TJfM6GRTqlhjUcOkzp3EemrGlQGwgdHf3DIGTKO+VF2+qEgbnrU5vFH+o7/QZOf
         CrxrECe5SIvufo7xaavsUO7oI4YaN07CAckP9HhKt3uxmRebYhyqLvcUPyfJ1A5P92wQ
         OfQA==
X-Gm-Message-State: APuU4Z8uTKerfotXSm7wzbkUHr2Qu4T19Xj0QMm1lxMUtHXYKBZJwh9Z
	c53q2dykmZrCl/cXwhDKy0+z08gh12Slme6560x5vftsHIXhACm9shDdqtrNy32/l5sjYUgk8vR
	u2+ieUdc=
X-Gm-Gg: AZFdTZcS6XIUcQES9yZmalsoPLOoY/ytuwy/ZivVLxzMVKU6yOk8CfaIgefDINkvpjG
	CicCrr5LK5Ef/OEuHxpai8aOq7jPXBaTCPBSmpmepe5bk64GfmzGInsy12qy6D2kcfl/jUwshFf
	jvzZJh1LeW+K94aHh8QxVCqStaGoGjYmeU9RUscJQCuQB+SAXMjiViPXu9ZiGIMplkZ2u+PnWcH
	H4/px8MgX2vJH8ZW8i6VX8bLDqhMVQDfFVSZ+Lg4smqj/EoqvMZX048n5Z9bSWPCvs6NpkzRaFb
	Yc+PRw9vqVRf2LfpcthyzRWJ/hiUIWSysIXnfh9g+WPe2FABMBbzKWanQZyxnr6UstY2ILs5J+R
	6DkntHYgVIVZC8/E4LTve9LXfWPJ6oY9YkLlP4iOEz6ImWOFYh0Kg3E7nxbMW9Y1pLFV4s3Bnfu
	hmlPsjC3Ge9/IC3x2evulN4LGzS0eimjhmXCm3IrB+lIlsgij1KJdCKlmx1uz+19bHnYEz3X+oP
	7jyieBmFD7Ak9sIZlOQT1sQUuUelMIjLxN3pUO8qQpdGPNpN4sLoErG3wpCKSKYvA/u3egJXuQw
	GsWdBVGYQ6CdKiYa6vUTy01UB3MhF9rDjJOSMQENKFs7L67VTXpQajhz84nXJAo1C3qfPwdVVnD
	cb8n8Iaz6uGm46kabmAhfKgtReDa5CZLWIgQ2lQ8EV2ka3MxLMA==
X-Received: by 2002:a05:600c:3acd:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bc0ed40976mr77085145e9.11.1796855567510;
        Wed, 09 Dec 2026 14:32:47 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.47
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:47 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 19/76] libx11: upgrade 1.8.13 -> 1.8.14
Date: Wed,  9 Dec 2026 23:31:20 +0100
Message-ID: <41f9e89153d0af6a1afb980ca82a764661f53afc.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252425
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

ReleaseNotes: https://gitlab.freedesktop.org/xorg/lib/libx11#release-1814

CVE fixed: CVE-2026-94283, CVE-2026-94284, CVE-2026-94285, CVE-2026-88806

Complete Notes:

ximcp: bound XIM_OPEN_REPLY attribute lengths (CVE-2026-94283) (!310 (merged))
ximcp: bound XIM_REGISTER_TRIGGERKEYS keylist lengths (CVE-2026-94284) (!310 (merged))
lcGenConv: bound byteM_parse_codeset() reads (CVE-2026-94285) (!310 (merged))
xkb: Check the keysym range in _XkbReadKeyActions (CVE-2026-88806) (!309 (closed))
OpenDisplay: avoid NULL dereference in out-of-memory error path (!307 (merged))
XSetFontPath: zero-initialize packed font path buffer (#248 (closed), !306 (merged))
_XSend: treat xcb_writev returning 0 as failure (!305 (merged))
_XSend: discard the output buffer after an I/O error (!305 (merged))
XkbSetIndicatorMap: avoid undefined behavior due to left shift (#246 (closed), !304 (merged))
nls: Add ca_ES.UTF-8@valencia locale (#234 (closed), !303 (merged))
Xutil.h: add include of Xresource.h (#242 (closed), !302 (merged))
xkb: fix incorrect size check when growing doodads in a section (!300 (merged))
XlibInt.c: use correct type for Win32 in SocketBytesReadable() (!299 (merged))
XlibInt.h: prevent Win32 CreateWindow macro from leaking into our code (!299 (merged))

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: d4160aec45136aba65407ce0d8f152c0f3f847db)
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch       | 2 +-
 .../xorg-lib/{libx11_1.8.13.bb => libx11_1.8.14.bb}             | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-graphics/xorg-lib/{libx11_1.8.13.bb => libx11_1.8.14.bb} (92%)

diff --git a/meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch b/meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch
index d2c5f5f1422..6d358b1f434 100644
--- a/meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch
+++ b/meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch
@@ -1,4 +1,4 @@
-From 37debe301336cfb61e7f81e9e47e5e1019177d8c Mon Sep 17 00:00:00 2001
+From 26c415e836439d2212cea437e11cfb6396436fbc Mon Sep 17 00:00:00 2001
 From: Marko Lindqvist <cazfi74@gmail.com>
 Date: Tue, 8 Jan 2013 09:16:37 +0200
 Subject: [PATCH] libx11: disable tests
diff --git a/meta/recipes-graphics/xorg-lib/libx11_1.8.13.bb b/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb
similarity index 92%
rename from meta/recipes-graphics/xorg-lib/libx11_1.8.13.bb
rename to meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb
index c06832e35e3..5e35bda3c59 100644
--- a/meta/recipes-graphics/xorg-lib/libx11_1.8.13.bb
+++ b/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb
@@ -23,7 +23,7 @@ XORG_PN = "libX11"
 
 SRC_URI += "file://disable_tests.patch"
 
-SRC_URI[sha256sum] = "69606f485c2c07c14ef64f75b7bb326d48587af33795d9ab3e607c0b5f94f11c"
+SRC_URI[sha256sum] = "bbc78c46217174655c2b32b138ad119f3ac15f50808b4d0b3a2677a4b1afc950"
 
 inherit gettext
 
