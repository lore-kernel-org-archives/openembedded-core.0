Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1531.1797378002759727048
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Q8OWR4K1;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491846221ffso968359f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378001; x=1797982801; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xpHk2mwSlFj5uSODE6bzui3oKjuYCyp7Vd7iS6S4FS4=;
        b=Q8OWR4K1x0xNS+SRmr5Cjn2Y0t919dLy41wcwBOAQ7PSQSfrrEishLkb1PpNz0gZeB
         wRY+jnZrK3PV0ciSUD7FbJlXXlsHkJAfGwetAtGg8gIiq+6cQLcbkG7p8hABajBpDEtS
         Ii1ub4muIS0LxaEZxHdZ3oORLAe7wchHBA+sgl44cdB66ta9lc6KOKzf3VbMjjBM4UZs
         trXLFAMGCml38Z7SipNVsJ2TE0c62AiVmI6ocMIFSZtXbbH59MZCI4/wi0cZJvwQcuAp
         XjYk6GM/+qZNvKd7GQIT1cbnYGFUU75E6DNQZ70gPJECoM5/dAUmUC3F1qvHdDumazMj
         tvvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378001; x=1797982801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xpHk2mwSlFj5uSODE6bzui3oKjuYCyp7Vd7iS6S4FS4=;
        b=dXJD0HcgBjUbtPNE5LGzVaV8Po09lbNBirXxaSjV0GNvxKQ9wAxp7+CMXEcZfYjXfz
         AhY7wf5j1+CsIApI8WBoprOAnbumiU39Ifgj0PwcBJLk1sxfggG9x6ezx3ZTPkBxaaQE
         nmf7Ph92tlfWHbAVbjwywJZSnJQ6/60QO9fZvuDKFS0iTHLNHRTsRdX/IvUqbRQgBlmr
         cemJNQBQA3nIYWFnutbl+maiSyD+01UYg8aI+hufa4AzlSpwTebQWCU4rlkB0py1mtC+
         j/sqR3mNGv7cE9KRMlpNoqHOQD5PHxhQJGYvqcSdHghAawGJIrtx8zxYFHPUqtpNHbKf
         oTdg==
X-Gm-Message-State: AB4q+uHXKv+CufV2B/2dsPdsw85ZclLLGYuk2rbWMOQZEbxr3t2+UgnJ
	fbu1ysI+1R4wP7v4Sc1UedARFhoWsWwogeIQcNRPmcyRxGf1zEsVeoSpCQzSlhXsoEkDi2ok/O+
	OYg5iDVw=
X-Gm-Gg: AZFdTZcY5jAJ9qlO+KMlYY1vQ5L4x9HygOt0+F8QC0c82fUnky0R+q0VvSu4VARZ86Y
	gtiFsUINP371XBp2e7xYctd0VHD3X+YTyN0KzZ3Ql4M5ipWFOPCzzNCB21rR8jnONCLKqRw4s5m
	jBemAddQsBzHHNUGg32hL94wNYIwOmUpNWAbh9awDHMKbNW44LKxNvqMh+c7MDi21HPBHSzcRcG
	OrKgaGnWD9cXbQhhv4H8uMfqGu3rVmEBlwy48aUNOa/VpJBmzirJm/J28+kGWn5QoMQQQ7i8ZhI
	cl2NHBZVBJqK1ktK2kyCCa4J7pEg9IELh5OokCqeDCOvQCB4zU0Ml3FNfODL4bx9qzSK7C3q/or
	L0k++cAHIxnaYvN3nL84P3TY8v3ck/hvg2/mswhv9FWxOjAFeHsRPD/scVEXUEVCrQjeHe6sye/
	lvgt8yBFTTi6vK3CiuqVtkmsjo/GDoUpZsAUqeSGXEcQNTcyMcEeq1801EQJIQKA3Yzx2BXCXOT
	50Yl4TTUNY/a9NELW/AMp5GA8GU/wxZclnjlnMI5XD14Vx6o3s8RUMippd8EnODnA9kKy5bhISb
	z7B4vSuLlXacvBmxv7XyMW5sS8Bs3DtWL0MQ0A7BuZoOTsRxylvzUmlF7Y6shglXzJSrjoePYqh
	6RSnu+FTjwoLw7cpwfOyG+kxxuibdJmtObdNx8Crv/NQMpVK4lNk=
X-Received: by 2002:a5d:5f90:0:b0:4a6:9f2f:4153 with SMTP id ffacd0b85a97d-4ea597ddaf9mr1643145f8f.1.1797378001264;
        Tue, 15 Dec 2026 15:40:01 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.00
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:00 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 48/78] yocto-uninative: Update to 5.2 for glibc 2.44
Date: Wed, 16 Dec 2026 00:38:43 +0100
Message-ID: <393a6acd348bc98bba901630f2b873137275ccba.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253005
Content-Type: text/plain; charset="utf-8"

From: Michael Halstead <halstead@happypunch.com>

MJ: Please notice that i686 support was removed with this release.
    We're not aware of anyone still building on i686 BUILD_ARCH.
    If you're using i686, you need to configure it to use 5.1 version as in:
    https://git.openembedded.org/openembedded-core/commit/?id=3ff9dac5f8f001e33cfb1bdf0037882a2a20e4a8
    just in your distro layer (and you can use UNINATIVE_VERSION:i686
    override instead of forcevariable to use 5.1 only for i686 and default
    5.2 for other builders).

Signed-off-by: Michael Halstead <mhalstead@linuxfoundation.org>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 8fb0fe3ef573021c2cc8d7bbab45c0b65b98d30c)
Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/conf/distro/include/yocto-uninative.inc | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/meta/conf/distro/include/yocto-uninative.inc b/meta/conf/distro/include/yocto-uninative.inc
index d97c96f631f..d3beb081955 100644
--- a/meta/conf/distro/include/yocto-uninative.inc
+++ b/meta/conf/distro/include/yocto-uninative.inc
@@ -6,10 +6,9 @@
 # to the distro running on the build machine.
 #
 
-UNINATIVE_MAXGLIBCVERSION = "2.43"
-UNINATIVE_VERSION = "5.1"
+UNINATIVE_MAXGLIBCVERSION = "2.44"
+UNINATIVE_VERSION = "5.2"
 
 UNINATIVE_URL ?= "http://downloads.yoctoproject.org/releases/uninative/${UNINATIVE_VERSION}/"
-UNINATIVE_CHECKSUM[aarch64] ?= "4166237a9dabd222dcb9627a9435dffd756764fabf76ed7ef2e93dc2964567ad"
-UNINATIVE_CHECKSUM[i686] ?= "761502cc9aef4d54d0c6fe9418beb9fdd2c6220da6f2b04128c89f47902ab9ae"
-UNINATIVE_CHECKSUM[x86_64] ?= "2b63a078c26535e0786e87f81ae69509df30f4dce40693004c527bd5e4ab2b85"
+UNINATIVE_CHECKSUM[aarch64] ?= "8cf46c7ba75ebb1863fd6b74cf7d7ab910a3e99de4f01b1e9490babf8e6b9e05"
+UNINATIVE_CHECKSUM[x86_64] ?= "1a2749c1379fd9f60ea3c82f1bf4844924d5a99117b74a70c57036e94e2379d4"
