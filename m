Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8329.1796855584744462281
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=NB2DqR5y;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so249655e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855583; x=1797460383; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6cfkLnoY7h/Cg6jf1US8ppkRugv4g6yRxZnXZEJGK1k=;
        b=NB2DqR5ynGB8UkuWeELxZq1XSakTmpOdT0ruMsiwUHPlT7Jjx54C+GbiLqq6sa1oCt
         0C1af+hvfLeQ14Q2BH4TerO23nftwisTCTe/waG9OtHhBGwjE73z1L1q/OmTmVIJTQ6p
         US9JRtJemjnKofMwSYq0Gv1uds5JCp9ZIIFe7CmpgddTveoq3S698rRYxlKPZe1Cc2O5
         ytN3OQzeWVCUbsMeto13HxjmxbbVCiUITfKQQ4usucxEVaDxeXzP86aOvbTz07wdUzqq
         qnWmUGHl6NyOJ0+sGFxARSg5ffBQvRJiA5b2oQ2HoNkvv9ceA0Mpb/G1IL30qZwxGwfM
         3/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855583; x=1797460383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6cfkLnoY7h/Cg6jf1US8ppkRugv4g6yRxZnXZEJGK1k=;
        b=Rx+gdWpZho6YAEXdWfKC9KyqV2WXzQwCKosKuH/Y8oYfjxCWIVBN3KaBEsnebPiOVC
         mP5Zj3hh1NerQnOBHAay551JVlDzBTk+qb4bp2J4HUxz6hdlUguNDMe15gtZnSiQzlmo
         m2cA4yOIlWWIFt9CaadHBqRKqIeTSMANRiVvakIQrPkg3tCqh9qTKq+KsQQvC1a/nz7z
         6soJfCNO4vF8MMXT9VaSI99+KgdaSm7zctNZfQcxk8gc0kIJ6x8sQ8no6OUcGNR+YOhj
         vVhF/YbIM8MCI12kFHqquAqiohPvV4tZr9ornwwBGjlWliwRWTXsxnqGGaCIzSjobkCM
         WJ5Q==
X-Gm-Message-State: APuU4Z8QLkrj9e61exwxbtCrYIulRb/OJEeUvDw557tj3/DrXMUYleR1
	HBYoL05U/oWChJYXSk6VHCxshCTioFDO4E0gvnSSx5mjJHwU0PPT88X6ZdYTUOm7SBOCNgCrkfc
	rh8RW3MU=
X-Gm-Gg: AZFdTZcSs17+wbWFkBUUYXw2KR7/RFQKKLCOBStIilT3TavKygBsXn2zayCZt5gyfmW
	o54cM/8UjeooA+0gbjMbZSe59JTLET0okwripqbNACLcU0i3HolkCT15MT/rxuUjOAqyfoRqpXW
	us0hOez26hquhcUbA7U5XE+TjfkkznMj695VMPHvfmt7ahJYn4judUDTC02au7CrsD97PCzLU7u
	wF594W5Zg8CAj5BHlP+ZZXwdurVUoq4Ncu9A5lhv6pkqDGPBzkMhPLj6aXhn2QKPKQkEb18Wumy
	DOMypFDNIctXPFnyb03de8npCunlwlOh23BAMQoESOqTX3S1pm7xG47s//k61xSl6sURAsKJDwE
	WVH+4bmCppY8byV7AJALBSuGgad0y9V9DVJyl2DVLLFExt+aZutE4wxxaqt9jvMm7F7WkH1JKm7
	sMirakSa++Q3dPRplz6BISOzDqhv8earJinXcGjCEjnW+A3yNxVFz0kRhBaDvvceCMjv86EOrMU
	3Pq3wrC9OIYjEurLWRaao/S4gyvm6nxcIgHBhaU7xHIZChavMxRMOlb3LjMMB8WjWKlCUlPGBbU
	1Pfj2zFS4u0HGuM9QjkWBnU1Y0iVkfdQbpI5mCrpt+XxaqtQ2toG7RDJbYfm3zmxjEBxRCnBYAP
	uaypt0KvqJCGEbCAftpYNhqstwROU
X-Received: by 2002:a05:600c:3acb:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bc0ed3419emr73900685e9.24.1796855583266;
        Wed, 09 Dec 2026 14:33:03 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.02
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:02 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 47/76] efibootmgr: backport get_entry() fix to return entry once found
Date: Wed,  9 Dec 2026 23:31:48 +0100
Message-ID: <26c01df80c77c062820bda255c269400675ddb2e.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252453
Content-Type: text/plain; charset="utf-8"

From: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>

get_entry() does not stop when the requested entry is found and keeps
iterating over the list, overwriting the result. It only returns a
valid entry when the requested one is the last of the list.

As a consequence, every command relying on it fails for the other
entries, e.g. activating or deactivating a boot entry:

  $ efibootmgr -A -b 0005
  efibootmgr: Boot entry 5 not found
  Could not set active state for Boot0005: No such file or directory

The fix was merged upstream in 2022 but is not part of any release yet,
so backport it.

Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 240b76752421983ef0c07c1becad4a3217b019a6)
Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../efibootmgr/0001-Update-efibootmgr.c.patch | 31 +++++++++++++++++++
 meta/recipes-bsp/efibootmgr/efibootmgr_18.bb  |  4 ++-
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch

diff --git a/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch b/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch
new file mode 100644
index 00000000000..6727498dd81
--- /dev/null
+++ b/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch
@@ -0,0 +1,31 @@
+From 6e85adb6ac0dbab5e1aefe8e262c8260f60b2cd3 Mon Sep 17 00:00:00 2001
+From: kmicki <1463619+kmicki@users.noreply.github.com>
+Date: Tue, 15 Nov 2022 14:37:25 +0100
+Subject: [PATCH] Update efibootmgr.c
+
+get_entry: return entry if it was found before reaching the end of the list
+
+Upstream-Status: Backport [https://github.com/rhboot/efibootmgr/commit/3eac27c5fccf93d2d6e634d6fe2a76d06708ec6e]
+
+Signed-off-by: kmicki <1463619+kmicki@users.noreply.github.com>
+(cherry picked from commit 3eac27c5fccf93d2d6e634d6fe2a76d06708ec6e)
+Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
+---
+ src/efibootmgr.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/efibootmgr.c b/src/efibootmgr.c
+index b980bcd..4b15d6d 100644
+--- a/src/efibootmgr.c
++++ b/src/efibootmgr.c
+@@ -1192,6 +1192,7 @@ get_entry(list_t *entries, uint16_t num)
+ 			entry = NULL;
+ 			continue;
+ 		}
++		return entry;
+ 	}
+ 
+ 	return entry;
+-- 
+2.56.1
+
diff --git a/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb b/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
index 8001496fd0d..8d580830c52 100644
--- a/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
+++ b/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
@@ -10,7 +10,9 @@ DEPENDS = "efivar popt"
 
 COMPATIBLE_HOST = "(i.86|x86_64|arm|aarch64).*-linux"
 
-SRC_URI = "git://github.com/rhinstaller/efibootmgr.git;protocol=https;branch=main;tag=${PV}"
+SRC_URI = "git://github.com/rhinstaller/efibootmgr.git;protocol=https;branch=main;tag=${PV} \
+           file://0001-Update-efibootmgr.c.patch \
+           "
 SRCREV = "c3f9f0534e32158f62c43564036878b93b9e0fd6"
 
 inherit pkgconfig
