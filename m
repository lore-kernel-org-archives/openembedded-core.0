Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1525.1797377993404761543
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ZK62QBPW;
 spf=pass (domain: smile.fr, ip: 209.85.221.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so341363f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377992; x=1797982792; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zhReFPSPrSphMtstwBnhEEdg3svgjxbGa7uxj5kfAkY=;
        b=ZK62QBPWuGlb0qgXigDyCNN9Llp0r+O5Rvt9ADfitH37g3W1utdz2Bgo5vO37S30KJ
         j5XkkAPbrwK6hR5qQ5WbjQk8DKH03TKeI/yfivfl6SDKhe2p2fbTM2rlNBUNiyeRYO14
         UY7P2eygK35s+4J0f6Usg3kRUxLwbsapKJxIjw76Yf8MQwbAZ9qEUHJ13qXgOHH/zMBV
         ev23nRvzCtDW2az9uIJ7EKiD7ZGSzzWGCdaN8474XhO9a2EBQ1dhNGPeAoRfuYVFsv82
         Gpfl/2rElSk0rj37TpLjAgnrmgPrkB+X73Wb1zPysBhwqjYX/yZYmYt7NdlChcWAC+dd
         QvFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377992; x=1797982792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zhReFPSPrSphMtstwBnhEEdg3svgjxbGa7uxj5kfAkY=;
        b=Q8LcyL4oeF5ouE/ZpzwKvPNvpPQw3t4jH8cswc1bm/gB3DHf/YOWSl34cZp+Vp9drL
         ojm8Sgivi2dwevFZwS2spxAim5ZCQcN48FIK0PxClfWLryGlN96bzWn8GsN8oXXGMEnk
         MCaXWvqWDMMZY/3nrRrkKMaBFo9H38k4cQWGBoZYTPK6AVOXNY0KS1zA1YMiO9CLqIl2
         OeV0uTctMirn/o2zVvD1MX2m/Qg1P7uXzixJevUesCvYN/0TfJeEyqqD6dXVdZW4Z12W
         yRq/byccZP0Un86CeLP4hzWl7DG6SXQBGARzb0pj5ArEH2lhx6d3+tBpFcNhvzhPGrUb
         XOhg==
X-Gm-Message-State: AB4q+uF9cFAcb1IayjuY6kKpKgNjv3ge6GaUJb6SRr1ZcMi2K2C1TCMe
	4cZXbgG09Q9Bgwc/CyCTVwJ9y2zWbu+nvb8QBSf+RStnCR/qXdD0z/UpfN+aIwmlf7/jnDHG8NZ
	BcZgSPVs=
X-Gm-Gg: AZFdTZday+3fGRut56jWAfG1Rid76T2pwm8te/9d14+CUBQJZmZokvleSUHrpOm2iwp
	hUNqkR6zWRHllCIkS3pgMXcUOLfzToO4cVSFy7jZHEdWf9u++H+W1BP9HAmCJAScIGSlN4spEPN
	8H+1oHcd8aySIKIvi7X+4WAg7yh2TW8CMYzZdSC8lCM9bjE0V3sSMvegftsXHP5se/C1sENpGW/
	S/wMxaopB+UGLEjLye4fNbipxKJSYGL51Eg3HTMhWV/iFXRNKrU4iwnNZrDyHJdtFFEqL5jdkmP
	+AYq4YkxyCL+ynQy2qShq6Ea5ROY5yzc/bnEZxzBCL/M0BjI9nh2UNG0uOg/uLc4aq4RhzWjLXk
	bRZrGtxqI6dAkBUEbHZkGw3OiFO+jVm5prK9pm9y1vYHymTwOkPYF2jQEWc8Sn/BSU/LqItEE+p
	vZ7ze1acs44uMvs17W6GEp12YRlsAFp1p+o1pfRq1l7tzoabQBe4+XaTcYI7vZLcFeqoB4wMG+s
	+GDH4vekfAcmev4+MMPNqSVwoeDw3Z/pkOk644IKmqsYWmAzAgVyPbmOQ/PI7f0F196MwQaJGIc
	YTjhRa8rPjP3/Wf3LXz03p3cQB1w11RweV4sRwVun33oZ9yaUR6lnQIHdCkRiLgZGnuuWbg6FJy
	UNKIYKz25hMiLCi2kZZoSlmlf53wf8F+D7uXHZvsjFxaetxydCw==
X-Received: by 2002:a5d:584b:0:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4ea77f3313bmr792753f8f.0.1797377991905;
        Tue, 15 Dec 2026 15:39:51 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.51
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:51 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 31/78] nasm: fix CVE-2025-8842
Date: Wed, 16 Dec 2026 00:38:26 +0100
Message-ID: <9fecac9633ce85cb75187ac5128bccd63f966472.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252988
Content-Type: text/plain; charset="utf-8"

From: Josiah Metz <Josiah.Metz@windriver.com>

This patch applies the fix commit in [3] for CVE-2025-8842 in NASM.
This fixes a NASM panic in free_mmacro. The fix commit is referenced
in [2] and the public advisory is referenced in [1].

[1] https://nvd.nist.gov/vuln/detail/CVE-2025-8842
[2] https://security-tracker.debian.org/tracker/CVE-2025-8842
[3] https://github.com/netwide-assembler/nasm/commit/b5235c49f09eeed65cdf0dfccf7f261d629c4878

Notes:
This fix applies to NASM 3.01 on wrynose, but the fix is present
on NASM 3.02 so this fix is not needed on master or blacksail.

Signed-off-by: Josiah Metz <Josiah.Metz@windriver.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../nasm/nasm/CVE-2025-8842.patch             | 43 +++++++++++++++++++
 meta/recipes-devtools/nasm/nasm_3.01.bb       |  1 +
 2 files changed, 44 insertions(+)
 create mode 100644 meta/recipes-devtools/nasm/nasm/CVE-2025-8842.patch

diff --git a/meta/recipes-devtools/nasm/nasm/CVE-2025-8842.patch b/meta/recipes-devtools/nasm/nasm/CVE-2025-8842.patch
new file mode 100644
index 00000000000..504feff1eab
--- /dev/null
+++ b/meta/recipes-devtools/nasm/nasm/CVE-2025-8842.patch
@@ -0,0 +1,43 @@
+From b5235c49f09eeed65cdf0dfccf7f261d629c4878 Mon Sep 17 00:00:00 2001
+From: Yongjie2017 <sheng.yongjie@outlook.com>
+Date: Fri, 17 Apr 2026 06:35:57 +0800
+Subject: [PATCH] asm/preproc.c: fix
+ https://nvd.nist.gov/vuln/detail/CVE-2025-8842 When there is an ill formed
+ assembly (e.g. a macro without a correct ending), the assembly processing
+ will end with a defining->refcnt in non-zero value that further causes a
+ nasm_assert in free_mmacro, the nasm_assert causes a panic.
+
+Force the defining->refcnt to zero in pp_clean_pass as a bailout.
+
+Signed-off-by: Yongjie Sheng (Intel) <sheng.yongjie@outlook.com>
+
+CVE: CVE-2025-8842
+
+Upstream-Status: Backport [https://github.com/netwide-assembler/nasm/commit/b5235c49f0]
+
+Signed-off-by: Guocai He <guocai.he.cn@windriver.com>
+Signed-off-by: Josiah Metz <Josiah.Metz@windriver.com>
+---
+ asm/preproc.c | 9 +++++++++
+ 1 file changed, 9 insertions(+)
+
+diff --git a/asm/preproc.c b/asm/preproc.c
+index e169d1a5..776a5223 100644
+--- a/asm/preproc.c
++++ b/asm/preproc.c
+@@ -8837,6 +8837,15 @@ void pp_cleanup_pass(void)
+             nasm_nonfatal("end of file while still in %%rep");
+         }
+ 
++        if (defining->refcnt != 0)
++        {
++            /* This can happen if a macro is ill formed without a correct ending
++             * and the macro is still referenced.
++             * In this case, we just set the refcnt to 0 to avoid a memory leak.
++             */
++            defining->refcnt = 0;
++        }
++
+         free_mmacro(defining);
+         defining = NULL;
+     }
diff --git a/meta/recipes-devtools/nasm/nasm_3.01.bb b/meta/recipes-devtools/nasm/nasm_3.01.bb
index 186ae57ce4c..8448d48992a 100644
--- a/meta/recipes-devtools/nasm/nasm_3.01.bb
+++ b/meta/recipes-devtools/nasm/nasm_3.01.bb
@@ -13,6 +13,7 @@ SRC_URI = "http://www.nasm.us/pub/nasm/releasebuilds/${PV}/nasm-${PV}.tar.bz2 \
            file://CVE-2026-6068-1.patch \
            file://CVE-2026-6068-2.patch \
            file://CVE-2026-6068-3.patch \
+           file://CVE-2025-8842.patch \
            "
 
 SRC_URI[sha256sum] = "7a7b1ff3b0eef3247862f2fbe4ca605ccef770545d7af7979eba84a9d045c0b1"
