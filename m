Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62573.1797898955285230748
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=fXk6N4+U;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efdb556955so73779f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898954; x=1798503754; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RlcX2NUbNoWFzBKSRuZy9+AurpXkRUSJRcOAYn5a5xk=;
        b=fXk6N4+UjiHa76BGBGqPrL4DehGTM6udYDKHVG9458WG8HtJD/gjQS2etnytG5X5d4
         +EEk6ZuvIp5E08rPYc5MLUEqcKx7benDvu0QiMdqf39ZSB5Iof1hR1AZWHHr+MJUkP8k
         07DUlBjTzs/ky7sTlE8iMigHfYJeno/Ko2SUbPdsGaQCdCJA045XJ6wuhUgUg/c7i1VU
         LJW95KnufEfLjeZ25TQU2TYsTIh7soP9qZo588au7f9ZuzFM/eqfw8CqvtDrPkex7A9d
         ev2itH+4Bclzk2uzgy6tU2HL1FblBKjmZECmuer80LoCopXUQn0JxeSP1JJByasl20OD
         h0lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898954; x=1798503754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RlcX2NUbNoWFzBKSRuZy9+AurpXkRUSJRcOAYn5a5xk=;
        b=Nx4mmOL8yCx4DyiV3KD+5f5Cm6EyNozzir7a/A5bUjHXxj8A+NbbbMbF/1hT8E6e7w
         k2xilktVFArUJD5ZsSCzLaJ2S0slxtpF4pdnUrUQVKDtOKc6BFWLK3cx3sd/k07zh95z
         fIj7TixPd4SyS3VZ/U2IaFhpFf13xOHlZsbNQyGRWetyEgjtvao/o53gAfaVwV3yP7Tr
         +FCfwdlZXi6vZBVA85m+jR06CZ+DckJjBjEF8acTUEgUsxZ7Oy/D0TrtnmgIh9cofxY3
         F7m6h4F2U8lWA+b9x/3GeC5IUOEYvDZoZGQAC1vH+2p6nTmDDrtQawPLU79ezdFO2Y5/
         th3g==
X-Gm-Message-State: AB4q+uGUlxO0eJ0F2+HZJ2tk0QORSXRnzf2xaT/5BrfQHPhhXDjP/a7B
	hWhCrn7jFcdB0w6drX7YvBpCcJDukcSuYpoYh3+H/rNl7785tYjFFWS/fyol2pMeRQmkysebkTv
	lbg8V0Aw=
X-Gm-Gg: AZFdTZeeojXqAMYKAbepvwXZFFthE0/0AR+vqK58S2ahBMXVJba1sp/GZHFA1YdkTjR
	DTJmjzGSosErpDxbOnDH2GfYiZilzH3lWW4cnVCgeCr1ZJwCV4XrpSxg8c46VJVuTHHWfXDqsjZ
	aOe3aixZXij8mHE5F/m5RP3R9vYmzNJna8uQtbGjvKhTQuAXsT/P3r8m0AuK4DYS4IfXzeQqV9+
	zt5FRNe/ODizr+VEO/AST78jLUbxVrGQxmspWanGKJKwh5vhQ+W4Wp1PM2A5fA2x0nnKt07fpEA
	kQwVbsVFnUkS1DQRBMvsJpU4pZq9hXJoRBpt28tmI2eFica/TwmKqYFouBTch1KVgGp5PX6my4r
	il2E0//rJ61ucxxH2mDtL6l6n1tFrlD4jSoAPsxYnO4Fw1aIY5eNBe2o30rd+4StE8IaWsmUVuJ
	5RYkUSI1R8gVaTY4CMqkdvQJD/Ha3C/nppm7cVdiZvoVxGN5lgNEat4+QXMuViHs/x2Nv0mlzc3
	KNub1/KuktsVmF4lKCjmpZvP82GeTj2ne50lfB5gX4HKC6bMs4nNYgUeT+7gGui14SuQt56ihNL
	6EHcnmbGt+0jXnWITN1YtBTksnwsNq6fE2tiGo9H0dqzTURoNGIsZ1tVQcRJFJmPsyYEsF8FWui
	N0nhRawoRGQSaW2H8oUVKcnkKr9zFSXEyz09uV6edvK8FbHS3S6s=
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr8045815e9.8.1797898953732;
        Mon, 21 Dec 2026 16:22:33 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.33
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:33 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 15/34] sqlite3: set status for CVE-2026-50812
Date: Tue, 22 Dec 2026 01:21:47 +0100
Message-ID: <ce0b13662d4414ec03697ae1e61c9982f64e010e.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253520
Content-Type: text/plain; charset="utf-8"

From: Jakub Szczudlo (Nokia) <jakub.szczudlo@nokia.com>

Set status for CVE-2026-50812 as it is already fixed in 3.53.2

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-50812

Upstream fix:
  https://github.com/sqlite/sqlite/commit/b869ed6b067d623cb1383549f2a18aa35508385d

Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: fix backported in in 3.53.2:
     https://github.com/sqlite/sqlite/commit/c4a831733f803c1b93efac86785254bf6b680203
]
---
 meta/recipes-support/sqlite/sqlite3_3.53.4.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-support/sqlite/sqlite3_3.53.4.bb b/meta/recipes-support/sqlite/sqlite3_3.53.4.bb
index f616c70073e..ea5d690c74b 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.53.4.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.53.4.bb
@@ -109,3 +109,5 @@ do_install() {
 }
 
 BBCLASSEXTEND = "native nativesdk"
+
+CVE_STATUS[CVE-2026-50812] = "fixed-version: fixed in version 3.53.2"
