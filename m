Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1530.1797377999889116823
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=h46sQImm;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso1073395f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377998; x=1797982798; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r4ip1ojhY5bfna9MG5e5wSFy5sM1Fh7y0mIlLy5jV2U=;
        b=h46sQImmP/gS8tJt4RUoy+Oc+8K/sMkgC4borZURzOyTzxFTLeiDU1LiGJWfljNeBG
         gARWSPRB/8w9bP8WISSWGiJfl3rzDfTzGzQRRMpvssGzVinZfJ6NynDkCfN/ht5zZDRm
         2swzjdgfv78eai4Vv0w0tUU29y/QCfPl+6SuYolmoSQlr9GHWpGT8617boX+xpbtUczn
         GtnU6nyYsgW43i3HCHyrHpVI2dOO4Ral2mUkAOEAXe7RAwI/I1X/8z2R+VIsQEPO5DpC
         iHoiNyXz1pQet7obemKL60j8ADduHsR5E8NSAG0tsKEUrR4PnRUOhNnhrzh8gpeZQx8V
         bLVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377998; x=1797982798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r4ip1ojhY5bfna9MG5e5wSFy5sM1Fh7y0mIlLy5jV2U=;
        b=poAShy6x4H2XxHtS7SjJj9cLDFPREQctUog8kuYnaMg+trzI2Ry9J/3Ko3LJs97BIz
         1bZBmvdCb3PD9VsFKaEKue1CZVmPvJ9IOg7eQoQhM9MhuiGhVk+u/KBSn7c3JnI7fAFI
         7/1nmCl3Z1fV9lnQeuZZjZ/rZb5xXBVBJfltJWoEu/8wuZId7AyzzwlCIEqBSUv+A1BD
         3uNsmBziqeUoGpVOLO2agEKN4V0f0Xj/HVyARq6y4YeULaSGwUF+/BF1ZHKr9F7++hNm
         7USXAgSyid9rr+5CmbLa/PMo2frPhUP50jZvQ4urMTkZJg2Qyxyb8k7XL6EQ0uvO7fIU
         X5QA==
X-Gm-Message-State: AB4q+uGUXGIFRDp+jZJHHSHymSdRGm8OKlIWla4HjHUJAM7ARXhHNYhL
	xc0y/pe3CM7UonV4fl1e6xG0MbeOnjPYlSKdUfLDoS9XZY6eS9ECj7rHh1vsfCYG8qtEKAgflV+
	hUAkuzww=
X-Gm-Gg: AZFdTZdy8dVOxpwYOe1/L+n1gSqBKjrlHDQRoe22doURXz1dacxzImXgDvdhQFBHeZ2
	YOn8z+1HQ/BI5LmN+Ze1p2taqBKyECmdezTVoOD0Ab9zuXn6xsGnPVNA1hItxJi5AYydok1sCEn
	6NbT1qEHmF7cB+LmPwM9Be2GO3vIQdq4PPEgx7Xq3cvIkDusjc8pW/EbZbblpryZ5wPnZgmMthf
	YJdZuZZq/tikSjenOWIwp4UZ6vGTRN/rqS5UuQ94LHPj7EVSFkS43Zf10iuoR8ImDZetntWzbDu
	5LI25ymxxdiCjRFIC37EjmvO1qF5x//phuzs9zxgn26U5zb55TInRk7Cbag061/8rpGucAqyaBr
	Qgjmtslu3AMekNOtZ0j5Sk2YyrfB50Qj5+DI0dYgPaTP/b5sUmbuNGdAh9VZA+YncPZewCNNQeF
	WfF7mNeiBIlbaGmJ0us8f6ffJkz+0jK+NvD6ofdMu3Pbic7EZlul5IxfTGSErZ0p9hXH0Kt5dIA
	BlHEGAa26xRY1zPcjUGFJBf/ulR0nnwO+F+953YkkUMnhiua/uQMFj2h7ntcf6id2Qkm7qT94s4
	wts/4usx8tW9pn9wn7cPZO5JLOnjixoJO/ungsB7V5bLDzFOVBn4IfTRGT0pfiuN3DWslIPsH9f
	Ml0jIAelvLR1gyPp+7i/p7St0o+FVMimFIryFJfplpwsHadNQPA==
X-Received: by 2002:a05:600c:8b86:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd936cc2a1mr7746625e9.29.1797377998426;
        Tue, 15 Dec 2026 15:39:58 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.58
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:58 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 42/78] openssl: upgrade 3.5.9 -> 3.5.10
Date: Wed, 16 Dec 2026 00:38:37 +0100
Message-ID: <353954296793a37373a637852d9eb2c64ea53e64.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252999
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

Release information: [1]

OpenSSL 3.5.10 is a security patch release.  The most severe CVE fixed
in this release is Low.

This release incorporates the following bug fixes and mitigations:

  * Fixed out-of-bounds read in TLS 1.3 key-share processing with Suite B flag.
    ([CVE-2026-35190])

  * Fixed unbounded out-of-order fragment reassembly in QUIC streams.
    ([CVE-2026-84785])

  * Fixed possible NULL dereference in non-SMTP DANE clients.
    ([CVE-2026-84786])

  * Fixed use of uninitialized stack data in QUIC automated peer detection.
    ([CVE-2026-88822])

  * Fixed AES-GCM-SIV AAD forgery after a zero-length incremental AAD update.
    ([CVE-2026-88823])

  * Fixed use-after-free on retransmitted QUIC `CRYPTO` frames.
    ([CVE-2026-95691])

  * Fixed out-of-bounds read and incorrect IV length handling in AES-GCM-SIV.
    ([CVE-2026-95692])

  * Fixed use-after-free in `PEM_X509_INFO_read_bio_ex()` on stack append
    failure.
    ([CVE-2026-107493])

  * Fixed unbounded QUIC `RETIRE_CONNECTION_ID` frame sending queue.
    ([CVE-2026-107494])

  * Fixed infinite loop in `CMS_encrypt()` with an EC group order of 1.
    ([CVE-2026-107496])

  * Fixed AES-SIV silently ignoring Additional Authenticated Data supplied
    after plaintext.
    ([CVE-2026-120666])

  * Fixed relative CRL distribution point names rebuilt per CRL in X.509
    verification.
    ([CVE-2026-121482])

  * Fixed unbounded memory retention in QUIC server for rejected streams.
    ([CVE-2026-124709])

[1] https://github.com/openssl/openssl/releases/tag/openssl-3.5.10

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 ...andshake-history-reporting-when-test-fails.patch | 13 +++++--------
 .../0001-Configure-do-not-tweak-mips-cflags.patch   |  4 ++--
 ...strip-sysroot-and-debug-prefix-map-from-co.patch |  7 +++----
 .../0001-extend-check_cwm-test-timeout.patch        |  4 ++--
 .../openssl/{openssl_3.5.9.bb => openssl_3.5.10.bb} |  2 +-
 5 files changed, 13 insertions(+), 17 deletions(-)
 rename meta/recipes-connectivity/openssl/{openssl_3.5.9.bb => openssl_3.5.10.bb} (99%)

diff --git a/meta/recipes-connectivity/openssl/openssl/0001-Added-handshake-history-reporting-when-test-fails.patch b/meta/recipes-connectivity/openssl/openssl/0001-Added-handshake-history-reporting-when-test-fails.patch
index a74c79303f6..bf0de1b38a2 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-Added-handshake-history-reporting-when-test-fails.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-Added-handshake-history-reporting-when-test-fails.patch
@@ -1,4 +1,4 @@
-From 5ba65051fea0513db0d997f0ab7cafb9826ed74a Mon Sep 17 00:00:00 2001
+From 7666c9200edb3b729e1ddd2346c6be7d5b95269b Mon Sep 17 00:00:00 2001
 From: William Lyu <William.Lyu@windriver.com>
 Date: Fri, 20 Oct 2023 16:22:37 -0400
 Subject: [PATCH] Added handshake history reporting when test fails
@@ -13,7 +13,7 @@ Signed-off-by: William Lyu <William.Lyu@windriver.com>
  3 files changed, 217 insertions(+), 33 deletions(-)
 
 diff --git a/test/helpers/handshake.c b/test/helpers/handshake.c
-index f611b3a..5703b48 100644
+index 39de431..27f3cb7 100644
 --- a/test/helpers/handshake.c
 +++ b/test/helpers/handshake.c
 @@ -25,6 +25,102 @@
@@ -195,7 +195,7 @@ index f611b3a..5703b48 100644
          case HANDSHAKE_SUCCESS:
              client_turn_count = 0;
 diff --git a/test/helpers/handshake.h b/test/helpers/handshake.h
-index 78b03f9..b9967c2 100644
+index 7cf654f..b4459d7 100644
 --- a/test/helpers/handshake.h
 +++ b/test/helpers/handshake.h
 @@ -1,5 +1,5 @@
@@ -300,7 +300,7 @@ index 78b03f9..b9967c2 100644
 +
  #endif /* OSSL_TEST_HANDSHAKE_HELPER_H */
 diff --git a/test/ssl_test.c b/test/ssl_test.c
-index ea60851..9d6b093 100644
+index 27b4415..64a13c0 100644
 --- a/test/ssl_test.c
 +++ b/test/ssl_test.c
 @@ -26,6 +26,44 @@ static OSSL_LIB_CTX *libctx = NULL;
@@ -360,7 +360,4 @@ index ea60851..9d6b093 100644
 +
      return ret;
  }
-
---
-2.25.1
-
+ 
diff --git a/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-not-tweak-mips-cflags.patch b/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-not-tweak-mips-cflags.patch
index cd8906df675..042617e78d8 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-not-tweak-mips-cflags.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-not-tweak-mips-cflags.patch
@@ -1,4 +1,4 @@
-From 0377f0d5b5c1079e3b9a80881f4dcc891cbe9f9a Mon Sep 17 00:00:00 2001
+From bab4bbf3f2247ed35e3e30981314064741865779 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Tue, 30 May 2023 09:11:27 -0700
 Subject: [PATCH] Configure: do not tweak mips cflags
@@ -17,7 +17,7 @@ Signed-off-by: Tim Orling <tim.orling@konsulko.com>
  1 file changed, 10 deletions(-)
 
 diff --git a/Configure b/Configure
-index fff97bd..5ee54c1 100755
+index 1b020fa..5d98d19 100755
 --- a/Configure
 +++ b/Configure
 @@ -1557,16 +1557,6 @@ if ($target =~ /^mingw/ && `$config{CC} --target-help 2>&1` =~ m/-mno-cygwin/m)
diff --git a/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip-sysroot-and-debug-prefix-map-from-co.patch b/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip-sysroot-and-debug-prefix-map-from-co.patch
index bfbfedbd67e..231364aaf64 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip-sysroot-and-debug-prefix-map-from-co.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip-sysroot-and-debug-prefix-map-from-co.patch
@@ -1,4 +1,4 @@
-From 5985253f2c9025d7c127443a3a9938946f80c2a1 Mon Sep 17 00:00:00 2001
+From 175ca6bab206b883d1294f8a47298e0e5d352c1a Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?Martin=20Hundeb=C3=B8ll?= <martin@geanix.com>
 Date: Tue, 6 Nov 2018 14:50:47 +0100
 Subject: [PATCH] buildinfo: strip sysroot and debug-prefix-map from compiler
@@ -28,14 +28,13 @@ Signed-off-by: Kai Kang <kai.kang@windriver.com>
 Update to fix buildpaths qa issue for '-ffile-prefix-map'.
 
 Signed-off-by: Khem Raj <raj.khem@gmail.com>
-
 ---
  Configurations/unix-Makefile.tmpl | 16 +++++++++++++++-
  crypto/build.info                 |  2 +-
  2 files changed, 16 insertions(+), 2 deletions(-)
 
 diff --git a/Configurations/unix-Makefile.tmpl b/Configurations/unix-Makefile.tmpl
-index 09303c4..011bda1 100644
+index 5bf397e..1609656 100644
 --- a/Configurations/unix-Makefile.tmpl
 +++ b/Configurations/unix-Makefile.tmpl
 @@ -514,13 +514,27 @@ BIN_LDFLAGS={- join(' ', $target{bin_lflags} || (),
@@ -68,7 +67,7 @@ index 09303c4..011bda1 100644
  
  # For x86 assembler: Set PROCESSOR to 386 if you want to support
 diff --git a/crypto/build.info b/crypto/build.info
-index aee5c46..95c9577 100644
+index 058bcc5..52636bb 100644
 --- a/crypto/build.info
 +++ b/crypto/build.info
 @@ -115,7 +115,7 @@ DEFINE[../libcrypto]=$UPLINKDEF
diff --git a/meta/recipes-connectivity/openssl/openssl/0001-extend-check_cwm-test-timeout.patch b/meta/recipes-connectivity/openssl/openssl/0001-extend-check_cwm-test-timeout.patch
index f6eb28069ac..eabe26f401e 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-extend-check_cwm-test-timeout.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-extend-check_cwm-test-timeout.patch
@@ -1,4 +1,4 @@
-From c7000672296f4c367341aa3415f26c4d9f5e4749 Mon Sep 17 00:00:00 2001
+From f5a6075178e0a8c1165466eb59570c9c6affeb46 Mon Sep 17 00:00:00 2001
 From: Gyorgy Sarvari <skandigraun@gmail.com>
 Date: Thu, 23 Oct 2025 11:24:36 +0200
 Subject: [PATCH] extend check_cwm test timeout
@@ -15,7 +15,7 @@ Signed-off-by: Gyorgy Sarvari <skandigraun@gmail.com>
  1 file changed, 5 insertions(+)
 
 diff --git a/test/radix/main.c b/test/radix/main.c
-index 4a1e886a71..39f8c61ef9 100644
+index 0f3dc11..d925639 100644
 --- a/test/radix/main.c
 +++ b/test/radix/main.c
 @@ -25,6 +25,11 @@ static int test_script(int idx)
diff --git a/meta/recipes-connectivity/openssl/openssl_3.5.9.bb b/meta/recipes-connectivity/openssl/openssl_3.5.10.bb
similarity index 99%
rename from meta/recipes-connectivity/openssl/openssl_3.5.9.bb
rename to meta/recipes-connectivity/openssl/openssl_3.5.10.bb
index 06e25a61587..717be4358a1 100644
--- a/meta/recipes-connectivity/openssl/openssl_3.5.9.bb
+++ b/meta/recipes-connectivity/openssl/openssl_3.5.10.bb
@@ -19,7 +19,7 @@ SRC_URI:append:class-nativesdk = " \
            file://environment.d-openssl.sh \
            "
 
-SRC_URI[sha256sum] = "603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a"
+SRC_URI[sha256sum] = "809c73022dfbda5dc7c6c6908cb838d59cbbace61c02f4e6b5cbf0b3c456ca03"
 
 inherit lib_package multilib_header multilib_script ptest perlnative manpages
 MULTILIB_SCRIPTS = "${PN}-bin:${bindir}/c_rehash"
