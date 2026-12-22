Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63121.1797898954212969605
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=VwikMuKr;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso52295e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898953; x=1798503753; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iN4ohUwvHurdbn1TsqK8PyTKrkDpaYynVPQf4SAvo7s=;
        b=VwikMuKr45o0/CdOnKQ17gC71YT2joqv1gdGOgQTOGrOQ/G0wvL8wnOSvjRczm8pNT
         xveY0mNolET6iOVXdI8mTTATd1/3DyUyxv4dxl40oM8gy3oIezTj2WnFRfNChv/VYyp8
         ue+MI5pRxA2ATlGC5a28NvEKRZGbHVulQ6Y6jx28mxj/eaS4ha+dMlFu9GXC9JAYHLLG
         voe/vKeO76qYPdg9e4gfnx7I1Tyb/asqQ6nqKmsqEgR91WlScyjW1+3JsA7ZiPIitKDd
         waipTrO6DKn3358go4smtR21tIpDjzZO3efvzv/dbTCGIDvZP4Neie2IphKB90W1Fch6
         JFcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898953; x=1798503753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iN4ohUwvHurdbn1TsqK8PyTKrkDpaYynVPQf4SAvo7s=;
        b=icpc/iINIpmi/U94PO+q9+zC+Zxs/PF8/M0wp6ZPqX7ZqaVknXheEltJCtFwHkPaSW
         Sd8FDOlEjcKTnxrvZvpT0+zNWNlQIY4y97RCFG4WPp1psEEY3zevc0RKCfzlzNLq1jJC
         HwLw6f60S7vhvtRN4wVPDXcXvT0Wqz6cf+RYnttGSvM+lMSMZSJrzT9JmQeS/XbchTga
         oW/acAPB+WyR1ow9JyEvWVPMPm++f7RCahDJtGidQBNJ+B1THHBuAapfBjo0Hhgxc2nJ
         LDHzBNWG9HtDtnGovSkNv59Y2hH77o1WWOdzklvyxl8Tgsw4yFiLcRmdYXw/P/ttQUX5
         FxgA==
X-Gm-Message-State: AB4q+uHSjupZLPptE8TFOzodeUOB/69pquApmH8T1CGxr0fEZKVPDcip
	sIcq0yN25mY0MGEQKNpt0ZpiPxTyMmZNYKr/SdfiILgFL1pAgPDffsdyfavx+A9csvXYwryPLKB
	kbQsq2PM=
X-Gm-Gg: AZFdTZcLQ/e0QVh1avmfPLdg24CpXd6lm9OTbFCHMJcAJEcg82z5uiKLEvO6VOYK+/R
	ePOAoxAUGo2KwxBRnFPriS7kbT9S72OIzJ313Pe1/FFVqCz4d3dFbI4Rwy+RdX/uf9vljsK6aIX
	L5juDYVzufoj5GehzYsPZRYF9ubQRRKsFfUbJ1eNspts2H4RLX3UapWW6VQDJ7/hOcoZ1bclh4u
	MPvgh1TVMdJWzwWP67k6ZjcdW/mUTp1ukZVN8EH0l6LhtGGf9Xs6UAJlU1TXx6yoPHHy5zfy+26
	8XEMwTAI6UFZl4mp/NlDXoFinsEcqZ2dLkNTpuWX0ZJTl+tH5L6lbu70brS49v+9HdFMwW3+Izr
	HjMhocNLmaPl5mopErD/l1wHuP4xVHFBeJ77xpu05O1Y1qXXND1/EZRBw3pFwiFkqygEEB67pe4
	XGmQ5ILISPSyNTuSu49BflTFCyTBQDBD1oO6qW4uD23L8xhu67fJaPlVtTBRhMYmj7DJPhRyWIL
	HYbJJ/g0bxWceim4ceyo6Yfba69RFCvMqFkAIbbRMpReclagBJkNHxDXMHEQxcFcny+5nfaodsL
	uQh++7fVHoXHm+kdiiz9m5f3xbh0Ki/WTjH1TiKx1Z89uD7t212lVlMeIblPscKhBIuNXLJD3Mp
	eVy1hoxH+csM3hGerVD91C2/7/sRhvFFr7/diE06oPU7e/Kg7uw==
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr4188145e9.14.1797898952749;
        Mon, 21 Dec 2026 16:22:32 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.32
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:32 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 13/34] apr-util: upgrade 1.6.5 -> 1.6.6
Date: Tue, 22 Dec 2026 01:21:45 +0100
Message-ID: <a7cf9c789ca82f82129016abe716d10f91ec43c1.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253518
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

Release information: [1]

Changes with APR-util 1.6.6

  *) Fix crypto/apr_passwd.c compilation errors on older systems. PR 70283.

  *) Fix crashes in apr_crypto_get_block_key_types() with default cmake builds on
     Windows. PR 70260.

core-image-ptest-apr-util: 19 passed, 0 skipped, 0 failed, before and after.

[1] https://github.com/apache/apr-util/blob/1.6.x/CHANGES

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: upstream commit 6ad3c5c3102cc7b5877fefdc4b0b5f825ce77c75]
---
 .../apr/{apr-util_1.6.5.bb => apr-util_1.6.6.bb}                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/apr/{apr-util_1.6.5.bb => apr-util_1.6.6.bb} (97%)

diff --git a/meta/recipes-support/apr/apr-util_1.6.5.bb b/meta/recipes-support/apr/apr-util_1.6.6.bb
similarity index 97%
rename from meta/recipes-support/apr/apr-util_1.6.5.bb
rename to meta/recipes-support/apr/apr-util_1.6.6.bb
index ba1e3359ff5..ebefffcd0de 100644
--- a/meta/recipes-support/apr/apr-util_1.6.5.bb
+++ b/meta/recipes-support/apr/apr-util_1.6.6.bb
@@ -14,7 +14,7 @@ SRC_URI = "${APACHE_MIRROR}/apr/${BPN}-${PV}.tar.gz \
            file://run-ptest \
            "
 
-SRC_URI[sha256sum] = "f43a1c8c79eef497a022ec6c99dddbdf57e42001da6ccbfae259631ed5aa2805"
+SRC_URI[sha256sum] = "acd5f38440eda830e40c4fe35c2a6b8119493cfdba9c9d73d985c317beb4e4f8"
 
 EXTRA_OECONF = "--with-apr=${STAGING_BINDIR_CROSS}/apr-1-config \
 		--without-odbc \
