Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23720.1796001255458041078
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 17:14:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=BNJ3AqNN;
 spf=pass (domain: konsulko.com, ip: 209.85.215.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so2189244a12.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 17:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796001255; x=1796606055; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WzKnxv0UoEJqY1rtfS/XS+oH1H4FM9P8/Iq7IcGYWY=;
        b=BNJ3AqNNdHTbkaPElPQLtxH0kqUUdztXi3JvI6Yt6g4Wt6FIK/fD+eTz4G3ZmgwoS6
         KNTt7Wjf2ALz0FTFpn95et5rAWKvzcMEY9lzaYjrtFIfM6bHN97jsxbdpj6vBMmok+XG
         8gQscKZolC9Y4ET02MhD1y5OrKvb9fd8JHy+g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001255; x=1796606055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7WzKnxv0UoEJqY1rtfS/XS+oH1H4FM9P8/Iq7IcGYWY=;
        b=Ag2b34CUB6wgJlCCx1teJTggPwkdmATDd0K2gZfi0cWtMJKgaiu5UdFgU4Kq9Mg4JR
         LyH78kcfN/Z4DXpl43hK3MmWqmE1snQuvF2gixW2A48pLezhxWhs60vr/QN2nZhcYrJQ
         ORzcU338WGx/M3A6phq6ApXxSo/15DgRwtj1OBa+idyL9SoHYwgaMpxq1fDDbILIw3bx
         Ivq86qHa2o6pbM8rdsspxQ4BDCdyETcIceeLQnpttTqt8wYOEIUAoNL9MgFJBQFVGGI2
         wSdFA4ZzJm9K1Z38vVWW+1SDA7uQUq4+qIW+wmGaRnLMtYu9eBuETJTut/kmS13qvg9m
         4AXw==
X-Gm-Message-State: APuU4Z/dfIcCMXB0KmcC+fhFeMNNA783oCLpLacYka9DbZKs6ribvX0U
	h2S4brsteCOlErE7XFMkwhxNgKXsb9SH4nCWeKiJzJCfVnb5SZ0UWek7b3qYEDQ/NG4SNE0trcP
	jyCCgLcQ=
X-Gm-Gg: AZFdTZdj297J9AFmdOX1QGxbdP1aGCjECJCO9eVLEQyDu67xC4xDD7Cn5w9glXOFmxQ
	0gp43yU4lhLvageeKxSYmGecLnTpYYkHg0GmjNdIfU9fSVyeQoLIzFLT78NlOb+w1yjr1RqQ0N3
	REpwOURFFioZQRO+QeaxraHPQMYmKPOswRtTgtXLAyjjKqrfwg5XTShwTvHn0/ICY/R3ty3ex0q
	xkFoQGnxbznMRvcaEAIEf4UE4TYOj2kJKgOwUv8acYVkTuR+sbKUNw4o6cnNphBr97HPWuZcxMF
	y34vDtxTUtAHH4wBYSvPTiN+JClkYzIqLfyLiwCrBt5kra0dJS3kHQffuB0Kp9yR2CuAnBAlShQ
	X9UzN03+fxezvl7nxG5D2uIUqKQVPkSnY+pg8J+L4SI5xehR0k1jXSxo4aruR4x9txsjqTeP1p2
	KVlRkJtRij5mvp71k/OV7LSje05MtYYOObJDyg1frEysIbfudwLae1M2OvU31mk0zssmuoCAy1e
	Yr9Hwu2szwZt/+GZbvw66BuHRuKs58ymgVH/CJgbzKwN+hWdhZ+F9g4nY/+En/+/qN4prZ52Fnw
	9qKjvVLK5IjFWLBP4bpGmEGGQ1/ndETIlG2CZAu+ICkKOnp/bLvVeMaazC+yHctRymUbuMmdSNo
	gOv4CIilaK5mqqh+R8o+J3a3Eq4XgNm0SwHiidGqzUgOprcTL9ST4BhI0AA5seh2KBQ==
X-Received: by 2002:a17:90a:dfc3:b0:3ae:6e7d:7fa4 with SMTP id 98e67ed59e1d1-3b40a634979mr24550277a91.50.1796001254723;
        Sun, 29 Nov 2026 17:14:14 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm16779785a12.13.2026.11.29.17.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:14:14 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 4/5] perl: do not install unicore/TestNorm.pl
Date: Sun, 29 Nov 2026 17:14:00 -0800
Message-ID: <20261130011401.68860-5-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130011401.68860-1-tim.orling@konsulko.com>
References: <20261130011401.68860-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 01:14:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251565
Content-Type: text/plain; charset="utf-8"

TestNorm.pl is a Unicode normalization test, not runtime code, but it
is shipped in perl-module-unicore (1.2MB) and would make that package,
and so every user of charnames, depend on Test::More once dependencies
are generated with perl.req. perl-ptest has its own copy; the perl ptest
still passes on qemux86-64.

AI-Generated: Uses Claude Code (Claude Fable 5.2)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/recipes-devtools/perl/perl_5.44.0.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/recipes-devtools/perl/perl_5.44.0.bb b/meta/recipes-devtools/perl/perl_5.44.0.bb
index 5f2560cee8..5b6b31bf79 100644
--- a/meta/recipes-devtools/perl/perl_5.44.0.bb
+++ b/meta/recipes-devtools/perl/perl_5.44.0.bb
@@ -171,6 +171,9 @@ do_install() {
     rm $dir/libperl.so
     ln -sf ../../../../libperl.so.${PERL_LIB_VER} $dir/libperl.so
 
+    # Test script which pulls Test::More into perl-module-unicore
+    rm -f ${D}${libdir}/perl5/${PV}/unicore/TestNorm.pl
+
     # Try to catch Bug #13946
     if [ -e ${D}/${libdir}/perl5/${PV}/Storable.pm ]; then
         bbfatal 'non-arch specific Storable.pm found! See https://bugzilla.yoctoproject.org/show_bug.cgi?id=13946'
-- 
2.56.1

