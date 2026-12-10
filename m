Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4395.1796933724063565885
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=t/S0vVCb;
 spf=pass (domain: gmail.com, ip: 209.85.128.51, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso35245e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933723; x=1797538523; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AndsYfFmkvAYF81A94bwm7X0aIh9CIkKOAwHEP9Ppz0=;
        b=t/S0vVCbGJDRHoNhnKuk3nTEuyuLuoOnbLHzl419nZGbiwIXq/cm+g6EP3iLi9ODCt
         YJFjim+cLeY8m2a1yngXnWiabhxXwYlyC7SBJ9U5at/6F7KIHp+t4fBwF2bAwidUrMvF
         UB8gMHWjOb+0XXGbZiMx5F4P/4igfstzLCEUkIJ5K+Za+gaZ68b9lS3O4hatLckhPVjA
         NOoncL6wIKjHoatPY7nHsrnPyP2J3cVlK5TPxYjHAHW7wDQtVbuplPd70r1+YeWF6WGE
         /DVQt6mRep17kyVQoomes2LJ9BBDBB3OgjRGmRQiP+Bjhjpw5sc8ag9QrUTLXb5ANmhM
         lv0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933723; x=1797538523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AndsYfFmkvAYF81A94bwm7X0aIh9CIkKOAwHEP9Ppz0=;
        b=vIBQmI9kRrSuH1LJZxducIRQyhhu4K4u6DVhg1skjt8+2+64nLhKGaL4H3Izscla7R
         Q+qP1DaFvQ5/a/3pPQX7S1QHYg5jGIcPoqbocav7m1YU3lTWaEzaPOHGBVIn0nhTpVb/
         W2SY0WLiQpVknEd88uQ/SsUNlM3Fk0bEYB9In5PiZGVZZd2uNAU3jn+adlJSmyfm/Kr0
         Pskl9AR+D0yFG2zvpUZVDfUC3HiCxnNYfdE9xN/L3nDi3pqTCnF8k7s3xmWtzl2c5CP0
         m0w3rYbJLPIwyeswEHJwT/PoF+cMJynlvNyivDGkT/c4/dORSnPTD69ho/S0PYfZKU8G
         9ksg==
X-Gm-Message-State: APuU4Z+UFYsVqn1oMlyU56ZLzeLWQLEckFJ2Omaf4woloiTR0FY3cv2a
	WPCKdT5u9XEiEi5j3G5UcwS50jjCqZVz3y80OXNCj6n9vXfx1fpCFncY9HY9gw==
X-Gm-Gg: AZFdTZeBnQpwl4BWua/tOx/4YEUVkVl2mrk1mqe9d0wIqtS/OZUxeh/so5St71qKzz/
	FkxdvGDLk/ozjmv8R30I2ppT9owA5Qc8RGiDzi1l1C/IsY/LvfZrLkcg2EGHg3+HMxwGqH1eWuY
	Oui8WBwey7H9r7aS6ittHrfxABKipawdXELLxElX9sLahd04wyLXRHTLb8ksWqpW9xU3A28ZYbb
	uLXoIO4EzDNDOE07ib2tF51ufXEOFPqFTgui9OxI3zd4qdo/ycTUkG1S7V46+ssNZRWJw/IFWLm
	1KDnQRrzfOUe3STGYfm0I1RyA8tHv/BlcctRuNfscTk6M0tIrLDoev4vZplpVM0kjaqTSlAWWyJ
	jJCL63HX8xbICKw8X04YXj/F6is4coI9IowN9NPF08NQTXNkzRl1YD/WlbKf+WieuIXIGX8ogVv
	s3W7Xw1fPaoT7jQFodj/6EROVwdA648OG+sjnW03dK/JZvhWdggWhMfGr27JfHIgu4cupeo9e86
	QYLzbBo/xBDkkhZp8wRt9zGdUWrnfAnigE4WaBcccJY3tGQHwVEzIdSu0NXdYptF5g6/yLfvf4N
	CaY0tVMXXfKkzolqeHRfBZfDQlDjZ/uTEbYckpiCVNHOQUA4Ne5z03tw7WzGmhR25A==
X-Received: by 2002:a05:600c:4745:b0:4bc:1d2d:840a with SMTP id 5b1f17b1804b1-4bc28646d4fmr3952305e9.5.1796933722631;
        Thu, 10 Dec 2026 12:15:22 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:22 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 04/25] mesa-demos: upgrade to latest revision
Date: Thu, 10 Dec 2026 21:14:54 +0100
Message-ID: <20261210201515.809939-4-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252562
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

vulkan/wsi/wayland: fix keyboard handling on seat capability updates
eglut/wsi/wayland: fix keyboard handling on seat capability updates

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb b/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb
index 6c5b83f4a1e..c1b0f9d28b4 100644
--- a/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb
+++ b/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://src/xdemos/glxgears.c;beginline=1;endline=5;md5=2c456
 
 SRC_URI = "git://gitlab.freedesktop.org/mesa/demos.git;protocol=https;branch=main"
 
-SRCREV = "649baedafcb90313ade69909fdef1ee156ab5f8d"
+SRCREV = "0f757c7b016a5df22fb163d7f21a73ea7db47d5b"
 
 # This recipe doesn't plan to make more releases, so track upstream git commits
 PV .= "+git"
-- 
2.47.3

