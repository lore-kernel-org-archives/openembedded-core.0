Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6437.1796559836046154155
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 04:23:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FFDZGDov;
 spf=pass (domain: gmail.com, ip: 209.85.128.47, mailfrom: eli.gavril@gmail.com)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so15732395e9.1
        for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 04:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559834; x=1797164634; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsXmGmEbIe2cW6ysfUjVsMAUwj2zrarTxwUFI3HbNlY=;
        b=FFDZGDovnlKYEPht8w8yxTiyHVz8ovGd40a0STCJ33W44UPFns0ohqsxXLEV5m/mO3
         0k4YmgL58DcC5r3gh27ENzR24+4Jc0AAW62KdDM/C6y59vUt0XP0XHkhaA+IsxSqUgSI
         4QjWJctSOGqWMhGo6wEg+toJMJi8myTwclLGTwwN7z6ZFknTgmdXHEc1MZdgs2eCwfxb
         eoVlnPcIcHn9dGbV4K0vZf6MvWgTH5jbwR3gNJmT6kEsuwuepL+dBhQUS/O+Pk61S+Cq
         eP1YT9T1LvC4JwS/UOYCPK8kovmuzNGPuC5TZjMWNEzW9jpwP44TIesoJ5hAcNzE0hZa
         PD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559834; x=1797164634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsXmGmEbIe2cW6ysfUjVsMAUwj2zrarTxwUFI3HbNlY=;
        b=ToVf+H7hC/jK0TKzVcWXcN64bkBtSWe1cj7QZvCuBEo1lorvPXM79aY0K9bUj5T5L0
         qc8aTDBgaL2ClxOtKakbtuORKpxGUp7zw9ghArjU2wVp9MYs+IUSTQtAbZ1pGM9IwQ3N
         Ea//uApWO973C4DFzjQSkQtLieQrA5nZEx5C1RJhNoCl2BwdMLth/7T3o26Z65rIeLRh
         savej6B/q/OKJ9I2NVccbyQ/1we0MgkYBDZzDFyzWrrDtAM0hkjqzpD5jNi7Y2kcbybd
         ntVRtM+JvcZyuBzdI7eRRne9SIs1v37dkbkMuFHbPi1UWPXd9MQuvrM+77nj5kjcrC5x
         V8Mg==
X-Gm-Message-State: APuU4Z/mWy683z6GjT8dgjc8aR/FEXmksRn9Z2Y/qS/j/9QZ9rcx4I9z
	99EkMLtduT3oahBedFwYX3pb3DTFmnLG2Hqu04VvRS8CkBoJ0gAxmT/976eSch8J
X-Gm-Gg: AZFdTZeAvg8dPfI96PxH9Iu60IJahhFD77szT3qjj/0JvQ7u3zYNstbPnEEiPC/FYB7
	tzWdyxJ2kR3b6X93idGuyJfqtaWlb8QCyuVO1VhRK1zsl7skKRKgASgWHK6RiOsFyMSoVtgZ/Qv
	WEfyLWtKrT4YQpMYxw90Syeo7X8cDAfdhUECTC2kxEDyMH3DbF8cpGoiBSk2QMclzwxFTuV1yKK
	lWhAdpPzI0rNEkqEbBLupqIWvpkKld6wJGo6w6h44zQSovZ7ctpYu5U1dLbbclHZgzvPA5dyutt
	DWTjwMvMpaOLPv0Qg6t+JEczZICebxWXvT1iiS0u18OfjZ3MPJQrDSPjCiLV5ImBfX6sx3GZYTu
	MPboED0cdw4X4vvIv7Y3sC8dvOQSMJ8SDCPVkCxGxfXfGQ/s1U9TFvXT/gvdQLeE96q7Qpyn2X9
	Q1rweZaoGbNqOw+fBrqgBMCk4+n1H2C0AI8ySoL+e0Y/vsCeP8PPqT9J0L9Wrh+hTBozO0AfO+u
	E3/6E7vUMhGPHe0RCWonIK+brjoJ4oHoKxP0qCb5K3YnSll9FwDOZ3PkGUqCg+l8Y9IjW4gSx6E
	/SKwyFnpQQkHFYPa2ysMmubX3IdjNgPmkgUuLrZPq7k=
X-Received: by 2002:a05:600c:4f04:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bbeb90c4famr154222065e9.34.1796559834346;
        Sun, 06 Dec 2026 04:23:54 -0800 (PST)
Return-Path: <eli.gavril@gmail.com>
Received: from localhost.localdomain ([104.30.183.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac2afsm208136895e9.12.2026.12.06.04.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:23:54 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: paul@pbarker.dev,
	thejas.raj@windriver.com
Subject: [PATCH] ppp: Build without OpenSSL by default
Date: Sun,  6 Dec 2026 14:23:51 +0200
Message-ID: <20261206122351.491519-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 12:24:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252123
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

