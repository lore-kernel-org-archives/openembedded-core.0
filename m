Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8318.1796855575410670247
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Z1DXyI1a;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so7139945e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855574; x=1797460374; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dWtqC9FwHMGUmZZ4vNPlxpEgULnuO4pDRG6+ZXN4G40=;
        b=Z1DXyI1aCMBy4TbMe6OU/IXz7Pm1SEOyk0iZyTza0V4PP7s6I1zdF9IKKpMJCAuhU6
         4cx+c7k/d+QZderbIHnJjp5BxGLM36wozdJ5BSa7aQ6XtB4tobQB4JXx6XVB3ag6Fy1k
         nFMquX6567kP8Et0Q/ni0R4TQpjaaW5ymrpGiG9Fqm2KnkMsiB8oJEDfFdO6PPFZ9rUi
         Y3Ljm0xe4UwGdHcPwYdFVoexPgSX+n1W4Qob//jKQTaRNtXQd6ijkJFhIyFW5kov5T+J
         XcYjY/DGMBtDiaZxZkiwbHU37KtxHk2ZlmDNlJNZM5+vEQ3koqq9ij3sscpvkkKDHGyd
         PFZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855574; x=1797460374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dWtqC9FwHMGUmZZ4vNPlxpEgULnuO4pDRG6+ZXN4G40=;
        b=aGd85tv8yBsS8zkRTGwQiZrh7SESmp2pFdfkR2O79VxIklJhacdQCzHVMUPCKe9iKt
         jEdz9Ir73yHXRiJ0FVx37LqKg/6DlkumMeodUsPPk9S6SUWmPcbheBbHMedISH0tHBlI
         3XgBTcAft/t/mDSh9PDIX5KKcboADr84oWgrk6FZaP32EZeZQA2EaRD1TPIIIxXW6d7Q
         RlkOmDAWrdwXtehpQeEter0jR1E9Oqkp6oQiiZz2i5HUJK7Hpl2LH4qJnYnRcTLErkwt
         /DWhmYs3MMOk6bv/Btm/w79SvKgN4Hwsk8WKjfCeorQTvIcq0kNHQfDD77oO3mKjKrI2
         gWUw==
X-Gm-Message-State: APuU4Z+8KAb/B7m685RoKYQiwzsIGT3ChqzkRwCPbm3PdcdmC6Ihr4e8
	u1GxQtlU2JTiMiFTjQ0K2drM96ibqNS7MjmYW1MGlr3A93Yn2J/N5ex+oPLVSXJvs9wMicZ9Z3s
	/NkOOv+c=
X-Gm-Gg: AZFdTZfG8vU4CjIzo1UORr4NF1Yej2BzZYWSA7mTWfrmCVwH8ypVtCq3uF7hOFNYuA/
	qu8X+SJ4C+iPLyq0vaEh9I0aV9Zi1UxHpF8/Bz/sJ5AUrQXuPMWZ5b/H1RSvcyRIbKX7Vfa2G42
	FMQe623m0FZDDPjgWFfP4AbfVLjhU2yyf/ycg6Bz+sDNxY4PNYs/S4Cyxl4nlbWy/Ogq/3C/5re
	PoJQ9RhjreWujtO+Ur8Im8k7sGh7UcBt0WM01PJ9Iq4W+IkJjGF3Dnf1q/vxcYoJVUvtL7/nVGy
	dd7nqLADkB+WbY6ezIt24rkjIHhoT+RPoOQwhcGSsgQD66C62WR8Gt0lHuppWlJLahYCUMwZs5U
	prH84z6ItnAR0yNFuMKTXWFv9CLUd25o/H0IPQxBQkBkxPg0hX2wsYWBgj7TQAVmRl9GLGpGyeH
	qsb9cX8hGrMfG7y9d5/N1qs8erxaaoa0/o22OHL7HUCfP7yH6S5iTMTjsLxlr7dWIjjuVJ9tp5r
	LWj+uNP+erYJOkJIHlQ2eDRlgyCYfHJrXz03QXYo9T0DKifJ+BNt6EEcU+L2BC0i0R86rbXkyV/
	pDR4Nru+jtukYMcShtMbxlOtOEI4eF+2cvoSY3T7OJuXdS36LzvEMRUEmEudrvS5qWTbZ/PbIFS
	2/1gheLoBPy7fBAYiLtliQzwyF+VR
X-Received: by 2002:a05:600d:a:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bc0ed5a9dbmr66563105e9.31.1796855574050;
        Wed, 09 Dec 2026 14:32:54 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.53
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:53 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 31/76] gstreamer1.0: set status for CVE-2026-111183
Date: Wed,  9 Dec 2026 23:31:32 +0100
Message-ID: <d284e2cbf731c22ad1b79dc3b5700c493fe5bc43.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252437
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Fixed release is mentioned in [1].
CVE data is still incorrect more than a month after release.

[1] https://gstreamer.freedesktop.org/security/sa-2026-0088.html

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit f3a8e45aba52da31a524a3e9d49d2275d4fd9e0d)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
index 3a97ee009ec..0bff1e17ad8 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
@@ -74,5 +74,6 @@ CVE_PRODUCT = "gstreamer"
 CVE_STATUS[CVE-2026-5056] = "cpe-stable-backport: Fixed since 1.28.2"
 CVE_STATUS[CVE-2026-12891] = "cpe-stable-backport: Fixed since 1.28.5"
 CVE_STATUS[CVE-2026-12892] = "cpe-stable-backport: Fixed since 1.28.5"
+CVE_STATUS[CVE-2026-111183] = "cpe-stable-backport: Fixed since 1.28.8"
 
 PTEST_BUILD_HOST_FILES = ""
