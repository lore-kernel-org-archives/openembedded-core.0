Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.605.1796582460277365301
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:41:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=U3r1X/ou;
 spf=pass (domain: gmail.com, ip: 209.85.215.182, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so1239153a12.1
        for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 10:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796582460; x=1797187260; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7nnUkhOYGiJ870Bt/L5SWkQiIn6KMoXv+VpFJjAw40g=;
        b=U3r1X/oun0sww+EXe5Lgqf1a+L7bP6SuPS60J1QpIIqRKgwlIzHujAHETa7EQ5H/SE
         YeBF00sIBqIyuye1GjKw8Mzd5R1f4jqXR26lx2QUpoxeGhWLMhws6rXEsbepwGNRiIfI
         7Ba7/z3Umh+Pi2QUsyyhXKBKNnJxXLYzisLtmnwvUx1mPm6k98qgihv6i0N8hMCT+Yt3
         9ReoSh3D2T4GyY6Sp+36t/N9hbrQshFnubVnrlBC4o7fDetn2pfAE6+DoFqX+dHT3hoo
         Lt3aIAhfVt0nfAm7WdJNd23oAhgyD7jymbe5+8WK8TLk4cD79jWVGbFxb7+Rnb7g5N4M
         DbrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582460; x=1797187260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7nnUkhOYGiJ870Bt/L5SWkQiIn6KMoXv+VpFJjAw40g=;
        b=volaNjqNXLVai9aJsG8LGq7WtxWOWaLHSBsfZmLSwtxBYziL9QxV7EjrMuwiEiW0O9
         1LUMu9CqVYN0k6Bo0uIuI6HryLvlxkTCiZrU0RzDL4jGblc84R5TgLoCu9/KiHNfdLAV
         +jW406CdzuOSaki2O5B53inqjYZL2dUAh4coDOg2AdfxV0rcnJFi8X2lkBcmHW2K7cyl
         YNY6vqiyoAON6joy1SncRwTH7habhMmKNVlM2R7noVfmoUvIaSxhe3uAMUC5KAnS0JpH
         jHainGwvTXF3cPt9YbMgGNhN0eOVGZ/YOzjiNozCpNR+Uk8g48tw2FrLCPpqThPi2FFi
         HSPA==
X-Gm-Message-State: AB4q+uHxRVDvZTj3mfCDVnsyuT1Yf1CocjFREi45ZHM/44P95MhXoCAs
	sP+3o/FE77mV/3DL6pClAoBTV3RZlgYi1V3gb6MJQNaPHQbZ4NrH3OdgUXe+2yiG
X-Gm-Gg: AZFdTZetrzUQtOM4wwD1IMkHGQMh9Pr2jMf8KTq2Ot6+Zl32kpxXH3uHavSRyE6iXmc
	susw877aq3L2c0SN2dJp4/FeCdxyDYJVeGRJ6N7vF5rVPBuxQMNIz6LDsq3ctHjT8QC6gD0e4Xv
	udKnHhbLse0KClgBhDoA9eh+DctWaz4408GaGWdVQwr6+IjI2CEES2ueJv1fBAThY8Iw13MZIRp
	e2wJHF725rJH09Cj/Wg0QM9ctXl3KH6NUsI/viKMSz00P53Bs63PSSlZx26bkBUujWd5tM45xY4
	1yjhi0f9QEbQoCc6epDVyiQq4v1Y7kSF6X8oo+COavQTUi+GTNssV8I77HbXPl9Evrq5GVILtmf
	WVzS1R9XLzXQ1l2jdOfkNh9Pt317+C5K9OTqbSktUbYFvN4969IWcM+wmQbDdfo85ltDeF9/KiK
	XbinGlmiQIhrrewnjwNCFUGaFMUbEE/Datx/SBik20NStyPLn/5mcIJBuq7RVP4AcmuXLC51R2K
	74awbEjQZKS3jMLEYV+kghyWFLBiVmZjCqOHAYq9n5tSM3myjOIGumRI9mkC2iaENj4vuePH70K
	0hlva5YktPjz7yRxwMUNL7MYX+guBtoM55f8AWGcUdPt/ytI2kUJidjZHwXSZ83gHXYtAK7xKju
	hBwjHeVKk
X-Received: by 2002:a17:90b:45:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b5e0698daemr6991264a91.43.1796582459512;
        Sun, 06 Dec 2026 10:40:59 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm18547384a91.12.2026.12.06.10.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:40:58 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [PATCH] maintainers.inc: assign i2c-tools, kexec-tools and mmc-utils
Date: Sun,  6 Dec 2026 18:40:57 +0000
Message-ID: <20261206184057.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 18:41:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252128
Content-Type: text/plain; charset="utf-8"

Volunteer to maintain i2c-tools, kexec-tools and mmc-utils.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta/conf/distro/include/maintainers.inc | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/include/maintainers.inc
index 48eee49d5b..d7db12b7f2 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -271,7 +271,7 @@ RECIPE_MAINTAINER:pn-help2man = "Kusuma Dirisala <kusuma.dirisala@windriver.com>
 RECIPE_MAINTAINER:pn-hicolor-icon-theme = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-hwdata = "Hiago De Franco <hfranco@baylibre.com>"
 RECIPE_MAINTAINER:pn-hwlatdetect = "Unassigned <unassigned@yoctoproject.org>"
-RECIPE_MAINTAINER:pn-i2c-tools = "Unassigned <unassigned@yoctoproject.org>"
+RECIPE_MAINTAINER:pn-i2c-tools = "Babanpreet Singh <bbnpreetsingh@gmail.com>"
 RECIPE_MAINTAINER:pn-icon-naming-utils = "Richard Purdie <richard.purdie@linuxfoundation.org>"
 RECIPE_MAINTAINER:pn-icu = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-ifupdown = "Unassigned <unassigned@yoctoproject.org>"
@@ -306,7 +306,7 @@ RECIPE_MAINTAINER:pn-kea = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-kern-tools-native = "Bruce Ashfield <bruce.ashfield@gmail.com>"
 RECIPE_MAINTAINER:pn-kernel-devsrc = "Bruce Ashfield <bruce.ashfield@gmail.com>"
 RECIPE_MAINTAINER:pn-kernel-signing-keys-native = "Adrian Freihofer <adrian.freihofer@siemens.com>"
-RECIPE_MAINTAINER:pn-kexec-tools = "Unassigned <unassigned@yoctoproject.org>"
+RECIPE_MAINTAINER:pn-kexec-tools = "Babanpreet Singh <bbnpreetsingh@gmail.com>"
 RECIPE_MAINTAINER:pn-keymaps = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-kmod = "Peyman Jahangirlou <peyman.jahangirlou@windriver.com>"
 RECIPE_MAINTAINER:pn-kmscube = "Unassigned <unassigned@yoctoproject.org>"
@@ -541,7 +541,7 @@ RECIPE_MAINTAINER:pn-mingetty = "Peyman Jahangirlou <peyman.jahangirlou@windrive
 RECIPE_MAINTAINER:pn-mini-x-session = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-minicom = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-mkfontscale = "Unassigned <unassigned@yoctoproject.org>"
-RECIPE_MAINTAINER:pn-mmc-utils = "Unassigned <unassigned@yoctoproject.org>"
+RECIPE_MAINTAINER:pn-mmc-utils = "Babanpreet Singh <bbnpreetsingh@gmail.com>"
 RECIPE_MAINTAINER:pn-mobile-broadband-provider-info = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-modutils-initscripts = "Peyman Jahangirlou <peyman.jahangirlou@windriver.com>"
 RECIPE_MAINTAINER:pn-mpfr = "Khem Raj <raj.khem@gmail.com>"
-- 
2.43.0

