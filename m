Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24838.1798670522302244914
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 14:42:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sx+bs7yQ;
 spf=pass (domain: gmail.com, ip: 209.85.215.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce4b60621f4so595525a12.2
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 14:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798670522; x=1799275322; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UrU1/Yt5hpivADCFEuiMt6QTWHsELH6o6+wluTO9hSI=;
        b=sx+bs7yQZWqOZImLUEM0oFWd0/2sko5l2CUDt2T1P/6z2TflsPuua8mYHuIUVKyGVR
         Yx3EzIUByGZCmQrAX1/iudO35yhPRTdxeklPbkuL2fP0UvXmf23fWCUe0DFph0ZphJi5
         9qopLmPNnbBW547my8FPOOttbe3SMJKMx5EgTo5rOFoHgIRp+/0RQAwjN1ZkZk/58rGP
         +4QAq8Rugpsd3SLpeEFET28yaWKXdpRSCE5uhsy5KoIv7v64df5/Zhm+f5vcKWt7YSXa
         eS36mpXAiP6Fem0iZQoDjWNo/dyQuKLuuh/Jqzg48U0bVGD+KSypkgl+k7esHhXC3lne
         9t+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670522; x=1799275322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrU1/Yt5hpivADCFEuiMt6QTWHsELH6o6+wluTO9hSI=;
        b=KlXZYX3HZr9VV497t8ezE+5XRuFaTy6ayJzaQGl1DQyjkO/9q3HeahPIAm+5JW1euP
         Mw9ql27OBkH8PNjFmed9K4hsL8mEKkQbEaUQ05UXIrny6g0pj9cCPTr8wuoCFjz6fWFs
         b4xvDMjTtuLMW8tCzvwQ4MvDiWTwBlmHAYbs84Q2fcKrNlZIOxYDAwK+vZ4KpHpcp4sJ
         Nx41l8QdgBqlxCCKcaZGqT4/869vCAMJd5/yVyyI72WU0unvai6umLPSvEFZ65aRR40Z
         39c7EWzu8iP2I5+xT/beq8JKk/bA6T5mmg3DeUq+aYc1wEU5Dvg50cHJ+WkVjDl1l769
         sE4A==
X-Gm-Message-State: AB4q+uEDVFYpCzk9Eto2jseuIsCkp8geLCd0kHxCHYTAoKZ53Zh4Kaou
	uPJVt9xUu0Wii8j+BUcIdHU720tj+3/ydAQem39JBrrb4FFo6eK5ZLGKzpwuVUE9
X-Gm-Gg: AZFdTZdl9Qs+olM1wyT3X9qis/PnF0+CZF2o5d2+EaR9ySVyvYG+UbXq8mk66h7VRfV
	ppGkf3PUuKLrWAjmU1K1u9PYlHeGui6oRo0SYbcpUpL0RXIns5MzhyOHkZs8FmsIdoU48H/bAeI
	+/C8pKJpesTPwpWmub9Wnjivb8OCyxRpN1snzySp7ZPZZi64PvrjloMhW0w7b5dJ0M6osESn+Bt
	XC4NaDCzvjenBE5MzWjT7EqY9VUmmyml3ckPSkweFqApWtiXxu4++bVEAFO3xYf4vvuB11Ogmts
	vFLJHc/R0bCwMNmT6NGhP4odZo8dqTa/YGNoCXOufNgYj+qGR4fvG2mMHF5TmdPretp44/GEYoK
	UKt54eAPJsxnAqulG6Qepqhw8IXdhrVOVH6GOgpKN0TNjiza8urWdmJKcgPxdF03gYcoTxhHK2+
	bnL7eJazzqGSEUlmI/2ulPTDPdl974rlzwK0PfZBVdaSsxkU2fZ2BH65Cb3+hsURHMhOwnQupAT
	771G63KiCXrnk56A6pUM+ZDrdNwt//X2OON6JqULxXsW4c2toTqA4lNqbvV4eiB7KKbESN1iWWY
	DEk9SgqLGCy0UX+OfIPPoyVM7kqDA6shWYig4EQYgv5lu1IPkF53hae1VxdtqE3oCDGa9BfiKNm
	iu8MJnlOrD270nQ1rdObgeXZHqP66H9tn4yjkNejJLEY=
X-Received: by 2002:a05:6a21:c47:10b0:425:4627:4d94 with SMTP id adf61e73a8af0-430e03d10ccmr15705233637.85.1798670521584;
        Wed, 30 Dec 2026 14:42:01 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a102a8sm4522323a12.9.2026.12.30.14.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:42:01 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH v2] mtools: upgrade 4.0.50 -> 4.0.51
Date: Thu, 31 Dec 2026 11:41:45 +1300
Message-ID: <20261230224145.1554981-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 22:42:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253865
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Refresh disable-hardcoded-configs.patch for v4.0.51

Improvements since the 4.0.50 release are:
- Minor manpage fixes (contributed by manpage-l10n project)
- Fixes for dealing with edge cases and bad input

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../mtools/{mtools_4.0.50.bb => mtools_4.0.51.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/mtools/{mtools_4.0.50.bb => mtools_4.0.51.bb} (93%)

diff --git a/meta/recipes-devtools/mtools/mtools_4.0.50.bb b/meta/recipes-devtools/mtools/mtools_4.0.51.bb
similarity index 93%
rename from meta/recipes-devtools/mtools/mtools_4.0.50.bb
rename to meta/recipes-devtools/mtools/mtools_4.0.51.bb
index 8e322a0608..f6b009c4d1 100644
--- a/meta/recipes-devtools/mtools/mtools_4.0.50.bb
+++ b/meta/recipes-devtools/mtools/mtools_4.0.51.bb
@@ -24,7 +24,7 @@ RRECOMMENDS:${PN}:libc-glibc = "\
 	glibc-gconv-ibm866 \
 	glibc-gconv-ibm869 \
 	"
-SRC_URI[sha256sum] = "f3a58e6cfc2634b03c240442548e3b00103692357afc28e1e7104744dd6478b5"
+SRC_URI[sha256sum] = "5771e1d400ff754fccb6db31d2c69e6c246ef48c427f1338844747ec85eaa5b0"
 
 SRC_URI = "${GNU_MIRROR}/mtools/mtools-${PV}.tar.bz2 \
            file://mtools-makeinfo.patch \
