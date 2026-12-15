Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1496.1797377978059567066
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=dvm+ag/j;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso718062f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377976; x=1797982776; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z9baEVeyHzGFwTo/5e6pczzpKMH3RRGGSn/VKx9u8Tc=;
        b=dvm+ag/jcRnGd+8pARNyOBop0x2aRja/9gTi3FLUlQwPXaPnqaylXCFnb9AIFcwdH4
         euRAL5B31P0YfoTm7QiR+fh+p4X0HZiBtZMlJdSftDwvasqNlDO07NWtxQz5Qtz0QIZh
         ba8RLUwn9pJczbkJEAI8wpxRIvwHG8wxJCRPgG5/AlJuUdoxnaMfT1UWghNGf/ueQGBa
         cVbp8c+a8Hj/wtm+8dfo6bEmsRJUEZptytyWFxgvB9dCL8ogDSCp9s0gVxvE6WXZeJWp
         6ILhrN/+4hf48+1iRscFFW07spwkqDnggI0hr73TMLmebCT1prsft5k/A/jBj1mY1r5X
         ngpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377976; x=1797982776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Z9baEVeyHzGFwTo/5e6pczzpKMH3RRGGSn/VKx9u8Tc=;
        b=zEN1P9arcege9jsuZTgseTQmueJixTbT1PyQLVD4keJgZUHLoOPsQa/HEfRgWFrCVv
         CvRvc8poJQLXErDf4csPlbMg7zG/u8EGYxbeTGQNyNQQUvErFWJHCyJOHdvgKolFjNzj
         Juz6uRlk0+bjC0eRxEo95zHEJZ17SxzNokCVfsGC60S/QqMvav1lcWtIzRiH1pcaSCGz
         f9eNe0BKEN4QnQ5XKpqn5mFf2eCdXS50trY0M+Dz852JcTd+eraf/EKTTfxs3Ovjwa6t
         0oeRbFnZdFc88sTu+xkIBxESHIZ+CU8Lt8kBfBStRrzAGoTmLOEv93VLferWGdxE1ZvU
         Vb3A==
X-Gm-Message-State: AB4q+uGGwrdnbbOjFxi+Cq5SKbS8+kR64LDBK5ZgVO8060bI53JsNxm1
	xybT0wb5MU6sKWIPZW6zfiLk7FuRTuL0PDYpPDy2riMMRM5SGjz4He44wDOM7BnBv/PWVhDypDJ
	rnz4v5uo=
X-Gm-Gg: AZFdTZfN4U/EeoHM/7Vm7p95QcCyhgN8l51WlczYjDBubiy9dUmTJ4Vr/7clZpxmwQj
	7i1GcOqwZevvWTqKuSnVc7E/eFWsLJWdcDg2G4YnAlJ69iC1RH//ckPhyhS90plC+goWYq7QqUI
	hTXuNWIFlFaG/YZIWUJ/vwtA6X1ocMMEbIGLVu58RkR3F3TKP6jgSwRmviWF+gDvawcvLroWqdk
	ZUgn1YqXV5No7HksOptpjO0wIlSrp8AbtY3TR5r+RLmwk9eWp67SOfdZ1wVysIz0OwDnr01BW41
	bkr24xBwn+0pmFodhNtKbA4RcSK8o9CNG49Yjq6wqS5bV2juyDn+67XwjeYNNI83UUIlXu6lMtb
	CHXr6yasf8FPhBiB+DuHn1i1o+LuOEsT07sehSMikXsfU9EpIiXz2n9BGKRp0scHnig6adeP+j9
	jvIvS0XyaeGAbhl4VK922q5MiGdShFDFmuf54F1yuBJzuDzmCUb1dsYv7pefdvMHu3mCfmDClrf
	EgigK6NrIRL0CndZ+3Y0wYSVjk1gYvq8/M0i6ceG2qRWGQ8TRIzIvx/xa0gsAx0/U0hrBAdGWZz
	jGdJjytckvoSkC6Sv0ZpZ/H5zgcPlfUtU0UrB2EfGF9OuDLVNLGeYQjOL6DsVvp3gyfuAqvAc+U
	4p19qXNaq+3fa+5JLbH+Srlk++cXCR/5Dq4FxN6JNflNEQbDhmQ==
X-Received: by 2002:a05:6000:26c6:b0:4e3:4ebc:74f3 with SMTP id ffacd0b85a97d-4ea5e1def60mr1496954f8f.49.1797377976583;
        Tue, 15 Dec 2026 15:39:36 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.36
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:36 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 03/78] cups: Fix CVE-2026-55480
Date: Wed, 16 Dec 2026 00:37:58 +0100
Message-ID: <3659264ae2b8c376ea5dd09fbf65a0da57a7348e.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252960
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix referenced in [2], using the commit
shown in [1].

[1] https://github.com/OpenPrinting/cups/commit/98adfd855950e806508f961d5438ad32e26aac62
[2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-jj94-x3qh-ffp9

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/cups/cups.inc           |  1 +
 .../cups/cups/CVE-2026-55480.patch            | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-55480.patch

diff --git a/meta/recipes-extended/cups/cups.inc b/meta/recipes-extended/cups/cups.inc
index 65db905563d..482eb9c85d1 100644
--- a/meta/recipes-extended/cups/cups.inc
+++ b/meta/recipes-extended/cups/cups.inc
@@ -27,6 +27,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/cups-${PV}-source.tar.gz \
            file://CVE-2026-41079.patch \
            file://CVE-2026-55453.patch \
            file://CVE-2026-55467.patch \
+           file://CVE-2026-55480.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/OpenPrinting/cups/releases"
diff --git a/meta/recipes-extended/cups/cups/CVE-2026-55480.patch b/meta/recipes-extended/cups/cups/CVE-2026-55480.patch
new file mode 100644
index 00000000000..b7a682418a2
--- /dev/null
+++ b/meta/recipes-extended/cups/cups/CVE-2026-55480.patch
@@ -0,0 +1,32 @@
+From c93f88be468c6eeed863237d87da67e13b2e53c0 Mon Sep 17 00:00:00 2001
+From: Michael R Sweet <msweet@msweet.org>
+Date: Fri, 12 Jun 2026 16:15:56 -0400
+Subject: [PATCH] Open temporary PPD files more securely.
+
+CVE: CVE-2026-55480
+Upstream-Status: Backport [https://github.com/OpenPrinting/cups/commit/98adfd855950e806508f961d5438ad32e26aac62]
+
+Backport Changes:
+- Omit the CHANGES.md release-note hunk for the newer upstream release.
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ scheduler/ipp.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/scheduler/ipp.c b/scheduler/ipp.c
+index 9a280e75..1c9798cb 100644
+--- a/scheduler/ipp.c
++++ b/scheduler/ipp.c
+@@ -4492,7 +4492,7 @@ copy_model(cupsd_client_t *con,		/* I - Client connection */
+ 
+   snprintf(buffer, sizeof(buffer), "%s/daemon/cups-driverd", ServerBin);
+   snprintf(tempfile, sizeof(tempfile), "%s/%d.ppd", TempDir, con->number);
+-  if ((tempfd = open(tempfile, O_WRONLY | O_CREAT | O_TRUNC, 0600)) < 0)
++  if ((tempfd = open(tempfile, O_WRONLY | O_CREAT | O_TRUNC | O_EXCL | O_NOFOLLOW, 0600)) < 0)
+     return (-1);
+   if (cupsdOpenPipe(temppipe))
+   {
+-- 
+2.35.6
+
