Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37365.1796059324312561100
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:22:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=VeXj90ql;
 spf=pass (domain: konsulko.com, ip: 209.85.214.182, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0213202fdso55329835ad.3
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 09:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059324; x=1796664124; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/jdEPLrEIvoUWkp8Y6RnBwP6mchxVlurqT+X0HDYo6E=;
        b=VeXj90qlTmutP13HEodz7gxcIMdhP61NdjyiS6YibeJj7mlrzcPIzBULXVGp+FQkSx
         8p22aPDwfiAuV5ciyaiQCB5a+cbWGDg395Ku2CdEci2xJ91dqNL5y+w2QPPIi7yRDzcb
         l3uUE5VF44/vuHE18MkwcSX30tI6ldGPAnpI4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059324; x=1796664124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/jdEPLrEIvoUWkp8Y6RnBwP6mchxVlurqT+X0HDYo6E=;
        b=W3QWmT0rhlIavgGkrQaFOnPcU1M6J6Hq1gOIkqbsvYEfan7hUPvPAmeNwR5Dhn0Pk8
         ZSDUQuIZvTSYDFH2WCh4DpO9FJwZROjIZlVrAXJ9xvNH4yQ/D5OvpBKCD0b43ARoP2J3
         bX4AbRoyQDV2dqqOAchBecbHpLVQizdEpvMQme1Lkwd42fF3V2kSIfF1XLAF37vU/uN8
         81VA2fdLBciD6Z5j1arw35ZolAw/trmUZVH98+9aKvxNKV/aiVvPLTRddGAUXijEw4em
         aeAgRHGPlk8GOcXjBWAG3l9yoeXrukFoXtfRRgqNMkDaGGcWMrio9230lM9p2BR0bOcC
         yUAQ==
X-Gm-Message-State: APuU4Z+2DNp2U0R/wAt+H41KsWF6COpNMRyUv9t1+FT90kmDvGR+XjVN
	6fAOvMyov1ybLuaEsCRZs/pO/SXNb834fr+buFULkN+aNi1XvYjXU4lTnpcMONP3wnLA02+2gth
	7TwxM
X-Gm-Gg: AZFdTZf/BgS00xfyfZjDAuWrvcV8KUFrd1zuY+PN+JSA71UX8puWWKmx/vyZDZ1yZCr
	de/GuPT5NjcUP6L79K22qtq0/DjtkzMzcW3sfkIlq1eYhu032x33shJjVrzDOeekJDvC5V9BgWy
	UP2pD9/5T60EAm+6dPvLEPaM/1pkuuGQAxc2NB8+jG1NBRVx46FQxPNeoxU5vEk7LF/uVi1EnAq
	sHnLQzBoi7CB6Sqzav3JaYcEMSHbEoE9O4si/V2DX5FjTnJTr10wQGiZZ37a5PFtCe2QQnpRmpx
	D/5bubMMVom3T73u+Sy3mHGU9PV6XiOH9WZZi+qHa2jy3SlutMPkw62cTSdeB2LmJCPM4vHBWtD
	JBYMMbggc+Q5tn3zxk/xK4eH0M0ExT+jAE32NDYSeezHIJSvwO1s4PioqTQCNtGoPGapAB3Hsaw
	UwC2zjQW3iAIX/7wpethxJtK/XONuQ2aLqkyMxBMX2t+Ode5d6uPnefe+Ao/T2RQx3jVaOo8Tr0
	fZwVXBOaBtNqkEvoWOiuKuePAYU5CncM6jUhrLeVIvD/5ZCpa688W70JUkTRuvjd0Qorqdc9xxc
	a6AjuNivZxcCTyidEZ8zA8X4E0rnsNw9nZf36sfY1wecH/Xfuj46QbJGdBkhtcRejgM7Xo01DGF
	HrYvQOi8gsgHT1qmj7GIcV8XHASGt
X-Received: by 2002:a17:902:f085:b0:2f0:25ea:8fb9 with SMTP id d9443c01a7336-2f03f17d209mr262072005ad.13.1796059323496;
        Mon, 30 Nov 2026 09:22:03 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a74sm172155815ad.12.2026.11.30.09.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:22:02 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH v2 7/8] libtimedate-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 09:18:48 -0800
Message-ID: <20261130172147.791861-8-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130172147.791861-1-tim.orling@konsulko.com>
References: <20261130011401.68860-1-tim.orling@konsulko.com>
 <20261130172147.791861-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 17:22:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251638
Content-Type: text/plain; charset="utf-8"

The Date::Language modules use "use base". perl-module-base only came
in indirectly through perl-module-extutils-makemaker in the ptest
RDEPENDS, which the next commit regenerates, so the ptests would fail.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/recipes-extended/perl/libtimedate-perl_2.35.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb b/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
index 269eff7cb4..4aa5ac5a9d 100644
--- a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
+++ b/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
@@ -16,6 +16,7 @@ S = "${UNPACKDIR}/TimeDate-${PV}"
 inherit cpan ptest-perl
 
 RDEPENDS:${PN} += "\
+    perl-module-base \
     perl-module-carp \
     perl-module-exporter \
     perl-module-posix \
-- 
2.47.3

