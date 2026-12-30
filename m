Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12272.1798621849388120356
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pPzY7pwW;
 spf=pass (domain: gmail.com, ip: 209.85.210.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so3203634b3a.2
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621849; x=1799226649; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UEVKKMrqoBqO5UGaKdz+hsP9tCfLxjO86otCP228bgQ=;
        b=pPzY7pwWRGFYmCFLWlWnxiWiM3ga4Tp+AeaaOagF68d+BWFWu3HVKKxE1vd3yXAO+M
         SifMSLbYrIEjMfVx18J3C7jLPD84s5AoIXaXAGZwtdAh02F/fadRSK4DF0oBHX/Cwt75
         7CzWzG5imapHh+1mN6YfP2wND4EvlcvT82bnD+Ty5s2LEHC8Ih3RZ1SxLbFCoouX6aZM
         VNFtaa4ggMao4u9LhnynluqRCMBgWZjYoIDB34IFADStorj+WOSGMBa2A3IMaz5LhlIg
         k8+3jQSuJvG++pxCvFpOwT8J/f8B6KUntOwLeCn9ncpcLHPLkE3UJkrxXG7I3H05cXLl
         BKzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621849; x=1799226649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UEVKKMrqoBqO5UGaKdz+hsP9tCfLxjO86otCP228bgQ=;
        b=ObzDV+A9DKip+M9bzLF2GbwURSNWnnmbs7To2NKBkK2f6JtYPLk10G0mO0P9Ax0+ue
         2r3VSZFPOc7y863V3mrhcBXtzRzJGMzH2GvKT/8dnov4qd+UtGDvD4kZdGvZsSJz32xh
         CI4UtjP2DVKX+LNeh5HOddDGVLjhmErwW1jty/AiLeB0YbWs00BSC6SoGFVM01m4LffN
         AuKvWhESLVu6MsS1EIh7km6LQBFmRyMGv8M2aUFeGEEV4acW8BwdkR07XNZXJhil6dcO
         aAotlseFd/4LamYpVxXriB1arC+LwCsHS1vLwR1CDR9ZRNfOnDlUEM2KKGq+CByp8yiR
         GPBA==
X-Gm-Message-State: AB4q+uEc4QsL6gh9YgxsdyQeknCFdE65md4vZwf3/ziflgxA3x972JNP
	sinSrcdTUw6KHoTD4oVCQ8zYg4DN/5/w2R1m+nH8QqQKVBpnSrHCBhMqw/u+TgDz
X-Gm-Gg: AZFdTZfWwiXQAOoSutgWtGvrOdmwKGxath39RLkHedATboatgVF0wErf2ywKM7TJhxl
	n5RnRZo+ZOeWUi7SmBJSrlA+agd79ZsCw7xafLu5uBOft9/eU2r52lNzFv857WQm3UFX1ZaAUUy
	raV4ewKNZ5Y8GkYHvjwFzyNAXnsB5KZygnWFhH+y1TZ932x0Ixs5kRzARzXnwAyUHeYZkCtYpA0
	/+y2oBpc+gtCe46eNFUbVe9J3F5vzXm0AykwfirmkhGVZKr/gLOpPqp3vV/qONoVgRAY10BAIvg
	fzTfvf4MyilSDh2JVW4vuxJTSpBXeQl3Sd/mN71pdU9hoApcbci8ef9ZSfZQovATz3qUuuEOPBW
	6HNNuOnueNW7mihQ+Ubdl+aNP6dlqUwSil3dYl79dYfbo82Wd9+7tq/RqN6fzA/6OQeN2FZaa8B
	+MYt3IobVG/4wue375uaTcM1RskvTfHfyxizk4WnGDQ6t2nJ5eYTciG88yCqsjY4mpfGI6VI8Cn
	AaYYnHSP0PiknDIfaAsGHYWfDhstKWMOm03gzymHPwVXN7u1+AGCKfljUZHQWjA6ZrAs2iPa9+W
	tYixuFnUkSVT7Qwaip64s/O9aPok78J5suCNwCVevwE/+qiiyIMJt2DX1cIefIuqa/H1YXT1XkE
	QLRDbQeHS1HFSOFzCarAHcbFR1ya80k7Q3iNzbct+K0SV
X-Received: by 2002:a17:90b:4a45:b0:3bb:ac88:1af with SMTP id 98e67ed59e1d1-3bbbb48a76bmr20538720a91.21.1798621848761;
        Wed, 30 Dec 2026 01:10:48 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:48 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 07/14] libatomic_ops: upgrade 7.10.0 -> 7.10.2
Date: Wed, 30 Dec 2026 22:10:06 +1300
Message-ID: <20261230091013.1040055-7-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253837
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/bdwgc/libatomic_ops/releases/tag/v7.10.2

PTEST PASS:
END: /usr/lib/libatomic-ops/ptest
2026-12-30T08:19
STOP: ptest-runner
TOTAL: 1 FAIL: 0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{libatomic-ops_7.10.0.bb => libatomic-ops_7.10.2.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libatomic-ops/{libatomic-ops_7.10.0.bb => libatomic-ops_7.10.2.bb} (92%)

diff --git a/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.0.bb b/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.2.bb
similarity index 92%
rename from meta/recipes-support/libatomic-ops/libatomic-ops_7.10.0.bb
rename to meta/recipes-support/libatomic-ops/libatomic-ops_7.10.2.bb
index 48523da248a..dd5c8fdf6a0 100644
--- a/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.0.bb
+++ b/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.2.bb
@@ -13,7 +13,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/libatomic_ops-${PV}.tar.gz \
            "
 GITHUB_BASE_URI = "https://github.com/bdwgc/libatomic_ops/releases"
 
-SRC_URI[sha256sum] = "0db3ebff755db170f65e74a64ec4511812e9ee3185c232eeffeacd274190dfb0"
+SRC_URI[sha256sum] = "f42f07e6ebe9ae10d36ba234bfa233c9f8d46f54b0298956ee373b42baaac6e8"
 
 CVE_PRODUCT = "libatomic_ops"
 
