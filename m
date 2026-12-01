Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3089.1796092824290044139
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:40:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=BhM0SiB5;
 spf=pass (domain: konsulko.com, ip: 209.85.210.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a594d313a3so7331943b3a.1
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 18:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092823; x=1796697623; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4AYj2im4hvzQe8wkOxx/xMGcZZJCBdLO4lVZamjQw80=;
        b=BhM0SiB5gAbIXi2wLl6j/HBD3+yWWi1IXSgTF6nAafRY3sPcWvH6GFLHOtX+bq0BfE
         ucjSFYEFtn7vY9PWmbnMst96rBVI6beHh9tvCUhbntSpWQattB1GX9YnWgBA0v7zEXSO
         Is3osYSNYVymc7aw/oykZ0zKiU653RR3nyZ7k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092823; x=1796697623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4AYj2im4hvzQe8wkOxx/xMGcZZJCBdLO4lVZamjQw80=;
        b=nEfAvoAIGxYCy6Gyy/Ro/fnua06e5MiN87UPQzgIJVWm81CpiTLwnbuW4jKILknPEU
         xzns0UiKIAmmq7i4XA5/t2p651GFGypNOYHNhCUYxLxlm3jOwknkLy0h+i+06SzdfBuR
         Ab76ZyDDRGlUgAkvpGDZrIbnf0VDN4WDOCC+HnG8Vov26DZ86BZypZrObNQNhdopicmN
         v+tBIsyPMLSJ9SK6sD4UflU2eRe19tkIsypAhc9M1oC+6NRh37GDdY/cEpboFR2xWH+u
         ggZzkp42eTkDJG/jRuuj2Zxvf7fEugo8LxKhW67imExtnvSD1I4it4XzFFG5lSakIefg
         iX8g==
X-Gm-Message-State: APuU4Z97B8mUi6Pau1OXvro1a8oUB57NK6WLolsXl93Q5ZtJtmYkGkuJ
	mO15JNBPH/d7S45AExseDkoD7Z5t9tnPleqaQblgnVC2mqCstaWB7msGzau6T6PMBY5EpUs+4j6
	OfE7y
X-Gm-Gg: AZFdTZeFujY4q6qNmGIunC3qkXtvZPIcfIkai+5nEsmS27hMu9eQj76OV5st0f5MEwe
	RmziDpJK5nRNzvdxyNshbf7dH0NJ4bWztoVCOlylYPmoZKYsJTDY6JGDxz72DQGi/SmpUJJ0gQ6
	wM7k+PabTmWIXtfkQbm6hOCcxoTAcYwuD+2PbxpPzsnoMtXLUmQQHHOE9oGYolgmhmcymkBA2TW
	lBxmrEiA2ACr0Ae9hPjPhcceWoqTMNCypFueuXW9/pVau1qnnHc8vAr3D56xKR0l9vpCnc39RPi
	wcwrdBlRMtE3zWbGQcfC8yf4ccRc95mYw2Upk+8F0mLdiBiZp3wXTBAmRqY5qhe/RMIBlWuegE7
	hiLMcADHbkguH/ZTyfsNSU+u4qNk94cCcdbba0h+Hcmuk95I2j9QheAFQLWMso4E+vWxxGb7YbH
	GYbjIFQ83n1QuD0+4V4TVf2o2b+m02gBqFR6iu31SvNS5rDgH8uszmSKoaymKbZD91+PT0Pqe+3
	eyzjhoy+JX+GVQfAfM0g0e4Rk3gsvNMZA0C8olhJdG/ItNXMCrrjLdXHGrknRDKyQjqC1FlFeuM
	g/Fosh+8DOlmbOR+AyucXURIVWGtB/bpOJRjgIP+aiJnHmMHhAHiLaRqGINEYG93zOgaASpl4uB
	KTyRj8wyg+f2LIEF927PKMdRoEVY=
X-Received: by 2002:a05:6a00:14cd:b0:876:194e:b8fe with SMTP id d2e1a72fcca58-8c87c388506mr31463326b3a.26.1796092823529;
        Mon, 30 Nov 2026 18:40:23 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c908a56acfsm17914862b3a.23.2026.11.30.18.40.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:40:23 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 0/3] perl recipes: add missing RDEPENDS found by loading modules
Date: Mon, 30 Nov 2026 18:40:01 -0800
Message-ID: <20261201024021.2940095-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130172147.791861-1-tim.orling@konsulko.com>
References: <20261130172147.791861-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 02:40:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251652
Content-Type: text/plain; charset="utf-8"

Loading each Perl module on target with @INC limited to the files of
its package and RDEPENDS, as a follow-up to "[PATCH v2 0/8] perl:
generate module dependencies with perl.req", shows three oe-core
recipes that miss a dependency their modules need to load. They were
missing with the old perl-rdepends.txt as well.

libxml-parser-perl also needs perl-module-overload, which is in
"libxml-parser-perl: upgrade 2.59 -> 2.61".

Tested on qemux86-64 with core-image-minimal without perl-modules: the
modules of these recipes load with only the package and its RDEPENDS
available, and the libtimedate-perl, libxml-namespacesupport-perl and
libxml-perl ptests pass.

AI-Generated: Uses Claude Code (Claude Opus 5.5)

Tim Orling (3):
  libtimedate-perl: add perl-module-utf8 to RDEPENDS
  libxml-namespacesupport-perl: add perl-module-constant to RDEPENDS
  libxml-perl: add libxml-parser-perl to RDEPENDS

 meta/recipes-devtools/perl/libxml-perl_0.08.bb            | 8 +++++++-
 meta/recipes-extended/perl/libtimedate-perl_2.35.bb       | 1 +
 .../perl/libxml-namespacesupport-perl_1.12.bb             | 2 ++
 3 files changed, 10 insertions(+), 1 deletion(-)

-- 
2.47.3

