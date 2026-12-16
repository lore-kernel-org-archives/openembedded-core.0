Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1077.1797440798878847142
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 09:06:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=QwOlS9Js;
 spf=pass (domain: baylibre.com, ip: 209.85.160.171, mailfrom: tgamblin@baylibre.com)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5365f9a04c5so23872001cf.1
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 09:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797440798; x=1798045598; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oqOwjoMygLWTuguLPTF3YgWzrcNHWZz3noJnmCYUERc=;
        b=QwOlS9JsxFYjPScDcdO2iVuK3uVdMZa5LUsrFQk6Vi6Bl3jcC0JBdD1umrB1v6Y+bN
         pPpx/vDrj1byCZeyOVBgACNgGTCvxo9njkWMrHrIAepkxyCTQgifHi69Ooim4HpGCFFl
         c8FiInebySYDehUX1+x30auTvLTCRuKP791dL+6JfXSQjNMiDxZ3Yuz3R+xmV5AD+byL
         mTMRknYGnbUa9ctw0aZ0wvBjmP/ggKlc0NJFM01zJ8KNxW610m5dPnwhFWKybIb1dPuy
         DQm9uR75Ueo4JoRmJ1uqX0dX1nq2a0IlsveQpfOP8TlHWjG1WIt55znmH6ShpWX3eZAi
         7DJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440798; x=1798045598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqOwjoMygLWTuguLPTF3YgWzrcNHWZz3noJnmCYUERc=;
        b=mhLV0JRO4FS5vT3MGZbzcdFvAPalcHGlOvAH0mbHqiETI4c/4vku5Cpfm0EyQQVdkZ
         ybhrQrliXvulTgq4NssJfIcCFT1ePpW+44AsoO0VTzi7zWP5PcPuL9XMVXPesUnq/d5X
         XNM5ip4/ZCqGMZ8v4iulo89vikuPuSjL0O4gxrkIKGBWgHgAxqHAFlC55jMnIeuP8Nfz
         43ASgN7+8aREhLXrG1Yq1H34HXRIL766JJ4LzQPSrNzEteo7MVrPA1O3zSizGw1sRYrh
         DCwzH50PmZnLGlAUQdKQLgCEeEtI+UdwOMkBhIU6LS+C28fOzXZpcg9VJpc/aB6f5enx
         Lv9A==
X-Gm-Message-State: AB4q+uEFlAMb3QeN3gJaHXFVfs53GlZTVM9k4uizWuBCtTQRMgkXh6ci
	fQrYs6OlcfTCAEm/e0Jo54AMdqMUsi8aXqtAg+XKy3dWa74s4hIn7JxDbjMMQqA8JWWX3Br2S0s
	HnyslYyg=
X-Gm-Gg: AZFdTZeD7orLaVUScAOL7AllzG2s/MAjBGGRzvyBxMhj7RhxuR/Ed4ChNLuJyIyXvEq
	vS5zOEayPV2/t/5Z8Sm5D1DwrZKzOvHaTzWkOOQSbQMzl3Xj4B96UPeDB4uHU/6DrAbJL7AS/8X
	qzyfjpVTot4YEQXlf4leYDkdWB8ytT+lwIVvigaaHi8C91nhIztXz8pVskRjMOps7vw8AObxfbf
	9a3MHsaWtni7+01WQ2h66RQMZEWKDRcAyTjiE2z0lNdQ0UN9P9VfgJyoSDajrJdSJLvot/2J0gA
	M/5smx7kSsoxDO3j1gnKehOSMtHDdvaVY/mErYFJlPgOA/xUt8w0gZIw1pvjbcBh6pj/GPeZQGO
	+96TT1zWIIrNGuOuImGn3ZOpFdOTRNqeHQ7QxdvmX74+p9OePJZYVk9xSdoLVIViEAa1YOOCcBl
	VBXvv6TnoalujSGjrlQ1YvPkQLeo2gWIhzYRA07xjDg5VFxOJ/LewyobRw4K+odtsmMF9QfU1LB
	Yn0P7v+O3dtzt8HH6k7HNHSNCXpGL0m6gIGHi9KaYSuYArBkb0ZxPAfRp/NcAylV4qJrsBdYVZX
	nOIkUGugkuMi9WpUHBT1Bhtv38GVewcW+Shz9Pfr+CC6ly9XS7HAKtktIVfWFMbcy6XRQsoitNB
	uNNYwbE+Q3j/PP2Y5aJk5gynRfU8teOw=
X-Received: by 2002:a05:622a:650:b0:560:3107:4186 with SMTP id d75a77b69052e-5603fd21edfmr47772941cf.2.1797440797701;
        Wed, 16 Dec 2026 09:06:37 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ed9sm23433131cf.4.2026.12.16.09.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:06:37 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Cc: bruce.ashfield@gmail.com,
	khilman@baylibre.com
Subject: [OE-core][PATCH 1/2] linux-yocto-tiny/6.18: add qemuriscv64 support
Date: Wed, 16 Dec 2026 12:06:34 -0500
Message-ID: <20261216170635.3833332-1-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 17:06:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253110
Content-Type: text/plain; charset="utf-8"

The yocto-kernel-cache now has a tiny ktype for qemuriscv64, so allow
linux-yocto-tiny to be built for it. poky-tiny can then build images
for qemuriscv64; until now no kernel provider was compatible with it.

This change depends on the yocto-kernel-cache changes in [1].

[1]: https://lists.yoctoproject.org/g/linux-yocto/topic/122793888

Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb b/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
index 7decc61bf9..a6a4e31f9a 100644
--- a/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
@@ -26,7 +26,7 @@ PV = "${LINUX_VERSION}+git"
 SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;branch=${KBRANCH};name=machine;protocol=https \
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-6.18;destsuffix=${KMETA};protocol=https"
 
-COMPATIBLE_MACHINE = "^(qemux86|qemux86-64|qemuarm64|qemuarm|qemuarmv5)$"
+COMPATIBLE_MACHINE = "^(qemux86|qemux86-64|qemuarm64|qemuarm|qemuarmv5|qemuriscv64)$"
 
 # Functionality flags
 KERNEL_FEATURES:append:qemuall = " cfg/virtio.scc cfg/fs/ext4.scc"
-- 
2.56.1

