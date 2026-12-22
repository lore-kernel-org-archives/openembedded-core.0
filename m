Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62569.1797898953771629102
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=c/YGxDib;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso1835285e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898952; x=1798503752; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ok3LO02QrX6pw4cF3gJRFPycy7hQHHSLhVPN1rNMcMs=;
        b=c/YGxDibkTh9o40JMc2DDveNkD4vEdfDnHSXgMFcrr69WYBTIabu+WmZc7IMb/CeVz
         X04dIFOv/D/0qlr1zTJhO/2MOZEV/EreevA5iBsO3FwUWyCqBMEW2u4x1IcDr+cU0mYH
         CXT4rx0yP7twPzwAnqbealDelLvh5rzYXcHVYWluqL9KlxKDT9vqUUuN4aDTEfNLy25M
         Fs/OCNccbmX85tXLNGPfLUuqWYw32B70V+57Mk0rVk9KoDDntQzwZ90t7hunIMCZriyp
         R0lA5gosVzCVMhqVx3dhjAwMTcosmjpOvXar4D5tYo+l+NVErtO/c1MFoVGTBfU1knJ8
         yinA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898952; x=1798503752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ok3LO02QrX6pw4cF3gJRFPycy7hQHHSLhVPN1rNMcMs=;
        b=O0MpazQbC3+fd94U02iMN1UTur490YM4n/4aFZMStpKgG+QnpB/hI3N1fkWdpnWSzA
         8K8+yvrI1jpDQzUXL4WZL2H0A5+tklekcOAzSr/4zghbrlZBTfDENOIygQ6Rh0I1L7xg
         2iESVRVCWh0qOfYdvkfxiJwQ+Rz3LCqMHO/LxiaeBqUB8JJ0C6OmsquMyBdwAl0Ta8S7
         kYE2g7RNzTu96nh77bQ7GeSBcsTA8oU1o3oVXA6p/9DdmHlGpeV454DdWDxcEe+xd0iM
         U7KMu2PA4CDCF/T+U+Yq6JembtBAL+uRD0zSyFqZUCYDMxT+vES6y7FAE/AMUwsO4xCx
         RcJA==
X-Gm-Message-State: AB4q+uF5qvw7W4KTpAa49h2z32xkRP6q6WUMj0+UXyFGC2GZjPU4ddm0
	2E0IsVmtIL0q+nZfQydZESK9Ca7WumJLv0TDfs0+pu+8Np+IFfF9NwgBo5OX393ZFSDRHT80nfl
	Df+vetY8=
X-Gm-Gg: AZFdTZcK1naHDHSTZV4+5P2IHUI7sH+rEfUjuMOUmBz3ESF8pqDavuwAZVmW2GFl8RQ
	EENEgSsI/veQQ+mhgtJTjayntmMzVH52iyUBzyw9Uf6q3ujaSvoMkfVCKaGwkNee42YdNHbQFQP
	SCzmOWuqPqGbEnKlVjsxlXKiCyN6Rp96SINoGhtsWeJNRjJuxTb6S+snVdvKdZZvC9tTVkUldX1
	i8TUJl9iTV7dQtmCUPPKm8D9lKdekWUzi8i26N5KdIRM/BCeDqkgdfHZJW1zeohlf4kFxdIM45u
	3LbnA7XWw6R3PFG5qxCWGu8GIW5Qq5/Pgftx5dBFQYRV/73OhyCIJFdVZlofX71o6N4L5Sg39Rr
	Ei1yAKOrLP/8IC4C7onkqHS7Jsj0O9/6dP8EtncDi6AaIVQVLwWWFvU4U3uXs6GEntPV/AicZLd
	ceIRnfNHgdW/cGLOzl00gJFHgf8VxIAhUGYFeHyGFX98dEZ2S6DEEbUbcstdpMoJXDx8XUCzzwF
	mW6M+Y7SLHFkbd5Rutuklf1gbu6e+kMsUUO2gvIqc95KkCKF4KAZBSETr0wnLLMqPyHFT3nhdzB
	Ns0b/3udic/Ao8VDqJWy19gxRzZ7uh0SvNTfMjTAsZv0b0EXwsEF23ozDSylAZGjv+EBrheCnU8
	WphPbOMyJLv6nkGsbBVrrhjGMwU66XLlOKBFwmwUx5pMaFktbwQ==
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr6286315e9.11.1797898952350;
        Mon, 21 Dec 2026 16:22:32 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.31
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:32 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 12/34] libfontenc: patch CVE-2026-109908
Date: Tue, 22 Dec 2026 01:21:44 +0100
Message-ID: <edc9d30242679680efe9df72c00e49d8c702bbbc.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253517
Content-Type: text/plain; charset="utf-8"

From: Venkata Gariganti <venkata.gariganti@windriver.com>

Pick the patch per [1]. It is the fix referenced by NVD [2] and the
X.Org advisory [3], explicitly mentions CVE-2026-109908, and is part of
libfontenc 1.1.10. Master is fixed by the upgrade to 1.1.10 (commit
598a06889d in openembedded-core).

Tested by building libfontenc, libfontenc-native and mkfontscale.

[1] https://security-tracker.debian.org/tracker/CVE-2026-109908
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-109908
[3] https://lists.x.org/archives/xorg-announce/2026-November/003765.html

Signed-off-by: Venkata Gariganti <venkata.gariganti@windriver.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../xorg-lib/libfontenc/CVE-2026-109908.patch | 62 +++++++++++++++++++
 .../xorg-lib/libfontenc_1.1.9.bb              |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 meta/recipes-graphics/xorg-lib/libfontenc/CVE-2026-109908.patch

diff --git a/meta/recipes-graphics/xorg-lib/libfontenc/CVE-2026-109908.patch b/meta/recipes-graphics/xorg-lib/libfontenc/CVE-2026-109908.patch
new file mode 100644
index 00000000000..0931f39d5fb
--- /dev/null
+++ b/meta/recipes-graphics/xorg-lib/libfontenc/CVE-2026-109908.patch
@@ -0,0 +1,62 @@
+From 5920c6ee144fffff84b62f5b479171f734f15316 Mon Sep 17 00:00:00 2001
+From: Peter Hutterer <peter.hutterer@who-t.net>
+Date: Wed, 16 Sep 2026 15:24:17 +1000
+Subject: [PATCH] encparse: fix heap out-of-bounds write in setCode()
+
+setCode() computes a destination index from two attacker-controlled
+values taken from the .enc encoding file:
+
+    index = (from >> 8) * row_size + (from & 0xFF);
+
+The "from" parameter is <= 0xFFFF (see the check a few lines above), so
+from >> 8 can reach 0xFF. row_size comes straight from the SIZE line of
+the encoding file.
+
+The destination buffer is allocated with a size capped at 0x10000
+entries. At row_size > 256, the index exceeds the allocation, causing a
+heap out-of-bounds write.
+
+For example, SIZE 256 258 and mapping 0xff00 -> 0 gives:
+  index = 255 * 258 + 0 = 65790, allocation = 65536 entries
+
+Additionally, the column bounds check incorrectly tested the global
+variable "value1" instead of the function parameter "from".  For
+CODE_LINE this happens to be the same value, but for CODE_RANGE_LINE
+and CODE_UNDEFINE_LINE the loop calls setCode() with different values
+of "from" while value1 remains unchanged.
+
+This vulnerability was discovered by:
+  Adam Bedard working with TrendAI Zero Day Initiative
+
+CVE-2026-109908, ZDI-CAN-31888
+
+Assisted-by: AI
+Part-of: <https://gitlab.freedesktop.org/xorg/lib/libfontenc/-/merge_requests/20>
+
+CVE: CVE-2026-109908
+Upstream-Status: Backport [https://gitlab.freedesktop.org/xorg/lib/libfontenc/-/commit/5920c6ee144fffff84b62f5b479171f734f15316]
+Signed-off-by: Venkata Gariganti <venkata.gariganti@windriver.com>
+---
+ src/encparse.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/src/encparse.c b/src/encparse.c
+index 39dbc89..8949fd4 100644
+--- a/src/encparse.c
++++ b/src/encparse.c
+@@ -455,9 +455,11 @@ setCode(unsigned from, unsigned to, unsigned row_size,
+     if (row_size == 0)
+         index = from;
+     else {
+-        if ((value1 & 0xFF) >= row_size)
++        if ((from & 0xFF) >= row_size)
+             return 0;           /* ignore out of range mappings */
+         index = (from >> 8) * row_size + (from & 0xFF);
++        if (index > 0xFFFF)
++            return 0;           /* ignore mappings that exceed the encoding size */
+     }
+ 
+     /* Optimize away useless identity mappings.  This is only expected
+-- 
+GitLab
+
diff --git a/meta/recipes-graphics/xorg-lib/libfontenc_1.1.9.bb b/meta/recipes-graphics/xorg-lib/libfontenc_1.1.9.bb
index d5c1ed54eb9..86b2ec1e8f2 100644
--- a/meta/recipes-graphics/xorg-lib/libfontenc_1.1.9.bb
+++ b/meta/recipes-graphics/xorg-lib/libfontenc_1.1.9.bb
@@ -14,6 +14,8 @@ XORGBUILDCLASS = "meson"
 
 PE = "1"
 
+SRC_URI += "file://CVE-2026-109908.patch"
+
 SRC_URI[sha256sum] = "9d8392705cb10803d5fe1d27d236cbab3f664e26841ce01916bbbe430cf273e2"
 
 BBCLASSEXTEND = "native"
