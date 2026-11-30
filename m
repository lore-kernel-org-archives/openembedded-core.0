Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34830.1796052437208882459
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:27:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=hs0hrAsL;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so109365785e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 07:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052435; x=1796657235; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wJ7SALwaSliBuVP02VQdUUfh1Ak+uQDk8342URFVl7A=;
        b=hs0hrAsLngU89J+N3x4pUjGnhZDT5r8chPewH0uOR9Sq0zxRrnoSM6VKzhrERwQQCO
         r8tOiymgYuQdC3rE9qGR9AYe472qey4yBug8+IctuuU+iNynn7T/zSzOWn61jb8FxHJ6
         5lwwXLgS0KH8Ez1WvXGnZGjeeyzGPNX5Ozatg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052435; x=1796657235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wJ7SALwaSliBuVP02VQdUUfh1Ak+uQDk8342URFVl7A=;
        b=QQsYo0RtyQ/GhOZnlU0L1JHEG8yeFqs7N8z7vFC/UUf1E2EP+ivNWGYgVc1vtzdH/I
         foc09DUQuhZymURsi8gPAKtBx3nKFEnr9G3zui0C17kRsnonE63hCtwmRKf1MKIwMj73
         57+VY8m1Jf//hCPVOCrN2MlTnjneAmoFlT6mwNFIDT2ZMfiBElFDG0nBc3t7OGjzSyOR
         BkUO7kUyWO4Xf93JXG5TqUCFUV05IUdIj0MlwOzXXbm2KJUUMSKrzA/ei74iqG+eGvu+
         8+fDU4tFj84N5xExbTuU1GdgFGCdOvClpGsecYsNR+qEGHsKbgQVz1+8cJY/njiCZ+AE
         fEKA==
X-Gm-Message-State: APuU4Z/0CPEUW7cy/w+fHtRuR7ro4bADdwz9puh60N8WZV9EotC7zOcm
	NKo8G/1WXJMtOM8pD5e6XNrU8Z/QKWvXaDMt824CQpQKiTH01MkA5HcWIbwqhPJ6AnQT9cuMC8i
	rgJSR7lU=
X-Gm-Gg: AZFdTZf0vRg9HJo8D0yRUHPaJjv74njeUndcQSbele5S/vcWUouU/N6BM/TX8jdM4BL
	9lc8cjscN43eMfEs4I2xHrdCbM9hBACJkn+trD6siQj6Bvc+OoZV28ScemCLiRDFeFifP/ytlnm
	iSCKV5sLM+1T3Tl5MFyzhYUrjAJx6JjRx8MJvoxDHblXsy57k2HxxwNMrSmqKbU8nQtvN4efsIh
	tmg4/E9/p7p+Xl0l24Xwne/6eGCY2LLJOgw3kAZe2U/E9IhNCO5gqpLG1q2rfJPwGhwMwh3o3/O
	PZnsph72gpmVxrmFbIBdHkjIuVXoVt6o715UDDz/riTZE17ewwDPvkehNG6y/lxRKbGyqeD0H1x
	WnJOLdMneafJuRV/S86mBNhS/UIzlWTjTBvmKuVg9E1eoV0/uSSt5ekGdJMBFDdBArKxIlzxbmB
	+Oz2UmlHkJIrHRqHqhVOweDO00fctBO25pwxsvAHT8+yCYVbaXc5D4d0vJCwoEixGAOC33uq31o
	JjTKsvYm871tJLAG4YgHAuqrMQfP8fOYepLN0RWt2IYSqc6x5stnAx5/P1inL8x2U/jD9JqFw1x
	rEHYm9nXbOB1nA5p9ZdLAZkIhpiRCIGGD8Z9MDArOZH0+MMlYmTle+7yrdOeeALulnlm59t1pe7
	uRFs=
X-Received: by 2002:a05:600c:c173:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bb88800134mr660295785e9.11.1796052435392;
        Mon, 30 Nov 2026 07:27:15 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1704014155e9.4.2026.11.30.07.27.14
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:27:14 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 08/16] configfragments: Switch to use layerdata
Date: Mon, 30 Nov 2026 15:26:56 +0000
Message-ID: <20261130152704.3471590-8-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
References: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 15:27:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251617
Content-Type: text/plain; charset="utf-8"

Update the config fragment code to use the new layerdata structure after
the bitbake layer changes.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/lib/bbconfigbuild/configfragments.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta/lib/bbconfigbuild/configfragments.py b/meta/lib/bbconfigbuild/configfragments.py
index ccc1d8b6106..46fe3588d64 100644
--- a/meta/lib/bbconfigbuild/configfragments.py
+++ b/meta/lib/bbconfigbuild/configfragments.py
@@ -37,9 +37,10 @@ class ConfigFragmentsPlugin(LayerPlugin):
 
     def discover_fragments(self):
         fragments_path_prefix = self.tinfoil.config_data.getVar('OE_FRAGMENTS_PREFIX')
+        layerdata = self.tinfoil.config_data.getVar("layerdata", expand=False)
         allfragments = {}
-        for layername in self.bbfile_collections:
-             layerdir = self.bbfile_collections[layername]
+        for layername in layerdata:
+             layerdir = layerdata[layername].path
              fragments = []
              for topdir, dirs, files in os.walk(os.path.join(layerdir, fragments_path_prefix)):
                  fragmentdir = os.path.relpath(topdir, os.path.join(layerdir, fragments_path_prefix))
