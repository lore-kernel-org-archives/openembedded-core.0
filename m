Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8367.1796855561918732850
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=U+V7tUU4;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso372265e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855560; x=1797460360; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mLIl7HL04YnbemHi3WZ0utN+5kjJu6IQmFOhwB2/VpU=;
        b=U+V7tUU4IE/R2kLfPPeHZIcLVpyy1P9zFvWQE+HfimP8rK/kNpbSNCIPkP0qw0Y1rh
         fQqFcY4Yg4/KWZyjT3E2KgWUIPdK7hm1YBbl7qPeYDBydrz6GI+RAKJ62+gz091c3UtP
         0ojmGWdMHKWr7Sw0qzsjd9SMbvanpVv+VLC7mIaujCKVfHfeiuSmGVvaT6o3SrQ8VWZU
         3nyoZYzflcK40aaDQWVIYNlLw8nCsEaClKK/pIRIYxss2N1DR3BLpJoKFQpuQeWl9i+2
         vC4UQfMtK8RriWsSHG5dZluzZuMrg2zIxK9qF7QiFAPcOlIMmQ5b6LI4xjY5opI2uqvC
         H2wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855560; x=1797460360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mLIl7HL04YnbemHi3WZ0utN+5kjJu6IQmFOhwB2/VpU=;
        b=QTMJU53ko4JaoiDp94LVLAPHgPyfSy7m1w7hhlAPuUFg/LPzN0vm+GF4qbpXF0s6PF
         2CsErQ5gzlRFQM9lDqtZlW/EvAPCh4gzjZlTMcFhjU1imA7ztgCWnhNjOM41+SkQtLW4
         8J6SbWbHKkzTyRN0wpdoT0Hs7ApY/U0brA2JaxrUAmjJbtZLPGZWkLHeGyBvX0SZlHIp
         FiILmezyE5k6LfrAaunz3SaAqmgkyK11dqCV5QxvXgBcGWFBjq43LUM+zaa5DmMir4wy
         I7oG+MR4YaT9m0osnTQTHP/D7SduLgxgrA8MBtv7c+0HMXGfQX40Ss79IR9CJmeLGvAb
         rW0Q==
X-Gm-Message-State: APuU4Z/5yB5xdaiuJEkS/4f9b46Mh5y2Gr79Zq1OKzDaFIeO7MX8lzZm
	UWUBpRDr5966AhbkLvqSNLJlwpEPhzEE2ZN61GZP7miJSvwWzUdNb1BBC3amCOt6zxenAFfkfse
	9jUC0aVo=
X-Gm-Gg: AZFdTZe0Dsvg+CfGh+paD6YNkso9RChS1l+TrvDu3IWwEpndbLhjkHNvf/uqiY7z2PX
	udTdfZPmQKKZtTxAjd+zWqBQSVEElhpjSrprNp50Y+YHuSsYjlGLu7xxe8TPWMpCgs4Q2ZRL2O9
	CTC18gBj8KUVAO5IF3z+9PTU+ZiPyjq1rlb1R7KIXPRnMsvnTVrYg273WIcHmFFjN7gvdpjjNdx
	TPuI1M5nsTNZwUNuglKw3sgUxTOw7/x06XQCVIFB53H3tOE6iU2bsXVqXZa9pfEIhKLffjAXH6k
	GyFlFbWn1OgIevXrWt33sfbSrzl6+RFpBWIphHqquZa6wnT7GHxb+lCXBrJjLeqlq6uV2jE53Nx
	p0AWuyy9sAulpBKCdOsDOZ5sSKTqXJFbcGAJulzArM7SVmd/l09touPlyOsg+AgyqhDgscKqtdp
	qpa3nOJd0oDmRyB937IgVZXsnJiAIEH826qJc/5MyrrwqfqBzNvnJnbR1keBBQxPK75vMAKmTj1
	IiXH+Q6B04brV/19bVQOmxi9g2UwYZob/gJvWEEWUVSoeSlVhHsIn00XEITkOOyhyTE04GWg/wT
	24DCHn5+rfV5tESpPeCs0qQGCcuJzvPxi8qv+sKlDSOU1D8fD3W8K+BytrbVJELxKvHMATt3yrp
	wTeu326wzgf0fYpDFOqwW4PbBrhi+
X-Received: by 2002:a05:600c:514:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bc0ed372efmr52870175e9.25.1796855560443;
        Wed, 09 Dec 2026 14:32:40 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.40
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:40 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 06/76] python3-sbom-cve-check: update to version 1.4.0
Date: Wed,  9 Dec 2026 23:31:07 +0100
Message-ID: <e0a4673d45d691f324c0a864ccd4b2ca6bd99b29.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252412
Content-Type: text/plain; charset="utf-8"

From: Benjamin Robin (Schneider Electric) <benjamin.robin@bootlin.com>

For details on this new release, see:
https://github.com/bootlin/sbom-cve-check/releases/tag/v1.4.0

Signed-off-by: Benjamin Robin (Schneider Electric) <benjamin.robin@bootlin.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: 959f011adb075841228b3b5becb2a7193155b259)
Resolved conflict with removed PYPI_PACKAGE assignment.
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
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
 
