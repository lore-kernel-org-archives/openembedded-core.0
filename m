Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18988.1797508785786231694
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 03:59:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=BTPu/Y84;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso362369f8f.0
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 03:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797508783; x=1798113583; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1qhkYsN6cQU1xEz03lmFcfY/ixc2V/s9fBCCR46GwVk=;
        b=BTPu/Y84jIjrTcXrGLK0NcZT2aa8Uqwf0r7UC5OesEt1SndCvAZEDAkTT6U7/PVq0u
         zTjbn9slL9vcswdOse3SbvfYzBBp2rP0b/10WEO4DjSaBzc7McHSVX/ioodNKYgnOQ1l
         8QZ0bX5efTfJSF/F1WZjrzROLDXksj1J3vU5U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508783; x=1798113583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1qhkYsN6cQU1xEz03lmFcfY/ixc2V/s9fBCCR46GwVk=;
        b=Y8OTg3w8I+ugHLne1HIfd4JofqLbLr2y+8Pv6ZDRXV51SqQ2GPhvdfq3Zgy3WJcKAg
         aU6XFPZwjIol8POOzGdTO/eTt77uWGyV1zKHfY87yRF2tZaPnRv603QTDQ2xuM2eD4fK
         zGLiCIeV8QkdT1D+3zcokd+8LsgfYSBZHz9OSumdMQ6ehOiMukj1N56g1BJbwY+SJPv+
         70XEr1NWB2rRjOifhie6AycHRLNzs+rI3wfgf3FTY9BHAy3A5e3HjrLPS+vaLysbmNf+
         2ZQODZTeMKwvGkOHVuoyVALK7hGR5xpXWH1QACQbTzafRVhxw5YkqhhY7dNUF2RUX0k+
         f4pg==
X-Gm-Message-State: AB4q+uFNnuwaKGPl2GRBMlxMCKlZH9wyXaZ9a4eKBSEvN/nPvx/ps/b6
	F3FhWo7Sao3ziNFNF9iGdh2uVCuNccadrC2M387IXtZ7o5wT4TUfJi3P+SdqbttbCX2q+sLXb7T
	nBi/x3B0=
X-Gm-Gg: AZFdTZfDI/j2mTgMQn23uPDvZjXR4mSfvx0jXgvzaMKkSV118hhyDZpcTkCSJIjn+Pf
	QSjBGNQB1Vzaif7nppVLhVsVIODJaeIWuQcMDDjDTBmydVb/dUaI/sMruoAEAwLMPDpUwjvST/e
	0aG3ICCTwWTQ0VMJzNDiLmfLwX4iwfS9TgHp2C2a7noHaQqB400mEl+r1c9GKn4i0q9BHUfytgm
	7WfMa10BIexeHGcESdfducsoaiPphn1863dyPbxGPvyJxzfH48o8S3yJX05BDONo5RljlZX0iEa
	TSB85ivCgiXT/553TRfgx6kK459U5Lh/RLwWeJ3pSA+uPZm/rJdajO6pnEx1l0t3cMigID+nj79
	1bDVYbh36607+BPn2jzJr9PcS5W4GmyXCwHdNtrZQFF9NsZ1WSpZQzaWrrPNmiUYcK8SEla+pf4
	43IOdTaMhYHME8lPY78o4tRUUvD7gQ2NPHWByDDWjlOeBCjjy8O8x7P1ZaAK8TxAgxJ4m874jgx
	HCP6+hDtNUTWaU9NvyA9rITnKP9MgMiWpBKWlL2RZPbfCkjLoS5HDzUG6/iAZw8ERHimFXNH2xQ
	LVBWSwBI15WHO0MWRI4ERI0F6QqvSE21s/wiMcAWBynbnHZH49ZaUxlgeXuCp6mmZv9jJ+t5854
	=
X-Received: by 2002:a05:6000:2482:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eca50ffdddmr951365f8f.6.1797508782764;
        Thu, 17 Dec 2026 03:59:42 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:b9ee:f:cd3c:50fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm11601496f8f.43.2026.12.17.03.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:59:41 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>
Subject: [PATCH] kernel-devsrc: Use boolean types for KERNELDEV_VERSIONED_PACKAGE
Date: Thu, 17 Dec 2026 11:59:40 +0000
Message-ID: <20261217115940.1941192-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 11:59:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253188
Content-Type: text/plain; charset="utf-8"

Use the new boolean types for the newly added KERNELDEV_VERSIONED_PACKAGE
variable.

Cc: Bruce Ashfield <bruce.ashfield@gmail.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/recipes-kernel/linux/kernel-devsrc.bb | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta/recipes-kernel/linux/kernel-devsrc.bb b/meta/recipes-kernel/linux/kernel-devsrc.bb
index f1d64924450..e87f62423f7 100644
--- a/meta/recipes-kernel/linux/kernel-devsrc.bb
+++ b/meta/recipes-kernel/linux/kernel-devsrc.bb
@@ -66,13 +66,13 @@ KERNELDEV_SOURCE_SPINE ?= "block certs crypto fs include init io_uring ipc kerne
 
 KERNEL_BUILD_ROOT = "${nonarch_base_libdir}/modules/"
 
-# Set to "1" to package the tree as kernel-devsrc-<kernel version>, so the
+# Set to True to package the tree as kernel-devsrc-<kernel version>, so the
 # trees of two kernel versions can be installed side by side. kernel-devsrc
 # then only holds the /usr/src/kernel link and depends on the version it
 # points at, like the kernel's own kernel-image/kernel-modules packages.
 # Installing or upgrading kernel-devsrc moves the link to that version, and
 # anything that looks for kernel-devsrc by name still finds it.
-KERNELDEV_VERSIONED_PACKAGE ?= ""
+KERNELDEV_VERSIONED_PACKAGE ?= False
 
 # The 'build' level: what is needed to build out of tree modules against the
 # kernel ('make scripts prepare' on target), and what kernel-devsrc has
@@ -590,12 +590,12 @@ FILES:${PN} = "${KERNEL_BUILD_ROOT} ${KERNEL_SRC_PATH} /usr/src/kernel-source-*.
 
 # The versioned tree (KERNELDEV_VERSIONED_PACKAGE). It is ahead of ${PN} in
 # PACKAGES, so it takes everything but the /usr/src/kernel link.
-PACKAGES =+ "${@'${PN}-tree' if d.getVar('KERNELDEV_VERSIONED_PACKAGE') == '1' else ''}"
+PACKAGES =+ "${@'${PN}-tree' if d.getBool('KERNELDEV_VERSIONED_PACKAGE') else ''}"
 PKG:${PN}-tree = "${PN}-${@legitimize_package_name(d.getVar('KERNEL_VERSION') or '')}"
 FILES:${PN}-tree = "${KERNEL_BUILD_ROOT} /usr/src/kernel-source-*.tar.bz2"
 RDEPENDS:${PN}-tree = "${@bb.utils.contains('PACKAGECONFIG', 'build', '${KERNELDEV_BUILD_RDEPENDS}', '', d)}"
 SKIP_FILEDEPS:${PN}-tree = "${SKIP_FILEDEPS:${PN}}"
-RDEPENDS:${PN} += "${@'${PN}-tree (= ${EXTENDPKGV})' if d.getVar('KERNELDEV_VERSIONED_PACKAGE') == '1' else ''}"
+RDEPENDS:${PN} += "${@'${PN}-tree (= ${EXTENDPKGV})' if d.getBool('KERNELDEV_VERSIONED_PACKAGE') else ''}"
 
 # Added to RDEPENDS:${PN} by the 'build' PACKAGECONFIG
 KERNELDEV_BUILD_RDEPENDS = "bc python3-core flex bison ${TCLIBC}-utils gawk"
