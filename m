Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1078.1797440800156922971
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 09:06:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=ZTpVw4Qq;
 spf=pass (domain: baylibre.com, ip: 209.85.160.177, mailfrom: tgamblin@baylibre.com)
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5602618c06aso21704961cf.0
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 09:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797440799; x=1798045599; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=On398t3WD80ZjB4oBi3wKqB34EO+pAol+O9lKjo/19U=;
        b=ZTpVw4QqUsVaKd5HxCuhFcwuCJYtslaO+fV6+fjhjgyWA8ryWgbAMcolZGnszQfFKS
         /d9NRKeMtbXk9fNy2JreAFCWuAArGikI0LpKG4Qp0tr1tki8Khl+RCQX/NX3EIOrKeHc
         Rex/nNBX6blZqztLfaQYbSkTmc9SCSjY8VuUKAFbfUNPzjQH8gDFTkhsVP0JhFn8Gfoh
         Pc1ED0u3zBcIP+Bg2FJWrmi0jMhzK6YvgXU6f17OBztph5uZjnPirMb8rJkVUf2hAN7M
         FZSBbtvbQKypUhPRJ5rBnLjQMCJsgs6yvuamo58PsTzLBvhtDjwGwv8K2xV23UOSd6K9
         Zc/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440799; x=1798045599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=On398t3WD80ZjB4oBi3wKqB34EO+pAol+O9lKjo/19U=;
        b=eh88cuaxaH7z70HWqSPpmprhvm/l74Z35UbHArweRhikaJaZE1kjpUltY2lNoewoGt
         NPJtP6ButkqgyZypUqVMfcalZX87HUofGIB2/YGNzE3YDqbAAmSWUpzHHkXx/WHlG0vf
         kiyrB2+6VmCe12A7/B5Ju1o+3y/XZ4bKL94RygUxHJyxYiTtDXThQGwYo72Aurz/n3RT
         mENRWzMbOgVgsu/8avk1hKV9BMsm9WuVZ8FPV4WhD0qmnumpY2kNl/xQtWtui4U3MDbe
         jo1u1gUmn1jsJ+c+5GoKzGojw9R2aVHFkBN9XJr/EpR0xTylCJ7N2U2KYxOml7GdsNaz
         FX4g==
X-Gm-Message-State: AB4q+uGVXU4e8NmZqwc4S1SrcvoJm9oFtCG4zb1Dkg1+JfX7kG6OMgZS
	qojyJDDHjLMH1Ew05CBFd450NLQhCKJyj+cNN0jC+bajXqVvDtKTC8mneyAVkrJbr1ghDssjel9
	bKDVwD3Q=
X-Gm-Gg: AZFdTZflK0sL/Qdr/r2/wpfI+bTDJNemxIZoI3Qcj+GAsPW9W5F0dHYvtUkwrXly740
	hvb11n9asp8bGHV74l6yGgGxnANZKSwnSse6cCoEgxpR6G+PWBo98XRRq6dfUmZvvuaVXAMOIKz
	FNp8LTia3psrYDwtiki7waRQfs26V/1fimQsbN8bB7fBr9ZzznSZgZKQC1UKAxgpGQ5v8Gq7gCp
	HRPlqp7DyOkPklsdflEoRxKTlham3HlwmQDYda4dqsGiuZpRIzo0Z/66C5kEyRNkrNytKHGkS4i
	TP9gQHiaMzJYazKMIDhePK+BBVNpTrsZudp2sgNKFaHIhDoWXz1kDmKjr5gDlNcDo9KVwIzCCxg
	PzFG+eKcHNSL293wqk7YZn+v9XmX3uQIQ63a8MyJJst9RhDTt4g4YBe7YSmu4PSYS4jAbPPykrl
	i/MUIEaLHEoA15J9YCtO/WorUHMcVNacxFVrQgbW6SHbmxu450pp01DO3XdHB2Z3oA7drO9ArON
	rnEChQ9UGXXoI0eDvNQKjFkaXJXztsjBN8UeHegORyxZXBz/rey38+0MwDpJrZTg1lki840DNF+
	monGa8MHdX99RgXxBWw2v3eSKEDVc0BODKQyrsNmcWRLwPFfDklJPab050m1vPnphJ8BSypHfGM
	Joocwkp+Ep2uMP75KabkDb0RiMWB6Cnw=
X-Received: by 2002:a05:622a:53c4:b0:535:157b:ea22 with SMTP id d75a77b69052e-5603ddcd302mr57026911cf.40.1797440799229;
        Wed, 16 Dec 2026 09:06:39 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ed9sm23433131cf.4.2026.12.16.09.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:06:38 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Cc: bruce.ashfield@gmail.com,
	khilman@baylibre.com
Subject: [OE-core][PATCH 2/2] linux-yocto-tiny/7.2: add qemuriscv64 support
Date: Wed, 16 Dec 2026 12:06:35 -0500
Message-ID: <20261216170635.3833332-2-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216170635.3833332-1-tgamblin@baylibre.com>
References: <20261216170635.3833332-1-tgamblin@baylibre.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 17:06:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253111
Content-Type: text/plain; charset="utf-8"

From: Kevin Hilman <khilman@baylibre.com>

The yocto-kernel-cache now has a tiny ktype for qemuriscv64, so allow
linux-yocto-tiny to be built for it. poky-tiny can then build images
for qemuriscv64; until now no kernel provider was compatible with it.

This change depends on the yocto-kernel-cache changes in [1].

[1]: https://lists.yoctoproject.org/g/linux-yocto/topic/122793888

Signed-off-by: Kevin Hilman <khilman@baylibre.com>
Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb b/meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb
index 58a3b2218e..982e29bb3d 100644
--- a/meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb
@@ -26,7 +26,7 @@ PV = "${LINUX_VERSION}+git"
 SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;branch=${KBRANCH};name=machine;protocol=https \
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-7.2;destsuffix=${KMETA};protocol=https"
 
-COMPATIBLE_MACHINE = "^(qemux86|qemux86-64|qemuarm64|qemuarm|qemuarmv5)$"
+COMPATIBLE_MACHINE = "^(qemux86|qemux86-64|qemuarm64|qemuarm|qemuarmv5|qemuriscv64)$"
 
 # Functionality flags
 KERNEL_FEATURES:append:qemuall = " cfg/virtio.scc cfg/fs/ext4.scc"
-- 
2.56.1

