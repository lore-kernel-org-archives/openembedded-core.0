Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2482.1798747728649788884
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 12:08:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xIUY1WQa;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adbe81e8dso9903670eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747728; x=1799352528; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g7Zx2cei/G1XNUT2NXDmt4vmzu9TGfkeIf5PVZAfrJQ=;
        b=xIUY1WQa+q/jUlLNAn3OGR+z6bsERhp4eHaaDrcI6WhgbW1tabZi2YhiKIFTnu8uFw
         zKxzaUaOAZEkSRs1lqq/R+jTDdNB48NBoOLLc+zmF6eJWMkfLIgXoO+5Qbp1SvfCLViP
         LSqgQ9v/4cG5ZaFopySMKRSYuoNsm8giHWBZwqbj3yaMpDIop+g4yIK9sFDQFXr3N1hN
         7eglnAlQVjsziOioLO77eFDg1SktHDh1hf/tueIoyAPT3YuCSIy62mYZygN7QoOxgtN8
         Vnuh9sLRv1BQmLHkhWAwtHPqQgfh6jrLoxmrgdshPKaAiGfleSIZrcKVuCqfDI/n1yhI
         kBEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747728; x=1799352528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g7Zx2cei/G1XNUT2NXDmt4vmzu9TGfkeIf5PVZAfrJQ=;
        b=f2OaZicsyevlIoGc9EA0pHrWILdVNM1sb8ohfVXyyf/IIy0hltPwUZn7O/m+uA7E1C
         IlxiCA39t92ke8Mg9qRnU5lZ+46L9k0g0KPNWxObNoSVHAS1N0tZiKGxKu5WqhJe25MN
         6ys1Tz4P3A8WviT+5yLbXgZIeXMiq4930ryyqVfO69jnGMgIdMlfAU92iJLRukl0bBdC
         xWPtC+dGbdfGTeTCBsqYyimvAR/NnV4Wb6hT8SCeZmBPo0y26MWloWkZsOkDMCJqYj/7
         IgUgJVPD6AC0KOGeMglQbkTjKXO7/v8TjscGy9tuMX8+vPU3M4DHn56vCv2wt8OsZT4j
         Uu/w==
X-Gm-Message-State: AB4q+uEFQQUK4dmzLVUkLLsUbhzjglRlkvDVZVX3oJO3ETekhODv3vJ2
	qwawL8BYunnUD1m9ng59j5j7rjaB0jotetrbNUm0n42/QaIACak8WDLJIXmeTC/b
X-Gm-Gg: AZFdTZcH+Dto2SCCiK15ul6og237/nNPzV3QZDFtq1itomDc/BMuAem0Ap5TfEI+shz
	YxOIH/RQzEuAlvEyyxjJnlh6kguwA/RG7juxzdmZHjhmXJjZfnWptPI5xONFuYBdmIUTXT5lZiL
	MlAMqAYfumRaIZvJ5OTrrCUOGNl0bDpzlVCxfaUsRHvieaNT/P7/gHinuNLpVcLmfov/ML/b4tY
	1UdqhfcTyEto9T0YGKNFuVZDIqzGS59gjTg/OmdcDi4ThFXHlhuxEG/4eLwVDonwR9qx/fFRFiW
	GzQiy2K3kpXxUIcPKGP78gG+80dO99i44aSadMP9bCHN/b30X7UrKE8++0SXMvKW0RmSbEqjBVX
	pNUDsihyieHeSMMBlpJ6m28XBjNDP5XDfNXHhK0RCMUM9SRvWxeKT0QY69/f6sXWJJ1V/arKgQW
	uZB2X/DHmqEB4ST2u2TqZxmzkcYQSQmOvDwWSJze8+p3Z6sYW8Hk5sf3f5d/8hkN+ZtA9RSn1Rf
	71yc9chs0xeNeqMbanDCFJpk8DFg3GMvukRQhgcBgLpVJKCo2v8f7WtRveic50gfw1ZeWEHkF5h
	Dl9ommG2uKJfgkH3679odLoiCMU3D9K6kfQKjZrC2p91KVJVCS6uJhuh1Fi71rBLtEXB0mv6WKG
	qwSSYXjhJ09H4gLcZ2XIOYp4eOtbQj85PAD3Lh3dQ4IRZjuJpb0FS/Fcagapc/zZFMdH5b/Btaq
	BFFyg4TqnSWFnmSLUkR6Y/pviGQCj2N2lrnVdpvsH0fB4EufygcCembZ7trAU0OvCHPWuWrsZTS
	jBKskLRqVGpumb6or8=
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr44766830eec.4.1798747727841;
        Thu, 31 Dec 2026 12:08:47 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm94674092eec.16.2026.12.31.12.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:08:47 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Otavio Salvador <otavio@ossystems.tech>
Subject: [wrynose][PATCH 1/4] gstreamer1.0-python: Skip when GI data is not available
Date: Thu, 31 Dec 2026 17:08:38 -0300
Message-ID: <20261231200841.2851840-2-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231200841.2851840-1-otavio@ossystems.tech>
References: <20261231200841.2851840-1-otavio@ossystems.tech>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 20:08:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253885
Content-Type: text/plain; charset="utf-8"

From: Luciano Dittgen <luciano.dittgen@ossystems.com.br>

python3-pygobject skips itself unless GI_DATA_ENABLED, which also needs
qemu-usermode in MACHINE_FEATURES, so on e5500/e6500 machines world has
no provider for this recipe's DEPENDS. Skip on the same condition.
Checked with bitbake -k -S none world for an e5500 machine; task
signatures are unchanged where GI data is available.

Signed-off-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit adc56614a23e211e5a08124d2096359bd39e6a6c)
Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
---
 .../gstreamer/gstreamer1.0-python_1.28.9.bb              | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb
index 62b0c58b83..08ba2e30b5 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb
@@ -23,8 +23,15 @@ EXTRA_OEMESON += "\
     -Dlibpython-dir=${libdir} \
 "
 
-inherit meson pkgconfig setuptools3-base upstream-version-is-even features_check
+inherit meson pkgconfig setuptools3-base upstream-version-is-even features_check gobject-introspection-data
 
 FILES:${PN} += "${libdir}/gstreamer-1.0"
 
 REQUIRED_DISTRO_FEATURES = "gobject-introspection-data"
+
+# python3-pygobject is skipped without GI data, which also depends on
+# qemu-usermode in MACHINE_FEATURES, so skip along with it.
+python() {
+    if not bb.utils.to_boolean(d.getVar("GI_DATA_ENABLED")):
+        raise bb.parse.SkipRecipe("GI not available")
+}
-- 
2.54.0

