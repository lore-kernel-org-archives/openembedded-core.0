Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4235.1796933727211752894
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=J7eNFOpB;
 spf=pass (domain: gmail.com, ip: 209.85.128.53, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so1766585e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933726; x=1797538526; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHDDde9AhrnciIAUnq33uf4owT0pze1xvzDsxUpEcuk=;
        b=J7eNFOpBSiMghb0JQ7sDeEHAgEbeF9wV22p+pSw1qFNUwczY94ZrSfT3zji3hliuu3
         1IGdIGrFTbw8Ybk1/Sk0dIvfn8lV4tTLHzeqvHCgZz3floHvxL9i+9KUNdzd3tOC/SSZ
         etsWjfQ7co/uufHlimI+P9+5OgAJREfA09Ke2Rn89UZguXaU6pVhUTuYSUT4T+wWSiD3
         B7NwPhRC91ROBjtnjEjMts+oaUytBlKVVWc6DHeX3DADsNTY7RA1pl1SKfa4DF0ryh0M
         /uMcLGLcXAk+Db+JvdjtwbJZKs0F5H1KIBYzZyJP4BHn1oW2LIQp7FEbb7lhw2lZL6Au
         hfGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933726; x=1797538526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cHDDde9AhrnciIAUnq33uf4owT0pze1xvzDsxUpEcuk=;
        b=0fCs963pJ1Te0VJS/hO2eaIpoUT1JldTg2wrVsGjg7/fTO699q9L8XwnePZ7hymGLT
         +BTtrerAjx+sWd+VkJn4BAC/7YGdeXCslBaAH6nv0jdMMAczWC5zTuA3EDPs9x7KFcYU
         u12t0YLykTsev2jtJSryR7Iq2WpiLAW+diUUky8J5bgg/F+eTwDKJiatoxCEuPt44e7f
         BmCH61Fts5TQXch/UUQENt+rzDjr5ihcHAIydHPXsKv3NcH27AjaNThfKGYZRvAMoqQ4
         TWfkVZ+D4POYoS+yrvbW2W7+x5xwkUSUu6NPkOkSIpocGqSHPjF1GWl6vznPaxwYIReT
         kGnw==
X-Gm-Message-State: APuU4Z+zbzZBaVGrj2wO7FTNassbH7RNhfjShU/c41c+liqeRZG5S5vT
	NDNhSZnlRK61v6BwXiXdKOkHjrf4xcSCV7H/0507HNMuYiT0V7LCH1lvyTnH8w==
X-Gm-Gg: AZFdTZfHut5sIlKKYSvrcFY1/dyWJ7hW+N+EI5M0VMuA52/pc1lcsXQ4SXJWYNN8CZD
	XEbj+KNsWxIqRJ5CIUJZafLq4LlUqhibPszBA6tbMpGJthXbmAvsZQvv38l3+IxLoWD3CQiAVrP
	t8Sj6rgopeVm/YHj4WZcetp/LZf2TD1r5mKuF+iFb4wLSFahtxGUC6rYgrxqOuIlOga4kpmgTPf
	sLQyCkCYnmXSvn7XgsHGQ0EO+7nggHl0T79fNEMjl73OccqEwpgAGrLSsKSzTl/I42R4yri2Wxj
	2s6VFUcgeYmrgMHrOKrxyOoinuDTKo7NR3/J3R5blL87Ic6+tskF2bU2Sp/KJwNGaCj2kOE5JdQ
	0RnKEC4n92inTwJL1zTLx/oqvBarT9yPe0wtNA8EoWrkNZro+/XqKCJY9fUUiby9Wi46Cta4FPX
	5bHzdGQTftjpCTIWdoX/kemaplQ5ZuaO1mWL5CZYlHhWW6Msccvm/RFbXEGwJgpWMAz2mBri6mr
	6bo2LFRIRtftRXAFiQx49fe8FwHlLOYLDtrDmEsws64la8C+zt4kkBTayH+8hgb/wyWEqys+D1N
	34IDeuYOoKB1ME7PkzIu1LoyRSu3ODA19b7DbXtRL8yAlzoNhK4rEVFNiCQTqDem4kOIzgWXNJ6
	4DYr/GuYpm8s=
X-Received: by 2002:a05:600c:4f81:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bc279f249cmr8424025e9.8.1796933725753;
        Thu, 10 Dec 2026 12:15:25 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:25 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 08/25] pkgconf: upgrade 3.0.10 -> 3.0.11
Date: Thu, 10 Dec 2026 21:14:58 +0100
Message-ID: <20261210201515.809939-8-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252566
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 .../pkgconf/{pkgconf_3.0.10.bb => pkgconf_3.0.11.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/pkgconf/{pkgconf_3.0.10.bb => pkgconf_3.0.11.bb} (97%)

diff --git a/meta/recipes-devtools/pkgconf/pkgconf_3.0.10.bb b/meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb
similarity index 97%
rename from meta/recipes-devtools/pkgconf/pkgconf_3.0.10.bb
rename to meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb
index e8746c1cebc..6e05dae2f31 100644
--- a/meta/recipes-devtools/pkgconf/pkgconf_3.0.10.bb
+++ b/meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb
@@ -20,7 +20,7 @@ SRC_URI = "\
     file://pkg-config-native.in \
     file://pkg-config-esdk.in \
 "
-SRC_URI[sha256sum] = "9371b2f6372da574d4c6dc96fe9b1463037bcf6afcb6671c1555afde7b17e2de"
+SRC_URI[sha256sum] = "d0cd841bc8e55b9da888106c00dc256d05b7d1d8e5a46f4be4eb4c5125bd2dc4"
 UPSTREAM_CHECK_REGEX = "pkgconf-(?P<pver>\d+\.\d+\.(?!9\d+)\d+)\.tar"
 
 inherit autotools pkgconfig
-- 
2.47.3

