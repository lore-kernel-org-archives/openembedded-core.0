Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1549.1797378014916870946
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=JAHyBlPj;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e3b22e971so837134f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378013; x=1797982813; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aeBF3EKMMDeuuEEk5KwKRsdB7d8sxhzd7VnEP4gDUcY=;
        b=JAHyBlPjFin0Pl6f90UxFq43Jmr0HT+3Fc/dPx+9C7u6W9+S9GX1O1PU/LRnKeb7Ar
         JDtdnUmwD1XIFTRiU3XvZUKJXVTAnjsymYPQOIqkTmIyoJMwwJi9Cm79J49p3eFBU7kd
         KZLyp36zkcjyFCVktyc+33wK/iOS14FNV27qzgsB1rLMxAMZ2hS0u3vAKDKwKGcT3v2+
         y975U/csVzn/Q7dgQKVVcmqND50f/U0k45cbwJdvYBevJtYZ7kuz9TWXnkR30w0aCWIL
         UXba5A3MGzcoeN0Ex+TSc0vXk9WDErX8aXibh+WNqOdg/cR48w5WzOfLOhHrDwWFu0+S
         EQhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378013; x=1797982813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aeBF3EKMMDeuuEEk5KwKRsdB7d8sxhzd7VnEP4gDUcY=;
        b=FoO0Tpr8N3hDfbSfnLTwzWxplauPOSdbI3YZ6pXEdmNoAvcd0Ygi/uptE+ukgUsIBn
         USi52NXWIGqPKBGWxoUSUDr131qGXRi0eDDUfG4OCMJ6wB6py7eZvFBWVFt3CN2qmeEr
         +RoYjYeY7E+vyTxmhSUr81lIVGJ0y+7QQNvbUMiwgzLOBOIXt/2llrPx5YqSH+0zxlbs
         yWG+YS7yy9xLoM4R3BGorf5kqJgQWHcDVyuyBGDPI5Q8sXjKWsJ7/YRry8nbo5e5Y7WM
         B27wNHoiIO1vWuqTxxKfXU3APWRQJeVAQ1a2o2oXLCRYOPfnFZHMIucLBlBS/vypN17X
         /1oQ==
X-Gm-Message-State: AB4q+uGlzj1QZF2vbWwdj8mzjh/CN4xYXqor4CqwoP3FqMFZ2v0uoQve
	Zs7DnYpADw63YYBxHD8Q3zTe0U3r392JqTgpwTULZOLtexidqnnA2figA5b6H6IV9gUtV58Jz1N
	jOcgpK30=
X-Gm-Gg: AZFdTZcJZ9ugQaAFelFIIYIlO+a/T9AONGh0rIFZhXrBsyvDgw5hlP60DG+qKzfAugb
	iAJ23HUd2hyNbzMLFD+IGU7ipxjvr0rErk4Bzx8IJgwQjBKIJwOJQ5UW1mRXmQWpenkdHC0v98g
	HZH4UXKdSnYLEJanU+hmBQ9a8iiZtGSEXhWK3XqBud8C87wIxUQF31f4Jdf5RVQpnO1TtB88/6x
	VXPAv6L3YOAZir4wRi73x0ZuMpch99uopOKzAJLF32vD59fR8d69T5kBSUjwY91/33fZilRZpOz
	d77P4Q+kwOxq0ZJr0bTsai8Yllr7yrXN2vlb/AyXL9bRuo1crccT+ag1Ztl/ww4jfNstJLT/RaA
	9H4imD1BuOA9m87kE9lvOZpvnfYer54yBWAlbqcWSf2d2TXqZBH2gmCIovilGxi2lux/9zN+XLG
	e2ArZ670DbPPCcqC4IJHSvVR3YrcjauiupVnhedGRglgsntJqfIiYu3a3A5Mf6Wmt+bF0YFH6De
	Ui1jmcjjeTIV5Pbq/sBK04c0i0p7508t13ZnXQptYqOGrnSzQNNXeYU7pPJzNzQ4dWQWAzzTs1c
	eHi7KVVHwks44yIZgQCch8L3sJbwXzE9L1xAFReIAgjSLD2ycwokemtf0GkM0Wmg0TfzfoS43Cn
	uR9NEQCcIRkozwpHphvu2BUbHWVwe3YeGyk034pwZdx94Wo5bhA==
X-Received: by 2002:a05:6000:40cd:b0:48f:d7cd:a5ac with SMTP id ffacd0b85a97d-4ea57249ddamr1613730f8f.0.1797378013442;
        Tue, 15 Dec 2026 15:40:13 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:12 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 71/78] python3-sbom-cve-check: update to version 1.4.0
Date: Wed, 16 Dec 2026 00:39:06 +0100
Message-ID: <a679bb0f8872366b0a0a548dbaa7280870f8c9f5.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253028
Content-Type: text/plain; charset="utf-8"

From: Benjamin Robin (Schneider Electric) <benjamin.robin@bootlin.com>

For details on this new release, see:
https://github.com/bootlin/sbom-cve-check/releases/tag/v1.4.0

Signed-off-by: Benjamin Robin (Schneider Electric) <benjamin.robin@bootlin.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 959f011adb075841228b3b5becb2a7193155b259)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: Extracted from Benjamin's submission:
> This release introduces an OpenVEX export type and fixes various issues.
> Most importantly, it corrects the CVE assessment for the Linux kernel:
> previously, a large number of CVEs were incorrectly marked as fixed when
> they should have been marked as affected.
]
---
 ...-sbom-cve-check_1.3.5.bb => python3-sbom-cve-check_1.4.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/sbom-cve-check/{python3-sbom-cve-check_1.3.5.bb => python3-sbom-cve-check_1.4.0.bb} (82%)

diff --git a/meta/recipes-devtools/sbom-cve-check/python3-sbom-cve-check_1.3.5.bb b/meta/recipes-devtools/sbom-cve-check/python3-sbom-cve-check_1.4.0.bb
similarity index 82%
rename from meta/recipes-devtools/sbom-cve-check/python3-sbom-cve-check_1.3.5.bb
rename to meta/recipes-devtools/sbom-cve-check/python3-sbom-cve-check_1.4.0.bb
index 83d420835da..49054655975 100644
--- a/meta/recipes-devtools/sbom-cve-check/python3-sbom-cve-check_1.3.5.bb
+++ b/meta/recipes-devtools/sbom-cve-check/python3-sbom-cve-check_1.4.0.bb
@@ -5,7 +5,7 @@ LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=570a9b3749dd0463a1778803b12a6dce"
 
 PYPI_PACKAGE = "sbom_cve_check"
-SRC_URI[sha256sum] = "9ed8b0e9c46015444cd3e30332d9558e0be5f5fec97f6df47c6760166a314167"
+SRC_URI[sha256sum] = "b0dfd6a60c715d7b4694897fdde5dddac0524e9bb25bc6736160712ce1d91e86"
 
 inherit pypi python_hatchling
 
