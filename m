Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62575.1797898957070779582
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=j16k0vn3;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso2530345e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898956; x=1798503756; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=859QDQj1/JPCzSKwB5h+JgBxzDy0kv6BK3PIwW+VP9g=;
        b=j16k0vn3c/xbyLavEDfVOhLnBC3v16SSSV6rAy50Kdjd4gXP2D6tSPxZYoDA8kILH1
         /0lAnIHNtoCffDioMxQOncUo5AdQkdn6FXVyxtipMNmvaHRn4vOA8rdnEBwNgh5GfJXF
         67hdLdXJGWEZWqbVvQbaPhn1mJ/DlS6m9fdTDNg2xGv1iUkNlluHGv2Vs2XU9dcPxwDz
         730Boepp2lxr2SwUhm5cmKhNeBp7SOb0yfmeVut3NlOVaC3HSL+W2mgGamUmgpNUPNqq
         vH7jqnDYUkmcNTW1o6OCTJcCQW7VTXH/gPh1Njce1qX1zaM/3qF6R4ydUR/OIpWwMxgi
         eJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898956; x=1798503756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=859QDQj1/JPCzSKwB5h+JgBxzDy0kv6BK3PIwW+VP9g=;
        b=H1wwMVsAEd31C/vmy+vF4d6iaMg+QbgwajIcY71Uzcl5T/ChLPQcBDLFh+A1Ft20GP
         g6CBvMNReAUXUrs36y1+w6jpZBHEO6aDiKxoY//pbd+4u3oWAocO6v/mGLCXch89luwo
         DAJkfpxQ2q55HMyqKuE4AgQkdkKQsIz6l8NosR3eVFBUGSCwzVCKGaa8Pr4r3tCPBdx0
         oOrhbrsbsAUqcomvVQSQ4/8nl/pQ0zRzjDkm03vWKpt24+eL7E+mN1o0OvOsF97fxf9z
         hwuKTBtmq5faJqxOP72x7zx3qbNjxoYHiRkCBKhnW0goIZoLGbw6Ia/+9v5A7X0i9F2h
         C9sg==
X-Gm-Message-State: AB4q+uEZHx8KNh+deAVr5Efh87vAzy0cyNd/jQ4VaqdI9HmL4JbqHo1K
	4xkdAupVrYJN8Qc6yyQC1ikQbc9SlKboeMK0guwwj1nbGaoSjx78YVPeoKJQUx3uqfeEqwOCkK/
	EOfVzkoo=
X-Gm-Gg: AZFdTZcmedUj5kDiPa13C2PDsOvIvLJExrf3x80AA6zyq+c2Ed1qQCpk90BmXZmYaVO
	mkZcxqvGfjV2bQ9EDMLWYe3xI5E9VYS7NFEJgMUw5Ciy7352ud2iZjjw6CPnfqDE0zzTJWBEaYU
	Wrilx/y6unu+ZvKghm2HidZsiZa/It6Ya7yV9Ry2htkKyMAiOijT5I4iZNUw+25jRuSF/MO7Tk1
	1LKMW9JOXdb7DwLNGsDti+kie6ahCzGFPTq3WL1MreLsmSom7m4kwJo9/1wLlZpVRFcIKiVgC9U
	CEs3J/rh+HCMqeM3ZFGTwyT9NdQW2H6T270jFsX9I8YYaT59w6T4noN3jY0aUw+t9I9lKoOb/PU
	c4l/bIkFZ2rvwI6Z94s+Rzw0tbUDnQTkCbTF5nl0Xg/rk+dNHaid8P7NCRC3GcL3fASQQe5JiJw
	+SuUAjqQci1bq67K0JFoE9cyQlCI39/9XTdH8800/oLF6UYku2dmeYNwiczdtmoK6yX5dq3Z1jm
	aF4AcdsmjnOJhmIKgO9qIKVGz2BVXlruulOmqqU5dGsZqUBr1IMBvJ6XVs4fWfYBBZaFGYCJ9Td
	O3/ghSpVXUWMIbcaSzn+pFDwSxNOR7GpERW8X0uF55fmwU7vUISUq9c21F86rr7DgsAqgymyzIc
	q8e7EdSSHNkpW7nsitELBAlVM8XtTPs3QR2NELsJ0dkXjsPpmRA==
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr7384955e9.1.1797898955650;
        Mon, 21 Dec 2026 16:22:35 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.35
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:35 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 18/34] cpio: fix CVE tag in CVE-2026-66486.patch
Date: Tue, 22 Dec 2026 01:21:50 +0100
Message-ID: <8ff8b48ecfb6b9f377b85d8b557bc2ddeffd935e.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253523
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

Match the CVE tag with the patch filename.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 8f8038be708d92cc51ebd8650139d5f8088a4774)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/cpio/files/CVE-2026-66486.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-extended/cpio/files/CVE-2026-66486.patch b/meta/recipes-extended/cpio/files/CVE-2026-66486.patch
index 93199a337ef..52da9f1a24a 100644
--- a/meta/recipes-extended/cpio/files/CVE-2026-66486.patch
+++ b/meta/recipes-extended/cpio/files/CVE-2026-66486.patch
@@ -12,7 +12,7 @@ Subject: [PATCH] Quote file names in error messages and in listings.
 (process_args): Set default quoting style.
 * tests/CVE-2019-14866.at: Fix expected output.
 
-CVE: CVE-2026-66485
+CVE: CVE-2026-66486
 Upstream-Status: Backport [https://git.savannah.gnu.org/cgit/cpio.git/commit/?id=2ff9600c9ef32e88759843cdbde74c8db5ae9b30]
 Signed-off-by: Peter Marko <peter.marko@siemens.com>
 ---
