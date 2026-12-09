Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8316.1796855574491669316
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=gZY571tJ;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so248045e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855573; x=1797460373; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jTRZ5Md+iUBjWzDQ5G1ha/JWtFxfdgV0i1c2jkGPkwo=;
        b=gZY571tJ7Kcm9ngmY8VdDz7jGcteoV4fX/thlszzoUpPaWEwL7bCnCQehVIC0t4FeC
         1TjqtmK+EPOQHT0KR2bKV5mWZdDnCzZtWmiWZ1g7Qu6v9naJ/5js37h5afCoF2EFLJca
         gCiKkyxoS369x2FbGx93CVhifOB/9TPouQpUyKMD3Ven7yG8gJudenmSJZw0DNm1tmUC
         nBm6ZkTiLKimMt4QrstNMZekqPhswWBY6HPeKeBp/1QAazzz/u4GWXfghE5xqAwO6iwE
         FwGjC9xC7POHVqjhXsPNfDv2ptD5cCobhRAATNO+VoW+z0UZjsveqYP88exCozumcX3m
         Wilg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855573; x=1797460373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jTRZ5Md+iUBjWzDQ5G1ha/JWtFxfdgV0i1c2jkGPkwo=;
        b=JpD0/PqTpqxGcAh8d40EC3K7Mxx01Sk+JdnBVxHlBXx90cOeXeFi8aBdNz1eWtbkov
         YkJSYGQZrp6U/eShG1re5GTBaLMqe3C7sE7zYjM2qx7uFi9p7Cecv+ztasBKYJF9QQE7
         NiGZRGlo6drVcjUa/JovBLmfDu4KaQQXRDrmFszG/fjrheEOicGhmJ7Kil3QY3Q8P7n2
         0EgXtZd0dcSMcPtjTntZpUbfl92UuddH/kUcpfPkXPQnTzW9XkCCMdHMHPoaUtpIHGdS
         XujpetKsgOuI1+q0W8/uEXfjQKGAXO60TwZQxb/TL1PLfla/EgAG2T54+0CxQe7+sYm3
         fNPw==
X-Gm-Message-State: APuU4Z8Q29L8MJrpYyZmNCBBpXBy/19uXckQNKQTHQRw8MFwGrICQpZc
	zh5bz6kmJk2FCO6+31hbJyKmzd8ZJVGjzh1+ZkcRRpcqgIlXpkW2FSu2/HyJ2ipb/NxVGUoONiM
	UsGvpaLk=
X-Gm-Gg: AZFdTZemUZFhggrTfYXWyfiwaQjcJo2WhHQEYTbvem+t9Vlx4G76+pUXdBSdTPmGLrp
	z45ANsoHOHYNIyfwQvJqW2NR1g1kloF5RBXT+XXhHRPZJsu/KCKcZrtbUIFNzX1719YRW2JB27r
	QoGRtXKVEF8GpzW7A9OE2/UhGOAEiBA4Lj0WSdzLP9/5U5OxdhpJdtubnkB4Frcc6Z4ga+RLBRI
	MEa2nvHtf5w4wtD9w5zSyTMLi6T5D382HQUBOLoEagfdG3Q+mjcrSU3dOyN41q2PDQ/hx8Njnm/
	89rQK9FnIRCR1qSklDGnHoW9YZZ2h3JeWjl/NkG+umPQyMZSvRiw/rn8BSWiOtIZ+U+vQ2P5HXA
	rLJJghQzZvl7815v381hFMMKJAVgmc+bCuRG4M2jhAdfwTYUESyJ4TCJmtDhw6SD1+t/P31cF2x
	tZSvS2EsQglsK0JbcxmzQvGJy+SKoIcrT7UyXcbHY8bwSupGH2MPdsrfJv8fjtFgidFrhwGX3Q3
	fTasmQhyZfINHIIxZlJBjxy7+miqzbE3Fx6Pte5fQKPQ4cMf6D9lDG8CgYLg5uGRr2xr9r2tM3Y
	e87VWy1lRNHpUxB8XJTQTelRj7FigrysRx6tSNESjHGpk8jS4UQd/GrFng8rdn5JZ+/D2SPN2xW
	N8BZ3ibTeZJh5P3azUlJILGuey0xN
X-Received: by 2002:a05:600c:a085:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bc0ed2edabmr78278565e9.21.1796855573022;
        Wed, 09 Dec 2026 14:32:53 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.52
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:52 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 29/76] python3: set status of CVE-2026-19672
Date: Wed,  9 Dec 2026 23:31:30 +0100
Message-ID: <9b1e6029de8a3dd3112b47c7f98b226c4e6fa641.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252435
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

CVE DB has this CVE as fixed in 3.16, backports to older releases is not
recognized.
Exact commits and their tags can be found in [1].
For 3.14 branch it's v3.14.8.

[1] https://security-tracker.debian.org/tracker/CVE-2026-19672

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/python/python3_3.14.10.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-devtools/python/python3_3.14.10.bb b/meta/recipes-devtools/python/python3_3.14.10.bb
index 35d3491098d..130fd8d6d7a 100644
--- a/meta/recipes-devtools/python/python3_3.14.10.bb
+++ b/meta/recipes-devtools/python/python3_3.14.10.bb
@@ -41,6 +41,8 @@ inherit upstream-stable-release-point
 
 CVE_PRODUCT = "python:python python_software_foundation:python cpython"
 
+CVE_STATUS[CVE-2026-19672] = "cpe-stable-backport: Fixed from version 3.14.8"
+
 PYTHON_MAJMIN = "3.14"
 
 S = "${UNPACKDIR}/Python-${PV}"
