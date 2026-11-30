Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37360.1796059319848323180
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:21:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=DHSuyWgB;
 spf=pass (domain: konsulko.com, ip: 209.85.214.177, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04f61282dso50487965ad.1
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 09:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059319; x=1796664119; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8MLcg+jIXZIY2y+6AN8Il92L5IElrzPvZFMmhkvPrY=;
        b=DHSuyWgBXERJc9cjP2mqvHFZIpBPW4xWYK9LZEbZs+N36HnHdbzEgCBYhD4CFbLYIZ
         znyqDLaoZFxVSp7+bTQNLIQIh8UgTwYdCSXmQ/Cx4NAXxOMtpZOOw7tu7KqGDWbgakTH
         ugTnaax3gMeDIE5e3bk9khjD5OsPunMnTmscY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059319; x=1796664119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d8MLcg+jIXZIY2y+6AN8Il92L5IElrzPvZFMmhkvPrY=;
        b=XA9YwZf9dNCXcMvbOwYqYUvnxdnqWaRznoC6Be5t9RXrHZ/br2KVqZurlVNJ7aCJ9r
         DSdEtAHjvd62G776L7c5qSuWRgplkfFFAjPqZTiWCHMjV7keQ9zmq1Ev8D5f+BiN1UzY
         sM7fKBFWtdYH+EZRDY+yWNtzA/egue17cFdAWFVYzGqUWmYqy2x3HzxXMc/Nh8lXBcoH
         eWiajlqI87VzlZkI1H2JUDc8tqOzh41Od73aI0KLg3KNCKdRWhipqviQcIJ6mEBeqvnF
         5azRFaWbs+VmEnwP230EYO4CCL3hXjaKgWtBaB6MMltcF+MCBmwEl252kYy6nWsqc3ZP
         j7UA==
X-Gm-Message-State: APuU4Z9oMzNO92KwyrthszJzeK6LdtVxht8lvdHHN77LUgHIV0mL0aMb
	G7zDIxZk7DN+EGSBxhSU+JFP+6E6XYFzFburQ1YTy+Zb23tOhoxs5ffkSDTZeP3/PygXEXb1eks
	Jnbhk
X-Gm-Gg: AZFdTZdLma5QfJSInmiN1oyipuTlCVjHgPJ00UnJE9ZbVIrLc0Ub5iNqalPn3xHDRwj
	rsIWql+5M6LItXYzPopWA9Ael7uuqY9oUDYnAOQaLhIrzhz9Uas7sajMdtp55ZvyItjcuaNaWyq
	sfIzTIuxw9xmLcQsqhT9QYbC3JKo6Io78WbE86vHNVfXLcTnnAjCWPvpAxAkc4Ou6JSw5k6pEce
	8EnNQCUeGZUxoL8tTZddtuXn7UFRB9ygzIW9kTICmkX3pfvkVRE1y/O8DAzHxbWijl2sXTNxE57
	3QqFGCxtNII2vBDo7X7oYGXphPupnIcMDo/vyCfwOT8dcloqq3qvsx9L/LGf5973um0Q9REaqRG
	yJO4lj5gx5EtsusVl2ZhBRvrBT/TR7cXPIWq4/UCSC/h5kU4gVhVP6TGlupGIGcMGOWwxBkjtFt
	4sZhFd75XwK4IkjpXDip0U3xFj2eNa05rM7s5f6873fU7Hb3B9JkU5iz9nEyTXecwiz9IAa5gHb
	o73YE1X9OX26fcpZvy4HrU+RIlOuncMCbtC1shceXYcE258r4X3+ZmoY+9NqD/kG9SEEQh1vIxS
	M6/4MTULGzY63YEfD7WpaHaBYjvKjT9hvCpoUyxb8qCWN7z9eu6usPDtiyrciENN1W0OWPWUUhe
	62suhcRQJ+iPwJUOJQzU9fh6pSzuOqWqlOdaX8x907p+HrMcX
X-Received: by 2002:a17:903:1ce:b0:2ef:d157:e128 with SMTP id d9443c01a7336-2f03f1e8493mr355570335ad.52.1796059319216;
        Mon, 30 Nov 2026 09:21:59 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a74sm172155815ad.12.2026.11.30.09.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:21:58 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH v2 5/8] perl: do not install unicore/TestNorm.pl
Date: Mon, 30 Nov 2026 09:18:46 -0800
Message-ID: <20261130172147.791861-6-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130172147.791861-1-tim.orling@konsulko.com>
References: <20261130011401.68860-1-tim.orling@konsulko.com>
 <20261130172147.791861-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 17:22:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251636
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
2.47.3

