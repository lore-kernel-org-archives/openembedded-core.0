Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5276.1796551071124740765
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 01:57:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=F7MqfZ7M;
 spf=pass (domain: gmail.com, ip: 209.85.167.51, mailfrom: eli.gavril@gmail.com)
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so122009e87.3
        for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 01:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551069; x=1797155869; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsXmGmEbIe2cW6ysfUjVsMAUwj2zrarTxwUFI3HbNlY=;
        b=F7MqfZ7M2PtbGdHiBGU/ZgfoNxvUhxt9ykKQJAi3MOPFd4+tNKGinqh45XdE32AJlr
         0ZRZXf3AwmapyJM/m9DLjMdsKsLRM3VTs4wCmsiJNNITZCLuGVFxQEmTwY99v1UxT352
         HHDiOgir11UnZxZ9UW/S7YMSn2CeQVkJ6yZHy16FB0RyxLj8iTVsmEnEPc11LQlqcFUg
         Ye+IrVKT00s92QZ1HCR53yhXeUnxleNN/3EP+T8VxiJHVQmvg9o4VRuweiBN8X84SZQq
         GKd/FVGnUujS8imeGayT9tMdhkWou6pXmxNX2Ux90un0mHShhqf1cBLk3F9kFWHasE+q
         HdVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551069; x=1797155869;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsXmGmEbIe2cW6ysfUjVsMAUwj2zrarTxwUFI3HbNlY=;
        b=foGVXhJl38CVafH+tdJAl8XefDjAOHSc9ciyzSbGKa23pjbADfSmtWHtsIa0BAu/zY
         lD/3tZOa56cgrR5bi7yY8v10tLcUE8THljnWWyMRIU5lBHhvniOYUzqfI6YOTbsvcIea
         GBzQnv1Qt9urYfKAZ8nj79HVkGCKWfJvUxwKauVnr7rZf6m5oteYHOONQnd1fSsbbfkF
         D0Yh3S35+SJ4tAaLjZQayKBkf3TbP4DcA1Oz6Bui9xr2cbeYJP7lCrXty8/zAQE37DVU
         s88U5Eyb5TP9XPeHd8i3r/wtKK6/DQ8xwOYJLZcNw2csu9hDvFm5pU4SYoN1SzyyZWSZ
         hGYA==
X-Gm-Message-State: AB4q+uFO56V2jnphywmpmluOtDV0Ru18kfZXaPeswg7+DCgVT4ez8/6T
	Wmud+lVJ8Je5zwtg+fPdcPcsZncwSkXPPheHZdiQ4lTzRTzPWPFnBaZzbSqwZTL6a1o=
X-Gm-Gg: AZFdTZdyDx7Cw/f2dPcWDvP3X3YHkjL6MyrTjSvZme5br1zKbW4LXEybiU3aSFL3O3+
	B4k+w4lPJgNpE7WIKCCut2/m4zE9EPcLXlvfmZCmhQFhKFzSxsOsWGy7ybX+8wjrDkO/81NlOIr
	vYRD9+cIoOZg2WphLU9uGOT68drzAzt+2QNdOxRPY3jVV6aE1HLUjjTClJ2VJXS+r9HC1Q/t2Z8
	23Uu1B4SxFnhJGV9k6zHL8h9JzkkWN6+uESGNSyQ0DA/HSxVieLXqAr9glLTiFhHps/UW8TXUUv
	qX3XlO8co6QpTTmEguV+5pLksmJoh6+Enz6Teb1jnKd6vwdJUEdawUqQG6oHnc/GXlY/Azc2bgs
	vzHDzKnPMRLtocIhpggwGPjb/P/aCwtF5Nu90oKtSnQX1qti0M10HuTqV+OSWZuz/yZrLHc1ejB
	ohofitpjCM3CakJ8t+NBsMf0xauo+aS7MEg7Cuyv6M3wk9PvuJAJFxYt8NVLzw31j0URmLUTGjA
	CfO8HXlhvfwCGi811PjzrY30Py05L2p9pfYv5hFO3OqhjD7ZG+x5psTm1ZCLRY5v1yY2K2WIb3j
	+CV+5c8WGo3Z/p7e+KMu3WZQq1u/gjxfyN010MPBmpw=
X-Received: by 2002:a05:600c:1da5:b0:4bb:e1df:7a91 with SMTP id 5b1f17b1804b1-4bbeb6cacafmr155320925e9.3.1796550569841;
        Sun, 06 Dec 2026 01:49:29 -0800 (PST)
Return-Path: <eli.gavril@gmail.com>
Received: from localhost.localdomain ([104.30.183.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm194601485e9.5.2026.12.06.01.49.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:49:29 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: paul@pbarker.dev,
	thejas.raj@windriver.com
Subject: [PATCH] ppp: Build without OpenSSL by default
Date: Sun,  6 Dec 2026 11:49:27 +0200
Message-ID: <20261206094927.310541-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 14:46:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252124
Content-Type: text/plain; charset="utf-8"

Since openssl stopped building its legacy provider by default, pppd
built with OpenSSL exits at startup because it cannot load the provider.

Build ppp without OpenSSL by default. This disables only EAP-TLS and
PEAP; to keep them, enable ppp's openssl PACKAGECONFIG and openssl's
legacy PACKAGECONFIG.

[YOCTO #16538]

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 meta/recipes-connectivity/ppp/ppp_2.5.5.bb | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-connectivity/ppp/ppp_2.5.5.bb b/meta/recipes-connectivity/ppp/ppp_2.5.5.bb
index 4a21b94907..2e42dd742b 100644
--- a/meta/recipes-connectivity/ppp/ppp_2.5.5.bb
+++ b/meta/recipes-connectivity/ppp/ppp_2.5.5.bb
@@ -29,9 +29,9 @@ SRC_URI[sha256sum] = "0ebbcfef906d16cfbb9cbdd19c0d92aa3df2fd8fdd29731f614c58d16a
 
 inherit autotools pkgconfig systemd
 
-PACKAGECONFIG = "${@bb.utils.filter('DISTRO_FEATURES', 'pam', d)} openssl"
+PACKAGECONFIG = "${@bb.utils.filter('DISTRO_FEATURES', 'pam', d)}"
 PACKAGECONFIG[pam] = "--with-pam=yes,--with-pam=no,libpam"
-PACKAGECONFIG[openssl] = "--with-openssl=yes,--with-openssl=no,openssl"
+PACKAGECONFIG[openssl] = "--with-openssl=yes,--with-openssl=no --disable-eaptls --disable-peap,openssl"
 PACKAGECONFIG[multilink] = "--enable-multilink,--disable-multilink"
 
 do_install:append () {
-- 
2.43.0

