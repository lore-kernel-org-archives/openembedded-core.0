Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36816.1798730564009023111
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 07:22:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kbqGpvY+;
 spf=pass (domain: gmail.com, ip: 209.85.128.46, mailfrom: toertel@gmail.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf49fea8a8so3554545e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 07:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730562; x=1799335362; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1J5O9DdI7oWW0f/kjDiH9MsNlqs13XTf+W/qlhb+RuY=;
        b=kbqGpvY+32hpziFM+ByFsPdsvKAgRfUNmRcYHa1TRW70u6fXvHGqxFw4/z2L+KFWCQ
         MjrDLXQULy5KfsrEbwP1YuDLoE2kFckCS58hNXIJbzMgub0q6drHh83f5Rr0DEJqMqKb
         9n3DE5qTXBbRxCVN9rXJsv9AX5qH0v5yJUOGfFtb3llz0Yj6NRVcByM3i0K9tj4H8URA
         +sBFSiykjsu2TryZ6QtTj3CaaUoAMBeWwKONZ5gayZ/OZuKy9Q5G5zQa7pf5XKK72inA
         YndJDvM6wqpLGdMh/XsVAinsvc96PE6tktJkYszr6Ms6gR9/e2t6UnsjG0wak2/LAJX/
         cywg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730562; x=1799335362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1J5O9DdI7oWW0f/kjDiH9MsNlqs13XTf+W/qlhb+RuY=;
        b=X+GFrE+yj89vGl0/6pLreV36eIisMPjIJCvEaE8vquKUTXUcEizhWOgV3HWwzjuw4C
         duhr7EB0rJzn1LKLbFLgUxjREw1f6ga7NBCcae2/LvVurrDzfbk/FPZGdlKnksW8IGZf
         YbP3jjgU19AtD5Se7ISx0h1n2zD5CczHXgyYQxLmPUNx+xl/xb6RIMbRvz6hI3GnRI75
         7EgI1Z9vrAqGs+NUswcgJhrjZW1q63lW1IUwcSOZzBX9FGrbSfyeFLKy/0YAmOeyGuvj
         rHkQWr+cAYGEIGfnt27CqnmzfWOPfTcxrtQX9thScannSaIfOpkcAk4JHtd+0Vh6baUh
         4HgA==
X-Gm-Message-State: AB4q+uFfbjn0G5dUcpb0uKSDp7Hc2Jwq0d9WQ3naQsIMaS6KrlK7HJy1
	ou31xzLKswk6DG7UwYB5MNR+K6uxdnAtNYxStQdmo0KkO1ynNjDJtiaYuwSJB3/iCGU=
X-Gm-Gg: AZFdTZdV5g9QJ/sKkHhM4GaG92GD8dGkWuHPx5wrOpvfBafiBtIn4M1UVnZnTXmVvAH
	iMneYFUXefQ4/yXiANveH8YUSqPoux8nUSITgpfHstsXnb76e1w2EklT59vOS7K3breaKyyGG4w
	8JxbE/Z+b+9kBAMnqNecAZ90bbP5uK9VryPe+ny9iUzZ5ymbEHgr1Cjs+1Bj/EzzOkXjdgvWNMX
	ovml6+oPwuUi5YFnomkkE1KON5+w6/BUjDsSUL+IMnXcNOsu4+srwN0YeCu+NBNAXmCxtZCvWMI
	aml6wqKu6W56fHMsZOyL8A3kzP0AvG2XIut4JOWT7VbnC6EQXYQxRiHJWZuZsCRv5MWPc2bYdeQ
	i5A20sHPMeWgDDpEmOkCWzq1C5VWAF40ZSXBarlnLjDdI3DnBuF7Pfo98eZhSLfnOBkbedgW+mt
	38NW79qFp6HKuw+P9hkMPQTc976hrnScy78ZhEo8sVM873uFFOa5H722pi9UD72upvG5XhgFMJ1
	yvXuhBk1+YITl5TzkIjAtS89IUonAOncWHS/uoFQn+HOF6E1CVBdkz8SJLHtL6u60H/1BgSnpl7
	kXldrfLNAo6qZ8zuogxbvz9PwNTykpwoCa15bXgasyn4hiqfaJaoi9JUzQK9gHYj1RoIZiT/xTv
	iRbwSrNscTheLFnRZVl8K1OcO1ZIyc7mn7cQ/17zmuuJWUS5MQkZpLxSo2on8YJ8l59CuOQ==
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr468219915e9.3.1798730562520;
        Thu, 31 Dec 2026 07:22:42 -0800 (PST)
Return-Path: <toertel@gmail.com>
Received: from ThinkCentre.fritz.box (p200300cfaf2d1c0033e0c3691bc9bde0.dip0.t-ipconnect.de. [2003:cf:af2d:1c00:33e0:c369:1bc9:bde0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm949020295e9.12.2026.12.31.07.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:22:41 -0800 (PST)
From: toertel@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Ricardo Ungerer <ungerer.ricardo@gmail.com>,
	Mark Jonas <toertel@gmail.com>
Subject: [PATCH 3/5] qemux86: recommend AC97 driver when ALSA is enabled
Date: Thu, 31 Dec 2026 16:20:55 +0100
Message-ID: <20261231152220.1603608-4-toertel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231152220.1603608-1-toertel@gmail.com>
References: <20261231152220.1603608-1-toertel@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 15:22:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253881
Content-Type: text/plain; charset="utf-8"

From: Mark Jonas <toertel@gmail.com>

Both QEMU x86 machines emulate AC97, but their existing machine
recommendations install ES1370 and raw MIDI modules instead of the
matching AC97 driver. When ALSA is enabled, recommend snd-intel8x0
so images include the driver for the emulated sound card.

No explicit autoload is needed: with the module installed, udev loads
it on detecting the PCI device, as checked on qemux86 and qemux86-64.

AI-Generated: Uses GitHub Copilot
Signed-off-by: Mark Jonas <toertel@gmail.com>
Reviewed-by: Ricardo Ungerer <ungerer.ricardo@gmail.com>
---
 meta/conf/machine/qemux86-64.conf | 3 ++-
 meta/conf/machine/qemux86.conf    | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/meta/conf/machine/qemux86-64.conf b/meta/conf/machine/qemux86-64.conf
index 8aac7634b7..ed61efd61e 100644
--- a/meta/conf/machine/qemux86-64.conf
+++ b/meta/conf/machine/qemux86-64.conf
@@ -31,7 +31,8 @@ MACHINE_FEATURES += "x86 pci"

 MACHINE_ESSENTIAL_EXTRA_RDEPENDS += "v86d"

-MACHINE_EXTRA_RRECOMMENDS = "kernel-module-snd-ens1370 kernel-module-snd-rawmidi"
+MACHINE_EXTRA_RRECOMMENDS = "${@bb.utils.contains('DISTRO_FEATURES', 'alsa', \
+    'kernel-module-snd-intel8x0', '', d)}"

 WKS_FILE ?= "qemux86-directdisk.wks"
 do_image_wic[depends] += "syslinux:do_populate_sysroot syslinux-native:do_populate_sysroot mtools-native:do_populate_sysroot dosfstools-native:do_populate_sysroot"
diff --git a/meta/conf/machine/qemux86.conf b/meta/conf/machine/qemux86.conf
index 51f080bd2a..c0cd0dfe29 100644
--- a/meta/conf/machine/qemux86.conf
+++ b/meta/conf/machine/qemux86.conf
@@ -27,7 +27,8 @@ MACHINE_FEATURES += "x86 pci"

 MACHINE_ESSENTIAL_EXTRA_RDEPENDS += "v86d"

-MACHINE_EXTRA_RRECOMMENDS = "kernel-module-snd-ens1370 kernel-module-snd-rawmidi"
+MACHINE_EXTRA_RRECOMMENDS = "${@bb.utils.contains('DISTRO_FEATURES', 'alsa', \
+    'kernel-module-snd-intel8x0', '', d)}"

 WKS_FILE ?= "qemux86-directdisk.wks"
 do_image_wic[depends] += "syslinux:do_populate_sysroot syslinux-native:do_populate_sysroot mtools-native:do_populate_sysroot dosfstools-native:do_populate_sysroot"
--
2.53.0
