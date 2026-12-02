Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1575.1796235397458527289
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 10:16:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oFdkRodO;
 spf=pass (domain: gmail.com, ip: 209.85.128.49, mailfrom: martin.jansa@gmail.com)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so72034865e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 10:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235396; x=1796840196; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58yQGTDSPm5VfLmkluq/wG4xYLOrX+pjQNeygawhJTo=;
        b=oFdkRodO2roiqgVL1+ZIX5gRhF+xmwp9rPby3gmCscmU+b/IWGld+Ow87X89MWcg+S
         71z3xlrJhXThBiHSIiEc1Wb8fr6vju6sE30xnXL3Do/HYzVBOtkg1V9nSQzWqcH4sv1H
         RfLHjWwyOVL+T4mIpPdKcGBNOuM3SHcrrC5Pc5FovDPzhWlDf53F8OUfTmBL7IQ0t40w
         rT8WZa4NYUq+5G5JYa41gP5E54DFb9zuhL6wDEXlZqvsKjnMQjir3Yyuusmsp8ix38o9
         zWXG99Xj+DKoB+hu+/vCPM7ZteOQcJjHVTTXkirFEktlVC5tlSoJMuMGjVhvfbs+mzl6
         xwvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235396; x=1796840196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=58yQGTDSPm5VfLmkluq/wG4xYLOrX+pjQNeygawhJTo=;
        b=ceELt1/1MvQOuSJ0OBNwzXdtlw9OivkfThkdilVfpBnOmpqSPN4kGuV2+HHtiQZR6w
         s2YMVGZq5b/fH7hvP7xSv/YF/a0XMWHjnLwzgbPdkKquIo/f63MJ8ua6/Hhthvk6xDof
         +p3qiSGvrg82CLgMoStWQrZI2Cjy1M4N4w1zl+9R85mgURhK/TXM8qN4iHohyVCc0lTe
         l7XF8ydI8lH78r/5zMqIaFcK0/QTMc3ly4bpHaXoSroN/acBJ+5+zWYd/gu3a4hwdTIW
         Y6PzhrXXbWqo1eViT0gQTfQqPRXyb9NeYyEdDAIzHVKD+Ls4VibSwGaSDAwUTEkR6tQC
         sVRA==
X-Gm-Message-State: APuU4Z/626gV+8XVpGHKWJEuD0xqJEEuZ+CpKg+bm/grsei7C9Idqzo2
	pKrXWnx/mwNKoQJVYr7VYZYqDwRRMFTnqyWvnkxfvovMdaRRUbL0BxB28w20shmE
X-Gm-Gg: AZFdTZf9dr8P7YT/twLVRBbLLu/59Ig80awQfpEfsUnMJTIvvBAg5T3uwz03EHubJkT
	2s7/T2kwlCezeINm+acllmp/QbAyVzwVTi9IpxmGLxesIHWRvkdlsAgA8pkqa5osJ/SmyyzA/Hx
	i+BwE8XVh1TcQ8Yd2YrZYLrszmTwbjGc+whq7VuODZuHzDO/TWn98+jW+k2fa0aMG94SjTjkiYj
	DxaFpDbSuO03owFRI83WcOZmXa5BPZw3vZir9RT+G25pAUh3mu1dagY4+53+Y7FFIZlrP2U+jB/
	/b3Omk/onk9wH4m3szp8GiIp7s3MFyU6gRYbCu2epLk4yJfAB1non4sworejCeW7sxbaehwVOQg
	I9+++nv8HMK/8IRPBMsy86vMYeB6J0KPHkk+g+65koL577Bele4PmCR2mkDb5tBaTnH9/1Z148P
	9T7ebJhWkv9OalrdOB3s8ENFFIv+DpY10h+CMUuXR5xWhlglMLjw2udQ6fyNOPzlJDd3wEHokQy
	DWPDjSiuDJwlmpl1cHgKy/gDsYJMlPwGY7adkqVOhhLCRAfdrx0plAQ8WxFfk+uSNkhy1Ek6xOf
	tHli0wMXlX0mKJ0fIw5WcTtZechU8nPpS67zvmqekyRlU1FWpsWRE75lvchQQwKheaazRPOJ35P
	2Q3040b5FplLh8mZ5LMcZrwSYODUbcEs=
X-Received: by 2002:a05:600c:a4b:b0:4a1:dade:f049 with SMTP id 5b1f17b1804b1-4bb88806292mr849878205e9.15.1796235395795;
        Wed, 02 Dec 2026 10:16:35 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm79368971f8f.3.2026.12.02.10.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:16:35 -0800 (PST)
From: martin.jansa@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [wrynose][PATCH 2/2] oeqa/selftest/sstatetests: Work around the removal of i686 uninative
Date: Wed,  2 Dec 2026 19:16:29 +0100
Message-ID: <20261202181629.3345336-2-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202181629.3345336-1-martin.jansa@gmail.com>
References: <20261202181629.3345336-1-martin.jansa@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 18:16:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251854
Content-Type: text/plain; charset="utf-8"

From: Richard Purdie <richard.purdie@linuxfoundation.org>

Uninative 5.2 is the first version with no i686 support. The tests comparing different
kinds of sstate are still useful and we really want uninative in those tests too, so
work around the issue by having i686 refer to the last release for the test.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/lib/oeqa/selftest/cases/sstatetests.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/sstatetests.py b/meta/lib/oeqa/selftest/cases/sstatetests.py
index 02fd45fe0d9..5da8caf1c39 100644
--- a/meta/lib/oeqa/selftest/cases/sstatetests.py
+++ b/meta/lib/oeqa/selftest/cases/sstatetests.py
@@ -375,6 +375,9 @@ TMPDIR = "${TOPDIR}/tmp-sstatesamehash2"
 BUILD_ARCH = "i686"
 BUILD_OS = "linux"
 SDKMACHINE = "%s"
+# We dropped i686 build host support but the test is still useful, work around it
+UNINATIVE_VERSION:forcevariable = "5.1"
+UNINATIVE_CHECKSUM[i686] = "761502cc9aef4d54d0c6fe9418beb9fdd2c6220da6f2b04128c89f47902ab9ae"
 PACKAGE_CLASSES = "package_rpm package_ipk package_deb"
 BB_SIGNATURE_HANDLER = "OEBasicHash"
 """ % sdkmachine)
