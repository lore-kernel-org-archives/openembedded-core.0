Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10280.1798032590598463180
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:29:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fSU6V9hw;
 spf=pass (domain: gmail.com, ip: 209.85.128.52, mailfrom: stondo@gmail.com)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so13554605e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 05:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032589; x=1798637389; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8+Chhlsc3QtXTet5TxXZf1EFQPgYKujlFtBYib4cbw=;
        b=fSU6V9hwjx2kJFni6rN7YKPYjcTN3mJvNy93dcYeTd5GBFmAYhFoJJfi4uAjcKAeCg
         i8n36oagru615xswjHR7TtrjQjmjdJb0aUAAhRKG4y8ptetNkRBoaUaNACKv8yCUxgXK
         M0BmghAzHmhg/R7Ynxkp0MyMcuGrhdCvG9ugk/1xJ3J1ltG7gFMVRfipw2vpwuEodern
         hEECKUVBZ3Pa6yIrnvvIq46FOeIR+FD0kYLNE8pREYjacx11paoQYPBybxeX+uRY3dj+
         EBG/smdn29IJBtVH51wBfuHiSgLCRzT1p6e9btM2Nt87mtytAK3CrPsqlUpNRHbzogWf
         oU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032589; x=1798637389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8+Chhlsc3QtXTet5TxXZf1EFQPgYKujlFtBYib4cbw=;
        b=EE+4TTQjvphsEVQO9QqivYSmm9MFn88/uT1jMmg5Z/gjzr9Xi/e6uyvmujz8ZfnMoZ
         w5EijUkent7EWT2LitK7V4Jk5GF6Edoxg4XQy10QY+GEfCS9CfNCpWUvFZP7cbsIQv0+
         GfD1cAaIhHeuAoOJ0u8hsCuBPSU2NZ4N2LJKFMmElQkcw1P82zmfI+3056e82PDkv+KT
         q4AXUyfYaDBedpObxdhT6CT/WnCN39QTc4xHz0HIwYzgWixoe5Mj9nQbTig6MnpNp+R3
         e8EekQo033aI3XCBdVzPxfoOQaUF3bL8OChhkrWHrFVWJRdjZn51qpTtIi08OjIc/3bz
         wVZg==
X-Gm-Message-State: AB4q+uGnmcdB0KaxhDpH8N3F2MpYWUPzKttd3teuzRpf6fSfehcl2hMU
	GzHFc/DkJLGpS6ne7LYJw+ayeDVQyRzLQbCgK9Gc8dYQP1aX4R/VY95zH8ZFkw==
X-Gm-Gg: AZFdTZfiJ6P+swqcCvzses1j4K31wD8lwwKVv6eyU8YKANwXzc9a4+aYHGjLeossI/U
	l5G1OZ8UHOswuBbJgPXeSthbCCGxl93majas2ZQDG6A43EW3FNhLeZZMCpr8Fsbn2zZ8qG/8qlN
	EpnPTte5XJBUAWsd1sSk3MfStGsdLf5q7nEJpa6I2EuysOgwyFrDZftd68jNqCbNTzLVEsmlYPK
	TQkPaM7refcP1iP0V94E/zoU5Oukhp5pp6oZAhb/6gjEBYlE44ZuFINo8c1dSTLCAXIFLELr4ci
	ZG7lAxe2Msk5tOIpGLbn2KOColVXMkS29gfg1YibUgEa+2a862M+vlf5P49KKBcj1GnkFSud791
	uW+y9Qa2jw9l8XPWE5h1e8TOMl0mkGxptki1+P4QMo0HoiNDs46VIpbQ5td/HeVBeAJJyI6xOyz
	20q8JpMpjKEptP8jfH8JDqwnlWmTHdGwGTDoFbhwUAPmtUzgH4y5jYF5OZL0v4Dg8554JClHezj
	EBwFcyCnJssFpFmDUHtnkQSHjORk0B5EkCVnfRs30y4V4e04eR/ApmnFRJ6tXF9Z32JJzZlV7Ka
	Kt6LXvlRFX/KMEVRJKz/ER9cH/klgWYfZ8xXZR3YvexAMcwVUbBQngKniJbe15gpoFi2b4CUrH/
	FwH2daOIRcq3T
X-Received: by 2002:a05:600c:4e4b:b0:4bd:d4b0:93f2 with SMTP id 5b1f17b1804b1-4bdd4b0941bmr82674225e9.16.1798032588868;
        Wed, 23 Dec 2026 05:29:48 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora ([165.225.94.221])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd150dasm24808058f8f.2.2026.12.23.05.29.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:29:48 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Thomas Perrot <thomas.perrot@bootlin.com>,
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>,
	Peter Marko <peter.marko@siemens.com>,
	stefano.tondo.ext@siemens.com
Subject: [PATCH 1/2] base.bbclass: drop nodejs-native from do_fetch depends for npm://
Date: Wed, 23 Dec 2026 14:29:45 +0100
Message-ID: <20261223132946.1179778-2-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223132946.1179778-1-stondo@gmail.com>
References: <20261223132946.1179778-1-stondo@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:30:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253600
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

BitBake's npm fetcher now derives the tarball URL directly from the
SRC_URI parameters instead of running 'npm view', so do_fetch for npm://
URLs no longer requires nodejs-native.

Drop nodejs-native:do_populate_sysroot from do_fetch[depends] in
base.bbclass. Recipes inheriting npm.bbclass still depend on
nodejs-native for compilation and installation.

Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
---
 meta/classes-global/base.bbclass | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/meta/classes-global/base.bbclass b/meta/classes-global/base.bbclass
index c2867e0fe1..85308f41ce 100644
--- a/meta/classes-global/base.bbclass
+++ b/meta/classes-global/base.bbclass
@@ -688,9 +688,6 @@ python () {
         elif uri.scheme == "osc":
             d.appendVarFlag('do_fetch', 'depends', ' osc-native:do_populate_sysroot')
 
-        elif uri.scheme == "npm":
-            d.appendVarFlag('do_fetch', 'depends', ' nodejs-native:do_populate_sysroot')
-
         elif uri.scheme == "repo":
             d.appendVarFlag('do_fetch', 'depends', ' repo-native:do_populate_sysroot')
 
