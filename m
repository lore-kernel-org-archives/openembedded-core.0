Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8404.1796855590442424297
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=PgWfM9gb;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so9840855e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855589; x=1797460389; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=es0O+4jf/WYqL/PYtNlTs8RnAYyBCSDXeS24tPZZd2E=;
        b=PgWfM9gbB3O7g4GJkttWYULijuN+qBwaRSjEjuPj5C3JP0Pg8CpCKlNGo3EiTg2qtN
         iSJV/OmorZ1DpWCmkfk9+fsbsUKhWyOCzXqBWJ4UqYOXgCe6CY4SURJHRvOgBH+tR0Bm
         peTETm5qMXNLHVuA1ryun3DZThLRMtwz5+KafeS786akz9UvPmZcYLH1SVAWHU+XeIbr
         /j8tKuubbRgo7w8ycwLxPtbesFpUxkjrDXUg+Bb6EErq4RFtHPysL/glV5H+6q9V7Mj2
         bvzSgCmx+lfpUVJDYsgBY1CGL0pCoP26keFFKHM7kZIn0KlUODxmtJPuPXJrE4qReD4p
         ugnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855589; x=1797460389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=es0O+4jf/WYqL/PYtNlTs8RnAYyBCSDXeS24tPZZd2E=;
        b=dm75tFU0kaI1kat4BxJAuni0o22/yF8mAAnH19RIYFFZAoalKNbtKpwpVvheD1mqlB
         qK250N8wRTe/RE8FTBOwWiU61fkdlVnMEsoMYXPSBFkQPYBIXjlW0lYO6kwQRL2y0dqD
         gwTm08U0D+jVEgZ1PyXoqb8JTGOirpufReC7fLzBW1XAo0I6je1gjpkjzI20Q+HiMAbu
         L/TdhiBErsPWqQzMS1xC6ZIkp2DwfNBnZnCDigRO4Xvb6L9UaYLJNbMUftqi5sRxeO28
         tWOMxfKJwXm5/PLAm2R3KDW5xM05INQLHeVb3nDl+fK9g0jSBTRRxdlclbD029hVqCsh
         Y9vA==
X-Gm-Message-State: APuU4Z+v38rSAUZsIjyq5XzWU+36XYusjZyRzzDwZVmIliGpdYEUw0VK
	NuxvCmjheLNAU0mQw639QhSQxYS4lEu+5ZFpu5zL3Z9K8kQiTH02GtSpnI21yTikS4BDPnHeY8I
	viDwvpEg=
X-Gm-Gg: AZFdTZfiJxYKuuBFOMza2xUKraLEu4mPZsEa4BuS1aUS+Ix8sV/i3T4BZNXE8F5KDKb
	nGSyxjYP2n9QxQno6Jf3tUru0DW+/Ra4w+pq0gB5pD5WqrMEAGqkjjjhDrzNPhoDVGwti0+rvIN
	K1e/I2huZ3AmvYTv4Jh9enULbysmOl83XOPDhcESAP3HrhoG5SRLeb/tuoYD7hQfn71Kh9q1viy
	8riLz6fCKJwt2ninnyx5mCcnK7P8sZSuq1UTOh1/gFWpBeurh061hUcG1/ytYZE2MldpWvUZcRr
	u05Yv132tSCN4KvfCHjFlsvGJ8CxiogyqDUoiVITUt7OQyy95DiNBBTq9k7u2S6fC5lIJv4giz6
	uDJpNo9pB2/hlaUPAgIRxyG2bRQwnz5Y7K2HLvkOX++o93nLki0A8Kg/ToOpMBiJD8zo3azSJOu
	y1AeZzNcJP7wtJ5GXZ/w/FB9yEs+h/JM80uBBWjpe+UfIpVPWW3VC98prj0YLdfJpOxA095/h43
	oVy4o9pLrc5BN3TsXfMtQgupY3HN0sCtH8tW9VUoz4obopXLGBPvyKOAe8fQv4Q5TLJXTlkH8pi
	isXCGd9Z+9Uyh6lzGMxU6040e42zl9y8jCp4W5YpY9rkaBrlXWNFWt0F6aWz9Q0yjh6olvDs+T2
	lT5zv0yOMPhvwxFN1E2hbU8qRYcBG
X-Received: by 2002:a05:600c:c104:b0:4bb:e287:f4f3 with SMTP id 5b1f17b1804b1-4bc151a4671mr18176615e9.15.1796855589023;
        Wed, 09 Dec 2026 14:33:09 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.08
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:08 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 58/76] pseudo: Upgrade 1.9.12+git -> 1.9.13
Date: Wed,  9 Dec 2026 23:31:59 +0100
Message-ID: <85978d15efc60df724ec87ce1f6a7e94655f5bc4.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252464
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
