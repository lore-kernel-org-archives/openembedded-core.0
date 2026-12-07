Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6890.1796682252617224662
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 14:24:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KFm7XdCK;
 spf=pass (domain: gmail.com, ip: 209.85.214.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f07a960666so38879895ad.1
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 14:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682252; x=1797287052; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/stFIoGsv+Yea+jh8LPPdwSbQYEoEgq3X5X4Y/EDrAY=;
        b=KFm7XdCKOnWXLjZ1HT2bHV6fSUAzqr8MAwl3bftaqYHsgtKzyG9iuSyZL6OuOvJm9h
         0bmVqbAygUEryiMWiAKa/Fw0BbHLzfIc5C+znFZGtd4QpTd0skro3qHeke9cL8t49QKJ
         xQgE0SZhu1EnsZbiVknktkQwME2+GrXqHdmGuwnANVBBC2qobchqyxlSAO+pctk8hqhO
         7ozvbOqZQIu8qAr9etYGRN9MlIor3fGmj5jmnrVLCC8608+DTbcRZBCQ9+1Bj1qhvQTb
         RZ5ANM5qnRix+NEMzVAj5SsWeqNr3RUs/K2gV2xpePsV89vnfCvM9RcW6P1/mx7lk/f6
         sNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682252; x=1797287052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/stFIoGsv+Yea+jh8LPPdwSbQYEoEgq3X5X4Y/EDrAY=;
        b=flSouSY2mNUZoU7gkSzF17ytt7ikOHv6jhq4WsisidX6ygD8wK1GytVc9+yO/3YewS
         axgS6ZFrHf35uxCDLf3u8xVn3Ly/HeEqOTw5nwE6HspVFj5jEFxx89AY2Ki6YZEMOPsG
         qVObQJqAcSPRTD2qIJ9eVCfVMoCojlVV4BmfD/DC3H7YJushjKSDFFgWFeOKUdlfPATl
         VdCq1zvrNOp76qZYTBH9nF3psy+EEEi9rr9Hi5SWI3CU9T8FZSthjx8XvX5eMK6RCGpz
         oh9YzrckMuIFA/dQ+2ECLpoe6VbzZX1IVoGwjJEHjIlquFkOFE2iCDAnVt0EkM3ZLjBW
         ho1w==
X-Gm-Message-State: AB4q+uGLihw8YqkvdadYUH5LnRmSoYdx2+vpnpX1++79ceZP1nDIW6tm
	OE9BqxxCVglq+ANgBLXhgsIUgzzesPQd6dTFVdOWIkyoJwG+8bwVG41P+BfJpm2V
X-Gm-Gg: AZFdTZcLDM4ERs+wnLjkxfg7c4ws4VTfu6rlTKc81vDlo780K2MW+3AMPpgYOBXjV0C
	9jCsS7NeyVR/Hok8mof2J36SdphdxFjDjz4o6pflVL/5b6dZQjAsw/5L3YLjsJSc57HaMsDMlDr
	t1AjGcOEouANF+PWvCKV4aXslVacgQku13Svl9OVYeqQa7Zp4cPQvwX7qcMXrh+Z+jtsSBsK+qi
	Im2yeGoVkeJAWFTVKjaRbmFDuo3xBKH/Deipd0EMrp7SVCKLVYnxNTvYo1EYtqbdO4+eQJPIvYP
	l9zlfP6ylNCGU4MfA8NwQdsYlH9agP8wzwU2hMOsw+rV4VRfM1l9NuY9ciY52mQRv60A758Z+MO
	nz256Qy0MZZdziIfVI14r5sQsnIPiq2NISCjIC2kyR+hKgC+49qBB8wBURaMxPgu2f3zCKhyLEY
	PuvylGun78O/+n662oM+MIQ3f7S7kRL7c8X9yRrzv+SFhSUdb9ya5ORUbXw+iZdsGvzrf3iJFVT
	VoYpm9HJ4NbpjB/wUyJ0h9VsRlv6x1EQfezEgoHi6OHjZQvyVNotMbEJVt03cKcj5GU0zinFMh3
	aLW6n0XRXTSNzbRSGv67Q+ZL5RxCsmtbfjkR8CDWEIGJMbSNjAzG5WLZ2a44Bb+fIzjfe0mzeGW
	axbrD2xRRiuqe/0fi4zNL1WDk9WQK1jJ4wTG8QFw7ODjmyyU=
X-Received: by 2002:a17:902:f541:b0:2e9:4175:3077 with SMTP id d9443c01a7336-2f1ba139d9cmr122471695ad.15.1796682251760;
        Mon, 07 Dec 2026 14:24:11 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.10])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79422f6sm55464405ad.53.2026.12.07.14.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:24:11 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 1/2] wpa_supplicant: upgrade 2.12.1 -> 2.12.2
Date: Tue,  8 Dec 2026 11:24:00 +1300
Message-ID: <20261207222401.2730081-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 22:24:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252221
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://git.w1.fi/cgit/hostap/tree/wpa_supplicant/ChangeLog?h=hostap_2_12_2

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{wpa-supplicant_2.12.1.bb => wpa-supplicant_2.12.2.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/wpa-supplicant/{wpa-supplicant_2.12.1.bb => wpa-supplicant_2.12.2.bb} (98%)

diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
similarity index 98%
rename from meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
rename to meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
index e0a73b6cd5..79310a78ca 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
@@ -15,7 +15,7 @@ SRC_URI = "http://w1.fi/releases/wpa_supplicant-${PV}.tar.gz \
            file://wpa_supplicant.conf-sane \
            file://99_wpa_supplicant \
            "
-SRC_URI[sha256sum] = "0685fa6cdc89e22e0c90d94f6ae90b12c8f52dbfc41178d61336950e3c8d23da"
+SRC_URI[sha256sum] = "69355cba5418b1beefbb0ab1dee8516ad863b19abab942b22535b6cd113012c5"
 
 S = "${UNPACKDIR}/wpa_supplicant-${PV}"
 
