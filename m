Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2942.1797531075302883846
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 10:11:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=XZ/5i+KU;
 spf=pass (domain: baylibre.com, ip: 209.85.128.180, mailfrom: ddrake@baylibre.com)
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b502b9b702so9524007b3.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 10:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797531074; x=1798135874; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z1MFxTqUFzbVfPMsfS1lt36jwkSpI5iOaU3XiiiEI/M=;
        b=XZ/5i+KUE9wib7e2Tqj/Ogu0FiMddBIW6ITI3GUk+Ks2WVCLE2WfLmc/TPCIEuhISV
         lUC0Vb2kSjSywx2j0dkrqc5wb8m5ba7XJ+xL8vfQQPRMdoY85EK0SSR2HURiZ88gF0vZ
         KhAkM8zl8gH3ATltjidVMRmj/atjLaTTk8F+UtYHQk1L1AeDTHvFIm9ruefIGUrzNszK
         K72ZPMnCqIvKaPuTLxottVw61tuPDjSKQi/Uhl+oyf8xg1WtwLzPr3bu4nhwewOpIyAi
         Z4L6iZAYOIJlfYyXeT3RbeUmq5w68zrIKHemVOV3QaEhWRSn6FxXsltZSGEp6JwRCtaO
         t7WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531074; x=1798135874;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z1MFxTqUFzbVfPMsfS1lt36jwkSpI5iOaU3XiiiEI/M=;
        b=1ehs0+c/onLerzvzsfMXduCvfyLWCk8Q1F2+G2b4+3utdm44JQwmwFtea76Gj2DVTf
         nnbjcUqGWd4f3LHhZL4NsW5t7nEBNb9LWvuzOheShO9kVWGcWrf5sVp+K8zz5LGWo+xX
         dDo3WsHeavKqilnRvt0PX0JT4i1rqX+BVXTe16UDOn9e/Nsv4rrdXPqNvhnYeL2AHg15
         7vbtZeZoSTh5riExsz3TevoJQFhChegRImyJgsl2OrKCFItl56k1Zb/6Pq4rfYlKCln2
         hxpTidhcBSb70PfTG9b/grWO0wHgq+m1+IQnAu/bdC+at8kX/oEKZoS4bgVbpGOCvoWU
         WCyQ==
X-Gm-Message-State: AB4q+uHGawDQc1HJ6yJkmo4mQY0RHgNA78zDC/xu3OwIj+7AYbdQ2ezc
	/DtBXjpjCShMiI7CEG3CxnSd6k1BoqLuI1YAkwjI+z3Jo066KtGsjcc65vyNcQGseHokd52qYnu
	GtBzevlM=
X-Gm-Gg: AZFdTZdBJj0nBTQpy3x5iNTrreSzdPeRenmbZSWXpEKXiY5jzzIjDdFX05hldjD+LC/
	3YgtlOP37c4NSLn88TJ0hfyMENeotGbxPwLgw1Yo5J4nyVPiK/pBrunGDRkvBgrZgZzVO8dwt4v
	TgIP+f/MPmffF2/EXzszvhgIfG42OxazdU2AwKVxbHQ1yec/Mgf46E2iE4Psh7fQ1DBW5lioRYv
	xXPvREh1Tz9szgy9G6DsIb3NUm9r9Vu3M21d+iylaEbVwgkBya7TbRKuOz5ylKo4gVQmLl834FA
	xqBGoc3G+NY91bPVRv2nnxW/xkydpTPiSJu/7zDknma/9auJWViGiTwtX67MFHJ/7ZcB23BwdJD
	Ne1NqyEC8zq2hFjqtGn2+oLpHy9SDIwhPQZBENK86Sd3IJIpP9u8W647k16ojDRXGgCEj8OwQbf
	6h1IZBwRtRzj0wd2H8hN6GsbMWR3sHp8QwtVRvk9YV2SOK5MKBi/VHGdXlE2oOKDnlY9XyTrcri
	LkwS2RLUYQypCI0X6vY10eHAwpCsfiISMgTy8r6yJ+11Ko4n6GdhhVXElrhG9N21R36g/qAWdt8
	fJQB5VbnPNmZdH3KQbDxgC3ynRUo3Qczddjo1nUJVWJJ/g==
X-Received: by 2002:a05:690e:1907:b0:679:ba40:efab with SMTP id 956f58d0204a3-680bd48cdbemr805884d50.29.1797531074263;
        Thu, 17 Dec 2026 10:11:14 -0800 (PST)
Return-Path: <ddrake@baylibre.com>
Received: from numbers ([2001:1308:2722:d00:60dc:54f3:7967:2ee2])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680953aa515sm3570107d50.17.2026.12.17.10.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:11:13 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
To: openembedded-core@lists.openembedded.org
Cc: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Daniel Drake <ddrake@baylibre.com>
Subject: [PATCH v2] mesa: add torx PACKAGECONFIG
Date: Thu, 17 Dec 2026 14:10:45 -0400
Message-ID: <20261217181045.143621-1-ddrake@baylibre.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 18:11:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253230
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

Notes:
    v2:
    - Only add the python3-torx runtime dependencies when torx is enabled.
      mesa-tools-native also includes mesa.inc, and the unconditional
      RDEPENDS created a dependency loop with mesa when libclc is enabled
      (reported by Mathieu on the autobuilder).

 meta/recipes-graphics/mesa/mesa.inc | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/meta/recipes-graphics/mesa/mesa.inc b/meta/recipes-graphics/mesa/mesa.inc
index ebdfd0470d..2625adddf0 100644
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
+RDEPENDS:python3-torx += "${@bb.utils.contains('PACKAGECONFIG', 'torx', 'libtorx python3-ctypes', '', d)}"
 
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

