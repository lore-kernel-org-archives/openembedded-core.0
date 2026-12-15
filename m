Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1542.1797378007830608510
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=j0OeRjp3;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso1073467f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378006; x=1797982806; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=es0O+4jf/WYqL/PYtNlTs8RnAYyBCSDXeS24tPZZd2E=;
        b=j0OeRjp39kGpCW6CEZMcoNOkgnEZ6nVBb14Rvl968uarDYc0croy0IlRxlZgde8ukL
         eOu8/fmxsqc7Kro9UDbN28wQi9i0mgB6+Ru7loLNhl2mikzl/9v6dR1d7vbr8LlxrGGc
         iNQNDAWPLX4Polo2Bsxh/KV99/ktHjjgujc4plpK4waFxjkO9PRhm8gVCSMVSboLK8hc
         8KGL0MN4tYARJRPf1LRJNwza05LaeZeiSKMztu3Bx3LssOXl0jbldv/GHp1kROMkXD0/
         i37+vbL/uKSEPuE5/n4aLI2zJYxXozWKqjtmXIgaPkLtlPMETjbnLSgvnwl10zrOxCsE
         PcoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378006; x=1797982806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=es0O+4jf/WYqL/PYtNlTs8RnAYyBCSDXeS24tPZZd2E=;
        b=cZVUWvQ0FYQ+i9tvBohzck0A64EejGVEsdbJC3MkhPEI6CpEvn9dsdaaRaPtSf68oq
         XVrSVdeJQFOAr70j0PYo/FNTLLcvPK6kFnS1FLu77g7t8cok1OKYNWQg8w5dLhrdgNHI
         S+ITDUHWErAzeb3rA5niEYlw/YmCS0Vfyz7YRDbPzT44ZWkK/seyPHPEK0zmNCLWDY3e
         2VQoCgG0IciwME8Qd3Ehl5D1rzYjwVcXbzM6gzm9MFwA0NnTyoaziqxCi98lfxwPKULV
         KhjkN+vwkDVqqt6VELbzSFqyAjEIqIWsUGZBia4YJUxMF5AhSstL/bRKJc3APORVNHGf
         fIhA==
X-Gm-Message-State: AB4q+uEv1YuTh1hpXvZcMxfL7lTDA03ur8/QP5Xj9x9Hbeqiwzgkbw2q
	9Oig1i60ZB+mf5lgMxP80xPUrDVDFOjIMzYdEpf47mk9UlrgJPFJIPPpul4bMgfdyUiKXWFOSzt
	iQb8f3Ns=
X-Gm-Gg: AZFdTZebg+v6m8xNjsaqx9+R2+b0myF7jKpizrz2mzsu1erOM8Jt6YnVgS48HbPlt58
	IgShHzQA16rAn3002RW/fq6vSIv5HEodryYMwZsIWQKBXtmvaCfXd7f2gXr1389W5MiauHPdwNJ
	O1L7USBxj1w7lmNQobsoQt4gvJSHFYO4tLcZjgatEhMvd1FV0IGy8SJu2/V2/0PAId8UYaEoGE4
	cG7DKB3NZH/IhS7llbeNvQSL/stMMUSXd99fjOgHXpGEXIv5uaBJiONS7wvLhu4k9DkclOV8qWz
	jv6coEYZHBfmjTAoAbGoOzHY10FULSHiZziVWKgqw35UE4q4FFSTsbN2mEciDnwX744oyRemVjp
	tQlcWp/38waG+MltykGre22mhdC8SIgr4hsaQmjeSndcb6dVm9hKtIJjp8cs+yz3r5ZfqBNhKFh
	LhTYwO0XnxgkKQXRqm9bwEvNJ0A6vn0ty35e7+LL3T04h37nX78PU8LEKe+QvunBUsOzUSio9xE
	lo+8+ThxeWUgH54MKWAvDSFEkxlt4T9mOxaivQBofLZLfZedw358Z8dA1yG4e91NP8wi1pJyeAa
	LbgT2i8NXGKWTniPRJXvICsmtkMOpOhEduN0Xa0ZndfH10TaqvAlxyWMWYOnPyS6ylVbL171sQN
	zoHUt7yn+yTtVNkRYk7vUnxkQ07q1uly44T9gdLkla6Oyk5Ts+Ko=
X-Received: by 2002:adf:e198:0:b0:4dd:46df:f17d with SMTP id ffacd0b85a97d-4ea7efb142fmr672143f8f.40.1797378006368;
        Tue, 15 Dec 2026 15:40:06 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.05
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:06 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 58/78] pseudo: Upgrade 1.9.12+git -> 1.9.13
Date: Wed, 16 Dec 2026 00:38:53 +0100
Message-ID: <918386bc352aec15ede4b0c7439544a6713714eb.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253015
Content-Type: text/plain; charset="utf-8"

From: Yoann Congal <yoann.congal@smile.fr>

Changelog[0]:
* test: Skip open_tree tests when the function or syscall is unavailable
* makewrappers: Don't generate unused _int paths with noignore_path
* ports/linux: Don't require <linux/mount.h>
* configure: Require GCC 5 or later
* pseudo_client: serialize path changes across clients
* ports: hold the path lock in create and metadata wrappers
* ports: check created files under the path lock before recording them
* test-parallel-ops: Add a parallel create/rename/link/chmod test
* README.security: Add information specific to file/process security
* AGENTS.md: Add to assist future developers
* Declare 1.9.13 version

[0]: https://git.yoctoproject.org/pseudo/log/?qt=range&q=e627b0dcb639f387db935fae1f9b93b30cded5e1..pseudo-1.9.13

Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch | 4 ++--
 meta/recipes-devtools/pseudo/pseudo_git.bb                   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch b/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch
index f42b32b8d9e..1540ac78e1a 100644
--- a/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch
+++ b/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch
@@ -25,7 +25,7 @@ Signed-off-by: Hongxu Jia <hongxu.jia@windriver.com>
 diff --git a/Makefile.in b/Makefile.in
 --- a/Makefile.in
 +++ b/Makefile.in
-@@ -120,7 +120,7 @@ $(PSEUDODB): pseudodb.o $(SHOBJS) $(DBOBJS) pseudo_ipc.o | $(BIN)
+@@ -123,7 +123,7 @@ $(PSEUDODB): pseudodb.o $(SHOBJS) $(DBOBJS) pseudo_ipc.o | $(BIN)
  libpseudo: $(LIBPSEUDO)
  
  $(LIBPSEUDO): $(WRAPOBJS) pseudo_client.o pseudo_client_scanf.o pseudo_ipc.o $(SHOBJS) | $(LIB)
@@ -37,7 +37,7 @@ diff --git a/Makefile.in b/Makefile.in
 diff --git a/pseudo_wrappers.c b/pseudo_wrappers.c
 --- a/pseudo_wrappers.c
 +++ b/pseudo_wrappers.c
-@@ -100,10 +100,13 @@ static void libpseudo_atfork_child(void)
+@@ -101,10 +101,13 @@ static void libpseudo_atfork_child(void)
  	pseudo_mutex_holder = 0;
  }
  
diff --git a/meta/recipes-devtools/pseudo/pseudo_git.bb b/meta/recipes-devtools/pseudo/pseudo_git.bb
index 02e86799f7b..cca7c2d11fc 100644
--- a/meta/recipes-devtools/pseudo/pseudo_git.bb
+++ b/meta/recipes-devtools/pseudo/pseudo_git.bb
@@ -12,8 +12,8 @@ SRC_URI:append:class-nativesdk = " \
     file://older-glibc-symbols.patch"
 SRC_URI[prebuilt.sha256sum] = "ed9f456856e9d86359f169f46a70ad7be4190d6040282b84c8d97b99072485aa"
 
-SRCREV = "e627b0dcb639f387db935fae1f9b93b30cded5e1"
-PV = "1.9.12+git"
+SRCREV = "26afebdaafa416eefa51553fc28d827719c5aed5"
+PV = "1.9.13"
 
 # largefile and 64bit time_t support adds these macros via compiler flags globally
 # remove them for pseudo since pseudo intercepts some of the functions which will be
