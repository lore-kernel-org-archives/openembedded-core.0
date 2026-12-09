Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8308.1796855565327180360
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=I9EibAP2;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so11548265e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855564; x=1797460364; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kk8vrpFXiNkOT7xuTFKJTDysi0+eNmS2HvxZDrYkFd0=;
        b=I9EibAP2LoqawIMG7eTZg6LFCzPQB7xuywnaCTZe9fN+yiUkfHRIaqbve1OhiDXjY8
         a/gUy2imJ/hxXT6eS7/mS6KAMV8WhYnO7SUL1tcJaqFw6+LTcDAByF+37Two34AgL8jm
         lUA44Fz+Eh4L9/2mf22mrtZqIfUheVcP5CyETl4fBUcFNyfKR1T5bta5A3r8RnvRTflN
         UihazrXUulGHWhAOUvos6IGhWK8YkQjwg/AdPLtCEgyNuO7OWZgCGID6uWfNxzr027ig
         DaiiWaz87+/cB8zX2nKRB45C3JClFBt6Ws8Nk5sC94RKljWTvl5XYvC2Tc1Vsu+0ooO9
         TWkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855564; x=1797460364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kk8vrpFXiNkOT7xuTFKJTDysi0+eNmS2HvxZDrYkFd0=;
        b=kgk9Sv+XAs59qqt0cLxF5DunMxRYP2tzhjNgiXtAKFXnnLIFw7OVEHW8lhoji0pCNw
         uW1+VcMU017NyNTEH7B9JRNGiKCICtqyY67EXl8sBCncKuQyIzBfwfoqmEIX6IDog++d
         NLJcYojXyV1FRi8Lpc0Di/Bn3aHMcUkGXH/+LIqjraSjzZQZdNUTdeWPseehUnGLTvYE
         nxO3yPnS4fdzz8dMNFC2aE5XZ1dJ8WenTCDnIXlxtZFiKf1HJRtEBA1WUNAysTiH1G5q
         wG3yh+yNSvsLgKqooJO937/9Tm2ggVJMBVT0hN/uksTZLK7J1kdTht5PSPJmEZEfA2e/
         eihg==
X-Gm-Message-State: APuU4Z/W9DCKePRec3t7PmOc9ABo5RaSURawsM05WSwB7KXCWX1AMON/
	yI2qH9+ORd3x/C/TS4ccaf7WPBAEufxc53AmP5EebRM+zx3wIHoDmmxM8VPuGXtp0ja0k7CsweD
	EGaD9m1k=
X-Gm-Gg: AZFdTZekZevlc4lZRbr535u/Db/byKdGqjPZA3K6TVSXCpDrnF7eJgMXlDuHu7d1TQ7
	W6L9VeVwyKXU+MZNHHGHzl1EIqcCOWt34/QvwWCWzXU1oPDaMIdzlMZiRO055Z2K29o3rqpGQ5T
	MF2ilKFn4sED9S7XzFt9UVI9wGD70FKsdbPphpuDv/5vYBrzT3eCbw3pFseG/OD2cCn/VljdNXP
	cnPfSevJwk01wqDXNETuk8CHy+w7SBRMcuOXTKd4qWKfSNjN1IrWujfQONBC5iICb5aiyiDzP1R
	6oFZqWY6anXBVoQsD92cdEqKWrjQaOdnm/uOiMEM5FypXd5zh99dYhVGQRRiaWGt9iaWU7bNjHD
	n23hnFZO7tKPWnTElb9tYyWqbuLZotPgNapXZZjV6bhwBbWe4krSGv7DvXZTFjr02kYRPpm44fk
	47MHpMNBYA3hEaUzPmJUb/PtVWHsSgTVQizQCLcML19PFo424kxox4EwAFUoZWryDEXGI8sQQ6r
	Zx/XIgYFDxcz8Ukk5OyXeTFva/0LVVc7kqfZnhJRYn7M1ZPL+MR1Igx0AT0Cl8Fph2ar3oFh70y
	ECs5beTvQ/vIsKhpGUgXDZZQAz1wbEnevjJEixgi70m0ryLGBZWs+GhpRce1zYQuFJzUPlVmsTR
	e+IO1yYtJbl28JbMmk4JWg9tleqT7
X-Received: by 2002:a05:600c:5246:b0:4bc:ec0:db49 with SMTP id 5b1f17b1804b1-4bc0ed0cc48mr77064235e9.10.1796855563798;
        Wed, 09 Dec 2026 14:32:43 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.43
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:43 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 12/76] graphene: set status for CVE-2026-17025
Date: Wed,  9 Dec 2026 23:31:13 +0100
Message-ID: <b64af4aecfeb5b542c731492cd1fa3b54d8500a8.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252418
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

CVE description says "The Graphene theme for WordPress ...".

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-graphics/graphene/graphene_1.10.8.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-graphics/graphene/graphene_1.10.8.bb b/meta/recipes-graphics/graphene/graphene_1.10.8.bb
index 0d526d3d76f..2878a7ddc90 100644
--- a/meta/recipes-graphics/graphene/graphene_1.10.8.bb
+++ b/meta/recipes-graphics/graphene/graphene_1.10.8.bb
@@ -29,3 +29,4 @@ BBCLASSEXTEND = "native nativesdk"
 
 CVE_STATUS[CVE-2024-1984] = "cpe-incorrect: issue in a WordPress theme"
 CVE_STATUS[CVE-2026-81281] = "cpe-incorrect: issue in a WordPress theme"
+CVE_STATUS[CVE-2026-17025] = "cpe-incorrect: issue in a WordPress theme"
