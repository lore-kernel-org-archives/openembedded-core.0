Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1549.1797378017544699484
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ONpZY28y;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso8264835e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378016; x=1797982816; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LSbQ2c8OFsvaCYltMr6R+SfMYcWk9FB2KBvaUm9/NSQ=;
        b=ONpZY28y2YkDqDDU27GBfkJkP79pdeC1rCq3VRfP2isoy4pQ11oUch9IU0fSfDh2AQ
         p3lLqhnPe66YK3U83Grp5OSNQph+Ia/hgiqDK6MsQ9sVofUi5gn1YNOYhGv74bKx5f61
         wcywKR/nxh02HtatVCKhESaD82iJaX/ffkvNvILvh9cUoTzQADHXYvJUXbDB/HHj9kGI
         V0hVDhdS+m5RSUBMHMqIjHiCWBy3yrLP8U8BqHEWjaNtbIUjei114mydRqEhAVg37e5O
         raLnf9nV7H8y/ZrfOQ37aNU6IvoGvmxvnrjQrbWGeDl0DYGGIxyMZZVs5Cn/y3XMXoCc
         6stA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378016; x=1797982816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LSbQ2c8OFsvaCYltMr6R+SfMYcWk9FB2KBvaUm9/NSQ=;
        b=T35/h0YV/PyFWVXPxgw7T6LOMhVdM5VVJNchdC3ig6/sqvObB0NDOXcbP4ZaD9qu6O
         uAOZpUDoMCKOCgbvTJ9LwDOkO1bh9gxDkgiAlCguQumli8nYZTqWOb45TL8SpxJYgQad
         Fl/ifJDkK+0WTHy2Exc6eKQTjcT7WfebQcw5WLCoAy3WCVlpP/xylHxY6FT0yBZDjVX2
         LzhO9WODWKHnQBdo3xB6UDInQ9AXfOOhOPtCbtty89Oy7FvTIQZgpRQLXex2p8KrzmVq
         t/j+N/7Vm8KKfTxZcyV8zEZlrPaUb5s7mfN5NRXC57o0FZcXE/qvlaDTu9GXwke1a+9o
         q2lg==
X-Gm-Message-State: AB4q+uHfl0lIScTtUINl0yPQzoVkIg/zkrFgdRoBlMT/Wu7i5tv4Xzgu
	ugKUQu/6ROcFNB8UrZglwVrWehDmahNiAE0BElDi2QK0eYWx/0pg96JAaPiUfKsJkbOGyqXCEYW
	6pAcHFf8=
X-Gm-Gg: AZFdTZeXtJGN1rb2ldHOKXWOzrniHjSdVC4Lu8Cko462wY9nrYqrXHuWUIhAtqkrHZw
	CUVWV1whpXrj1E6rN8vll18yVrqU5uW0rhMATMk7OvW+e2Z16XXazWpXduBpaIUTQ2I8HgpTUel
	jUNqFt6cPwJiE6UMYcpIg5V19Tfln8tgPXSbK+kYh7QONTl7ffs8bbzz+OM2OB6mR3PGgEiG23e
	RnIKo6NBbide8QAkusXALTIxkeUjBBr+H1KR9mVqlJu8LOikQPduB8JYaWwAjPy7V+0ktF3H3pf
	dgCZc2fwBDphj+vhjFtBrHjZ+H9fELIKUNGRyiMZCyRaRnCiCsHluyjA7UjZoAH0VJcT4MbZmti
	GF4KwHicNr5CZKRk9LTRvZYsZzMD5K4uua6JRDGlF9WJieIxHxUT0B8AnDUGmcdbBCL4MGWZw+Z
	kmokvOD0VFSoB6K0njnAaIzmNvJLPtOP7A+W9VigfSxVA85VaiC95o+Lx9M0FGagz7hI10Sxxw9
	uJgo0P9DMpvJCcJBNfiqeThVjCLW2gczUAnd2JiQw6NkBwiTfScpsm1AaUYdrT5xYtG+0ufWXsR
	0Cc9JMgKDu5TgVbejtLNqg5d5m/mkUQGwEM3CoxX6GCU3sdImpyjw/zUWuMwHTVP7nyCluEUCZd
	/uzwCBJMES4iJ0URtq6TL7ynK41BgHdi/t4MiGmGV3gNzKY7Xsw==
X-Received: by 2002:a05:600c:8284:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bd92d3c0e5mr15701305e9.24.1797378016115;
        Tue, 15 Dec 2026 15:40:16 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.15
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:15 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 75/78] xwayland: upgrade 24.1.13 -> 24.1.15
Date: Wed, 16 Dec 2026 00:39:10 +0100
Message-ID: <7090a28dd4f3aa1f4fcaa96d54f5a0db9815fcba.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253032
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

From release notes 24.1.14 ([1]):
* CVE-2026-88812: XKB SetGeometry TextDoodad Double Free
* CVE-2026-93515: Present Extension Cross-Window Notify Use-After-Free
* CVE-2026-93516: XInput Passive Grab modifierDevice Use-After-Free
* CVE-2026-93517: GLX RenderLarge Heap Buffer Overflow
* CVE-2026-93518: XKB ResizeKeyType Numeric Truncation
* CVE-2026-93519: XFixes Pointer Barrier Event List Buffer Overflow
* CVE-2026-93520: XKB ChangeKeycodeRange Heap Out-of-Bounds Write
* CVE-2026-93521: RandR ChangeProviderProperty Heap Buffer Overflow
* CVE-2026-93522: Glamor CopyArea CPU-FBO Heap Buffer Overflow
* CVE-2026-93523: XInput2 PassiveUngrabDevice Modifier Out-of-Bounds Write
* CVE-2026-93524: XKB SetMap Key Width/Action Count Desync Out-Of-Bounds Read
* CVE-2026-93536: GestureBuildSprite Use-After-Free

From release notes 24.1.15 ([2]):
* CVE-2026-109092: X.Org Server XvShmPutImage Shared-Memory Bounds Overflow
* CVE-2026-109093: X.Org Server XTestFakeInput Valuator Stack Out-Of-Bounds Write
* CVE-2026-109904: X.Org Server XRes QueryClientIds Request Size Overflow
* CVE-2026-109094: X.Org Server XRes QueryResourceBytes Swap Path Size Overflow
* CVE-2026-109095: X.Org Server glamor Xv Image Size Integer Overflow
* CVE-2026-109096: X.Org Server XvPutImage Negative Image Size Length Bypass
* CVE-2026-109903: X.Org Server XvQueryImageAttributes Negative Size Reply

[1] https://lists.x.org/archives/xorg-announce/2026-October/003749.html
[2] https://lists.x.org/archives/xorg-announce/2026-November/003761.html

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../xwayland/{xwayland_24.1.13.bb => xwayland_24.1.15.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/xwayland/{xwayland_24.1.13.bb => xwayland_24.1.15.bb} (96%)

diff --git a/meta/recipes-graphics/xwayland/xwayland_24.1.13.bb b/meta/recipes-graphics/xwayland/xwayland_24.1.15.bb
similarity index 96%
rename from meta/recipes-graphics/xwayland/xwayland_24.1.13.bb
rename to meta/recipes-graphics/xwayland/xwayland_24.1.15.bb
index 41bf1687a28..b221a2d1397 100644
--- a/meta/recipes-graphics/xwayland/xwayland_24.1.13.bb
+++ b/meta/recipes-graphics/xwayland/xwayland_24.1.15.bb
@@ -10,7 +10,7 @@ LICENSE = "MIT & Adobe-Display-PostScript & BSD-3-Clause & DEC-3-Clause & HPND &
 LIC_FILES_CHKSUM = "file://COPYING;md5=f8778cfcd90ece0e4b225f30182227ca"
 
 SRC_URI = "https://www.x.org/archive/individual/xserver/xwayland-${PV}.tar.xz"
-SRC_URI[sha256sum] = "173aea3d6f79609164c04528e1c8e4c9b60fcd59391c3c9dad4667297d727fb6"
+SRC_URI[sha256sum] = "7311b4bcda22cfc19cb99680eb1c35cfc1ea885981310639f0429fe2948c122e"
 
 UPSTREAM_CHECK_REGEX = "xwayland-(?P<pver>\d+(\.(?!90\d)\d+)+)\.tar"
 
