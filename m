Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77566.1797261738017109125
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=CM6XYRDg;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso31892925e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261736; x=1797866536; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CMr5jV4sWPtqedEWMXSC4y4MyqYjaNpL7NZ6OCTG2YQ=;
        b=CM6XYRDgWBzEwT8tfoWwyslN/oMrD2oGSm8pXtGwThUkdWMntw0ngi7yfomLucuDoK
         ic7YAEDY8P0wYh9M+EVOkq4qnXjSeaiOHSveY7lWFxggpDz4sPbd3OU+xcru9bjKcKX8
         L/OHyTWAlgUO6AYAqB3UShY/YtaUlrUMBhCNs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261736; x=1797866536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CMr5jV4sWPtqedEWMXSC4y4MyqYjaNpL7NZ6OCTG2YQ=;
        b=zYzL1LND550CoeAnBdi0tCkxZHqNT0Boy/DMInskLseO7j6VvCBSFvp5aXyBG4WbaO
         joCy5eTZBAcLkaeiv7Gda0BHi/BwtASuxXHxwwXNQeyptsUwYU5w+6DVyDKimdHUdmxw
         UnBOE2JOyq/L4QBZ9tF2Wj7bT9sacR5/CkQ4kpVY6A1szKtyzJM7iYiWVRbPjL/E8RaU
         wsRJK4nxfKfuzyAkW6dh48A3WSPG0jHbNtfNrUIj1gDIrlaumri7VdtHNDbRhIKBfWLW
         LB+G+jeZnKDVKveLPM3pOTVfXcS5d/k4eRcVCjNPDq4RgkzjhfgSJpOmD5g3W+7neZK3
         OQMA==
X-Gm-Message-State: APuU4Z/azg0I/JVf/IvNF1U54xY9+EXAt2lFcJ3Q7zBpXO9GJg4IMfbD
	9gdfjQ90Xf1Eq05DoHypCe2vIt2sCUtGdd7FsuRfFZKuQvffL8BTdi+OHmBe8lBjVBazLNVldct
	ujyf9FGQ=
X-Gm-Gg: AZFdTZfpz+KiTj4RXm84CRSSkZGH3Mv8zZFosP9PegfiT/YGIjLDu/VD74b8u18XG8r
	Lrqrl6x7neo6Va8mgKm7gItWwXcyJOUxAGcmJFNMvyXwaH6TBzVcFdqZNxzA86HuFIc7L5OPjYP
	cc6Vsu+smkqu174Xf8w8S7XxJU93R0FEWL+Rhj5N8ek2Ifw5DnLAtta/UL4nf/5pXdNQcFU3dQ6
	+OfNe9dx3xKtIfJ9CPHuU5acXrY+8hb3sv445LAzdb2cIT/u3YP5WoPWIO6hVYZ9sm25bo3mJTN
	PZ6n7NJZHvZZwzMDQLAcNLhtJfnj0UaAxot+OrgwWfp/7ASpIChQ8p30TrbeZT1wPWFbzm+3vRt
	2bXjAKjR1dje13gxlDkqXiaG2lZx4y6/5Kcd8YYyHEtJB69xdxqPFMtsG40U1oWoX7Jzbgf9RAm
	z2aewJ0ygi9xjR3UrY/8EqqSUGK7GjuT7FRKX3E0cPMah6hXKqWWqL+EpnMXIL0Q+D32DdaMkrb
	N46iI0HcQ20jogkt0wJKXO8+s5wgY1AOUj9UEBbD9+yUG0wvyYk9imGdhIIoSILX1tnjf6RYyY/
	n7rA10QGeGvzgE8stCE6P+RwQGfud49A3i6+7xxhv99nadWd/lWscUZV
X-Received: by 2002:a05:600c:4e86:b0:4bd:8175:c4ea with SMTP id 5b1f17b1804b1-4bd8175c817mr73366435e9.7.1797261736538;
        Mon, 14 Dec 2026 07:22:16 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.15
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:15 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 14/26] conf/fragments/yocto-autobuilder: Set PTEST_EXPECT_FAILURE to True
Date: Mon, 14 Dec 2026 15:21:45 +0000
Message-ID: <20261214152157.592491-14-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252826
Content-Type: text/plain; charset="utf-8"

It is only read through testdata.json with bb.utils.to_boolean(), which
accepts the boolean that is now exported there.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/conf/fragments/yocto-autobuilder/autobuilder.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/conf/fragments/yocto-autobuilder/autobuilder.conf b/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
index 73ae20ab45e..ca2fde65d47 100644
--- a/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
+++ b/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
@@ -10,6 +10,6 @@ SDK_EXT_TYPE = 'minimal'
 SDK_INCLUDE_TOOLCHAIN = '1'
 ESDK_LOCALCONF_REMOVE:append = 'BB_HASHSERVE'
 SDK_FEATURES += 'go rust'
-PTEST_EXPECT_FAILURE = '1'
+PTEST_EXPECT_FAILURE = True
 YOCTO_MIRRORS = ""
 
