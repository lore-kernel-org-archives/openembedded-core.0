Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8670.1796983469958446465
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:04:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=d0UsUO0s;
 spf=pass (domain: gmail.com, ip: 209.85.221.54, mailfrom: martin.jansa@gmail.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so550987f8f.0
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 02:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796983468; x=1797588268; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5Gk3B2TlDfcTNAuJNTaWJc1q3hgrRQLzm/Jgey6ROU=;
        b=d0UsUO0sDZXRcscAEVMEd//CQxthZp1Zg2gE9KSu3VC2S/NoGIuHPLWK+xqrxE2zVF
         Ve+4FpFyd1riHxBZCJFvlbdLxiTjJFw9Z3ri3TrCorkfk5o/tXjRBq4pcWbkTvvrIasi
         guQt/0i1QtZPJKNc/lApBgOETRQa/uVyJ783GMUMq0WIBSQIdMC4Cey7GCY53UHDapg/
         SAw/N2gDySfh09tbosnWXOGX2EBRTvE/VFqll4h3nQFXZ30gNFgB8ef+zUOFT2ccMlFw
         Y645B2wYbD53dAiNcz0U4WZyfYVhg44e9DXKIpgcJc5SbEFaWd0d9SkQS6c33j0rwdtz
         NVfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983468; x=1797588268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5Gk3B2TlDfcTNAuJNTaWJc1q3hgrRQLzm/Jgey6ROU=;
        b=cgGfip8h7bLs16zfOmB7XREZ+OYByD0h/C3cqDMIz9aLaaqQu2zxt7DQIjb1S/T4Zo
         mCMbzHV1rR69hGqWDi0Xh9/J96GqEWVRxkJAPeuZV84+Qxb13+MuMfLOrV4GrCLJbWb7
         ySIFrw52key0Y7DCMPK7WzQMF6K0q+YubrBD1i0aAweo6QxyZ9flaxeQ2fV1X5J1X6PY
         eUOqMXuT7AN4SWiNBwdWwhnCRKTay/7xJb6gCWC7Z4ZEBbZ/UyEoW83uvA2nvgzVqEUY
         yXBMt4z092N6kQokKglSsNRglT+csfFWnciFIQH8f+aIqpW1xTK4sT9FDceOzr0joIIX
         PUDQ==
X-Gm-Message-State: APuU4Z83hWdvUTEvhOOhrowOmdaphqbPcdnGZC/MyvSW2pj25FnbV35P
	8FRy0A7D9NAC/QExRq/xw8bjYPdosVhafZpf1cbImCtvZpO4BePzba/h5T7Hhmsu
X-Gm-Gg: AZFdTZfM2VTsZDJTU07Ub/KiHC+T5rKlKqAXTRftOdBRqFuv83X2OphNWqnNHMKQ240
	MLK80DW21YQPhj/vvqnZf7miJtbtaS4OvujIlU4/0hkjbbw5VlKK95XhhCPuL7ytsWfWvHI1wYi
	K8yvq0MtkOuXg2ZWCLfSuT1QLqLKWGCMXGYPvyfpPqWhXfx3qGNG2qw5GL0isB9uP++ITUl2t6T
	fB7zZ7nWYKPCCe74JjkutbJ2NhE3r75s0pQ2j9g7fceLlF8lyNZ4KZ4IZCPuj0071kAY3Z8ql76
	H/CN8dZqWH/OZRORHTgyawd05QlDkvmxz/ihwFBJdZqJ3Dp63WzYIddAV7GvaGEnlVSLo56DLTM
	17N7vo8lZXc3KAsKbnQ58P3XLxLtQOczKMFa6zXahqB7TFQRexCfIFq8C2m+WqYHAjJpZ1RIC60
	qP8vOgpISHZ3TRXAqqts49cEqBSXTCrG07F9RGiDhE4pQGJdZDq0Ph51Q/9WbpTUC6LBz1uGaIP
	6eYCmf6GxSGNJqtqLuWxksJMcnUEoHKKNmgId6btB93Xj+78ukPpU2r5E5AbNJQlLaWbz/mBaTD
	n61WS8yvCk3Wj0MB/Z1w7OI9v5MKx6MQvUoTgIcUojxJ17youRK4E+Z/eNhsYXyu2VnIq7EIBNO
	dbS9LQZNw6w==
X-Received: by 2002:a05:600c:8b0e:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc2bf9eeb5mr18753615e9.4.1796983467960;
        Fri, 11 Dec 2026 02:04:27 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm30529785e9.1.2026.12.11.02.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:04:27 -0800 (PST)
From: martin.jansa@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Martin Jansa <martin.jansa@gmail.com>
Subject: [PATCH] base.bbclass: add ssh to RECIPE_HOSTTOOLS for git:// with protocol=ssh
Date: Fri, 11 Dec 2026 11:04:21 +0100
Message-ID: <20261211100421.379755-1-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:04:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252610
Content-Type: text/plain; charset="utf-8"

From: Martin Jansa <martin.jansa@gmail.com>

Otherwise do_fetch fails with such SRC_URI fails with:
error: cannot run ssh: No such file or directory
fatal: unable to fork

after ssh was removed from global HOSTTOOLS_NONFATAL in:
https://git.openembedded.org/openembedded-core/commit/?id=4b4fc6d149e030f8d2d60f6a4e44a44d56cb8082

Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
---
 meta/classes-global/base.bbclass | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/classes-global/base.bbclass b/meta/classes-global/base.bbclass
index b9a3c9146f5..4d0e5c0ad43 100644
--- a/meta/classes-global/base.bbclass
+++ b/meta/classes-global/base.bbclass
@@ -664,6 +664,8 @@ python () {
         # Git packages should DEPEND on git-native
         elif uri.scheme in ("git", "gitsm"):
             d.appendVarFlag('do_fetch', 'depends', ' git-native:do_populate_sysroot')
+            if uri.params.get("protocol") == "ssh":
+                d.appendVar("RECIPE_HOSTTOOLS", ' ssh')
 
         # Mercurial packages should DEPEND on mercurial-native
         elif uri.scheme == "hg":
