Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19398.1797702978772282920
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=NljzCt+6;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso745875e9.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702977; x=1798307777; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kvV7SkYM1Gpz/s/tOonIihiDqT9Tb4/i0pk9higmiLM=;
        b=NljzCt+69jy3L/wALbuoUJirXsGDbudmBd1bLz8VO237utSZYhPY0QSLxjSQ0hs3HC
         DURL7Cqzw6pH2hWGCaphrPkmkcvEhJcilG8lXLtj8EXMT7Zrotu9datHE8s6IRurvu3H
         o8cPAb4TK76smwPMcy+BF5OQ+D329wWuv/1p5vJ48HYwLcl+rofStSKuVDB2C3+SvWsS
         3I4PEJNlH7y5Gc15XcGWo/CCG/FUqdI+Jv8AefKr2liuDYrYxg75nXywVk3vlNWsFtAi
         PvODxjg+E26k3cTNvHFfQJYlNxXwkiOI2oip4MKnXUqcEDIEdLnFahWgaHaN/Wc8+eU2
         Y+DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702977; x=1798307777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kvV7SkYM1Gpz/s/tOonIihiDqT9Tb4/i0pk9higmiLM=;
        b=eWHqbwRdF4xa8cNypTnB9P8o+SO12pq8YatBlh3FC0TKuL/Tk5Md/+hn5H/oNlJKvf
         iZFqcp0V1UoLEg/7hkcp5L5p3jBzcpafVXoR4/bdqY0UioWS/PSvQAsCsMn/PGR3iGGV
         8Pc9rh67SRv1EolKJOZ7D2IK9Vq5hGkitghllDGTwvy2eCwrJ3V9S9MSZno6ybnp00Oo
         xKvb4QRK8qLb56tnOUSwuc0eFF7v2Sqs9N2l+DNh1gRAWh0b4bgN+c3U1rwQFgyBxyyf
         v7Rha1hxwLFMgPQu3ooVtB37H3PmGtMToH1TxX0x/f42ZFgFaFqKmG7hXBFEfeQxplkr
         uD9g==
X-Gm-Message-State: AB4q+uEEv1lUi0nTdt70TT4q8EpxYnHuUE4Kmz4vjPxSlAZwC4S5lnCs
	Ozhgnvbe2wvnC4aCNODwflxsyk5nE/S8FVis0kKxswtK1hdIKk/qEJsUyauzWOPKJNq2BxazKwO
	h66Omjnw=
X-Gm-Gg: AZFdTZfnV1b0dLnOTe+Gbq023All2rjBYrPy2shPXrY7H61LDpmRuj2TLuKUzGFxHyI
	Utx6C+phASdaU5z2ljTRE5G1vmhgcipg5k/gQe07ATdhl337bmDdEo8yxk8w2qg69K+vgwPH1Vp
	G0YE7L/DzFJtzdwjEfljjwQ4YQMylegI7HBKrcvahNhEF3rB1AZR3KFn0ncR5VkCsD4MStojmXL
	FOVNhqu4s7wLamfGhSdx5aHwxlsNj0eYNNrHDMezUWHJ6rFDVRKi4jiiFtJT8Fn+XSiBIMTdwXV
	gElRrKaUnZPJilONFMy+AwdWEUhrG+7wN3hd9vxPUA0wFTxFFLNAm5GKR/C4jnL7f7aU+//ySqr
	9BnrnTjQ/jvTFhOCoNz2Oq9pJIVUAnnBIMaHfvulHYT0g8U4sjD+cAbZZYDmy010dC0gxQ5lk7D
	VfWut/kKOPi/Ka+lGIO4VBSMtJ7KhQgQVaRE/rBif13AxtigpMG33xTKfgaTVsie6YUZGpWnXUW
	s3KFgNX87hCQmqFP8DFXfVuHJued8Tft04KWPGsKfPcQZV/RBEZLx8yCzkE4G0EBlJj5MKw3KAV
	3QHuGBiZWDoEznJimg4sbGSFlWtjdNaiDr/zhibQadb1XmtsKvsYHJ8N2wbdWE58DxAXmQNLKYG
	XIcIlVrYWdo2hVprG9cyocV/QuehHgk0pnb8rsJLyFCqE3Bi6Yw==
X-Received: by 2002:a05:600c:474f:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdb257e0f8mr47129225e9.35.1797702977269;
        Sat, 19 Dec 2026 09:56:17 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.16
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:16 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 20/25] libinput: correct CVE IDs in backport headers
Date: Sat, 19 Dec 2026 18:54:23 +0100
Message-ID: <220563e302a7b242e8ff473ca813e0f218d1acf0.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253402
Content-Type: text/plain; charset="utf-8"

From: Juan Alfonso Reyes Ajenjo <jareyes@gmv.com>

The CVE tags in the two libinput backports use 2025 instead of 2026.
This causes Yocto's VEX output to include two incorrect CVE IDs.
Correct the tags to match the patch filenames and upstream advisories.

Fixes: dd14ab1318df ("libinput: backport fixes for CVE-2026-35093 and CVE-2026-35094")
Signed-off-by: Juan Alfonso Reyes Ajenjo <jareyes@gmv.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: on master/blacksail, those patches were dropped in commit
3e118e7aa5c (libinput: upgrade 1.30.2 -> 1.31.3, 2026-06-18)]
---
 meta/recipes-graphics/wayland/libinput/CVE-2026-35093.patch | 2 +-
 meta/recipes-graphics/wayland/libinput/CVE-2026-35094.patch | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-graphics/wayland/libinput/CVE-2026-35093.patch b/meta/recipes-graphics/wayland/libinput/CVE-2026-35093.patch
index e0119caaca1..1ad7dc77f6a 100644
--- a/meta/recipes-graphics/wayland/libinput/CVE-2026-35093.patch
+++ b/meta/recipes-graphics/wayland/libinput/CVE-2026-35093.patch
@@ -14,7 +14,7 @@ Fixes: #1271
 Found-by: Koen Tange <koen@monokles.eu>
 Part-of: <https://gitlab.freedesktop.org/libinput/libinput/-/merge_requests/1459>
 
-CVE: CVE-2025-35093
+CVE: CVE-2026-35093
 Upstream-Status: Backport
 Signed-off-by: Ross Burton <ross.burton@arm.com>
 ---
diff --git a/meta/recipes-graphics/wayland/libinput/CVE-2026-35094.patch b/meta/recipes-graphics/wayland/libinput/CVE-2026-35094.patch
index 405a262b03e..60cddfba303 100644
--- a/meta/recipes-graphics/wayland/libinput/CVE-2026-35094.patch
+++ b/meta/recipes-graphics/wayland/libinput/CVE-2026-35094.patch
@@ -21,7 +21,7 @@ Fixes: #1272
 Found-by: Koen Tange <koen@monokles.eu>
 Part-of: <https://gitlab.freedesktop.org/libinput/libinput/-/merge_requests/1459>
 
-CVE: CVE-2025-35094
+CVE: CVE-2026-35094
 Upstream-Status: Backport
 Signed-off-by: Ross Burton <ross.burton@arm.com>
 
