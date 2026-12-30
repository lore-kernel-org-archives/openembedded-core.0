Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12271.1798621846979008978
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Jdi6jFYs;
 spf=pass (domain: gmail.com, ip: 209.85.214.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7607efdb3so62027785ad.3
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621846; x=1799226646; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKi3YusB4QJkJL+euKjlssK1jeasYYuBHkk0e6/uJPM=;
        b=Jdi6jFYs1YmiovOwXJxhnBI0mZiIxRUDIsOdgBD7meA31sVEh0tsqAP2pHJav7svrb
         CsRRuHejj3V6jzQ2O6O2hmRaFMUc7bno4lcw/9ovPUD90cJ8ANKRlT55A/rpn+GkjI4V
         3VEDkBSJ62FxLeydE1s9QNylhGFkV7qjpOoaGZJwn9kN/SJ6iGhgSSEnpdW9Mhwdt2bD
         G1BzcYOajnCRLwDx2s4ZR318Hvifb7V+nrnB6wla+0lYQL/M54c11zAhDUEUMXEx/hyw
         5a4Uo6oYfFXj5R0PtiyM9h2m6nVhnQs6gRgbd6RqicFbIeA9Afy33gEr1jsSVS8HhQzC
         /b2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621846; x=1799226646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CKi3YusB4QJkJL+euKjlssK1jeasYYuBHkk0e6/uJPM=;
        b=fuqPwMdYAk/1UViFeVmttKWOsdJojLZSyPtGpYLrkfbHrS0gROIVAMydW9mf8jeWTl
         eZPqM318t01FWJQdanr1JtTRtb1Zxvw3Gfx1XxZvXhA4H1K53BwJYeGiKFmGMOO8SPC3
         eD0rQywT7gNjM65uPsK6JNtxKxR4lKqm0wN7Cc3by7JvzPWXBOEriZSfgBzECSCcVH2W
         O5E/hgAfum8+qaR7/6AR4y4PYnJ+DaN/xqwKRuoSky3vb21gvEprJLYoHuwWSL9PyYVq
         uj1nIelDWDStxjKeUBMIk1C6CP5jScBJDyORt3nY8JEKUVAtxWyq0JdQujHeIp8DL/iA
         +QJA==
X-Gm-Message-State: AB4q+uHLXqzvOkYOiVzzi4FzlOhWKppFdrUnuQuPUNs8daiB9+0fUZHO
	8/KKnIhW9FPJZDfDzkNILCgI3blLQ1Ys9wBj1reczN68/2q/+tpZKbNJglYdoogY
X-Gm-Gg: AZFdTZc3h6OC6to+1i8m83WiQ6S38cOMeuGYrUVkhydRpyZozPHpMjxO6lO4U6Rxo9R
	N7ZZ15ZJIl0/qnkT7Cgu9OYiOg2VWNe1I3b+s+pcKPPKRpLwS1Xj+cLl0AE86fkqmvW8uI3i+xS
	D1EUm7hgWQDSslgw1Cvh3UIuizcyWNGHD8d49ioko7mJtfTpYlo8PrjFYcjpTZq+nsO0xXyUq7x
	CZJ3D8VT4i/j4ahuaagBkJ1LYAuMvV3j5OerKSMo5n6cubCXluYYcWW00Wb86m2uIHqNCdzu87T
	CnKnQQQwpSk4t4AEl5ZIz3UXptde27DibhJi9VWH5tE0dI7iJRyn1akRTx97urscmmIPiV6lxZ6
	QogWCqx+R3hNfG3JE9USWIi8eTWq+VqY4ukYw+GGi22STZs4o0MbN0042KHe+PxY4tFehESMvo8
	WWqnjD9nYTWnBMHsMt4N95VRID+NEj1d64QEPsB3gqmu8rJ3xn6m9P4Ip0VUHbsRLZpo4Rz9Hrb
	KoPsO6yYecEPIyjLgE4EoQOr1hgygCpwyUoQQdN+268M98wQhmKUylnOCYaLw8P4FsdtbTKdBh6
	Ity1dDCLjnLckfUq8PMjE4Ss/brMpTKm+FoEM8srPw/CtxjjTwYYgHTZlf5UfU2pD4AUpdwCGX0
	3vjRQN4MqtcoSFrxUcfsIok9uHgvjo94+UnBwjPjhVyMc
X-Received: by 2002:a17:90a:1649:b0:3bc:2517:90e9 with SMTP id 98e67ed59e1d1-3bc25179492mr8622510a91.13.1798621846031;
        Wed, 30 Dec 2026 01:10:46 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:45 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 06/14] libgit2: upgrade 1.9.7 -> 1.9.8
Date: Wed, 30 Dec 2026 22:10:05 +1300
Message-ID: <20261230091013.1040055-6-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253836
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Security release with several changes.
https://github.com/libgit2/libgit2/releases/tag/v1.9.8

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libgit2/{libgit2_1.9.7.bb => libgit2_1.9.8.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libgit2/{libgit2_1.9.7.bb => libgit2_1.9.8.bb} (93%)

diff --git a/meta/recipes-support/libgit2/libgit2_1.9.7.bb b/meta/recipes-support/libgit2/libgit2_1.9.8.bb
similarity index 93%
rename from meta/recipes-support/libgit2/libgit2_1.9.7.bb
rename to meta/recipes-support/libgit2/libgit2_1.9.8.bb
index 2de3503aac4..d0615962cc2 100644
--- a/meta/recipes-support/libgit2/libgit2_1.9.7.bb
+++ b/meta/recipes-support/libgit2/libgit2_1.9.8.bb
@@ -8,7 +8,7 @@ DEPENDS = "curl openssl zlib libssh2 libgcrypt libpcre2"
 SRC_URI = "git://github.com/libgit2/libgit2.git;branch=maint/v1.9;protocol=https;tag=v${PV} \
            file://0001-cmake-mark-system-libraries-are-private-link-librari.patch"
 
-SRCREV = "49e408b3208bc3093757a1c2db938d3590f3f412"
+SRCREV = "22ebbe6b04048de51b74d4735de48503f9f3a7b6"
 
 inherit cmake
 
