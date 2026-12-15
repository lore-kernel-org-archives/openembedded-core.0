Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1533.1797378003997559930
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=KxS7rJq3;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1036331f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378002; x=1797982802; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=El/bb2GHr4Aw2k6am2FKg+V1OepBYaEFEa3esTL+kyI=;
        b=KxS7rJq3rZvWmjOn98RE31E4tn1vIHFgeVNA7K6KE7ZsogIAzAvKxqxi0hogZIo5X0
         ddRxwxV0CeHnneFpHwpKAC7tAvNW8NG23EQs14DeoP6LTkxKyLBMSBw5Rzm3LbwBW9EP
         oGp+CFspOlAqZFLmF37p1IuLS/zn7o0fipgLs3nZV1dfAT3fKX9tGM55ZcPn/ftFqGJs
         bzeZof/Y3Z1Lpbs2BhBXImMOkuPdH4Gd6/l3/zgeBI2Ox8WlVuoCKBVX3gx8ATLUCmdC
         z5hGrMpWziR1egZEw6LoGaOhsKHFIi/Iph1g1Z0+/s9ALyPfVP9Ko6VlzBRE5G8abpYw
         n1kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378002; x=1797982802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=El/bb2GHr4Aw2k6am2FKg+V1OepBYaEFEa3esTL+kyI=;
        b=NOIOt+ANVaVNxX23I16rP5b6Q9P41o/cOiC5aAEbMPpnwkbLHGV1cFv+tR2o0GG6NR
         uCqeeOjh7ag6UwyfBq/3MebvNpElxazbWTegJz9pmEwtMgPrvj03K+Ystso4FcriAb5/
         6PMqsgIASUGNDIqaAP9nJsNI4pdlxUd8jX59x35KwTT0ttT3c55iwsYfqFicp42BPG+u
         pnKf0fcR9qX2EASreLvvN2zJUq8vrRkiSPDrGMf+Rdou6cxDF6s7cKbZSo5/WiWy/nVx
         aiVLS4XXEymraPyWEDEYVkkqg5Kf87IOpWaS5bB0HUXVEXJur0ZH5dNj+qCS4DErOELW
         9bug==
X-Gm-Message-State: AB4q+uEpgEdSp7puZk9JJyDBnZgioc5X1+xKzfJSBBiGQMmdKqIPqYES
	g61lrJrYQo5Sx1VGCcdi/am6cpWL+hLjzXFHvedgr3CA4jrb4R7X2Hy9sLKYIdT4uV3iIzb1IAH
	4vXRNzoM=
X-Gm-Gg: AZFdTZfhjMdJNu6LSqoL8DlqXpGRVARKB68ihUc1vrCGoYJmcA0G68o39zB/uCIADRT
	FJyYGka7PKZixgEjvd52rgtD9HZqqqXUnh6gR0bBaTSlHpQKG21VLMZHCff6dG+aAiLLE2HBfKc
	fW2w8Vl8x27r9axS+o9N9v1TnUuEzSMHC6BbLjPpjbby8+nwLBVliHILdRABmoQGzVDh5yUzGUU
	9qGFiQfqSFMaHq1h7RQPHDOoGfejNIbDmYvXInuf0tQmxbn9OjhLfGMqF8B9lZv7pz7Jy9X3xij
	KePeqHr6YBXtb0lt6QcJ+s8f713eAeCXYxWNOPuWyJuzxt9FMX9sfnXypo9kf7PIUwCgXmJgoZO
	SzekeVtb73LbagarpCRJThDrzdk7dWV9qM2W2PCIinek8ll3hZ4myDAR0+2zH/5xgLmAd3kEAZK
	zmmH4Q3k4Xc5ArhgHg2IGDde8BcmgpHO/5r9VAsCTdYV7yW5VQMJUmUrS0aMSJeEPdULsj33TZL
	v/kP0f55dQlbGNrE19/R256xh9Sl0z3wzaWI9/RTTtepYAh0918puIFAtOBiN3dmbxoj3nx0K7X
	1cvIezhbp+sS+nFmrEsb/r/2pMW4tQXXWuI+Q6JMjtWRPQiEGnEImLKiCd0XKt1RbLJdJiiUF60
	zpgtmxwSycGz4AA92vg5JObYgsY6O+N75F4zs/A9ewvuFEY2iMg==
X-Received: by 2002:a05:600c:8b6b:b0:4bd:90cc:e18b with SMTP id 5b1f17b1804b1-4bd92d06f73mr14207685e9.10.1797378002602;
        Tue, 15 Dec 2026 15:40:02 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.02
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:02 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 50/78] wpa-supplicant: set status for CVE-2026-137307
Date: Wed, 16 Dec 2026 00:38:45 +0100
Message-ID: <adebcb4aaf132b6d67327db5a687f9760f789fea.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253007
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

The CVE description says:
wpa_supplicant 2.7 through 2.12 with the wolfSSL backend ...

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit fa3792dc065014b4e3600c23a6430443755b442d)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.11.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.11.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.11.bb
index 7d1f9ffc6d6..2b54a8a7a27 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.11.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.11.bb
@@ -40,6 +40,7 @@ PACKAGECONFIG[openssl] = ",,openssl"
 CVE_PRODUCT = "wpa_supplicant"
 
 CVE_STATUS[CVE-2024-5290] = "not-applicable-platform: this only affects Ubuntu and other platforms patching wpa-supplicant"
+CVE_STATUS[CVE-2026-137307] = "not-applicable-config: applicable only with wolfssl backend"
 
 EXTRA_OEMAKE = "'LIBDIR=${libdir}' 'INCDIR=${includedir}' 'BINDIR=${sbindir}'"
 
