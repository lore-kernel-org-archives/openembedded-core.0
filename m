Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63135.1797898962167326688
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=H5X/GES3;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso113364f8f.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898961; x=1798503761; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8U/64/sLRsfoQBD8DHt/592ivuT+L18dpw73gO7tm9U=;
        b=H5X/GES3R+x2ozh0rsyykNywXsMdshQhrXlEBW1zIrOBDEr+c0FtHyvNrXDXxAWpUh
         /bq7xLf/UaeJKEDMaRhzLq2ZaIax9N4J5dIxGE+zLs//cvzfUtjrEGPVjYVv5yhXcFfn
         rH7QoPUKJZu5VEnwWfM7BLXSc+fOpZ30WKlmNrQ+M/AFIYXOja2Hd1w7Jwzuj4VSUyAv
         QmRRcCRa1Fw5WkAImTJVyytXLSG9qoIeEe5zSwHw9CzOahD0w80WrxOI4XVXC7aU/tLz
         +CI6xRQg4BwC6plKHzGOgS5soRqLYSVM/qVbQoXPs7D1ivLJwiJCYg5UQwBbuSDw/BPf
         cTKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898961; x=1798503761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8U/64/sLRsfoQBD8DHt/592ivuT+L18dpw73gO7tm9U=;
        b=j1IdfzesvY8sdjbN7GoFnG/oZTCf7vFD2Pc5WV/Z8m80zwYz4WIxvGOQEIL3vGwY4G
         dQrPYGX2ICbFk8R1QRRU71hnWnrNTHQDWsxUVwAf2MHQeU6lP3iuxuCRyumgcZgyPwfC
         iT9TdsxnRbxYYpMZgrhyR4xXuiEe+pQdzfGYKWtDM3nS6M5GAVzr+d8C75yX/3GzIN5b
         SmtAE3OHtvzp590hVStCxv9itro7rZp+xcTLvpV/Tz4IjRYX4O/0J4hw1xhFnDmGU3db
         9g9qA+eawOIdSj/CHzkwLWCapnjSQpYMRLOFMdIDcbhi8o43ix+EhwfGoQdwxmBjm0VH
         OuVQ==
X-Gm-Message-State: AB4q+uEMu9NZRSgQ/Z+TdBlXvQhZuaJ82Vl1/Zoa4hO65CdzGUeHoqhw
	zFw9ucU/qLwQSKkIpV+HUMUXRvpjxZ43Ez0yUeMqbdvCCtB2o2ce+8ykGCMd+Gc1Y8AZ5VFyjk2
	CzBxDeuE=
X-Gm-Gg: AZFdTZenSE/RaX5EEdkB6ic6AH7Ma4NRdslaVPJRDkQafmduTyZYu2QKZug0v3AmGiX
	vbjXUMMg5H2hDOy+w+MmPZ/k2fLWhDrnw0ZdrYnogq2Y3J/xxePvpXn/dmL/dwnnWaF3AEyZAgC
	DSAIwxWZAI5paaXma/bGDXkd+0cZVR2l5z5+2APSbxdUMuce/72ShYhge6SjiXv8xQTqyd3XOGr
	Cr84Ue6uB+HGIAlQWx4Zdw9sQsvBGlO3AqGQheTteYMUuFaXT8B1zSRXIEy6ajrn3dIXCU0yRFn
	3YiBe+GHDZd5SBrN0uBu3Fx7S+Pl9k/zdHzvjn817DNu/3KCgl0SXBUzEVXwD+UvylEUhu96voM
	tpt7TJpMeU/EMVCVVa30RuxGn6ihICnY27O4i0KKhcR+QCzeGv79gl1c2sgBPn5HPFMB9XSiaz6
	ZZDUzBDpV+JTpzlDoWcekTEFVnkoV4hsG7Hf4PqC7Fmsx0jurHa3+oslBAb1zLHerDw6mR5P+Ml
	NYicD90xM/PwGqNA8eOJcpknU3UKTqfHrZBFrr3Y+nONQSmgInuw9DeoCU2SPm1pzfBTgYkeFpd
	W/lPWqOBy4ewRmRYKU98qc9dEw2YlQWEAIrZe7zDD87ouzFFS9SGN1eTM9ARX7ICi08rwHSmch1
	/m2pFoqOQHjm3VJXVi558E8e89A1WRJdFKen47nb4FRQLULos4g==
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr6293575e9.29.1797898960698;
        Mon, 21 Dec 2026 16:22:40 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.40
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:40 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 27/34] libsndfile1: add upstream URL to CVE-2024-50612.patch
Date: Tue, 22 Dec 2026 01:21:59 +0100
Message-ID: <533959c0d19382f3ffcf5042023911da8e837201.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253532
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

Upstream-Status gave only the commit hash; use the full commit URL like
the other patches in the recipe.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit b9d7e2a52fe9f898851275ac71a4fc6663cb95a0)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../libsndfile/libsndfile1/CVE-2024-50612.patch                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2024-50612.patch b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2024-50612.patch
index 368dd5446b2..bbd5183700a 100644
--- a/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2024-50612.patch
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2024-50612.patch
@@ -4,7 +4,7 @@ Date: Fri, 15 Nov 2024 19:46:53 -0800
 Subject: [PATCH] src/ogg: better error checking for vorbis. Fixes #1035
 
 CVE: CVE-2024-50612
-Upstream-Status: Backport [4755f5bd7854611d92ad0f1295587b439f9950ba]
+Upstream-Status: Backport [https://github.com/libsndfile/libsndfile/commit/4755f5bd7854611d92ad0f1295587b439f9950ba]
 Signed-off-by: Ross Burton <ross.burton@arm.com>
 ---
  src/ogg.c        |  12 ++--
