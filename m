Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37363.1796059321706913076
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:22:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=oBjQQl++;
 spf=pass (domain: konsulko.com, ip: 209.85.215.181, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1571530a12.0
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 09:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059321; x=1796664121; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rg1ItTz0invZ+iBq9rXMPrkhjpaLJ8eTKZxRbc2ZuQ0=;
        b=oBjQQl++BzYwzczAZuvenbTuF4XCFITvdl0dE19Af6H0YZiIAsH/rCsc0ZWebZjX99
         DV7N/5EMueU9AoZsGspuIaM1htMZOFMqVMoy9QPX4rLeUgUw/rycdyovi+K5D3UuxWie
         QCZ/axynXLmzvVg11mi/9uiqWgWqHfG6Xb+Ww=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059321; x=1796664121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rg1ItTz0invZ+iBq9rXMPrkhjpaLJ8eTKZxRbc2ZuQ0=;
        b=KPoqN+hAz0mdMAd/ABe/6tz4yP8nFVPW0j4GRFOAcH5pTDkqpTD2aeo/kVlld/BGYI
         +ddiWAp9g8oye7vtEkZsR/CQ7RM+0MnWmBNogy50i5mJ18CxvSriWTSIxveq0AoZLgE4
         z4OIwqY/7pcO4DpnU03MTO4m0+R1OxNb44OsOa1CCV7WXhHtl6MqxZFyoUEvkhFAeVlL
         b9V3Tv98Al3Nzp8RAIB5+FDohWhD7Jmfjn6bBeOqRgtuEkAEoCa3INyWQLCTKRW0ar4h
         LQY0fsv1aXV7H/fQ+JtFAl+5njGqa2xC5EFdRaMRnVctZnMccJGHgwzVRAvY4O4CxvOq
         X+ng==
X-Gm-Message-State: APuU4Z85IZJwbhsSNe2IhC5pP5pIaMcsglybimadeoKCTpmbEHGC0crr
	Tu/tNbuPz9lSQ0F4o6qsXn25xSbcofNfslz8K0dWZ/aN9VzFltVjZHUMp64Y+UM5uTXVoWfjNPZ
	JnS2Z
X-Gm-Gg: AZFdTZdxO7m2LpwsaB5KI6aTTWbFWhHNA0g+IthcpIcom/3L3xLf7uuQLHjAUIkZgCU
	x43SOUaZHgt63jm+Sf42AAKB5dBNTu4IbXZlWwrXL0/Z0iN/15AJfvHTbDnR2P3WnawDY0vwJpu
	MehOK633+GWQmUjjp05jX1bC5V7KzyDLgSxVPmFTB8d0/lfa1qe0Y27IIpn5StI7IjcfcuSP1df
	mrrWrx/S8ZRftLXcvyKw5SNagsah/duTBZ5BrcOutsFF+Al+4QcFxwt2pvN/34TgLPH/qhZP6zd
	BcTaz9C58fOo7UF4HppaWQ3zOFpWepwhDvFGlJSLn/svH8tbmQ+WOW7NfzrEzDDRTWmmFPh0CJH
	AyT4Mbn5pZeYiu7mxl93uPjvcOztG0jzYtICum4FHZ4Fr1+edH3/ld5Glldngh4bRMcejn82bOr
	2nJ/1Jn1/QOy8rhhrIUKDyVLLURMTCHUGNjm8Hmr2ObiFPlbJ0Ogiuutho2Yq+w6s/6i4WHoXny
	QBK8hVhNoHntVGA+wmS23E31aP+qhfmgRQ5zip2e1qkneOAOMtAz7fmDAzgEySI7BcVj6SXwH5W
	T8+5Lz+/ZakCXLrkzlbpYgRzQbko1O+mFGxHbPjZBo3GFWa4bFl0mnspENyyCST6FMn/eRBI7sM
	ljoFKf4P0OM7x8NuxxSoyFVkZuO0=
X-Received: by 2002:a17:903:983:b0:2f0:8a06:cba4 with SMTP id d9443c01a7336-2f08a06d362mr202667615ad.17.1796059321043;
        Mon, 30 Nov 2026 09:22:01 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a74sm172155815ad.12.2026.11.30.09.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:22:00 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH v2 6/8] libxml-sax-base-perl: add perl-module-base to ptest RDEPENDS
Date: Mon, 30 Nov 2026 09:18:47 -0800
Message-ID: <20261130172147.791861-7-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130172147.791861-1-tim.orling@konsulko.com>
References: <20261130011401.68860-1-tim.orling@konsulko.com>
 <20261130172147.791861-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 17:22:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251637
Content-Type: text/plain; charset="utf-8"

Most tests subclass XML::SAX::Base with "use base". perl-module-base only
came in indirectly through perl-module-extutils-makemaker's RDEPENDS,
which the next commit regenerates, so the tests would fail.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/recipes-extended/perl/libxml-sax-base-perl_1.09.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-extended/perl/libxml-sax-base-perl_1.09.bb b/meta/recipes-extended/perl/libxml-sax-base-perl_1.09.bb
index 499720539c..47159b5e59 100644
--- a/meta/recipes-extended/perl/libxml-sax-base-perl_1.09.bb
+++ b/meta/recipes-extended/perl/libxml-sax-base-perl_1.09.bb
@@ -20,6 +20,6 @@ S = "${UNPACKDIR}/XML-SAX-Base-${PV}"
 
 inherit cpan ptest-perl
 
-RDEPENDS:${PN}-ptest += "perl-module-test perl-module-test-more"
+RDEPENDS:${PN}-ptest += "perl-module-base perl-module-test perl-module-test-more"
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.47.3

