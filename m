Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77562.1797261750557609148
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=OPuBStlj;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so21219865e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261749; x=1797866549; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VZZ1nnOfFxRi4br05J9uBVryA/t/rcFRmVCIBELUAho=;
        b=OPuBStljEnws2zAJ37W4LHQxYyvZA537fjj5N3GKmJhAgsQfgY2YEO7eOhNwVDcdcR
         KY8Rm3qAdpmsQDOfSCbRY2M7JUe9szn8UEI+fxwaQdlpwnMFhcCkI+9X/bGN7Cj61BvN
         rFvIWwowaHCa8lRxqxyxDBUuMd4Z8B/Un9dVU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261749; x=1797866549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VZZ1nnOfFxRi4br05J9uBVryA/t/rcFRmVCIBELUAho=;
        b=tGsEldAMK0RB7qmO/XteP8Y3P5gUjZrKFWnccB+PVVvk01o5YxJ6MzReFwFyUElq0p
         r36I7U7ct6VycYFIFMo3e/xL9+IG7rfiqYJvJmV9RZojqgiUL0cIQ5gaq9Peyfa+tBE3
         sWN4+Q7mTI+BBNBor0DJqK5HoHkUvF0cMcMYPmCugFM8BK16BzFw924sLpDEYyVsec+F
         hiCLGsrbLywYmTAbHZUKE8beTtEBPEbkbKqgtWC/1KVHCvAUROXSIHaFskmNgeVnnF8e
         TvRpFTNF8KoOw+38JRmtw1iM8LVlWEgdA95ZFiq0wAOqZrEDAZbpR4HmZ0dUeWHZGNqa
         neAA==
X-Gm-Message-State: APuU4Z8ZZb/HKMbGSCpwUUnNfRQhvW6yWMNbmhDyklCE2cQDh0QwElpZ
	T6AYrlQ544VbruQ6EyPtr/nX4OnCeHI38f/XNBPutaa6QGxOx4g+1F9iL7MNip2ia8szGzFmm+P
	l7elwZKI=
X-Gm-Gg: AZFdTZcYZ/jhhD+/6cBhJXYuiwY1GassguCB9AulA0NzOMT996QuN/3fIF8lxBmqixv
	ebLzOCycgz/c5z1gN4Ibt2ZjhcjWQP4U4Pxxwi4ujM9cxnLlZXWAwvPp3O/U80IMLYseIDM+/Fk
	OispHzKTTzP3ROwtV7xQC1cLAwyZ9/5ae6cDQ4L3UjcVh01nyKrbupggkTojCB4HMQJbLIkUelv
	tP0Ty7pFE4LqaA0wzKTMV1vnhIrgpPATOdyeY4AaJjWytTcPwxYnoRECks9pKIN9XCrYX5rFXb2
	sJ93t4Db9VHvyv6nmMejgHdhCSV4Oq2EdCHRKOTdk3L64b3oXzfh9aGVV4sDYKStGQ89+neNCPw
	QCpFpk5giCkctXcF9KcMS8FPgBsPa4jW8fGh7d4ZUpA9gs1ilFyypyZ9O2LuFd962N8OutgxymG
	UpEKCKTjdtFXY3GhCpbas42a6Ud/CJBrEGlshD2bz1pgkd+vPvS10VHGxTzf/R8+nWEo5hOtJgz
	LXRVQb3QWu8MAoWtUR81XWrswcrmxDCqwthytkej8NLBuVcwP3MheczkreutzKippczPYgjgmhU
	U09sfcFqSei7AwO8qxM+QVgOTmVp9g4kI/NnXvAlfJaLsqugH13TCfZm
X-Received: by 2002:a05:600c:524c:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bc34d1a5f3mr143119185e9.11.1797261749146;
        Mon, 14 Dec 2026 07:22:29 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.28
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:28 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 24/26] package: Use a boolean for the nodeprrecs flag
Date: Mon, 14 Dec 2026 15:21:55 +0000
Message-ID: <20261214152157.592491-24-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252837
Content-Type: text/plain; charset="utf-8"

Set RRECOMMENDS[nodeprrecs] to use a boolean value and access with getBoolFlag().

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/kernel-module-split.bbclass | 2 +-
 meta/lib/oe/package.py                          | 2 +-
 meta/recipes-core/coreutils/coreutils_9.12.bb   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/classes-recipe/kernel-module-split.bbclass b/meta/classes-recipe/kernel-module-split.bbclass
index b10e9315ba8..66c04e8041b 100644
--- a/meta/classes-recipe/kernel-module-split.bbclass
+++ b/meta/classes-recipe/kernel-module-split.bbclass
@@ -248,7 +248,7 @@ python split_kernel_module_packages () {
         d.setVar('RDEPENDS:' + pkg, bb.utils.join_deps(rdepends, commasep=False))
 
         # Avoid automatic -dev recommendations for modules ending with -dev.
-        d.setVarFlag('RRECOMMENDS:' + pkg, 'nodeprrecs', 1)
+        d.setVarFlag('RRECOMMENDS:' + pkg, 'nodeprrecs', True)
 
         # Provide virtual package without postfix
         providevirt = d.getVar('KERNEL_MODULE_PROVIDE_VIRTUAL')
diff --git a/meta/lib/oe/package.py b/meta/lib/oe/package.py
index 535925f1e69..cfa008d0521 100644
--- a/meta/lib/oe/package.py
+++ b/meta/lib/oe/package.py
@@ -2093,7 +2093,7 @@ def process_depchains(pkgfiles, d):
 
     for suffix in pkgs:
         for pkg in pkgs[suffix]:
-            if d.getVarFlag('RRECOMMENDS:' + pkg, 'nodeprrecs'):
+            if d.getBoolFlag('RRECOMMENDS:' + pkg, 'nodeprrecs'):
                 continue
             (base, func) = pkgs[suffix][pkg]
             if suffix == "-dev":
diff --git a/meta/recipes-core/coreutils/coreutils_9.12.bb b/meta/recipes-core/coreutils/coreutils_9.12.bb
index 6686021341e..78c71e87321 100644
--- a/meta/recipes-core/coreutils/coreutils_9.12.bb
+++ b/meta/recipes-core/coreutils/coreutils_9.12.bb
@@ -170,7 +170,7 @@ RDEPENDS:${PN}-ptest += "bash findutils gawk make perl perl-modules python3-core
 # -dev automatic dependencies fails as we don't want libmodule-build-perl-dev, its too heavy
 # may need tweaking if DEPENDS changes
 # Can't use ${PN}-dev here since flags with overrides and key expansion not supported
-RRECOMMENDS:coreutils-dev[nodeprrecs] = "1"
+RRECOMMENDS:coreutils-dev[nodeprrecs] = True
 DEVDEPS = "acl-dev attr-dev gmp-dev libcap-dev bash-dev findutils-dev gawk-dev shadow-dev"
 DEVDEPS:class-native = ""
 RRECOMMENDS:${PN}-dev += "${DEVDEPS}"
