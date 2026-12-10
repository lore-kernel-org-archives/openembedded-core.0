Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4404.1796933731504467363
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JiFKqkEt;
 spf=pass (domain: gmail.com, ip: 209.85.128.42, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so1843605e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933730; x=1797538530; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QyrjHawW/esLYhiaR5qHQn1mTBw57r5llu+UTg15Hf0=;
        b=JiFKqkEtpPwgUth+GJyAJYILEX5h48JfZ4SPf0ld9cXxDWNahGd6b390DQxUTNo+h7
         qSkU90CdCjY90bqUPxAU4QiCHTisFW3re/iGky5cA3XkgSz3QuNKnmeawnuaOi0cGAOI
         z706ac/MtcqqxmT6jRHrusmjvbxyrix3lxADRGGB0n/iQtsx+NgoPoLwRSADwjhHbJmO
         JVGSe3RG+dTCr2yMN3pqblMcg4NUWwWRXeoIYw7yDbECliYAIylWqBPRRkRT49X2OIn0
         MGCejmXxWH8Tx9D+dT33jiRudWGQundL4+8WFJRnpIkZ3N1O01E2NpKiXxdxWhlpeEUX
         x1vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933730; x=1797538530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QyrjHawW/esLYhiaR5qHQn1mTBw57r5llu+UTg15Hf0=;
        b=fczNahGIiMc4dDkNhIkKWZZArcDxnlfIRRA6zt7sF0eTSSG3fcOVWCbRRbz2N4VKb2
         gH08Za2G3OvVKdPZ552UZXPrnuj9jN/lDysc3MMMVnzQS0NtIrREOnV0MtbqJSlZzFdS
         Bqe3EiqNHgmAyGS+wtIvAmgBNnHXs39k/Qe/m/snUeRNOI13puYS5Bp/LoOe2ZTD8qGB
         HmxyXezEgVwBavG8r1+KshxAQo6spaDJlcjGx8P9PxTaOC0v9RfMxFAtu+z0GB7zXge0
         pp0BKyUd9yxxXB3wAaJoV8OMYFjxFc6UZPtAmQotjGGFHjmLmlBK/xsnUv2KHodLzx0d
         zb5g==
X-Gm-Message-State: APuU4Z+FlVehURI+U58pCNYAQb1rnFqgeH0+GEBKC3GolJR8LckN52dY
	jl2JfP0JkpEMo6eLdRfPP3tT++YDu3FhbbyEZ0SpDpS98Jn5psO0avpczkw/KQ==
X-Gm-Gg: AZFdTZek+ZeREu6YRhwszBmRggjMDMuefLhOEK1u1tMVJuApxNfj4TSeWQjrnRju4Y2
	jMoaKg+u8LM4rB9w1WJnX91gmW3vSVbHQE/5Ic15FZFwHkeFUPT6tRS49gV2UXOsby+SakuheoH
	iEDBrJzJhLC5SHvkvxeI0GRuHXu6PhpHLhjwrIro/Lvj/6lIlkdxdVU7Km8+wQL5tgivZOlaxCF
	uz0jA1VmiVg8Wgve8YgY37tUPIbuFQj1wlnhLoZ2HR2bnN4YuIHMloj6T7wOMQXROSgFD75kIWt
	zKp6X9snguj60H2qBR38VWVnwx7AH7iLDDYiv2Dhqzj6/xusM7Pi+EVlz1TpZ0FzwMO/KWljKMo
	Vq92XMLqJgpBpos5CBKozdM+XM1zhgQl/jkWEdjI7jwDmMor3gH/QkguxihjnroTiTVQQzQxJg9
	Pj93kJ+QoIRgLLEQaolk2NyY+/zVAWkgjdhUdXCN5MKZr6Kp8IRkpbcxkQn2JpNOlYzT/EdHrPc
	IiVYlfCzEHOfjuNF6J7kaytqD/AI0zpehpAOmqq6HKx79Yak2dFUMmp8DuT0wiUrwWRWZUgArqA
	Zdmz/F8MrA98psTNukFRJNEoFRDtSgyV9LlDN5b1K0onRpLTKAXAu2f5BD1TydUhgQ==
X-Received: by 2002:a05:600c:620c:b0:4bc:290e:3f4b with SMTP id 5b1f17b1804b1-4bc290e3feemr333375e9.30.1796933730055;
        Thu, 10 Dec 2026 12:15:30 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:29 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 14/25] python3-markdown: upgrade 3.11.1 -> 3.11.4
Date: Thu, 10 Dec 2026 21:15:04 +0100
Message-ID: <20261210201515.809939-14-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252572
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 .../{python3-markdown_3.11.1.bb => python3-markdown_3.11.4.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-markdown_3.11.1.bb => python3-markdown_3.11.4.bb} (79%)

diff --git a/meta/recipes-devtools/python/python3-markdown_3.11.1.bb b/meta/recipes-devtools/python/python3-markdown_3.11.4.bb
similarity index 79%
rename from meta/recipes-devtools/python/python3-markdown_3.11.1.bb
rename to meta/recipes-devtools/python/python3-markdown_3.11.4.bb
index 36116757829..6ff6e79cbea 100644
--- a/meta/recipes-devtools/python/python3-markdown_3.11.1.bb
+++ b/meta/recipes-devtools/python/python3-markdown_3.11.4.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.md;md5=ec58cdf7cfed06a21f7a9362627a5480"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "496f4f80f9ebd3395a04c8ec9595c40bbe8ec19e9c67d21fe071a1643e876606"
+SRC_URI[sha256sum] = "c911a757f33d64a2578bed2d20c57e007b2aedd8a67bceabd593b31143d54ead"
 
 BBCLASSEXTEND = "native nativesdk"
 
-- 
2.47.3

