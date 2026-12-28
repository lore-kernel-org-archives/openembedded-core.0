Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27777.1798451753764737425
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 01:55:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=R5cno7Mn;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-1329275-20261228095550b176002f6d00020728-quf_qi@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261228095550b176002f6d00020728
        for <openembedded-core@lists.openembedded.org>;
        Mon, 28 Dec 2026 10:55:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=eEsO3xcX4JCbJJPMp8z5JrDlZLk/BP+WsVANUuR26ZU=;
 b=R5cno7MnalEvfah6M0QjNSv8cjXR4jGEVbzZPzlZEN3zrKELg9t1pX7MEUbvf5LsEyQfFe
 V+P+vu1YYn3GR2gBP7HIpkaGqfO+QVbYayHor+k4S1pJCIQmdPM5kmtdg6Hpo4NW1gzTp1E2
 +Y5xA0dr59MiO84i/71Bd4JhE89fgn02V7BChTDVxiKtstrQzSFIxueo5lNW+w5Nrb2nek6m
 bzstjDM88+BVIGaTiA+k+kCZHjf0ohzegG3/fvBqDapWc7uumOvvgSz6iCs+4OvVVQjETUX8
 fRRJI8L8rspTjHF6l4IfqZYcjAviiWiSKi+dYlKUlDcxrGLS9m2uIr4Q==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 0/6] qemu: upgrade to 11.2.0 and drop obsolete patches
Date: Mon, 28 Dec 2026 10:55:20 +0100
Message-Id: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqDMBBG4avIrDtgZjFIryIu0uSPzqLRJrQUJ
 Hc3uPwW751UUQyVnsNJBT+rtucO9xgobD6vYIvdJKOoE5nYx2I+J/7g/WXnWHjkoKoxAoqXUi+
 PgmT/+zovrV19QSQGZQAAAA==
X-Change-ID: 20261228-adrianf-qemu-11-2-0-c666ddee6eb6
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>, 
 Changqing Li <changqing.li@windriver.com>, Khem Raj <raj.khem@gmail.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 09:56:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253744

Upgrade QEMU to 11.2.0 and clean up the patches carried in the recipe.

The first patch is the version upgrade. It also re-sends the
tests/unit/meson.build and MAP_SYNC patches upstream and updates their
Upstream-Status.

Patches 2-3 replace the Yocto-specific SDL_HINT_VIDEO_X11_FORCE_EGL
workaround in QEMU with a backport of the upstream SDL2 fix, which makes
SDL pass the EGL platform explicitly.

Patches 4-6 drop three QEMU patches that are no longer needed or are
now harmful: the musl mremap EFAULT patch, which reverts upstream's
old_size == 0 fix; the decodetree.py determinism patch, a no-op since
6.1.0; and the if_alg.h include guard, which silently disabled the
AF_ALG setsockopt() emulation.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
Adrian Freihofer (6):
      qemu: upgrade 11.1.4 -> 11.2.0
      libsdl2: explicitly specify the EGL platform
      qemu: drop the SDL_HINT_VIDEO_X11_FORCE_EGL workaround
      qemu: drop the musl mremap EFAULT patch
      qemu: drop the decodetree.py determinism patch
      qemu: drop the if_alg.h include guard patch

 ...qemu-native_11.1.4.bb => qemu-native_11.2.0.bb} |  0
 ...tive_11.1.4.bb => qemu-system-native_11.2.0.bb} |  0
 meta/recipes-devtools/qemu/qemu.inc                | 18 +------
 ...v-extract-sfence_vma_allowed-from-helper_.patch | 13 +++--
 ...orce-disable-SDL_HINT_VIDEO_X11_FORCE_EGL.patch | 28 ----------
 ...02-target-riscv-add-helper_tlb_flush_page.patch | 15 +++---
 ...v-use-a-targeted-TLB-page-flush-for-sfenc.patch |  9 ++--
 ...04-qemu-Do-not-include-file-if-not-exists.patch | 31 -----------
 ...me-user-space-mmap-tweaks-to-address-musl.patch | 39 --------------
 .../qemu/qemu/0006-qemu-Determinism-fixes.patch    | 32 -----------
 ....build-use-relative-path-to-refer-to-file.patch | 31 +++++++----
 ...SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch | 31 +++++++----
 .../qemu/{qemu_11.1.4.bb => qemu_11.2.0.bb}        |  0
 .../0002-x11-Explicitly-specify-EGL-platform.patch | 33 ++++++++++++
 ...3-wayland-Explicitly-specify-EGL-platform.patch | 24 +++++++++
 ...the-platform-extensions-exist-before-usin.patch | 62 ++++++++++++++++++++++
 meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb   |  3 ++
 17 files changed, 188 insertions(+), 181 deletions(-)
---
base-commit: d84f700f340b10da635f06bc29265bccdbb0dec0
change-id: 20261228-adrianf-qemu-11-2-0-c666ddee6eb6

Best regards,
-- 
Adrian Freihofer <adrian.freihofer@siemens.com>

