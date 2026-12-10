Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4232.1796933725003481632
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Hf0EmFQ9;
 spf=pass (domain: gmail.com, ip: 209.85.128.53, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso1891765e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933723; x=1797538523; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiZ1CTD33rta/w6N64gKFYDQdhlRnf2v5yT1Woe7+2c=;
        b=Hf0EmFQ9+mS6ATlzfgNmsBJmnEqWh55jStIbeitnVA/IrZjGvZGbxTVIUWq/B53K6g
         /y6G8kArBDeekz5SRpIGfwNFGK+LYaBn+bnwlH0j5mwinWgr1g3BruX+YRYez/aTcqQn
         gZznV7ubUoMtQoXuHwYI+mQz4jMuSDbF9adlR1wrFHlhXYsXK+xQz60XsaufN+5TqXuR
         XTiacDzfUbWjzY4f+JM0COscg02Qy8RDf/Ark0XJH78RJ+n9WrlZ/VNzLrDaA2GO1Rw2
         baAl6jBwquHmFXudQGZ5yk6DWZJKcZEE0+qsC7qxyreakrh2dgixb/RKDntOVKEaffpt
         wS3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933723; x=1797538523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiZ1CTD33rta/w6N64gKFYDQdhlRnf2v5yT1Woe7+2c=;
        b=C8n3g/4ydiZki0vBXiyR7bdzxyi3K2gfCUsiUEnsQpCcS/QJVCliHqMu7anTQDTfwo
         ei+6vjU/DKvlFGedI+AQAhqGz0lrDWea10nakejrD0QNEUSMxTPZn7Hul50QH/agciAK
         Y8r3c9bHZ3b4CkBewWhXGaseDLvMFgteSFCdKybLo+qByTLUV0aM2Di77qpmLrifoluB
         Jzc3z6qHy5fMca4jxY4TnheK/InjaV1Tryfoo1EvJ+jQML8WJ5onQNYoQYYxwKWrV+U+
         bBB0bTALjvTixnWlIGLfLB6V0c4itHcXP8Cg6lyFw7daruvZgeic/Je6ymWQfvshEZ5w
         YPJw==
X-Gm-Message-State: APuU4Z96GScWNktEXu09BUsTpCe+URspLj5+VqMdS0fTJxIi0DtdYynK
	f9KKxqwkkv2kn58daWvIA4ytcs4Nhbi3gcxmCCMMpJzicmyP8SLYR3JgXkg+Hw==
X-Gm-Gg: AZFdTZfDBL1jO47FdsgMbyKlTS9E+29uR8MxcKthyNCZxNiF3kkpnS5i7jx0kUEnfpY
	t2m01YRp8IIEa2dAG8urFJ8kbs1fn/00tMRGNQmgskzEkOGEpUW+ZyvsXKJOiyHCSN9+iSK0Kqt
	jYaPW7A+jNFJsrISShiIc4JtRP5c7DP/oc/fasGUKzbXExOk3WhUsiyPcj7E4fhv/w4CO2y/37t
	5p5T7x0VVFagH4pH/voSudZeEPuhe4/vCNbbvLJBcuvUno3vw3FGLK9Zg9NENBafPHGRHLr86eB
	YaB3UHxgVTZagAQttZvcwYieSeVRVwIkbmVXE8AiLAiFtAaK4SeC0bLqkkS8Bj3f03snWCBUhD1
	zpmDTo/kES1M5UD0sIfKCfasH05gfRSlr6kVksMmg6CZ6Z6zJ5YujGM+IuxX2TsPGzjua06Wy5D
	oC08cTcNTkS1/BynERd+tGqnDiHsU+qNrC4kuU8rUTyLeltZSeIYPubME5dKmsA5tcMgS7t82Pa
	QxDmYC12A942hkkGgisudXrsIxUsKIwUkj1N01/RWOViLqhWBKu6gxHUwarERFsng8DOZw4mqsl
	0k7lSD92jn/va09APbUweTQkn/1gC9s+jkV9OX6og1i1xE/p7zpZrqLFjVBfndySjQ==
X-Received: by 2002:a05:600c:4eca:b0:4b1:2026:6b41 with SMTP id 5b1f17b1804b1-4bc27baa6cemr7516815e9.30.1796933723479;
        Thu, 10 Dec 2026 12:15:23 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:23 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 05/25] mpg123: upgrade 1.34.0 -> 1.34.1
Date: Thu, 10 Dec 2026 21:14:55 +0100
Message-ID: <20261210201515.809939-5-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252563
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 .../mpg123/{mpg123_1.34.0.bb => mpg123_1.34.1.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-multimedia/mpg123/{mpg123_1.34.0.bb => mpg123_1.34.1.bb} (96%)

diff --git a/meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb b/meta/recipes-multimedia/mpg123/mpg123_1.34.1.bb
similarity index 96%
rename from meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb
rename to meta/recipes-multimedia/mpg123/mpg123_1.34.1.bb
index f7c7e839aca..f5f977c4ed7 100644
--- a/meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb
+++ b/meta/recipes-multimedia/mpg123/mpg123_1.34.1.bb
@@ -10,7 +10,7 @@ LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=e7b9c15fcfb986abb4cc5e8400a24169"
 
 SRC_URI = "https://www.mpg123.de/download/${BP}.tar.bz2"
-SRC_URI[sha256sum] = "1973178986722c26d960ff706607fa409f657c06fba33b085cdf86e76a495e57"
+SRC_URI[sha256sum] = "e96ff1978a60511fa2e23c06bcd056d81f57e2a11de7d3dcbbaca71975fcb0ad"
 
 UPSTREAM_CHECK_REGEX = "mpg123-(?P<pver>\d+(\.\d+)+)\.tar"
 
-- 
2.47.3

