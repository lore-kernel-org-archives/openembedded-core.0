Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3149.1796092828878252079
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:40:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=qTigKE/o;
 spf=pass (domain: konsulko.com, ip: 209.85.210.175, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so4556989b3a.1
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 18:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092828; x=1796697628; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=axfCWMXbfDjS1m3kYaXG5HuhrrM+AxPNy6MDrjolEPI=;
        b=qTigKE/ogfX0MuPOPD0TYeSZ8yR43X0UnCuG0pBBG0l7yngKKgoNjyFJxCMWCU6t6o
         h3cpqcx5FR9mUL5QfzBlunsoA33OjJt+DQ0VGdXY8FJoIdVwTnGvpYOwRRUyxY3wQhAM
         IzjeR0BrU4K7mniqU/uhaQ6gEK/1c2oVq1vIU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092828; x=1796697628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=axfCWMXbfDjS1m3kYaXG5HuhrrM+AxPNy6MDrjolEPI=;
        b=kWnNfwDXMgQWlQOkuYegNA53iIqPTUTIjYCPcsqg9kY6w8ys33piUzk6cKmQvxeqt5
         DEibLwxdOCSEZmJ7aJwAjVQlAh15Q34K16ugmD3A01UuYqgLbGi/dSNL3PqE0kSz2L/y
         r6qBf41E9RLGm6Mj4lq7hviZqkGWz311uijZBE92X/Opwndryuz23XFdUStcJM+r2MfI
         n+2Mf3g8017/RDrD2YNAQeMM1h6i9ZJ3+V0JYBjjQ9Ri+bkGolCt0nuTv0bkyh1EhUTr
         u1mumxViUsZ3SAS/XyBEUH63nz5J7ot0eCGjkraXW3qz2jCcXjkudp5hAZsz3lusHn7H
         RKxg==
X-Gm-Message-State: APuU4Z+TigEnIJnKoPx7e7mlbF8MQpwXbFsjW/LzcqSPUXGZlfiXxVmq
	OnXzeRrWQ8tZk3YaDZskp7zzGndN8XYSRiY1K0siFFCbuY/7YSjcJIdqioajW++rJrjwJqxFYbM
	kkmcs
X-Gm-Gg: AZFdTZdqFigfKwBHuckK11ng7SfHJPJWvgcJXXSwzGHEKLv9mkACTsPKNSi16irZkNE
	Moh0ngNZZ1OduzR41qIIoiEyZZJqB21sS1UuTW30NheaF7jQChyiT44W+ry3cIsbc7lpXgAnvrC
	KpoZ4KHkQ3Ofxva+p52rt4UY8t0BwQHOf+Q0U9R4mUvKR7jb38RCNPKJWsBrizEQ35GHf0LXsf/
	fyGVxvQKHGpOuM+ii/ZSgsjhAYQvqUxnk3q8xGJ3TU279g+5e8Fmq5Q5CS8IPeXuBH+MLrolStk
	7w5nMtbdX4kS3j+RQ8LSwPhQBwRs36gVjbBIp/xW59RWJRbKdAe2Sr1TSOJJ5L1tUnD1q2zg4wx
	nm9ODCDpyp6mhHj1LZ7NxaoOqvSt+8GscQfFQOhkrbKbcv/Px7bdlorTqcFLP+6pug+o/KETKU9
	PR91q/mVJGK4f0POEUPVcX+yTwoZwh9G3KcYL3kfztPMwpmesCDGsIDqjWDAUwS+qHkAgXhiCHW
	+LhHxHijy4CpOR9aAOP03jQUnEEn21o5zRUE/G/TzZZVIkv7Kkx6qKDCWluqgpVrAuTi62te/hN
	xzFOBwqSUfvK0WRb680LF/hCTcMcsllsSZ4cnf9SMlChHsWjnDZy5uOocUiA+97L7sdHCcq0ldA
	Ebt1UDCNFHVh39Y239iks6XlmnjbR0ZuRT3ALOSKgB+ARyQ+/
X-Received: by 2002:a05:6a00:1c8f:b0:8b6:2fe8:3e16 with SMTP id d2e1a72fcca58-8c87bcbd3f8mr29958707b3a.20.1796092828194;
        Mon, 30 Nov 2026 18:40:28 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c908a56acfsm17914862b3a.23.2026.11.30.18.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:40:27 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 3/3] libxml-perl: add libxml-parser-perl to RDEPENDS
Date: Mon, 30 Nov 2026 18:40:04 -0800
Message-ID: <20261201024021.2940095-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201024021.2940095-1-tim.orling@konsulko.com>
References: <20261130172147.791861-1-tim.orling@konsulko.com>
 <20261201024021.2940095-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 02:40:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251655
Content-Type: text/plain; charset="utf-8"

XML::Parser::PerlSAX uses XML::Parser, which only the ptest package
RDEPENDS on, so it fails to load unless something else installs
libxml-parser-perl.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/recipes-devtools/perl/libxml-perl_0.08.bb | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/perl/libxml-perl_0.08.bb b/meta/recipes-devtools/perl/libxml-perl_0.08.bb
index 7f92f92436..e53b835940 100644
--- a/meta/recipes-devtools/perl/libxml-perl_0.08.bb
+++ b/meta/recipes-devtools/perl/libxml-perl_0.08.bb
@@ -24,5 +24,11 @@ do_compile() {
 	cpan_do_compile
 }
 
-RDEPENDS:${PN} += "perl-module-carp perl-module-overload perl-module-universal perl-module-io-handle"
+RDEPENDS:${PN} += "\
+    perl-module-carp \
+    perl-module-overload \
+    perl-module-universal \
+    perl-module-io-handle \
+    libxml-parser-perl \
+"
 RDEPENDS:${PN}-ptest += "libxml-parser-perl perl-module-file-glob perl-module-cwd perl-module-constant"
-- 
2.47.3

