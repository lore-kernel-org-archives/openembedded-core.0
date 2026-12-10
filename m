Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4394.1796933723445564461
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YXOm/vjB;
 spf=pass (domain: gmail.com, ip: 209.85.128.44, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so1874755e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933722; x=1797538522; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6TTQnzxjHaF8mQcKUqPezlZ48AwEjA48vjqUcehr5Zc=;
        b=YXOm/vjBUdbdDkLNgAJsYn8x4Oasbqc/bMP9N0UEuvFVvBqWLdXJHNCtKg9Yq9RpXV
         YlXEaKVhvSNvgpBRxyXob6P8FqLICY8IuJnnRm7Y3lO2AwYFtmDaXvH11GbD2qNvZeOX
         VuukF2yJoOu9TGZvzzfitq1dIitkXruXBw2M1oB8x6Yn69QLYSg8ZcBKRukxRHnKXFXv
         4XDnGWaeqSXuTxlXL/qHv1ddvxLEMJGJ4L6lnd7FPk2cJAICNhkViaOpvgrEjlfbMbVQ
         KLSSHug8PO7zVkc5raBiNmIG8OmP3DvVnvl9w6N8MOtJfeU/oVaICpnpReFDCxbOAK6n
         LeHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933722; x=1797538522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6TTQnzxjHaF8mQcKUqPezlZ48AwEjA48vjqUcehr5Zc=;
        b=U3kzYU9tjshTXGeAr0eFUKxFscz1Si92ueJ9MyB/PLGnGT0XNz5XdklNhne6jpQDd6
         QqI1hX6T0g3KJ28s/GHrRnqrsXa/S42fcT1ZHvmJGI5QXx+qaC7CFtV+Ok0W8Aujoeh0
         hH0BXXlz4MGuAh2LgQMueMTI0WsbPsB8wLAG0rsj+WPKGfPCzLjnp1qB9xpxc2syv/vO
         Cq6Oqpb8qyZ+ahLWSK8PbVvlgDYmEH84XX6E77mnUBWLGlfwwIr+nCiULI3QjPb68I5F
         RhtBKVnzHA+yScxq8Q2S5DRUAUBDkEw70KJCAjf2a9hfx9IvKlo5hQ4Fntwyi/PG+4qv
         k89w==
X-Gm-Message-State: APuU4Z9otFOlUA9RmaiDa4NfZskISuMcb30pfQuzMAeJV9ybaw7PkDlv
	VSR/H+FyWXS2Scsm/NvAmvTPhW7f1Xs2lZYjdWa1J2n29BTSY7gvjWI6JK+O2Q==
X-Gm-Gg: AZFdTZeF61gyGwkKIXb+Eex1GHnmnJBXuC6AfQyrjwdvHSKkB6LMmdtZa13UN6psyzE
	6zX5xXqA/9iTl6v4Ljmljf/gZWA1/NxsrIZiq+1Z8wfAG72YjxK/DuJs5UMpkalCq8751VYdfe4
	ZvZCiyUCqeu9FKMKhkYeuZjaYXiVrTy5k9c48LQoW5cum3xBJH3t2h0am1Qk536Mr62ID4WWJBc
	OS+6PyGRdZfkiPNzJ7zeRsN+5fiE+3nvRd9t5wgT1Wj6jfRAPgtsqPgqKb962OVGWay+TEiNVkP
	+mfAMEWjOamTCeTXx3+BZlXW48me0tjC6KadO0gi5B5vjIZQLMaTrrtVvqK2y5y+ITlviTx2bZo
	wRr+prromCbtm9tq3nkhptP40LCsS/KmbuPKAoCiODfOu9y0QWEmGf8WaY3BcXEDy+KhL5086ju
	ZFR5KvxJI+2IxXcUpnw1GPod3zGMTtCr/JIk/oy+ZfV1DxUby9E0xLk38uomTvgJaSXVdrPvpig
	LnfzSrZSFq39HsQCPytAV2MZX/f1Oy00q7WcuDVIz5SuE5PEOsrS+kyAT5oO6e+GxohPS/4Abx2
	MAKZomHHqrA1N2CBjSQ52+Ls5cjRDIJ2BqKNGUBFfctjU/g/+aJ8vasAkBiGnjeR8Q==
X-Received: by 2002:a05:600c:310d:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bc27a2f2dfmr8252705e9.21.1796933721859;
        Thu, 10 Dec 2026 12:15:21 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:21 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 03/25] libseccomp: upgrade 2.6.1 -> 2.6.2
Date: Thu, 10 Dec 2026 21:14:53 +0100
Message-ID: <20261210201515.809939-3-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252561
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 .../libseccomp/{libseccomp_2.6.1.bb => libseccomp_2.6.2.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libseccomp/{libseccomp_2.6.1.bb => libseccomp_2.6.2.bb} (97%)

diff --git a/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb b/meta/recipes-support/libseccomp/libseccomp_2.6.2.bb
similarity index 97%
rename from meta/recipes-support/libseccomp/libseccomp_2.6.1.bb
rename to meta/recipes-support/libseccomp/libseccomp_2.6.2.bb
index 5db0381ae99..c1758b96f9a 100644
--- a/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb
+++ b/meta/recipes-support/libseccomp/libseccomp_2.6.2.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=7c13b3376cea0ce68d2d2da0a1b3a72c"
 
 DEPENDS += "gperf-native"
 
-SRCREV = "a81cc2de8ee7a33633defc88bb8a2d986b421613"
+SRCREV = "72d90906ebcc6a2706868d58404e10a3086ed142"
 
 SRC_URI = "git://github.com/seccomp/libseccomp.git;branch=release-2.6;protocol=https;tag=v${PV} \
            file://run-ptest \
-- 
2.47.3

