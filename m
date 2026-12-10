Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4244.1796933739626615871
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lXNAZ52X;
 spf=pass (domain: gmail.com, ip: 209.85.221.42, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so95054f8f.3
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933738; x=1797538538; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=je0s0+1aRXmHq/TYfvniPemwd7U+yMwUk0jfGuTxZtQ=;
        b=lXNAZ52X/FQgLDlj+MzzPz6YcMFShICd/rj16qUcnMstuKMvjVjCiUlhWAp9yVW0Ei
         K5/bFQRqSKBdxV4FmXH/XCkWXVQTPxvIaKETgQAg1G9Ugli8hmPbm8gc8PgEPuw56VFk
         JCWHOawabzdPXhQ1hz18i520hNoYU9rYqF7GiGyFqpLIRmHIQUk9AtbJTloMXbfzFiMJ
         ic6LUZ2BL73BpACmxHffqh/vYmI2tZgszYbEUm0hQsyW7HJ+ihwQFpm6ZQNU7iIhwasr
         RUSSxdNiIOFAN4mFfr7MK466aO4bJh+1tWS9L5HNvbMz+GCrZlRvaXc7KVLSPXbcGDQT
         7vRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933738; x=1797538538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=je0s0+1aRXmHq/TYfvniPemwd7U+yMwUk0jfGuTxZtQ=;
        b=uICxbAYEn6dBiKpuuxmGSZHUrLfViAWXed7PAmJNOUt+zGGnDZ55Qk1QjnWdTRkZZZ
         BGgNEtBFEpSkrWalMA1T9vKo8EvAcHfVIl/YB5d90QT5krw8bPxIVDrh+pOVq1xts2BD
         wMkEokZtb9Svs5liwqoxHRZfK7SS6U3Qo+XqTdW1q3+HGbxiSAnZythV9ScyJhSgxhMg
         9xkd1kmn2/5ozocKjYWbhcsvUramji1cwEk4YiKCJPOYmdw3Ajp3k5LNuJ69Jk1Msehn
         n8LV6FVBMSm+QYSgFon08qUHcp6sZ7o5vBemGJp5+TllbKuToX6InZn7osNigcqy4KAO
         pQ9A==
X-Gm-Message-State: APuU4Z8qIOgJY+VxDfzbbIbO/psuyWbqbqbR/kMo8T/G59FZWifVQPWH
	2oMNQEAuMA0rj07gbcr2Z5ZFMCVEt3W1YKZCQI3KSM//34RdvBtIeIF5/nhPhA==
X-Gm-Gg: AZFdTZfaK7wVEpZZwGFernVDjnkfH4BwCP4L9IvM5h6NdwXlMEcfIOgawnhible1hZx
	RLcXY4k4mBMbo2bheUVFO6KAWMQtL5WcBvp2wgs5eGXruDyoJuur9LD8QvtBLpexHcg83a9mtob
	lKIh+hpPmDowazT7XPqNsnrE7JxQv9U3ZMO6o14qEsHd2IOLuzitsqGy/PTp1hQgtqhF2bBF4sT
	0/ubOa+KGeEVwcli9fEBcPnm/zQA1rct6NlWTzjUKeElwJxqunEIkHKMiF+saZyY+ovJtuFunp8
	BNSVtPRg051Ylul7BxKLXRFJ+S45DYH/BS1YuglCpqiauaZeGSkil6EoxKYLsohx0pOaOSyBW7L
	QKR5bb+aieHnwRDzMrp0bRlkxBCf5qcQsu1R0UA6tS455LmODrIfAjZ8VXZOyL0YtA5HPWiVdEn
	CeB3Jae+5KTrNCvtSmMKgCMOZq3aE+AqYnLck5UgDJ/ELja4J1z+0E2tJFR8LIvwVRCSY9Xt1L5
	/PK+tfi9zJJqZl9gU37NWZsdvKOLSXpvCiV26OqwUwhYPBdVg49aZ3KJfZgrBd4V9AzsB9Ohq24
	trGK9JLAzRJKXuI4hFrYggkb8ojBjlL+5M3pspIZ+fgkeWpznCUnztmVmybPTyLsHA==
X-Received: by 2002:a05:600c:148a:b0:4bc:1f4e:ba0c with SMTP id 5b1f17b1804b1-4bc27a061d2mr5204775e9.12.1796933738043;
        Thu, 10 Dec 2026 12:15:38 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:37 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 21/25] python3-tomlkit: upgrade 0.15.2 -> 0.15.3
Date: Thu, 10 Dec 2026 21:15:11 +0100
Message-ID: <20261210201515.809939-21-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252579
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 .../{python3-tomlkit_0.15.2.bb => python3-tomlkit_0.15.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-tomlkit_0.15.2.bb => python3-tomlkit_0.15.3.bb} (83%)

diff --git a/meta/recipes-devtools/python/python3-tomlkit_0.15.2.bb b/meta/recipes-devtools/python/python3-tomlkit_0.15.3.bb
similarity index 83%
rename from meta/recipes-devtools/python/python3-tomlkit_0.15.2.bb
rename to meta/recipes-devtools/python/python3-tomlkit_0.15.3.bb
index cf67cea5529..40b5112bf23 100644
--- a/meta/recipes-devtools/python/python3-tomlkit_0.15.2.bb
+++ b/meta/recipes-devtools/python/python3-tomlkit_0.15.3.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/tomlkit/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=31aac0dbc1babd278d5386dadb7f8e82"
 
-SRC_URI[sha256sum] = "83e32755ba1d20d9340bd069ee97e9f6232ba2346b63ffcba425de01f7e327a6"
+SRC_URI[sha256sum] = "b3c3020ec1a4bd469d12e31fb4da938e7f6ba758cdbec3fd9047db63120eaf81"
 
 inherit pypi python_poetry_core ptest-python-pytest
 
-- 
2.47.3

