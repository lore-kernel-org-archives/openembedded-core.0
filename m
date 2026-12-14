Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77551.1797261735579463931
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=bb+tW8lZ;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so28848515e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261734; x=1797866534; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8XS2zJsFVNKBzIqq7o9h1x+jLH9bkD4hJPvBOkkt8h4=;
        b=bb+tW8lZYpEtLG4wOoCFYgtclmVWy3mSejZ2rocDf9wDu+nfjRPgRaD5FMiMBwpkdV
         bxYATVYotLGyxWwtr5uq75ELZyG2kK6VVHzhm8EdmK68qB9UmQNTyjQ5tTGTwSmvKIUo
         CaR6+LCKm3Q9qaOeBhYg/vUOBLCafotOmNAVE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261734; x=1797866534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8XS2zJsFVNKBzIqq7o9h1x+jLH9bkD4hJPvBOkkt8h4=;
        b=SkHm/dPiN2aPVJ4DE+px4ino5OnKpSe5YqLEeluzXvAzLz6c0ilTw47ObsOhaFhmdJ
         z3LmFdLrLzQbsotukHsgTWEiyjJjluUNl/tGDWvEr4w+g4Vq4KyqEw24fehlJtBX29F9
         qrcfEaCnRMbOtJiWB5hCRYoSJO3JJD2I3ENwkQmKOb+l/oqsivuSYf7dNaJZT12qJElx
         2u6U3lbonk3Gqv4aa+c9hs8yrVAbeomenCNb+MUXY/C4PmViD/xIpDb6yfaoFNfdakyG
         3qAq/G823oH7P3cZHAhwNP7GoCEGGSeFKgbxR3HuQ/vUdddV5sMTJc1P4IyyVOkqkCpA
         Sj8Q==
X-Gm-Message-State: APuU4Z/sJxrN7KC2QX9x+8jdiMGeY/j8jQo9e/X9dk3Bx9By6lxdXYmO
	DaIJClHXZFhDYGtlvSHjDcL+mvXcTysZSdgwPTokObfzor8lDBM8kZWbT/zxRu3m5hFW2KcR1C3
	fPf+GHQ0=
X-Gm-Gg: AZFdTZf86CXrVfq29bGX9fhY9VSx/6VWY3lf0MsSo/xsKYPlmG0ssmKPKwO3+U/dTR+
	F7gRj0geBEn1Ox3sM6hOHvp3iJBCxocx75Qhc0VQ+q6VbzeZbGxKvzZ6rW0RIZWJQeiLE7pencK
	8RSpMCpOX19Wt8mRdMbj6VNPcKyLdfxrMTGtT/nVKjsfLCJum8GyZCokLkNO7E1OKI3QqaVIe3q
	RPof8ENnatG3aYoORrXCFOkWlpeURxfZQ9Uza/3VqXuvp0WEgiPyjsqsLo0Y4yhVHXO4O0GyabB
	di0Tec5VpxzJz8JZKU/uypr81sydVtI6z45417qSOh2pK/Vljv+3FHYgAmjfDw8ugHMgqDm71zK
	qRsqMXlyi3tD4yQfEZDYw0WWi91YSmYB2Vajew4pxOssSoIiURe6z3Sb8sQb+C+06O4Ma6l4dVv
	GsSSgt0HiDbSNnNTJZ4mORFU0IoV3L3ED1okZdVUYMwaHurKf34Sr+l46UiXk19gPqM2tCKQ1Hj
	jesqd2y7C5UkuwWMgKx/7anlMKukfOoGiG/jQ4c9YzFDrXjggP9u29r7LZNHWH7UE7+ndr41Xj4
	Hq8ME94183be82iURH+aDY91XpNNXUotjW3puzu2Cc4jjumuZdDtSCq9IHRO96m1jn0jeItQSTT
	WLA==
X-Received: by 2002:a05:600c:3ba7:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bc3687864cmr111043735e9.10.1797261733556;
        Mon, 14 Dec 2026 07:22:13 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:12 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 12/26] package: Use getBool() for SKIP_LDCONFIG_POSTINST_FRAGMENT
Date: Mon, 14 Dec 2026 15:21:43 +0000
Message-ID: <20261214152157.592491-12-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252824
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/lib/oe/package.py                    | 2 +-
 meta/recipes-core/glibc/glibc-package.inc | 2 +-
 meta/recipes-core/musl/musl_git.bb        | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/lib/oe/package.py b/meta/lib/oe/package.py
index 4e55679b1f6..535925f1e69 100644
--- a/meta/lib/oe/package.py
+++ b/meta/lib/oe/package.py
@@ -1817,7 +1817,7 @@ def process_shlibs(pkgfiles, d):
                         shlib_provider[s[0]] = {}
                     shlib_provider[s[0]][s[1]] = (pkg, pkgver)
         if needs_ldconfig and \
-                not bb.utils.to_boolean(d.getVar('SKIP_LDCONFIG_POSTINST_FRAGMENT:%s' % pkg)):
+                not d.getBool('SKIP_LDCONFIG_POSTINST_FRAGMENT:%s' % pkg):
             bb.debug(1, 'adding ldconfig call to postinst for %s' % pkg)
             postinst = d.getVar('pkg_postinst:%s' % pkg)
             if not postinst:
diff --git a/meta/recipes-core/glibc/glibc-package.inc b/meta/recipes-core/glibc/glibc-package.inc
index 1122688b27b..7538e022bbd 100644
--- a/meta/recipes-core/glibc/glibc-package.inc
+++ b/meta/recipes-core/glibc/glibc-package.inc
@@ -300,7 +300,7 @@ pkg_postinst:nscd () {
 }
 
 # Avoid loop dependencies between /bin/sh and libc.so.6
-SKIP_LDCONFIG_POSTINST_FRAGMENT:${PN} = "1"
+SKIP_LDCONFIG_POSTINST_FRAGMENT:${PN} = True
 do_package[vardeps] += "SKIP_LDCONFIG_POSTINST_FRAGMENT:${PN}"
 
 CONFFILES:nscd = "${sysconfdir}/nscd.conf"
diff --git a/meta/recipes-core/musl/musl_git.bb b/meta/recipes-core/musl/musl_git.bb
index cbdb7178f99..b04593fcbc2 100644
--- a/meta/recipes-core/musl/musl_git.bb
+++ b/meta/recipes-core/musl/musl_git.bb
@@ -104,7 +104,7 @@ INSANE_SKIP:${PN}-dev = "staticdev"
 INSANE_SKIP:${PN} = "libdir"
 
 # Avoid loop dependencies between /bin/sh and libc.so
-SKIP_LDCONFIG_POSTINST_FRAGMENT:${PN} = "1"
+SKIP_LDCONFIG_POSTINST_FRAGMENT:${PN} = True
 do_package[vardeps] += "SKIP_LDCONFIG_POSTINST_FRAGMENT:${PN}"
 
 UPSTREAM_CHECK_COMMITS = "1"
