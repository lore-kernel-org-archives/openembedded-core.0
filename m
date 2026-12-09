Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8408.1796855593279977937
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=inZZsLk+;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so385765e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855592; x=1797460392; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OVsVgkBe6ZSznmhloKTQ6b1OqkV1qWB8KTfYjxsK4e4=;
        b=inZZsLk+zEGJYSF+ANbqeO98CQgYb1p0wggxI36Breup47ckXuBFpXke9FIOL95I6v
         NJ6tVtL1VNoc/J+MHnzK5mNAkUBhzDZv1E+DN/DSc8SInIgd/nGCS2/tM5wmTeItpvrv
         4TKPCRCpfbN65bZTSrlpsl3p3vzTFUuV3h5cJy7BtEmizhD2Mnu4/3wJ7d2bPgvxJ71Q
         9AKi2l3Dmv+Ouvim0MnitNXh7JmdfR7PkFJH95EKIFk1EfBwdygHPBflOhpcgFiHLVcO
         sKKxMRrjMXtq+UQmgA2hQD82JgIQtDIxYvHMJ+8DiQyEIGHdFV11G4Y7CIpolwrw4SgZ
         eX5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855592; x=1797460392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OVsVgkBe6ZSznmhloKTQ6b1OqkV1qWB8KTfYjxsK4e4=;
        b=iq5YIUuLh77c9duSUYGbad/KiU51kmWt+8fgbTrQte7rCYVSh+Ry/TuDyNGTcaefna
         f29vrE/wy4IakJFZSX0TvDcrM48gC3JQKVtkFPmB1JA4egR3lTTj/onWyfgfHsipHU/v
         yxLf9r5++rpATjPnkjmlsS4uX59M7/WFjH3sX9fnY8fESbc5KFUST+RBk4s/aMLrG1HW
         SMc+WTwfC2tnTw7J4nUMAQxg5id66aSunMplhlM4U4xjZet4uJ43U/Hwg2gtSDPLUFnU
         JyWI6CslP1IjSzgjFZtud/U5168wCvbfJXH90bNFBipXzQr6hEmSQd17QqgmPF8tbcPL
         Sxaw==
X-Gm-Message-State: APuU4Z+nR5iOaI+mmmJtusbGohDcdrv7p1ksH7w8UIwhP9G6JOzuD+P0
	BRANqSC+6ig6yYFPaenmJ8fz4XHKwlEzzpDRBOAnIFXSXZYdEl0qgaRbIXm4r4mVd3Pc4gWqO0F
	wD3GNMrk=
X-Gm-Gg: AZFdTZfzSj241++DsP4kG7V6hqCkvHGGqUkewkSVeZVeQ1lv5y0Vs5PJHbi4jN7fZev
	62C9fwWqfMXMvLazsZj3o7M8PZ8JabKr+9yh0s0dTX8sXq1qaaEUaXBlAAvHUDLHft/WsoPy9A0
	EdAWgBsuX316tMOIANnjqpSkgwQKSsoMYe258L+qSD1QglaTr4W5RovCsDgmGjRDuULEEem3fdy
	x5RLg1xzGgLNZyhU4kF+vCnMdghZOVRl3DCvoFHuGO+gM6qAZOfNi/q0DwEpzPf2XaP/e02RvmM
	unZHSqm7mqmgprYK/K9PE5envKygKOpcLGoh5ATFodAEYDhmaDkbt9fe/zKizBVNNgkcAHQLMSn
	hPt5PeJoQrnQPvfhZxvAMowRK9VV2siTv9/mEMhUYFsPomrpBKXHn4yPaPBxvxt5cBp5EMr+N6C
	4zJO1V+2kk93aFIHN9vOQFr6jN2V40ZBMiWZWyQC6jnoH3l5/JT9yWhq5eQ163zNZ6NmmUKgTqF
	G/3tddTmQ2pGKboBcHeRqsOetjq8VQ+Z7vw4Ju8Fd+igAcQL9jQ1sFYuYfgv/ooTCAVsy+6OYSV
	uaZKrOMwOIqDXzZc39My1DokIwUFz7P8/uW0GV3V4982zxtrC4WKHQ2b8i5KGsu3/AHOGzIqyg0
	iaBYzMJsiENOMVkKNnijFI7meTzyjaQ==
X-Received: by 2002:a05:600c:a118:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bc0ed42ff7mr61104865e9.26.1796855591869;
        Wed, 09 Dec 2026 14:33:11 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.11
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:11 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 63/76] wpa-supplicant: set status for CVE-2026-137307
Date: Wed,  9 Dec 2026 23:32:04 +0100
Message-ID: <87f9094a30b8b1a088cf4b3684c9791729696189.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252469
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

The CVE description says:
wpa_supplicant 2.7 through 2.12 with the wolfSSL backend ...

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit fa3792dc065014b4e3600c23a6430443755b442d)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
index 516699df46d..9e7d6577d31 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
@@ -31,6 +31,7 @@ PACKAGECONFIG[mbo] = ",,"
 CVE_PRODUCT = "wpa_supplicant"
 
 CVE_STATUS[CVE-2024-5290] = "not-applicable-platform: this only affects Ubuntu and other platforms patching wpa-supplicant"
+CVE_STATUS[CVE-2026-137307] = "not-applicable-config: applicable only with wolfssl backend"
 
 EXTRA_OEMAKE = "'LIBDIR=${libdir}' 'INCDIR=${includedir}' 'BINDIR=${sbindir}'"
 
