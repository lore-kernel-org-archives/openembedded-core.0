Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27776.1798451753764609722
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 01:55:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=agDAkqx9;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.228, mailfrom: fm-1329275-20261228095551c143acc1a300020727-gnqpqw@rts-flowmailer.siemens.com)
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 20261228095551c143acc1a300020727
        for <openembedded-core@lists.openembedded.org>;
        Mon, 28 Dec 2026 10:55:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=cfpVe/anwHmCpCzAkMRywN0d8HkSMbD3L0vDIkQc+9A=;
 b=agDAkqx9wqSB6g3mNfnYv5Z7E+mhjfrSVQcSZBfAA8A3eoN0dyDNHRnGOkQzBNWIgvrS0A
 qP7Oq/nOzFzOaQhWpb2yTrQSbxZBgwhmWtfuHRwaItJeEhiqDVcIqnE1E27a1RbsQLWtd+5J
 FYPmD/r5H5n0vGguyMM8D5el+Tolo4lU8XP4mI7U/jL+SM+Kdb50ljFvYIdz9vvf9vVn1krY
 ZDReH8bz/PaWbxsRoIfBx+p+6D9KIIa1Ah2qS1uWeaqA75FFDWNGZqTTxz1RIywoDkVjSPWG
 tpt/ILW6nGWKUW/ealRf1AssXpNnsWMaLiLnZNOCRFyNmZv5/cbuzcVQ==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
Date: Mon, 28 Dec 2026 10:55:23 +0100
Subject: [PATCH 3/6] qemu: drop the SDL_HINT_VIDEO_X11_FORCE_EGL workaround
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-adrianf-qemu-11-2-0-v1-3-8f61aaa44165@siemens.com>
References: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
In-Reply-To: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 09:56:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253747

The -display sdl,gl=on crash this patch worked around is in SDL2's X11
EGL setup and is fixed by the libsdl2 backport, so QEMU can use EGL with
SDL on X11 again as upstream intends.

Tested with qemu-system-native -display sdl,gl=on and EGL_PLATFORM
unset, x11 and wayland, with and without WAYLAND_DISPLAY.

AI-Generated: Uses GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/recipes-devtools/qemu/qemu.inc                |  1 -
 ...orce-disable-SDL_HINT_VIDEO_X11_FORCE_EGL.patch | 28 ----------------------
 2 files changed, 29 deletions(-)

diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index 020d427b37..c950ec01b2 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -34,7 +34,6 @@ SRC_URI = "https://download.qemu.org/${BPN}-${PV}.tar.xz \
            file://0011-qemu-Ensure-pip-and-the-python-venv-aren-t-used-for-.patch \
            file://qemu-guest-agent.init \
            file://qemu-guest-agent.udev \
-           file://0001-ui-sdl2.c-force-disable-SDL_HINT_VIDEO_X11_FORCE_EGL.patch \
            file://0001-target-riscv-extract-sfence_vma_allowed-from-helper_.patch \
            file://0002-target-riscv-add-helper_tlb_flush_page.patch \
            file://0003-target-riscv-use-a-targeted-TLB-page-flush-for-sfenc.patch \
diff --git a/meta/recipes-devtools/qemu/qemu/0001-ui-sdl2.c-force-disable-SDL_HINT_VIDEO_X11_FORCE_EGL.patch b/meta/recipes-devtools/qemu/qemu/0001-ui-sdl2.c-force-disable-SDL_HINT_VIDEO_X11_FORCE_EGL.patch
deleted file mode 100644
index 0f22b92578..0000000000
--- a/meta/recipes-devtools/qemu/qemu/0001-ui-sdl2.c-force-disable-SDL_HINT_VIDEO_X11_FORCE_EGL.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 628ed6e4a2ae9121171ff3fef90a4507b10b43a9 Mon Sep 17 00:00:00 2001
-From: Alexander Kanavin <alex@linutronix.de>
-Date: Wed, 10 Jun 2026 15:00:26 +0200
-Subject: [PATCH] ui/sdl2.c: force-disable SDL_HINT_VIDEO_X11_FORCE_EGL,
-
-This is problematic in X11-only environments, as it sets
-SDL on a code path that ends in a crash:
-https://gitlab.com/qemu-project/qemu/-/work_items/3540
-
-Upstream-Status: Inappropriate [yocto-specific workaround]
-Signed-off-by: Alexander Kanavin <alex@linutronix.de>
----
- ui/sdl2.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/ui/sdl2.c b/ui/sdl2.c
-index 1c97d23a4..abb19e37f 100644
---- a/ui/sdl2.c
-+++ b/ui/sdl2.c
-@@ -890,7 +890,7 @@ static void sdl2_set_hint_x11_force_egl(void)
-          * It's always safe to set the hint even if X11 is not used by SDL.
-          * SDL will work regardless of the hint.
-          */
--        SDL_SetHint(SDL_HINT_VIDEO_X11_FORCE_EGL, "1");
-+        //SDL_SetHint(SDL_HINT_VIDEO_X11_FORCE_EGL, "1");
-         eglTerminate(egl_display);
-     }
- 

-- 
2.98.0

