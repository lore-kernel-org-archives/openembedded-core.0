Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62594.1797898965296976247
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=FajGm/8V;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso1835655e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898964; x=1798503764; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f+NuWmnevx0xkCW8OMgHOQEkKjossU1pBnQVoDWznkA=;
        b=FajGm/8Vkiv95Y3uEZNxsdLfCqIk85kY5p6GryKe70XJY3FCQNQYRipxlbVClDXNcj
         ZQFS4Da8qybWSNPLNFqn2cd4+m8H7wPuBexfurhAqqshl5EOqH3wttLioyDvjZTmCDpJ
         a3gB9ZMg4L+G11T+9WPH0PnEx7myTg6BaWV/+yS0s70rixXhvIdLwSkvD0wD3/uCyR5k
         VpIz+GJz4nEMuQ2rG/lihGkRwyS0Um6hWjbv/Z3DMrB8gct5nqYzR7Nrn+o21XYUgMzs
         zYT0jpdKc2QD7WfJNyYxnVIEL193rhPcz/Q5DCwjZZiQxH9Xm4x7VVk5QPJ9MJxOyAsT
         ilxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898964; x=1798503764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f+NuWmnevx0xkCW8OMgHOQEkKjossU1pBnQVoDWznkA=;
        b=MOqWRocw9qqEnh46MM/7IYZEBK+/7Xyo8pRxpjWbE0ZgRTWR9y5XWLYawQteWUcH4W
         rlqdRUZlSVBDQ+DTOnuNtj7ymkqE4FI7bbJUxDw3ocSBDtZVFaeBMHF6EM6CyFSLJI3E
         wyFDFvbE59d49ZBP1861HLFJrHTr3NZrA3RpOMnKnFgrNLT3vCfvn7N/6Nt3ybLXyQHM
         GNgEb+ZC5V1sPQLNenkAhMp9ODQzj6FdSuz/VbNEW74VYWK/tCif8R6o+Ch2ADYkmq5d
         iuxsekkugyEOvO4lsxQCs97ZtSQZv2qi2Y2WnBBM0wcYxv17o4NbhLIS/DMUSjt7fyDX
         lr4g==
X-Gm-Message-State: AB4q+uGolffR/bVLOsML8PsfIQ4OFEA4vMhCz4SXKtynekizua7E7hwm
	NEqo3AU59h8hGnfytygqgUt0FRlbCvEyuk9CyNuSw7WMJi2zJbM6CIGPdObEnVPz6YAlIQRtuQi
	E+Plw2a0=
X-Gm-Gg: AZFdTZcJIbcKi2EdmM0+1sTPxyZmr4dT4dkUiliha/389yn7DXdGxfH/tO5W3YqBqOx
	POBOF3KQt2mdlulsGGLoE0LOkkXJQWe3hLIwsfJ7tmd8y85jDFv7/XJpY8V6Zo2F4+aPMjxYOoz
	JWfMU+e9KnihPlrnsZKu9hAHjy9d97PBQ9TQ1mBQJ5b07IU3JwSk+92MrwsoWSbrkly8k59lRJw
	c/jooOyuQnA4hkDHI2ysawp5t0q/vGvaJkZJlHF2fMHTODdnXdBiR4/zgEzeSvSperT8xV9xyk/
	pVluqVwZY3dhOtVR+yuAuV6ylyT+IR9CvL9L8zZSIh3yKMApWQRCXFVNd81bIYT2fa+FsoYnAWE
	UvmPOQiiseZMWvwsrgl9WsddturhLJPWIr3KrLuvkaIJJuXf8NFb9rl+i8zSHz8k74lxes4FExN
	BIx6SNzAJ+bebv9i9ftP4RI9z9heZNkeVgdoodhYcfVrcE+3ubeOc45AzoE/PweY1rlGD5yu+pU
	6Wwy3NrthtqOttkuwq2bV4Rzxef1YHGuCE0phs3uB+ykL6lCq0a4VPiOKdZdL0u+tgNIRHiZXps
	6MzXo15JXxCAfkYRIRivD+tuZJHv/GXwKWaVQlTR5wIgKG+VXORYw8nmDUnro0hBY4GqI4lCnso
	3pgFXrvJ970mHyVJaw6GK3GkhILdxyc1rglYawvCjv1JDlVmdrA==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr6592925e9.5.1797898963898;
        Mon, 21 Dec 2026 16:22:43 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.43
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:43 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 33/34] epiphany: Fix for CVE-2026-118598
Date: Tue, 22 Dec 2026 01:22:05 +0100
Message-ID: <54c5a8125515f21924b846d9ca42d97531a747da.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253538
Content-Type: text/plain; charset="utf-8"

From: Parth Kansara <parth.kansara@einfochips.com>

Pick the patch from [1], also referenced in the NVD report [2].

[1] https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2249
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-118598

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-gnome/epiphany/epiphany_50.6.bb  |  1 +
 .../epiphany/files/CVE-2026-118598.patch      | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch

diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
index ad0fad1a65b..9d9bc81ffac 100644
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
@@ -30,6 +30,7 @@ SRC_URI += "\
            file://0002-help-meson.build-disable-the-use-of-yelp.patch \
            file://migrator.patch \
            file://distributor.patch \
+           file://CVE-2026-118598.patch \
            "
 SRC_URI[archive.sha256sum] = "458222a8694cfc914e7a2d6de9879067001a8d65e00a907d96112059c67ad446"
 
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch b/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch
new file mode 100644
index 00000000000..5d0fb6a3546
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch
@@ -0,0 +1,39 @@
+From cce6acfb0f6a57af1e935ba07a774b1190627188 Mon Sep 17 00:00:00 2001
+From: John Cardullo <john@jcarmedia.org>
+Date: Fri, 23 Oct 2026 22:42:21 -0700
+Subject: [PATCH] ephy-window: Fix condition when saving webcam and microphone
+ permissions
+
+set_permission() checked
+EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE directly in an
+else-if clause rather than checking data->permission_type.
+Compare data->permission_type explicitly against
+EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE.
+
+CVE: CVE-2026-118598
+Upstream-Status: Backport [https://github.com/GNOME/epiphany/commit/480c364890a996d893369b8e09e42e706140fc9e]
+
+Fixes: https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2976
+Part-of: <https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2249>
+(cherry picked from commit 480c364890a996d893369b8e09e42e706140fc9e)
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ src/ephy-window.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/ephy-window.c b/src/ephy-window.c
+index a5a539475..8c08c9041 100644
+--- a/src/ephy-window.c
++++ b/src/ephy-window.c
+@@ -3121,7 +3121,7 @@ set_permission (EphyPermissionRequestData *data,
+                                              data->permission_type, data->origin,
+                                              response ? EPHY_PERMISSION_PERMIT
+                                                       : EPHY_PERMISSION_DENY);
+-  } else if (EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE) {
++  } else if (data->permission_type == EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE) {
+     ephy_permissions_manager_set_permission (permissions_manager,
+                                              EPHY_PERMISSION_TYPE_ACCESS_WEBCAM,
+                                              data->origin,
+-- 
+2.43.0
+
