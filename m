Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62590.1797898963558730198
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=XISpqv6w;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so2252325e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898962; x=1798503762; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h45k551MsneJXO/NBlVM2u1Xp3rZKJTe826nUAAZ7zM=;
        b=XISpqv6wFLmHg+MvijdV/AHsExBBrDY4QZv7zqZgHK+BsXESog+TkEDSDnxfqR7BzJ
         aI/gzgQwGsh9htssTLDQsX3ae7fqbzFe6l62WAz4aAPR9YnZhOiP2RQsaVWj8CWUY+ic
         wBMDve9oV358gIzv3EK2Fmppnwontxi01JqDZLfMvpjPg63yPP3aaDAp6KzL/qdyeVmj
         iN7rZ9DG2nGRe1v8NjJjC5ovMpskCGzbOZnB+2yavcY4spzXGyXv767wcKN9jmD3D/8m
         ZmmPYBubbbPCIgyFi+t3uiTh+Cfm/kFKzPNTiYTs43tR/C9yw9TMqYtIbJDAkLakzfor
         FfAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898962; x=1798503762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=h45k551MsneJXO/NBlVM2u1Xp3rZKJTe826nUAAZ7zM=;
        b=vy4oSOcmiKWPrHgB6kkWJSBHhafsi0dZkS3yLgxxajI4UAU6P0udKFK6eB2AIJJ5nd
         l5hI5J0t/PazzG5gO42hXJ4KKsdiM6+ie2yphnrqy/XbJnnrU+nXtWMTw4nQHiTqBEMU
         LOlc16oEqZr+EmJN6S7PrCi688Zys2lpS/vw5EB6czPuFd2rJUsFmbQnT296CmwddEZD
         Sv6A6hWrniOt5FDIN7oFqlKrDy+pD9dXLIY4M4X8uRtpsywKJ+h6P0A4a53lfH5ovEZj
         wZSaopVswL+X3hAjXYrTgi3QbLk6047+HJh1mD0wC776qyIptXtzRyQWPIUT1RAmBUq8
         foJQ==
X-Gm-Message-State: AB4q+uHym6iBD0/2DlgmgXi+OpJq+Er9TfNLHPfppXF1cxLU8gDKgqHI
	ZgWN0iYF82S16mLMZD+qjHdyfOpOuycUF9tZ2e6RWu+3viPOZxOJ/6qME2G5DqP21rjZhsF9Vu1
	ad3qsyYI=
X-Gm-Gg: AZFdTZfnM4aGfd5Vfhm013c6mUJ2/PwEa9qVCa2Gky/+nwXOYGvYd7bH+4MSyZql6p/
	FILFpXZUyRk6JU3PCXjBH6ay8ihbWH+8pU6MqnnBvSmg1OOIZYPnwnT4RH2EHc5fEUQqg+12NrW
	YLhkWIh2YfWrjVyBN3hRNkfdZxqKCUV0cvgBB9TBWTOVCVRwfbRE2lL9J1pQvIO7ShoBSFD7m8C
	aJaz0hYLRiREAPQecRdoAIkIfXOGmabT+djlQdfJkfGuE4+xHbDD7YxPVM1b/mAib807kv34cHd
	6Dh/wLaCLmQxG5TXwKeXtcEPkicwd1nAyfx7ZNFhJ6W+TRXBN1eYXN+HCMF4eh3s+YGvobrVwFf
	DO1oqxTnTjA5bgIjG86ffzG5bbLSSCtr2Uj3yUlo1zwZreVj2pNBFcIYW627iWpPJ+bUftkqn56
	Ki8kM8GBFH2ZnEd2DAB5q5No0iEfi/dAb7uJsul3vRY5ajdHg731aumkC3cyVog4RjfV8JsB1zc
	7LcQ1vRH14IqLeLOq55/SFELiyKfW9lZ/dsHyTpsx7D4WmdToIzTaZAEobHN6nYMhks9qFSZrt4
	kiJhSeuEH7CbuLQ/OV+CQJ0qPjKIPID5MO9tcYKItV/oY2vg9jcePcnZ5Ry9iYfNHqNqjHuuKEH
	8RO4uJ2Tulq4UYau6zLZJj1CVeYer1VSVHkJJo8+CQe4peruhGpBY5eO4NJ769KR16rWgnSA=
X-Received: by 2002:a05:600c:4e54:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdcf8b9323mr6809565e9.6.1797898962121;
        Mon, 21 Dec 2026 16:22:42 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.41
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:41 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 30/34] busybox: fix Upstream-Status in CVE-2024-58251.patch
Date: Tue, 22 Dec 2026 01:22:02 +0100
Message-ID: <494fd3eb6bc1217f3953d5b27ca129f3b5e4dc03.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253535
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

The patch was posted to the busybox mailing list by its author as part
1/2 of a reply to the CVE-2024-58251 thread. The posted attachment
matches this patch's code exactly.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 36fbfc98d289dfed7c6abe89037f3d3519d3f584)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-core/busybox/busybox/CVE-2024-58251.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2024-58251.patch b/meta/recipes-core/busybox/busybox/CVE-2024-58251.patch
index 713d345ca83..5d26ef4866d 100644
--- a/meta/recipes-core/busybox/busybox/CVE-2024-58251.patch
+++ b/meta/recipes-core/busybox/busybox/CVE-2024-58251.patch
@@ -6,7 +6,7 @@ Bug-Debian: https://bugs.debian.org/1104009
 Signed-off-by: Valery Ushakov <valery.ushakov@bell-sw.com>
 
 CVE: CVE-2024-58251
-Upstream-Status: Pending
+Upstream-Status: Submitted [https://lists.busybox.net/pipermail/busybox/2025-August/091703.html]
 Signed-off-by: Peter Marko <peter.marko@siemens.com>
 ---
  networking/netstat.c | 7 ++++++-
