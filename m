Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34055.1797077518364147661
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:11:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JqAbNqmt;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1003813a91.1
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 04:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077518; x=1797682318; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vyMWB5jRQf17fgpBGhZKiEu53UkpUsInLI1D8HiR/Do=;
        b=JqAbNqmt2ATaXWfkIcJWqyDm/GXGPWQu8bd/AviBR3g90W+eCrgzOuMEyIWoM94008
         KMd4/dVyFAFPkZ7aiv9TbFIdCeYTK/i5FQ5gsmWy1kgB0g3SNr8K7FR4LkxNLJro7ha4
         U6u0apP75pApHSrKV7jXDkZ3Diqup5plcSnOaoi62syKDMcP053HEHaT9TkHF8dqWBFV
         nJqsf7a1ZSLasXOOhQIX7n3IZJmi/mCNHCjbz1kw+BiUvJXuq7Z9OUYtx5JhSTwydBe0
         ltU0SeGJKEBAgQLa8NA3AmnSVkPOETohf85A1Yx33HBWVYkTkA1LC50ytQAeDm3zgvMy
         Wbjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077518; x=1797682318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vyMWB5jRQf17fgpBGhZKiEu53UkpUsInLI1D8HiR/Do=;
        b=KL3mZOqDL5p8Av1evrFpTGDuAwl0aaQCZHwv6LlDfhlJgjUSJtXPPgwRXctMCpCxpf
         1VyVA21M1CZo2IXH2pYQqBBcZnT9SYUk6yt261MPRtpHwEFZuTeOS1X7P9pm7YPQ9k99
         gx/nXkeNfx+EEo6gP/fEWhtU43mkB1yc1Wri9nKfhD+19+p6gW8KpbPZO/BHula3kiw6
         R8enz7WVsMoVFXEZzLc2KCIzOsiSZslh0IVFxlPqGzn00I2ByQwSvMXWCOuXTnUn7Pkn
         t8SkmED1H4zUdOCN7NSHdHEOeb+7tmVTtPqwlcEO0511oVPpV9zu7LGn6n1qv5GUHcdv
         tUQg==
X-Gm-Message-State: AB4q+uHxYrlpEhZS2dVJU05Jh/jHsY1Aij5LRZCnhv591qshA8a42EXO
	qG89XYpPEhpwbO7dWolQcAjM0f4SkZfcxof2+eSEl2GigbYSacn14GKoOS30Wg==
X-Gm-Gg: AZFdTZdJKSfGR64LCiRnmhMo3SLECbPVQaJQ0dL+1QpFZtTv1yakzlQv/jaubKDsRGs
	2mHVV7u0WvzocDyZ52BHafUul/NF8lQ0vnJOTSKuFSN6CGsmwvDS5SQ43bKrLYreSjmFxv4269r
	Ki3Iav4NhI02QDEGDuLXRrz0SX/NUQHtsz2RnbmS/wDv9y1pHWM+k67TNwokOF20Z+0KT7XfQoL
	2qQBEKP+Q4HA845Db2UDeM8H26P+Hrd7cF13SkrJ0TYCVq5FQAyiHc7huTqKUqfvHpjRkkmQGwA
	C8SuApJsdskERopyMG7eyaE5Qe+kLunrZj2loV6gFbMRXlwZfxXT7Iw0bcc41g7WaasvTy+eF/W
	4hgi0wa6dyhPhzsAjgcP82rvL5pO+g5/RYVsnJmcwlznDdG/kpHlc7RzaeW6SUdfCrwsOoxJtw1
	8V8nE7G73aZ5KHGgvxMwY8I+cgK8FSwJzsw8MS4UToQweKGY+c4Ye4Cvu+om8+5UrnyFFfQ5GLh
	m8ni0LpjMZMJYkizBisIaPhxOab7WEvuea2AitYEYOYlaLf04KMI0EQFEOVzsE7tXNMVRpeNyp7
	iSflhZDjeXiNhsZDQuuJVzk3tOT3kPChbxFjcufytJUDyS0777rkoNzhosskANnp7ORTifTI5y8
	dgBaTVhuyNcZZBSFaKcP9K0lbqw==
X-Received: by 2002:a17:90b:1fd0:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b8e071eb0cmr1305550a91.54.1797077517751;
        Sat, 12 Dec 2026 04:11:57 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448adc28sm139774b3a.10.2026.12.12.04.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:11:57 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 6/6] drobear: upgrade 2026.94 -> 2026.95
Date: Sun, 13 Dec 2026 01:11:35 +1300
Message-ID: <20261212121135.416772-6-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
References: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 12:12:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252700
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/mkj/dropbear/releases/tag/DROPBEAR_2026.95

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../dropbear/{dropbear_2026.94.bb => dropbear_2026.95.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-core/dropbear/{dropbear_2026.94.bb => dropbear_2026.95.bb} (98%)

diff --git a/meta/recipes-core/dropbear/dropbear_2026.94.bb b/meta/recipes-core/dropbear/dropbear_2026.95.bb
similarity index 98%
rename from meta/recipes-core/dropbear/dropbear_2026.94.bb
rename to meta/recipes-core/dropbear/dropbear_2026.95.bb
index f6f81feb31..01e79bbd40 100644
--- a/meta/recipes-core/dropbear/dropbear_2026.94.bb
+++ b/meta/recipes-core/dropbear/dropbear_2026.95.bb
@@ -27,7 +27,7 @@ SRC_URI = "http://matt.ucc.asn.au/dropbear/releases/dropbear-${PV}.tar.bz2 \
            ${@bb.utils.contains('DISTRO_FEATURES', 'pam', '${PAM_SRC_URI}', '', d)} \
            "
 
-SRC_URI[sha256sum] = "e098034a843699200c8c977a991fff73159735bf795d5f72ef672c41a6b1ae81"
+SRC_URI[sha256sum] = "931b8ed5e8f5493951af656bf0e52164e7cc49a073f8942fabb580472680ad36"
 MIRRORS += "http://matt.ucc.asn.au/dropbear/releases/ https://dropbear.nl/mirror/releases/"
 
 PAM_SRC_URI = "file://0005-dropbear-enable-pam.patch \
