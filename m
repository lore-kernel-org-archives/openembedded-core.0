Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24873.1798670676567769310
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 14:44:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=av7zRLiF;
 spf=pass (domain: gmail.com, ip: 209.85.214.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so42388305ad.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 14:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798670676; x=1799275476; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPgHQ0U+M/9qRKSKmXYk0VcVTRyPOrkIci2J9NVdD3o=;
        b=av7zRLiFwYuWocrZOaDPHglDurMJ5mNA9T1Djx0ItH5KZoPhcHw4+pDF5S6iP5JqC1
         AXpPOPdhqbnzRp9gFf2yWUKyZJ3DqNaI7R/sZ4OKch4yvpF+SR0xDRoJXiDYZIugWk8Y
         e9YAqOtPA1cMd+zAeRyeu0g2LN5Q2TbYOKHOf1O7xWrFJfpZ3w/tksXDxVHrq9Yli1RI
         SFc9nWJ4WnECNxooqQX1nr7JwdUEnljrYlCL1uC0KBswECBMZ77PWgV7wMoQVhdNsQrG
         mCB/9oAzjWMXCLJSMqEGxJdsgiWt+xXhd6YvU9o37+LfOvpBFHFZbmgDtxmyVOHjxeYN
         3VyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670676; x=1799275476;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPgHQ0U+M/9qRKSKmXYk0VcVTRyPOrkIci2J9NVdD3o=;
        b=hDJ5zXhIKj21o2F0RZnDNw//N96HrIgS/i5tzIgE25+sPvNMno95Hr+R/RmUlHcUZq
         DGAw/N4kDbYNQDf+uV3LrhCfZJH4onY//+jHcugkd2D9CWxrcKHEmj404N6aoegoA97d
         /m0hgFChL4mW3TzUaWscA+7grFBdhvG3+wPXFXAxYjDC2QoA/s+jbQn2iTjDTxIhDQfh
         2Fvuj849sKDF53ONy4pIF2oKE4ARduFKBV+yr/agpF1EKtvr+6sc3A59JrDfCXXir7do
         xz2itgdxdvG7zvmzUBY4DQO7wwSU2OS0d74/uK96MGaTPKCKiR7NG+JcWQj6LRRkdxp8
         VXtw==
X-Gm-Message-State: AB4q+uGcwsi+GKWwRK2S5eBXiks8JsWUYgZTu0b8QkuynRFspGMh96Jz
	83NfHjauhd6xnMKlg8v7dc/VOBrTTZetz9OmJucK4ULlrwbxHbFYU5npr1KHbsCo
X-Gm-Gg: AZFdTZefG6wexWLzgFCFm/cdU3DyMGRKsWounL8gF8aDiKkO+LakRQy+S+MKnuMcu7l
	Lw9JgMGfjefKQh+bnFHDE91VPlQwGDbRqATu6jcp02QfIxYlX+bCatMHXiFT4+f0wTpikuaBDGr
	pB1jpT+YvStGSSPWVARjEcchLJRlTdmqxqEFlbpQzOHmNwRN3W2F+FPvElli0yXUZ3hemKgo/yb
	F9jfUL19umbmKs+WCQqKt1xoYzMm/SYEXwzUROCEao1EFe3TA0CKR9zdZ585jrEXaCs1E5XG18Y
	Jh2JifPZK1VcgoucozLnCAo2jHvMLuHe1oRcqYmEZFSocnp1W7iGn1qw0ZF6q9gr+1yySxlxDa6
	eAiYzFuVf1Hag9pLE6XEB3HLq5QTBN+L/GuFC1xFv58YukzOnKyFiiruJvGSV7q8zIiXofAPnNH
	uEJ4wSusZZNmoV+0q8l/Mj6p59k+3zAPn+tf6Xuxu4Vjh8SkwjgJFxXSPxm9q/7bhJcqqAsEP4E
	veFCm+drWYkVsgRi/nXOez4SXWrQoBKOaFoN5gqSIXxih/s/M7lfRheJI2GiZ3eLOOr++QZzJ6v
	MAJ4E8V726WDg0yXHMb53nWQO3b6k6hUbBJI3JqctSPoSYa9xCnIX/AnPAvydESyB+bluqrrW/i
	ExSt1k5iC1i5mfvXOqhVhW0RoUnJh14Vsrlmj3UIzHfA+
X-Received: by 2002:a17:903:41c1:b0:2e6:f3ed:a551 with SMTP id d9443c01a7336-2f77213cc78mr149984585ad.8.1798670675896;
        Wed, 30 Dec 2026 14:44:35 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f720de1eb5sm226906735ad.40.2026.12.30.14.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:44:35 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH v3] mtools: upgrade 4.0.50 -> 4.0.51
Date: Thu, 31 Dec 2026 11:44:15 +1300
Message-ID: <20261230224415.1557914-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 22:44:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253867
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Refresh disable-hardcoded-configs.patch for v4.0.51

Improvements since the 4.0.50 release are:
- Minor manpage fixes (contributed by manpage-l10n project)
- Fixes for dealing with edge cases and bad input

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../mtools/mtools/disable-hardcoded-configs.patch          | 7 ++++++-
 .../mtools/{mtools_4.0.50.bb => mtools_4.0.51.bb}          | 2 +-
 2 files changed, 7 insertions(+), 2 deletions(-)
 rename meta/recipes-devtools/mtools/{mtools_4.0.50.bb => mtools_4.0.51.bb} (93%)

diff --git a/meta/recipes-devtools/mtools/mtools/disable-hardcoded-configs.patch b/meta/recipes-devtools/mtools/mtools/disable-hardcoded-configs.patch
index 2220295f84..a0b117b8c8 100644
--- a/meta/recipes-devtools/mtools/mtools/disable-hardcoded-configs.patch
+++ b/meta/recipes-devtools/mtools/mtools/disable-hardcoded-configs.patch
@@ -5,7 +5,12 @@ Subject: [PATCH] Disabled reading host configs.
 
 Upstream-Status: Inappropriate [native]
 
+Refreshed for 4.0.51.
+
+AI-Generated: Uses GitHub Copilot
+
 Signed-off-by: Ed Bartosh <ed.bartosh@linux.intel.com>
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
 ---
  config.c | 8 --------
  1 file changed, 8 deletions(-)
@@ -18,7 +23,7 @@ index 2433457..3972150 100644
  	memcpy(devices, const_devices,
  	       nr_const_devices*sizeof(struct device));
  
--    (void) ((parse(CONF_FILE,1) |
+-    (void) (((strcmp(CONF_FILE, SYS_CONF_FILE) && parse(CONF_FILE,1)) |
 -	     parse(LOCAL_CONF_FILE,1) |
 -	     parse(SYS_CONF_FILE,1)) ||
 -	    (parse(OLD_CONF_FILE,1) |
diff --git a/meta/recipes-devtools/mtools/mtools_4.0.50.bb b/meta/recipes-devtools/mtools/mtools_4.0.51.bb
similarity index 93%
rename from meta/recipes-devtools/mtools/mtools_4.0.50.bb
rename to meta/recipes-devtools/mtools/mtools_4.0.51.bb
index 8e322a0608..f6b009c4d1 100644
--- a/meta/recipes-devtools/mtools/mtools_4.0.50.bb
+++ b/meta/recipes-devtools/mtools/mtools_4.0.51.bb
@@ -24,7 +24,7 @@ RRECOMMENDS:${PN}:libc-glibc = "\
 	glibc-gconv-ibm866 \
 	glibc-gconv-ibm869 \
 	"
-SRC_URI[sha256sum] = "f3a58e6cfc2634b03c240442548e3b00103692357afc28e1e7104744dd6478b5"
+SRC_URI[sha256sum] = "5771e1d400ff754fccb6db31d2c69e6c246ef48c427f1338844747ec85eaa5b0"
 
 SRC_URI = "${GNU_MIRROR}/mtools/mtools-${PV}.tar.bz2 \
            file://mtools-makeinfo.patch \
