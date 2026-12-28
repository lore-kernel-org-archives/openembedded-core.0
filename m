Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27778.1798451753764975461
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 01:55:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=bkvF4Iom;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-1329275-20261228095550a81ea193ce0002076a-ktdlza@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 20261228095550a81ea193ce0002076a
        for <openembedded-core@lists.openembedded.org>;
        Mon, 28 Dec 2026 10:55:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=usDuncVxWG8Vs0V+nEJlpzPN9P30KHDR+PmzNtgoZrU=;
 b=bkvF4IompqZYSLXZml8qzrS12fiJCW5lWcKJi58LdnJkYSm+DZzCep4tHz8pZiA0Lpjss2
 uVTkX/OWoRxdyhp9pdmQ45wG9UsF2GK5hobGbWRolZOhTBftJBpKj7SGxjMiomy4LcjUymwI
 Bmbu3GutLl3gis+3OMFqgS30Qz34sHInUATQA6CV/s030MoWf2PCY/+0mB/uecVvxLXB7lZ1
 j7DFAj/1QSWlXiO4boMIfIVteNliTojM1Nag5eA5WaVTCoUGMsYZEzNsSREzaBu9C85fJPPs
 4xf6gdUatkMcmH8aULbQ9zx6RwQJy8DpfQbUkX5O8tvUlLQMclfVQX6g==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
Date: Mon, 28 Dec 2026 10:55:22 +0100
Subject: [PATCH 2/6] libsdl2: explicitly specify the EGL platform
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-adrianf-qemu-11-2-0-v1-2-8f61aaa44165@siemens.com>
References: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
In-Reply-To: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 09:56:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253745

SDL2's X11 backend calls eglGetDisplay() without a platform, so Mesa
honours EGL_PLATFORM. With EGL_PLATFORM=wayland exported by a Wayland
desktop session and SDL using X11 (XWayland), Mesa treats the X11
Display as a wl_display and crashes in eglInitialize(). This breaks
e.g. qemu-system-native with -display sdl,gl=on (QEMU issue #3540).

Backport the fix series from the SDL2 branch, which is not part of a
release yet.

Tested with "EGL_PLATFORM=wayland WAYLAND_DISPLAY= qemu-system-x86_64
-display sdl,gl=on" on qemu-system-native without the
SDL_HINT_VIDEO_X11_FORCE_EGL workaround: segfault before, works after.

AI-Generated: Uses GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 .../0002-x11-Explicitly-specify-EGL-platform.patch | 33 ++++++++++++
 ...3-wayland-Explicitly-specify-EGL-platform.patch | 24 +++++++++
 ...the-platform-extensions-exist-before-usin.patch | 62 ++++++++++++++++++++++
 meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb   |  3 ++
 4 files changed, 122 insertions(+)

diff --git a/meta/recipes-graphics/libsdl2/libsdl2/0002-x11-Explicitly-specify-EGL-platform.patch b/meta/recipes-graphics/libsdl2/libsdl2/0002-x11-Explicitly-specify-EGL-platform.patch
new file mode 100644
index 0000000000..7130d7d11b
--- /dev/null
+++ b/meta/recipes-graphics/libsdl2/libsdl2/0002-x11-Explicitly-specify-EGL-platform.patch
@@ -0,0 +1,33 @@
+From b3aa7083e28bc01277eb7650cb3860272fed77f2 Mon Sep 17 00:00:00 2001
+From: Akihiko Odaki <akihiko.odaki@gmail.com>
+Date: Thu, 11 Jun 2026 20:31:57 +0900
+Subject: [PATCH] x11: Explicitly specify EGL platform
+
+Mesa's eglGetDisplay() chooses the native EGL platform from
+EGL_PLATFORM, limited autodetection, or the build-time default. If that
+selects Wayland while SDL is using the X11 video backend, Mesa can treat
+the X11 Display pointer as a wl_display and crash during
+eglInitialize().
+
+See: https://gitlab.com/qemu-project/qemu/-/work_items/3540
+
+Upstream-Status: Backport [https://github.com/libsdl-org/SDL/commit/b3aa7083e28bc01277eb7650cb3860272fed77f2]
+Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
+---
+ src/video/x11/SDL_x11opengles.c | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/src/video/x11/SDL_x11opengles.c b/src/video/x11/SDL_x11opengles.c
+index c278ac1e5135b..92f9976f8fdab 100644
+--- a/src/video/x11/SDL_x11opengles.c
++++ b/src/video/x11/SDL_x11opengles.c
+@@ -53,7 +53,8 @@ int X11_GLES_LoadLibrary(_THIS, const char *path)
+ #endif
+     }
+ 
+-    return SDL_EGL_LoadLibrary(_this, path, (NativeDisplayType) data->display, 0);
++    return SDL_EGL_LoadLibrary(_this, path, (NativeDisplayType) data->display,
++                               EGL_PLATFORM_X11_KHR);
+ }
+ 
+ XVisualInfo *X11_GLES_GetVisual(_THIS, Display *display, int screen)
diff --git a/meta/recipes-graphics/libsdl2/libsdl2/0003-wayland-Explicitly-specify-EGL-platform.patch b/meta/recipes-graphics/libsdl2/libsdl2/0003-wayland-Explicitly-specify-EGL-platform.patch
new file mode 100644
index 0000000000..c5cb0b016f
--- /dev/null
+++ b/meta/recipes-graphics/libsdl2/libsdl2/0003-wayland-Explicitly-specify-EGL-platform.patch
@@ -0,0 +1,24 @@
+From fea9b348c3762000150c96d7747a64a883cb66b5 Mon Sep 17 00:00:00 2001
+From: Frank Praznik <frank.praznik@gmail.com>
+Date: Thu, 11 Jun 2026 12:55:49 -0400
+Subject: [PATCH] wayland: Explicitly specify EGL platform
+
+Upstream-Status: Backport [https://github.com/libsdl-org/SDL/commit/fea9b348c3762000150c96d7747a64a883cb66b5]
+Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
+---
+ src/video/wayland/SDL_waylandopengles.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/video/wayland/SDL_waylandopengles.c b/src/video/wayland/SDL_waylandopengles.c
+index 827e0b7de0880..e0af9253c9790 100644
+--- a/src/video/wayland/SDL_waylandopengles.c
++++ b/src/video/wayland/SDL_waylandopengles.c
+@@ -40,7 +40,7 @@ int Wayland_GLES_LoadLibrary(_THIS, const char *path)
+     int ret;
+     SDL_VideoData *data = (SDL_VideoData *)_this->driverdata;
+ 
+-    ret = SDL_EGL_LoadLibrary(_this, path, (NativeDisplayType) data->display, 0);
++    ret = SDL_EGL_LoadLibrary(_this, path, (NativeDisplayType) data->display, EGL_PLATFORM_WAYLAND_KHR);
+ 
+     Wayland_PumpEvents(_this);
+     WAYLAND_wl_display_flush(data->display);
diff --git a/meta/recipes-graphics/libsdl2/libsdl2/0004-EGL-Ensure-the-platform-extensions-exist-before-usin.patch b/meta/recipes-graphics/libsdl2/libsdl2/0004-EGL-Ensure-the-platform-extensions-exist-before-usin.patch
new file mode 100644
index 0000000000..e3ec710fda
--- /dev/null
+++ b/meta/recipes-graphics/libsdl2/libsdl2/0004-EGL-Ensure-the-platform-extensions-exist-before-usin.patch
@@ -0,0 +1,62 @@
+From 819f6ae75b9e7cfde0d898d1af427af295db8344 Mon Sep 17 00:00:00 2001
+From: Frank Praznik <frank.praznik@gmail.com>
+Date: Thu, 11 Jun 2026 13:16:03 -0400
+Subject: [PATCH] EGL: Ensure the platform extensions exist before using them
+
+The EXT and KHR variants use the same constant values, but the EXT versions are available a bit further back.
+
+Upstream-Status: Backport [https://github.com/libsdl-org/SDL/commit/819f6ae75b9e7cfde0d898d1af427af295db8344]
+Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
+---
+ src/video/wayland/SDL_waylandopengles.c | 9 +++++++--
+ src/video/x11/SDL_x11opengles.c         | 8 ++++++--
+ 2 files changed, 13 insertions(+), 4 deletions(-)
+
+diff --git a/src/video/wayland/SDL_waylandopengles.c b/src/video/wayland/SDL_waylandopengles.c
+index e0af9253c9790..3c373ef79b9c6 100644
+--- a/src/video/wayland/SDL_waylandopengles.c
++++ b/src/video/wayland/SDL_waylandopengles.c
+@@ -37,10 +37,15 @@
+ 
+ int Wayland_GLES_LoadLibrary(_THIS, const char *path)
+ {
+-    int ret;
+     SDL_VideoData *data = (SDL_VideoData *)_this->driverdata;
++    int ret;
++#ifdef EGL_EXT_platform_wayland
++    const EGLenum platform = EGL_PLATFORM_WAYLAND_EXT;
++#else
++    const EGLenum platform = 0;
++#endif
+ 
+-    ret = SDL_EGL_LoadLibrary(_this, path, (NativeDisplayType) data->display, EGL_PLATFORM_WAYLAND_KHR);
++    ret = SDL_EGL_LoadLibrary(_this, path, (NativeDisplayType) data->display, platform);
+ 
+     Wayland_PumpEvents(_this);
+     WAYLAND_wl_display_flush(data->display);
+diff --git a/src/video/x11/SDL_x11opengles.c b/src/video/x11/SDL_x11opengles.c
+index 92f9976f8fdab..aaef9d0903318 100644
+--- a/src/video/x11/SDL_x11opengles.c
++++ b/src/video/x11/SDL_x11opengles.c
+@@ -32,6 +32,11 @@
+ int X11_GLES_LoadLibrary(_THIS, const char *path)
+ {
+     SDL_VideoData *data = (SDL_VideoData *)_this->driverdata;
++#ifdef EGL_EXT_platform_x11
++    const EGLenum platform = EGL_PLATFORM_X11_EXT;
++#else
++    const EGLenum platform = 0;
++#endif
+ 
+     /* If the profile requested is not GL ES, switch over to X11_GL functions  */
+     if ((_this->gl_config.profile_mask != SDL_GL_CONTEXT_PROFILE_ES) &&
+@@ -53,8 +58,7 @@ int X11_GLES_LoadLibrary(_THIS, const char *path)
+ #endif
+     }
+ 
+-    return SDL_EGL_LoadLibrary(_this, path, (NativeDisplayType) data->display,
+-                               EGL_PLATFORM_X11_KHR);
++    return SDL_EGL_LoadLibrary(_this, path, (NativeDisplayType) data->display, platform);
+ }
+ 
+ XVisualInfo *X11_GLES_GetVisual(_THIS, Display *display, int screen)
diff --git a/meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb b/meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb
index aec9509f32..b43bc9b024 100644
--- a/meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb
+++ b/meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb
@@ -24,6 +24,9 @@ PROVIDES = "virtual/libsdl2"
 SRC_URI = "\
     https://www.libsdl.org/release/SDL2-${PV}.tar.gz \
     file://0001-directfb-Fix-CreateRenderer-callback-signature.patch \
+    file://0002-x11-Explicitly-specify-EGL-platform.patch \
+    file://0003-wayland-Explicitly-specify-EGL-platform.patch \
+    file://0004-EGL-Ensure-the-platform-extensions-exist-before-usin.patch \
 "
 
 S = "${UNPACKDIR}/SDL2-${PV}"

-- 
2.98.0

