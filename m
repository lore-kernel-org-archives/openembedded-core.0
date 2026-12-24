Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5317.1798100793928273288
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 00:26:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oNAJ59ky;
 spf=pass (domain: gmail.com, ip: 209.85.208.175, mailfrom: oo.hehir@gmail.com)
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c4c09c0cf6so5223141fa.3
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 00:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100792; x=1798705592; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uCJqauR2xmMpyhfVlNJW++5hXc/QaQnblIAe/PRhq3o=;
        b=oNAJ59kyw3itUZQIYvAmANFRSkfZJM8CVdIAY6+rHRrUsPcPY1OxL4jKhu8rx/StLy
         pGKJPmZsruuyFt7G/wvTQDg++DucMle9Ttth2MF8JomCO/k+tA50vrF1sAQabRuBiy/V
         7I/AC+LrqGDlbHWjZMcPCKvVNl/JBalFdkrr53gqmxWGlLgtRHgg55goXuXMfeww5Npa
         AbCy/oOvhYWdswp4deRvPO7qpzForQ1mqPnQPfV8cwWqxTk+tUTQ6ki9l2NK6Q52LBiL
         0IBnirN1WtPAM2AFZzteyImLn3hXPLCXQs60BELj+SRTQZ7f6ijerMQKBBxED802velc
         JTRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100792; x=1798705592;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCJqauR2xmMpyhfVlNJW++5hXc/QaQnblIAe/PRhq3o=;
        b=Qq03KaAsx2J3yD8EdkIQ4IZ79nhNHkKthEPrcemB8wPbrYMnJcdjOnJJ9ZNMefCXpQ
         u7/D1o5t+eToOi7CbsRsmLkR9gH7FmjnVdw6z06BF7FeWz8WsKt37SaYg+Xmub8Pj5Zo
         WgQe8E1ZJTOlUMJyv5akDmJPcrCgAtlQZZY1wh+Nyd4Ykxxff4qB5ufBoj3fIrGVuTz/
         OD9MbSYZB3nd5BgGpaV4lXiM50MVRFc8qFEPP+dr3QI467kRc5MklKQuJGR+WwF9Y8Ul
         bL70uuXOZO7gWkmvl1/Ig6tQa8DVZUMwZZ+4JQ+AauiMrYYQrP4HlVSKggZbliKaQGsj
         YGag==
X-Gm-Message-State: AB4q+uH9Jq2gck6+jAip7YBSkaGwOyRrns5uoQYndBn40prbVeyN7PPK
	tO7I96rqem+gTp9LpPd6qwE58d3hmc7rr1r4NPQEnEyA+XnQbKpRv+Qv7zz/hw==
X-Gm-Gg: AZFdTZcdihgXBM2d/DlJoqJGTNe8zxuQPsKyBeR/uByEgA2qZKQzMzrm0ErGBPOfrHC
	+F2ihAl6MIRazmvNXayLmWJmh3Jo4vhM2gC9n7IzIA5/Jk1ygpqG8xAAeGw0sQOCTgSwwhbyuVt
	tjM1b43Y06Jpbcza238zH4DD5aKj0qrI2ISOuh9cJVCWEs+6UurvcemJgttZ37L90JnO99pLwr1
	hx+a+4NvcleHkpcw/8GqA/X0QUb047m9EpNkJc62t3h3n/3K865J7/O3ewJxlabtmlOp5rXhT2s
	Qc4+YdMCuTaXQmgVdGL1756aOzbFWdZpMp+GwmFiRnXLlJe9VT2/dJCQ03pfoQ/d7AZuRiS84wr
	cyy1L7bapz4yrOajmf6vKDhUrpaRcwiub/ZUwdXnhbbXKBJJSfaOi3jjxoTOyMOP/gf00iD7mfb
	nWrw80O0/xkKjibV2yfuDm5d3pizHS9vkRIPP0i2ZD8zMrfr7s6EIjzQmUV6aHzyw6XoQPUnlCZ
	J74PxLmAGK7nMAXnBVOpVIrn+pjgaT9GS6YNBWd2hj1ouAfhPNI8mvuyAgLBRzHWLrEchAdK/AL
	YYEgydqd3NMJPO01aRRgX/zZhI7aXb+2PjtgRyHlz+OBl/tRM3tVCZw=
X-Received: by 2002:a05:6000:4387:b0:4ef:f1e5:f376 with SMTP id ffacd0b85a97d-4f00dc0457fmr13074757f8f.39.1798100474163;
        Thu, 24 Dec 2026 00:21:14 -0800 (PST)
Return-Path: <oo.hehir@gmail.com>
Received: from hp-z640.fritz.box ([109.76.28.166])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm38473309f8f.53.2026.12.24.00.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:21:13 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Owen O'Hehir <oo.hehir@gmail.com>
Subject: [OE-core][PATCH] vulkan-wsi-layer: upgrade to latest revision
Date: Thu, 24 Dec 2026 08:21:12 +0000
Message-ID: <20261224082112.3002744-1-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 08:34:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253643
Content-Type: text/plain; charset="utf-8"

The only source change initializes local_strides in wsialloc, which
silences a -Wmaybe-uninitialized warning. The other upstream change is to
its CI image.

Refresh 0001-Do-not-build-with-Werror.patch, with no change to the code it
patches.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
---
Tested: built for qemuriscv64, qemux86-64, qemuarm & qemux86 (glibc),
qemux86-64 (musl), & lib32 multilib on qemux86-64. Run on qemux86-64
with Mesa's lavapipe driver: headless presentation works & the validation
layer reports no errors.

vulkaninfo fails on lavapipe with the layer installed, as the layer's
Wayland backend requires VK_KHR_calibrated_timestamps. The current SRCREV
has the same requirement. I have submitted a fix upstream [1].

[1] https://gitlab.freedesktop.org/mesa/vulkan-wsi-layer/-/merge_requests/269

 .../vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch     | 5 +----
 meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb         | 2 +-
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch b/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch
index 2b567c3602..b370e1e1f5 100644
--- a/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch
+++ b/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch
@@ -1,4 +1,4 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From c2e121ac84b74e872ab9beda0219df35e0e7ebbe Mon Sep 17 00:00:00 2001
 From: Owen O'Hehir <oo.hehir@gmail.com>
 Date: Wed, 9 Dec 2026 16:08:43 +0000
 Subject: [PATCH] Do not build with -Werror
@@ -39,6 +39,3 @@ index b43b1ad..f332b98 100644
      " -Wshadow -Wconversion"
      " -Wstrict-prototypes"
      " -fPIC"
--- 
-2.43.0
-
diff --git a/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb b/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb
index d064d66db6..49c7583d01 100644
--- a/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb
@@ -15,7 +15,7 @@ PV = "0+git"
 SRC_URI = "git://gitlab.freedesktop.org/mesa/vulkan-wsi-layer.git;protocol=https;branch=main \
            file://0001-Do-not-build-with-Werror.patch \
            "
-SRCREV = "56e7a91f04f4e922a7869119b256770a07524518"
+SRCREV = "789c78b986180a79a291ac310353e5f62ba85cf5"
 
 UPSTREAM_CHECK_COMMITS = True
 
-- 
2.43.0

