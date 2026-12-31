Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2532.1798747755042187150
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 12:09:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uSbMl5DK;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso13234411c88.0
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747754; x=1799352554; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kJqQO4r0dtR/zkCHoVoxxig8kqXhb/34Ofm+rJ7dXiA=;
        b=uSbMl5DK91fmdaEkKZLnHpDa4XMHk7FGrk2QGg1sfPnxmlk4l8555TQl8xgDpsxEG9
         zn8leflImC3Nh+LLKJbT5NhOFMk/WPp3u/zUG0xjXTlR2sgFdUEdiG9X9PAHGG8+Rz34
         tJ1xZkoIu1vMIoeAmEn64qOEtWsjkdwNB+0bcEp51W9x6+J1FVHORlKnQ6TLcNDr9HsW
         shjBALJB2G3srNGNFLgSx+K8kPZaByWfQRxeQXgKxIuV8YbD5y7FvuVc4oiwvEKJ8jKQ
         9+XSZN+8ySVsGuDvSkEI21PuvZGqvKSqeqJPUbYFMF302AJCV36y8c36/khCwNdOGqV3
         RTEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747754; x=1799352554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJqQO4r0dtR/zkCHoVoxxig8kqXhb/34Ofm+rJ7dXiA=;
        b=Fb89XF8fqag07El0Y92chpSYotWRXLWmdqlxR+LXSXUMpEof/0PcwjaOzYvdl/d1MV
         /m2zSak/eFdnPcRin+PKtBdQVcwp78iJT6OgLNtMzpfVv1oVbob4J5ZhVDEvmjEllTuW
         6Ga1G9N4upzXMNYi1HOtbKYWiMY27TI0CTMBheSiZISf+gWat10osrCZbyZagtwQgB3j
         QMbP5ErkOveLVB+hEQNtAuIHsUG5YBO7uLKmYMsGEXx1De19Ro87P/YDbX95P2kbZ/6H
         vM9YDEWamWWcz7Af9FOE3VwlCJI9CZYvOGiNR+js8klXlxlG7gJTiigeAEOUgfiYsUbp
         l9yw==
X-Gm-Message-State: AB4q+uGQlz9waWQxBMD+PSQpPc1waX8CRcHQDnma7owzckA+6F0+7p0h
	+ePRm2QSJrFD1Vdqlsx5Kyh0AVNtWbxZER91yslUfRI2RKX+bhet2H+OvsY+69H/
X-Gm-Gg: AZFdTZd5v3a7LFcFTNoxs8i5f0ZJHrw4Sn3J6C+8KUzjaAvV1j8+Ju0kB431afJKzQK
	cayG2a8kwSqbYg/1Jtikz+iI+f9QUXv805BXIBR9WJmr9BMR2qfW+sxIArMvy8tPmsnX8GCFhF4
	asy+BEkV24dZdZgPMiaNVSRH7yT5F6hvF0POjToHc+xsQeTV/gFo52FJr+O00HLV/KqC/GZc6HR
	BW/NpQJMOFifkJTFdQCddohrUDOhqBJdul8cEVEI8ntoy+KoZIe4lmUYERmkDTGolRNRoJQDQsy
	7tK9mVvgevSDhF5H5Wlhhfdr5oSGh6TETMySDJwpubmSLL0mZ33i+KEEYs5aCNcvIqxyVRda630
	8LC4cMBWdnAqTFbWGl7wVGRCLacTcd1vCMo55I1/Vm9tCau8Y+y9rNTiqV7MmpWzU0TJw1cz5j0
	7zudaWkXp07edF4cHzFQUf9eEli+zOyp6rlmfy9EFRXCGMms+VGeZpSle4DXZxr2RgqlucxFEyu
	2V42kSKD4M4rJTTC8jMVHIRXUeOQdE5cAOUGXHBbIpD4mWks5EKSd9CyoSTNPXuEDaw6mYC2U/2
	qA65rPLiIJt+praZXn5VLRz1LcXy86fMTV4L4Ku1FMqrBJcZ23WITwvJyK04vYsLjtknvX+YQHW
	3vjZF9eN1YPlesMkrWPYqo+xfKchsICtw5F7wKiBDuE+HRZTj0M9NkhwcqpWmFc4IbuS5v+nBuV
	lcUTNqW0Xi4Wt0jKAx4/aXH1QpXA97x7aWZt1L/QJwHhVTOlypWYJSEX9dlEttdX/kI/dt8O7vL
	0Tp4mTiWVMIHwXUqHw=
X-Received: by 2002:a05:701a:cc83:20b0:1bb:cd1b:cee with SMTP id a92af1059eb24-1c9b81887edmr28352934c88.16.1798747754500;
        Thu, 31 Dec 2026 12:09:14 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm115181820c88.0.2026.12.31.12.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:09:12 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Otavio Salvador <otavio@ossystems.tech>
Subject: [blacksail][PATCH 4/4] packagegroup-core-tools-testapps: Drop Go tools on powerpc64
Date: Thu, 31 Dec 2026 17:08:58 -0300
Message-ID: <20261231200858.2854040-5-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231200858.2854040-1-otavio@ossystems.tech>
References: <20261231200858.2854040-1-otavio@ossystems.tech>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 20:09:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253893
Content-Type: text/plain; charset="utf-8"

From: Luciano Dittgen <luciano.dittgen@ossystems.com.br>

goarch.bbclass sets COMPATIBLE_HOST:powerpc64 = "null", so go-helloworld
and cgo-helloworld are skipped on big-endian ppc64 and world has no
provider for them there (e.g. e6500 machines and their lib64 multilib).
Empty GOTOOLS as for powerpc. Checked with bitbake -S none world for
t4240rdb, t2080rdb-64b and p5040ds.

Signed-off-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit aa56d5fb055f3ad82b0dd3c9b40c41744802b480)
Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
---
 .../packagegroups/packagegroup-core-tools-testapps.bb          | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-core/packagegroups/packagegroup-core-tools-testapps.bb b/meta/recipes-core/packagegroups/packagegroup-core-tools-testapps.bb
index b8a6b3f01d..a572d78acf 100644
--- a/meta/recipes-core/packagegroups/packagegroup-core-tools-testapps.bb
+++ b/meta/recipes-core/packagegroups/packagegroup-core-tools-testapps.bb
@@ -18,7 +18,7 @@ KEXECTOOLS:riscv64 ?= ""
 KEXECTOOLS:riscv32 ?= ""
 KEXECTOOLS:loongarch64 ?= ""
 
-# go does not support ppc32, only ppc64
+# go does not support ppc32 and, in goarch.bbclass, only little-endian ppc64
 # https://github.com/golang/go/issues/22885
 # gccgo may do better
 GOTOOLS ?= "\
@@ -26,6 +26,7 @@ GOTOOLS ?= "\
     cgo-helloworld \
     "
 GOTOOLS:powerpc ?= ""
+GOTOOLS:powerpc64 ?= ""
 GOTOOLS:riscv32 ?= ""
 
 GSTEXAMPLES ?= "gst-examples"
-- 
2.54.0

