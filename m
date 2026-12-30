Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12301.1798621866758223893
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:11:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G6h6orbd;
 spf=pass (domain: gmail.com, ip: 209.85.215.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so2921280a12.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621866; x=1799226666; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8DFRJceBEo0R6Utri3pFt1ixu95y6KF9Kr1EdodzHA=;
        b=G6h6orbdLCY6EkpNvx9OPXBZEl+8d9MYu7GzbYGM07amTRLWoRe+rjkysg7ziNBR5T
         DAiA1RleRfHaSfyrlX0DdhxwTG0bIPjefAp5qBx9Y3X5yd103nfrTLwZZhU+WKd9Ne5E
         ofBDYKGmRe4/3b3sGARbqVQ2wAqGnbH4bqg6nnRZ1Y/yJotgba27t4U2pWoSjcd8uALC
         6ECn3OOA56YtTQ0+gd4rcy7khgzyJTwrn4CDgnUjlTJ9h5Sjef122WVwzE9tXZyrON04
         lE3sJnlNCQ9nYhWi2CcptFPFopAguI6jeuVqDigUr8OpKKX9o3OO09DzyYrP102ptJIq
         yp7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621866; x=1799226666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G8DFRJceBEo0R6Utri3pFt1ixu95y6KF9Kr1EdodzHA=;
        b=ENn5SP7qXHn5qysbGbKklBl/HBR5HnVrZMG/orFgBjYFV6ip6K3Io6gQVrbPSZtyPk
         urVGB3WeU7kZTwWje+YVaReZp/d20x/Vk1+CyE3rUmk8YWPOwNIKE5CQciDGjO8xJXGY
         Zp8XLuFyveU+N883a9nBxzXgZsnGVuQq1Bhg4rzhvucnpVjawtCBxtArdvuSLxmer8De
         Akt22pf7+dg9MBShx8uTeV2lGDhE/onm4LgJDBppVCh84VMzbtwGmWwq9WZmdqwMuGm+
         fhMeu1JQDVkW9cWP15YPTdRzpaQ3pBXykiFO0glkj4grcXaNQfO3nWRwcoH9S7XkKIpJ
         4TpA==
X-Gm-Message-State: AB4q+uHlGDVr1pYOTC+T5DSEu/BchessQ1/QzFiPLYkeRQ5xBq0Ko0uZ
	Ty3+iZsWFiH+/3R+SO1uvagcssl+33N+mk1q5K+sKGQ4LYkXhR21243ixYQZfhIv
X-Gm-Gg: AZFdTZfOdA3ooKCRWGMpxXoCCPprCqrF9xUl3bZHndte+Xud/F9TQtxQkJakuYNUJao
	afnHv/G1YqqOUod8QHUTSQgXnuKn+iEOFqPcBnjEk2BXsts9zOiyFVn78Te3vD/bJfIQu+txmGH
	yb1KOZSfaNiAauIs1CJ0Rzff9t5zYmp+K1syZqkvLPsF3VwZYTX0ho1Zfn3gPIGFRFn0Tw9v985
	8PL+HEKwA0MbXBmnahiFFP6F6oVE69PldhPGGensDGWn0eU7OZgtMH19EvKidOLtb6FUpfcJ1zd
	PCo7lS91pUaz8W1+ZkWDWLPcHPGw740YeSVKsBsUGDF/wM/k9bJp6HyoUmWogvnWD9cqxPNoC1u
	/BQAyT1B0gwqWGALqgxIoQHUeL9mHImHJWqrEAdO5wD8AbLMh/Wq1knQwXJJwvMQH+LS8MolwKb
	3QdMEp85WRmUZ5kolEt8xnDjJ4x1beMSS4olFaNyHDuBBaqfBcfOF6sdoC+EuOd+5JKC6n2Xhr8
	kiFQHZUojvErSfUB7Ch/tuUSaH68QW3n8ZeSeFbfAhnhbjKmgdiOH/b1mdEyHo0PdHvBOPUgJvd
	PCvnRPCaKVZjHWM4cH1f60nFVKy4XiQckfKLe5ukWaURfdAUixp3C90PPp09T7Y4CUeFH5uYt/p
	elS7qrulLGItWOk05CQQlR3l3qR23Z/d0VDSCnpdAIz+T
X-Received: by 2002:a17:90b:4c81:b0:3bc:787b:30bb with SMTP id 98e67ed59e1d1-3bc787b3225mr8009185a91.42.1798621866127;
        Wed, 30 Dec 2026 01:11:06 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:11:05 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 14/14] libsolv: upgrade 0.7.41 -> 0.7.42
Date: Wed, 30 Dec 2026 22:10:13 +1300
Message-ID: <20261230091013.1040055-14-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:11:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253844
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

- selected bug fixes:
  * fix a potential double-fclose in repo_add_apk_repo()
    (CVE-2026-144844)
  * fix schema buffer being one Id too small in some cases when
    writing a solv file (CVE-2026-144845)
- new features:
  * support trailing underscores for the version in conda
  * support the base_url element in conda repodata

PTEST PASS:
END: /usr/lib/libsolv/ptest
2026-12-30T09:02
STOP: ptest-runner
TOTAL: 1 FAIL: 0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libsolv/{libsolv_0.7.41.bb => libsolv_0.7.42.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/libsolv/{libsolv_0.7.41.bb => libsolv_0.7.42.bb} (96%)

diff --git a/meta/recipes-extended/libsolv/libsolv_0.7.41.bb b/meta/recipes-extended/libsolv/libsolv_0.7.42.bb
similarity index 96%
rename from meta/recipes-extended/libsolv/libsolv_0.7.41.bb
rename to meta/recipes-extended/libsolv/libsolv_0.7.42.bb
index 6698b66b626..3b7bced4cbd 100644
--- a/meta/recipes-extended/libsolv/libsolv_0.7.41.bb
+++ b/meta/recipes-extended/libsolv/libsolv_0.7.42.bb
@@ -13,7 +13,7 @@ SRC_URI = "git://github.com/openSUSE/libsolv.git;branch=master;protocol=https;ta
            file://run-ptest \
 "
 
-SRCREV = "fa356d93545033a9962dfa99c4685e6299932922"
+SRCREV = "3256b93366b5b80d20dd200eb3eb013477aea48d"
 
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(\.\d+)+)"
 
