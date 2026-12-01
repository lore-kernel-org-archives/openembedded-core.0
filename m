Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3092.1796092827419555369
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:40:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=O0QZ5eil;
 spf=pass (domain: konsulko.com, ip: 209.85.210.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so5576979b3a.0
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 18:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092827; x=1796697627; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OMBPOOfZvFwUz31ytnritW5g/kLe1pkqZe1KnWRU1Fc=;
        b=O0QZ5eiloAByGFjCSYMJ1W/A5IBSbCkVZWUvweHIlvWc5TFHxkixzzv+pPluoPG3Y7
         ofBgSXb/2E34uZe8XXlqW1Ucjc35bHeva8zPogsrUiOMQI3xrf15EENsmR8eiSITXadp
         hA9gXc2kk1J+LsiCX5DwHF3EarU3eU2C2eh9Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092827; x=1796697627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OMBPOOfZvFwUz31ytnritW5g/kLe1pkqZe1KnWRU1Fc=;
        b=q8PpNrjsIvwW+BiQdXK9cZoykRl1eX0JODjorrh50buvG+G9J0VMiYeSTcLpm23W9S
         CHEPW5bfI1LMjx9zaOElmEbAgS8HmlCXnoqUysAL82Y8tucmjJCF+oTKtq0Dgo5qZL+A
         lFc5eTG3lTHbk8I80X0K/BVuiOYBb15E7k4vebQiQzb1twj6HArTkMzNEwp5SZxXcAu0
         etjTR9Gx41WQsSIrwHBt72QuFBJEzhc6dRnvQKOOcKOQMFyIWi4Kxuf4Xok0gnMEufGK
         I8xWUef3G16Jgjb/yH8Fg7VSrAfeGDxN/E1s1tbn7Gw9jg0X+0XmBsjpC640on/UhsAL
         Lfng==
X-Gm-Message-State: APuU4Z/EBt4wxeHdeaJzxZ/Z4dsUmxQnQejAVDXik53gGSER3zwLR83g
	0lcy+Y5IWfsjoaXOV5SPwGzeZ87W7Kc0xNlcV0PFS/s9gPTlRCG02yKJFV4MgeH0rFo83mzGlwH
	dFqCj
X-Gm-Gg: AZFdTZe6p35cP2cpwefZpR3wZiQI0wlycGMqxa8YNg8ErAT0IgkDy3GgTd8wgbZkjxQ
	rMRJf2rt970C4KEObgb4JWnn2w+CoML2b+BI8JGq11XL9OXEKMmKkr51hbwiN8g7jbSJUI7Viuw
	99l6JnCZpyqPnNWujYjtBOSWIm06D/nasBlQ8BNBsbf7zA1KcLBQxwBtGjuTac8bXLhqejHC47M
	9acJ4sIppdTFGvrexhlgzh/dpPdT3iPKlv8+NOTLGB5k82NYIwxj3Qh18P/I/Qut5LbfhVZNPdv
	rloY4LvhapPou+dkgYGVQNbp3f+pCLXqH2fpBOJtcBSGCVM2EBEKhVW2bEh9lawBI/YpzC55NhC
	4OUdhIw1TnzdDZC1jWw8dv7sYwoy7CPxJ9YSTniQQYwB0qTeH07u1j+kDKimwLCS0fgJRPWOFOT
	dD/mdau6ow9I3Cj1tikVsc8+IVEM6IoBBRc0sqMLlsrKZ2NGpnATSwdof0XXxcGLl2Co/yOkgXh
	1Ky7OxtL2PZx94FRQcYDgMZ8NqNJgNDdIhhEPxOXwe4YXY/GsCjPbmvBlFCIz4qBGJozh9d7GQF
	+ImKaQZgoJUGPvypDHfiThiaskQ+julRk+3n+6GYQ96HV1pFCmwTR4ICzBUXjSCbz7Lw6QnYdB1
	kaL7HvPncSkJ1cB91Ds12K72cB8E=
X-Received: by 2002:a05:6a00:2e95:b0:8b5:7fc8:8677 with SMTP id d2e1a72fcca58-8c87cc4251fmr32022779b3a.39.1796092826700;
        Mon, 30 Nov 2026 18:40:26 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c908a56acfsm17914862b3a.23.2026.11.30.18.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:40:26 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 2/3] libxml-namespacesupport-perl: add perl-module-constant to RDEPENDS
Date: Mon, 30 Nov 2026 18:40:03 -0800
Message-ID: <20261201024021.2940095-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201024021.2940095-1-tim.orling@konsulko.com>
References: <20261130172147.791861-1-tim.orling@konsulko.com>
 <20261201024021.2940095-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 02:40:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251654
Content-Type: text/plain; charset="utf-8"

XML::NamespaceSupport uses constant, but nothing in RDEPENDS pulls in
perl-module-constant, so it fails to load unless something else
installs it.

Found by the perl-rdeps QA check and by loading the module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/recipes-extended/perl/libxml-namespacesupport-perl_1.12.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-extended/perl/libxml-namespacesupport-perl_1.12.bb b/meta/recipes-extended/perl/libxml-namespacesupport-perl_1.12.bb
index 8306206abe..f5f304c4c3 100644
--- a/meta/recipes-extended/perl/libxml-namespacesupport-perl_1.12.bb
+++ b/meta/recipes-extended/perl/libxml-namespacesupport-perl_1.12.bb
@@ -22,5 +22,7 @@ inherit cpan ptest-perl
 
 RDEPENDS:${PN}-ptest += "perl-module-test-more"
 
+RDEPENDS:${PN} += "perl-module-constant"
+
 BBCLASSEXTEND = "native nativesdk"
 
-- 
2.47.3

