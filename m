Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1511.1797377988717002811
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=GGp6IXle;
 spf=pass (domain: smile.fr, ip: 209.85.221.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1002887f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377987; x=1797982787; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EWWem6R3zFMbDaHc2NBx60lN5UsWdIq3XV4BvAx3DFw=;
        b=GGp6IXleAoYiYA2ycqvRFSBRApiX0rgUtLY7dncPz3y/iwzxqN9u5hPCs/HpUccf1s
         9lHO2inxd6mTSuRu88T00sdFivySn5Dc4EivR4PcjkvIG+ehc2eZN4j9Tz5CqKwSdOMn
         I1h5z4PEJZycVC35pATRKxFzsbSC8PXDzqz93r4rFX+ToVK9xv3D+pkaAsT0Y2WUkxA6
         zqlLiqpovYo/CZxFFsTdogue5hGMwu0AhK6UCpljYr6O+BkVeV3XrSVz+GKBgpSUGkCx
         CbJAt7hRhBJyz4pJhSqh8uu+/fDPgr9fLO/xpLyhvIL9ByTRW93gsiewkDYDErG8JQKx
         gf3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377987; x=1797982787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EWWem6R3zFMbDaHc2NBx60lN5UsWdIq3XV4BvAx3DFw=;
        b=ReAVVCV5cPLgYQoYV+My/CMab7/WnYNbxCt9yd5RPhuJnsNPkNM64IUsQaZR7y/Fkk
         yrcYxXXEhdRe5ry939krgo0HUcwAEFlf1xmFJym/jUHxj/sKKJgfZ3CeXL7WBTz+HpdD
         1rfMeYwu3HOl41ToQRs4iFs7Dhuk38W/4Ul2Dru73IgPKDHkSYz6zuI5ESnt/6cernvH
         L622iA+6IJ8Q4dyhRfc8hIoNP+iWIs2gDzwTIomfRymCvpFdUgNNKlUXVcYJsB+La7t+
         pJTyWn82OWdsP6iXSfJJC0qNfOqN+dN9jLtuNMsJqSueFr0C6t/php29dDC/+Z+Puo5D
         3sAw==
X-Gm-Message-State: AB4q+uEug8TYdMntu7uUKbGCp4taWM/wuvMlOjtrhCmnvxrW9eRuKamh
	WFwCnlwALiIRn3fjhEu0wa73t8CWx73m6VXQ85U4APyBoCM/6BoPGf3agMVjIXLBBxyWwnwC3Xc
	XhQ2PYUQ=
X-Gm-Gg: AZFdTZedguEzhXie8171qnifQgt73kc+UK7qvkaXN+LCZ1k2v+3Iodx1K+mC8geRC80
	kpAUbpfxzS1oCFEcKSTjVVMsZr6hutXL2ebpouvYpY8hOsnajHGGUor9jjPCSjwTT6lFjWIv3G3
	J3ZFYGQW9OcrDD8H+F0RNZyAyynHCDbU3UW2VjOrqrFYC51UCNdp4Tv4kX7FIwYyl6IFBJEtXDh
	PKEnQJuJbb8Sd/hyciDhCfTu5DCRC/eV09eed/z+A9/MGNM+BmK/8TJcqeZoa6iBLe8HuqdHNVw
	2EH1NEnI2PGFTuSoK+LXjUv2hZ/HjeOvVz/L/RsdudoJxQypFveLG8yjgmjIgkOH/zoNDc3zMkB
	EJuSk5CHhQPAQQs7Upo0slgTQHeKXhtcUD9b3QKWxE8N8RIm98UOOvbAMC1Ucwdg7fE7ziDxaPd
	dRfoCdLl7jvFNG0ZPZyhIqml6GRltDuJAZxu9BfUidmHGdhqjzsH6KEqIcOf6kBE3HCsUVciH5g
	9j44MaOGzjTZG7/j8aKIyP7THRAMryFb64xZe+1ogKMSBKDk8sYTm2BZh/53JJu9evk36t4kP1b
	pNnrbTChAeLPDVw48W4fc7d+T9tsgPREL4PJr3d/lZA0VQiBVTfmBJbvGp3taA5xU9M+a0lEMpa
	lfmd0HfGvEqtZOHp80zrLL0l6QFQDe3bsniLLKa4am1iveXEfnQ==
X-Received: by 2002:a05:6000:2086:b0:4e3:326d:105f with SMTP id ffacd0b85a97d-4ea7f94d18emr766009f8f.24.1797377987217;
        Tue, 15 Dec 2026 15:39:47 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.46
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:46 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 22/78] libarchive: set status for CVE-2026-4111
Date: Wed, 16 Dec 2026 00:38:17 +0100
Message-ID: <294cbb50916b95055bf991083c978136836e9fcd.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252979
Content-Type: text/plain; charset="utf-8"

From: Sai Sireesha T <saisireesha.t@windriver.com>

CVE-2026-4111 describes an infinite loop in the RAR5 decompressor
(archive_read_support_format_rar5.c) caused by missing block_length
validation in parse_filter().

The fix first shipped in libarchive 3.8.6 (PR #2877). NVD has no
CPE/version data for this CVE (Red Hat CNA filed it without version
ranges), so sbom-cve-check reports it as unpatched on 3.8.7. Adding
CVE_STATUS to record the fixed version.

Both the fix and its test are present in the 3.8.7 tarball we build from:
- archive_read_support_format_rar5.c (bounds check in parse_filter)
- test/test_read_format_rar5_loop_bug.c

References:
https://nvd.nist.gov/vuln/detail/CVE-2026-4111
https://github.com/libarchive/libarchive/releases/tag/v3.8.6
https://github.com/libarchive/libarchive/pull/2877
https://github.com/libarchive/libarchive/commit/7273d04803a1e5a482f26d8d0fbaf2b204a72168
https://github.com/libarchive/libarchive/commit/ef53e2023d75a205cf7cbddb5d01c4cc592e9ce4
Signed-off-by: Sai Sireesha T <saisireesha.t@windriver.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/libarchive/libarchive_3.8.7.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-extended/libarchive/libarchive_3.8.7.bb b/meta/recipes-extended/libarchive/libarchive_3.8.7.bb
index dea22287fce..5ee625bd6b1 100644
--- a/meta/recipes-extended/libarchive/libarchive_3.8.7.bb
+++ b/meta/recipes-extended/libarchive/libarchive_3.8.7.bb
@@ -90,6 +90,7 @@ do_install_ptest() {
 
 RDEPENDS:${PN}-ptest += "bsdtar bsdcpio"
 
+CVE_STATUS[CVE-2026-4111] = "fixed-version: fixed since 3.8.6"
 CVE_STATUS[CVE-2026-4424] = "fixed-version: fixed since 3.8.7"
 CVE_STATUS[CVE-2026-4426] = "fixed-version: fixed since 3.8.7"
 CVE_STATUS[CVE-2026-5121] = "fixed-version: fixed since 3.8.7"
