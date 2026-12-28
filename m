Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28117.1798453640461065785
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:27:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=q0UDi6ql;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so6246373eec.1
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453640; x=1799058440; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h3LgWz8dOd3kEGihaRXq5cVu/pgem6pSRTFkzRBcDvA=;
        b=q0UDi6qlGYK3TycD1KUNF2JBjAiL6ETv1oRBfOzO6z3tN6XYljFkQ0IB9MuMbQ43lQ
         uRz6xjO5hC2VOzfVWrkl+pwTz7Q0L5t+3O5E+M2lxntAlPzjj5aPDsYeeZzlNENXSocX
         e79CbJ2BZlZzxvC+xU/LiPxVE+ajIPnUCLKkPz3qRMVgJtow9oe0wtQa9oeO3W5ENjyd
         gs5Rf3gc/0YX3H/ZssmZ1uNSj9qXvYv4JVUNHiMhHS2FNqsktfSczAjw6tMU6GhNVfXn
         Eq/IFwXXuRTYSAI+GLxU083HLeD2z1qvyEwOaNuf6VqX/kdRRYJdUa5dx5CKP/BM0Bjt
         pgnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453640; x=1799058440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h3LgWz8dOd3kEGihaRXq5cVu/pgem6pSRTFkzRBcDvA=;
        b=gHOkYE4nyWMFnJQfrY+ms1A/9Di23/bMpJqfUiilWtR5AIlVr2mRbUDdvffzNy40vG
         k4jMUivwLJnxqCS9fh7jUkFp/1t7CFswsF/p7bIFYS2O6BxlJkabE72+hXv1Liv1y/gr
         XfwWCueNTpp8gG31SmZybScG9RYjexlE4UrMspwCaQM5qxp50LxgGF1fTB1jW6t9IjHh
         apwtKqgLWbFcQ26IsHC1xxtwZBIIswGg+hPJKg5rRVr9m+rDQ1ZaTaXvKHzc074EHxmh
         g3xt5zTkxCZcDkzUqolIF4d9Iv9nAvS3BDtXFrV1tpZ/H3qCCBJt/qwn2DjlNgwJU+Zc
         qdSQ==
X-Gm-Message-State: AB4q+uFuU/ag++xEIMQVVqCqmMgKqhhCqGhwqVJPdKLRlVcX301SKkLx
	rv2wfY5PdNIqQAOzRQorkEDoIxXl+BH/B6EQ7EJ4QXM8VFyZMsD05x2M17mHgTl3
X-Gm-Gg: AZFdTZcGrEYRnmnXqJfKmds4SAyw6L8NdFchKiRSLkLEmD0VHHoGVcJYiyOiDbWnQoE
	AzCJqtcrmupMMW1kMEvhYOj58q7MMbI1Xwtk+7vijHXyS+K76zNu4xKN0hYPGLJO5Wz8j2IB8FU
	jrKFJzHztI3CPRxvSBtrBVQ1WhUnGQz8mnU5YUiAKTlnKWUwkCuyy8t7ZBeaVCJuteW7NLjfUXB
	Ia7Nk2e4hucK2HjIwdo3dWE+biJ30q3sMA231XRaUOcCuAgEvSlt2AftA3WyC6j86D2nd2nqXT9
	uL0hbmi/kd1HGaXXS33pKI1yrs286EjrTu+GyO89oTQSI9HthGj8cWynI305VE8Vkh7eYodWcnb
	1nB8o1D4N985/TvjQ5RdJ+O6xFl3i4syVKVd+8G2jzKArqR91TXe9icmaCsAavsr/s3DED61EL2
	ITFP6yR65lQ9M+d/K1B43b3yov0nUmL+jsrGVU/ygqBMMDZby1XP5YyaIM+uny5hmNg0xofExLT
	MusAjM8H0hbOJ6KFllv/RZ3W4S17hphmMmT0qpwidHtaGmSfVd6qW0xVF8y2rhaY24xey1XiMVE
	me5ix2lNj5ceTKazCijV2VaZlu7OACQpNEAPvjwaxuFSNdH2xQuNU3JQkaB7MdmcUE2C7qAh
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38b27895efamr25949798eec.6.1798453639770;
        Mon, 28 Dec 2026 02:27:19 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm25811306eec.10.2026.12.28.02.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:27:19 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 8/8] gdb: add PACKAGECONFIGs for xxhash and intel-pt
Date: Mon, 28 Dec 2026 19:27:00 +0900
Message-ID: <20261228102700.758394-9-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228102700.758394-1-yamane07ynct@gmail.com>
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:27:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253756
Content-Type: text/plain; charset="utf-8"

gdb-cross was linked with libxxhash and libipt of the build host when their
headers were installed there.

OE-Core has no recipe for libipt, so enabling intel-pt requires one from
another layer.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 meta/recipes-devtools/gdb/gdb-common.inc | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-devtools/gdb/gdb-common.inc b/meta/recipes-devtools/gdb/gdb-common.inc
index 474cdf6514..b818bd7ee8 100644
--- a/meta/recipes-devtools/gdb/gdb-common.inc
+++ b/meta/recipes-devtools/gdb/gdb-common.inc
@@ -39,6 +39,8 @@ PACKAGECONFIG[tui] = "--enable-tui,--disable-tui,,ncurses-terminfo-base"
 PACKAGECONFIG[xz] = "--with-lzma --with-liblzma-prefix=${STAGING_DIR_HOST},--without-lzma,xz"
 PACKAGECONFIG[debuginfod] = "--with-debuginfod, --without-debuginfod, elfutils"
 PACKAGECONFIG[source-highlight] = "--enable-source-highlight,--disable-source-highlight,source-highlight"
+PACKAGECONFIG[xxhash] = "--with-xxhash --with-libxxhash-prefix=${STAGING_DIR_HOST},--without-xxhash,xxhash"
+PACKAGECONFIG[intel-pt] = "--with-intel-pt --with-libipt-prefix=${STAGING_DIR_HOST},--without-intel-pt,libipt"
 
 GDBPROPREFIX = "--program-prefix=''"
 
-- 
2.43.0

