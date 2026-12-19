Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19390.1797702974097453873
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=nl7GZgWZ;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd81927addso23563645e9.2
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702973; x=1798307773; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QtHk7ZhYujbs+Tc2xjJPou74cMr96pFJQrazfSfkYos=;
        b=nl7GZgWZVZz4UhQsCodz4vxHbTKXVPKPUGUdEPY4nh9bLH1OO0bQsVXbIEPiC/WnYB
         7R4YOGmo6yQ0E8l8oUyMe+QzPNyTYv6ODUZoVp97/PC/PGjXRZ+Jq3v05rWM6yM/6OY8
         9GEHZBqyWe6+aGhGl1zeJNhyvjwvxJgndb52J8FxCvxq3mCVyfNyphv6LlT9FOzyQBHO
         Bt6DtieChSa3Yhx9DfPGcMYk5QZ2Wms+LHzCfefjHWV+qGdKh8cmfKkxhJvOHl5vW5YH
         rZytED4YFFjnL1WarV6TzZCuH+10BjQsrFHEvq5oQlPJLNmI39akh8gX6BwJn5YQ+HX7
         VW+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702973; x=1798307773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QtHk7ZhYujbs+Tc2xjJPou74cMr96pFJQrazfSfkYos=;
        b=w+Y6h+YTrinkVHYPVeb3KzaKgWn1RF5Bq3Kpp4M/gKXdFhlHPhMAtaHIy+07Q6PPiK
         Ywye4M/+As/TJSOsFwfsz5AmwIZbv+ZGbe0sYDq6u3hpGIv7yqE9gbuBXmSkQ7HUXBie
         pf4xmwQGjY1RF3nZhGyxy8Gl2U0H+avWuvnq5EmvvYjGwFwT1xlIMsSXmYDI1gOaEEmD
         ZzlWjUC1x2CLEWt8SGyF8kWNRHA75kqsYy5YYWMpNAYnvkX600m+u2r/JFbJgd6bAS+q
         HlO00n7EeXbHc4cK/IVIt9GZ9MmmAbg04+N3Zsg5sbC0ONRsj2/m/rxXCNnvRID1by1V
         JF3A==
X-Gm-Message-State: AB4q+uE5s4C2yhhr9kUh469TuzZCr3lv6PmU2nFI7WIWgzGKQecGaMgT
	ei0aAOR5FEaowirmkRyHB2DtGiqzhwLRVcQvKBnY3wOFEZlDQ4AksvgD4pafYAQVkwnC5FAKHPf
	i+nq3gfI=
X-Gm-Gg: AZFdTZfuhxW51NfVjZEFa0HwWS28Reo1xiseAPeCfqzrE2CILUSo6XS/nMGon8Bfctn
	q3n0qM+3jEko1YnMKA4UG1NeWNW0XNgJwhSxjWkQ0V8Ceel23NaZcbb58Ibh68T5QV3ExbA79SG
	ircO2hYPfcW8sy828Uf3E6jdkdtKHdkSAc94vaNPNw7V1JHUMzpl2WyTHwr8zyiHMMbt6xvLU9c
	GVUI3GaW9O/6ZQYByCVaiNEwq16cB8QNkhqNNguxTRMx0VvGompT4aB6OPyR/6oDHrVfdv8ZJhY
	nN9Q0HWRjWATUxVquSL1QdhZPRNChImV4d0SNRX2kOKwlJb4V0kKS7PPbjLZXSOPGDtyx7J/2AO
	1G9jFQt0U2EHoKqxa0wr5Qja3Za30AK2bItct3l32Z9Gh65nlsHte1aXzaS568AfGKNSADycarR
	ee1Qp140Cg6dsb4akhgfSb9jyhOfyH4FOueFQRQsBTaMQ27ZDZMM+CKyQVqOQPmNC3y3kfJb7wl
	rsBClqc9oS6uI534wicGBrBxC/guXSr+S/6TbnA5itAVOV0VnD2cjk8BFe5aNOWaXdco2+DxVYy
	8Y4j1SPJ8LHWbEEjohmiPnCirJ0Rl7ohB/NBeVqCSTQDVahxWiLULp/WRE8B6IWxJJUSfNDRU8s
	T39QgdVk1dDQxG+hcumv4blsvvGRG/x3CVHI9aeaETL5P9762fw==
X-Received: by 2002:a05:600c:6209:b0:4bd:980a:6aae with SMTP id 5b1f17b1804b1-4bdb2571a4amr41258705e9.28.1797702972559;
        Sat, 19 Dec 2026 09:56:12 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:12 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 11/25] gstreamer1.0: set status for CVE-2026-111183
Date: Sat, 19 Dec 2026 18:54:14 +0100
Message-ID: <d9692678dcdc4374ad8cfa8ac3be73567275b7f3.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253393
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Fixed release is mentioned in [1].
CVE data is still incorrect more than a month after release.

[1] https://gstreamer.freedesktop.org/security/sa-2026-0088.html

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
index 3a97ee009ec..0bff1e17ad8 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
@@ -74,5 +74,6 @@ CVE_PRODUCT = "gstreamer"
 CVE_STATUS[CVE-2026-5056] = "cpe-stable-backport: Fixed since 1.28.2"
 CVE_STATUS[CVE-2026-12891] = "cpe-stable-backport: Fixed since 1.28.5"
 CVE_STATUS[CVE-2026-12892] = "cpe-stable-backport: Fixed since 1.28.5"
+CVE_STATUS[CVE-2026-111183] = "cpe-stable-backport: Fixed since 1.28.8"
 
 PTEST_BUILD_HOST_FILES = ""
