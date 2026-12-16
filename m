Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13736.1797437054560589314
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 08:04:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=b25blikh;
 spf=pass (domain: baylibre.com, ip: 74.125.224.46, mailfrom: ddrake@baylibre.com)
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-680b4095e4bso325272d50.3
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 08:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797437053; x=1798041853; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2vCVrpp9tt4kT206RM5wbsJ2GL7ahHjxHZpOSb17OTA=;
        b=b25blikh4am816D1cYxSCrvwnGgCZCLXe9toeh/RXf5mw1DMGpf0dkkvF+TiyuNvSR
         T2hVkJbmduJfKQpdOoN6pzlgu3s0Tq4Wrm+g6/AO0b2wQ9nSN++b7JN0VKlK49E3ld7i
         W60YkGePzgDGKeR2HTBAZG+uoL06zj9BOvol5E1MODSsEjQ+TIQjCfw/hkNpEZOCtWjg
         b46ZWou/+q7uPntcQwB1ddWFzYgYRyL8RklLp2SwsGzi2wOTmCIiIQWrfBP8Sm2ez0YI
         4VHwgnEylgMasw+vft2CKOn6kT8H3llVHZ/5ljv+bWfiPD2ROuXTv+fzEshhtjhgYNoz
         Mmzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437053; x=1798041853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2vCVrpp9tt4kT206RM5wbsJ2GL7ahHjxHZpOSb17OTA=;
        b=TEAXo/2B46P/l2m6qhyaf/5R/GHkIIohp1iBG3NJT0nQ0Qxs36wFZeh6GGutgjqL/2
         uagnRF60S19KBW941nR4Krjt3bd5Jv1U7RQC5MEzQ+8tXaFL/yOZIsOdpIFCUmp2h275
         EICF4IKYNVGybxwCaamm+dS3/IFyU7ZF05OwDNN+TymYUxnV9q9miIKj2KZGW7tVZVRv
         im9Wz2yMG5M5KqGNHTk9KWqiTHjO4qkZWxmr5sv9JSJqoT+o+fxPM0fJUBjXtm49Gwyg
         qGQCRnus72ZaBOw57mP/b/tIGKZpVluLUq095Hg5xaOxgId0ynIYCqEwhABsV/zufInR
         rYJA==
X-Gm-Message-State: AB4q+uEWUb7u7WrCnv/nNWP3E5WkttsGYXo18/xI9Dy6HFnzF3ctol5R
	ACdmNPQy9ckY/e9bZZr8uIivggY0MeezFX/+Uh8KRP6w3eMXc9euhFtqIPFWHbuQB6f4vfHaoKL
	e82UzrpcHjg==
X-Gm-Gg: AZFdTZd+ao7gXqAenCQWjEugCPW253R5ZLLDYukTGQB5KnMiykU1DeUS16v9QII1IAb
	uvfMXpoktKz4qH830eB3sQHflN9fhH0cFKjkuh/5WdFuRoxr/x6+BBYMplIoS6FVTx+AdXzlwJ+
	vstscZ1f+lue9U7qxi1YYRBuZccQ8hJfG8Qm2kIzX6YIrVS5cNpEKAIN2CjIjmTHbrvSv90kVt6
	QOhnWq/2J2QGYPurzIrwOKig9Y7xaA/i6syO2uj2oS075LZljuAXjGm0RbxjOUPPUfqQpyNF/0u
	qJdavFsYs2y0BDliZTduacyZ1vGWDiGlg0u6RHEJ0zJkglNqdX40q78wEFEGaqsj8N8KQyRJAvv
	tIqi9rQN7truSfdO4/kLkRkvVYWMQOiC0dKr5XOTqXwmuzWLAe6EOZtnq5BjeyUipJUru9sME+w
	v/qRtQfj92KVO1iGr5Z6uPoq3WEvsKEi4yZQ9x/uttZEkLVquhaut8TtrB/7gUzs70C8MY/GNLc
	7gOQbIYYpNuGDG5nDWYtMH9qw9P6L+1H1ZSgvrGzd4whqGxHE6ihKxxXJFbjXUUESnoTZ+5qN1e
	NYiJSEAnO6xuiYSTCrqNkDWH7ycoGuCirTJve5Ig2VVFQg==
X-Received: by 2002:a05:690e:169a:b0:679:9a1b:1f71 with SMTP id 956f58d0204a3-680a44cec79mr1279245d50.56.1797437053460;
        Wed, 16 Dec 2026 08:04:13 -0800 (PST)
Return-Path: <ddrake@baylibre.com>
Received: from numbers ([2001:1308:2722:d00:60dc:54f3:7967:2ee2])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095382a78sm2034723d50.11.2026.12.16.08.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:04:12 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
To: openembedded-core@lists.openembedded.org
Cc: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>,
	Daniel Drake <ddrake@baylibre.com>
Subject: [PATCH] mesa: add torx PACKAGECONFIG
Date: Wed, 16 Dec 2026 12:04:05 -0400
Message-ID: <20261216160405.105509-1-ddrake@baylibre.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 16:04:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253108
Content-Type: text/plain; charset="utf-8"

Add a PACKAGECONFIG option for torx, Mesa's ExecuTorch backend that runs
supported PyTorch ML models on NPU drivers. This requires executorch which
is provided by meta-python-ai.

Two packages are created:
1. libtorx - this is the ExecuTorch backend used by apps to run
   precompiled models.
2. python3-torx - this contains the tools needed to export models for
   Torx, usually done on a powerful host rather than on an embedded
   device. It requires some components that are not currently packaged in
   Yocto such as torchao.

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 meta/recipes-graphics/mesa/mesa.inc | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/meta/recipes-graphics/mesa/mesa.inc b/meta/recipes-graphics/mesa/mesa.inc
index 4e68ddd0f9..3178c71b3e 100644
--- a/meta/recipes-graphics/mesa/mesa.inc
+++ b/meta/recipes-graphics/mesa/mesa.inc
@@ -236,6 +236,9 @@ PACKAGECONFIG[video-codecs] = "-Dvideo-codecs=${VIDEO_CODECS}, -Dvideo-codecs=''
 
 PACKAGECONFIG[teflon] = "-Dteflon=true, -Dteflon=false"
 
+# ExecuTorch backend for NPU drivers, provided by meta-python-ai.
+PACKAGECONFIG[torx] = "-Dtorx=true, -Dtorx=false, executorch"
+
 # llvmpipe is slow if compiled with -fomit-frame-pointer (e.g. -O2)
 FULL_OPTIMIZATION:append = " -fno-omit-frame-pointer"
 
@@ -255,6 +258,7 @@ RPROVIDES:libgles2-mesa += "libgles3-mesa"
 RPROVIDES:libgles2-mesa-dev += "libgles3-mesa-dev"
 
 RDEPENDS:libopencl-mesa += "${@bb.utils.contains('PACKAGECONFIG', 'opencl', 'mesa-libclc', '', d)}"
+RDEPENDS:python3-torx += "libtorx python3-ctypes"
 
 PACKAGES =+ "libegl-mesa libegl-mesa-dev \
              libgallium \
@@ -266,6 +270,7 @@ PACKAGES =+ "libegl-mesa libegl-mesa-dev \
              libgles2-mesa libgles2-mesa-dev \
              libopencl-mesa \
              libteflon \
+             libtorx python3-torx \
              mesa-megadriver mesa-vulkan-drivers \
              mesa-tools \
             "
@@ -359,6 +364,8 @@ FILES:libglapi-dev = "${libdir}/libglapi.*"
 FILES:libgles1-mesa-dev = "${libdir}/libGLESv1*.* ${includedir}/GLES ${libdir}/pkgconfig/glesv1*.pc"
 FILES:libgles2-mesa-dev = "${libdir}/libGLESv2.* ${includedir}/GLES2 ${includedir}/GLES3 ${libdir}/pkgconfig/glesv2.pc"
 FILES:libteflon = "${libdir}/libteflon.so"
+FILES:libtorx = "${libdir}/libtorx.so"
+FILES:python3-torx = "${PYTHON_SITEPACKAGES_DIR}/torx"
 # catch all to get all the tools and data
 FILES:${PN}-tools = "${bindir} ${datadir}"
 ALLOW_EMPTY:${PN}-tools = True
-- 
2.56.1

