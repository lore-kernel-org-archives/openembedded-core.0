Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8384.1796855571897300830
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=CKTdx6vU;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so14004785e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855570; x=1797460370; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TiH/Wv6UiUNyoPA84fMn/0qZdfmq7fQIO80pK0kVyIE=;
        b=CKTdx6vUECdlN8TLXgrtC5HPh9jkJURCtoR+NrVc4vVyUapYvR1z200Yzt8hMoPZ2q
         pmsDNkISfSxqENBAXBPnvDpjz+M8295TPxV0xTLfysqNenrK/7p5Um0C3uQTkDkDCFf5
         iU5cXZhsgwdGexXgz4HenIMRDdEphbjHg2172k4WyO61dYL5s2xaxfeZDdlmpkM8W+28
         jkzKO0HSVCnQXpL0FNMXfxJgMN0dPC/5NPjJj7pZOm8KUbnF6Q8X5KGPYgLquE79a9zZ
         pg+JGjhOEdmJ2SFABAJFNe9pnhHOU6SqbrfnPltGVxzlQDq7UUHkgBAUQ7WKDP8Aj2oT
         /jPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855570; x=1797460370;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TiH/Wv6UiUNyoPA84fMn/0qZdfmq7fQIO80pK0kVyIE=;
        b=efHxp9upBk5msN6P/y3sk5Mt9nSqdoDOtQPCo83KiB3oxm1hUv3CUQX3a4CWYSIrF7
         xgWVadDxpZ9NIkkB1lMSgaKoIv4a9C7lsEGjQOzlCi5qn4stqMxaL75fzu+PCSHhUR23
         k730i0kAHOQIyue7CeegNnj0qgOCyJG976xar+h5HZ94br3c5KIosqKARwd+aLejJ1/m
         bHgMMWIuFcHXHy3USr0wVn6UzOLB9ukuwE8/uID3GVaZjdR/GET8hqJs9VsNgGhL7rdO
         H0Ln7rx1nZSgvmabKJfYXmUtQxDnh9NDqdTMhJ9H2P6Q0sAsSaSYvTAPJRHN/rznlyWA
         3tdw==
X-Gm-Message-State: APuU4Z+5X2i+yIAFr3QAbY8yWuj/dOtZAS3dbwMh4J8MDV3N7OVyyI9T
	oe+kbGuKD9Yyq6mVn1aBb8lnVx/pnNjeQCwFtCE1f9UK/1AFE5x0YpSIYiA5AFyIJRIgMF64iu5
	yRtYEWUI=
X-Gm-Gg: AZFdTZdotXaeKb9lsSL4/8eMGFFtdgL78l/EEj8E2ioKuOKTSzBXLz4Xvpi3c6v5sPy
	tO0ACyKoKedF5uq1IoFs2EmjXAJewwOKW5S8FkQ88Wll4OiVsGUCWNI+aiAuOdsn9S/5Rf4D2Fr
	d+tC1yv2HcbVlwNXjk6yECwprec5vZj/7q13I0IC40jwdXpz88J6lS0rXmftCu1A0pk5CFEeZ4r
	jK7AvvPeVDktRNmgh6NDQZfp58JPFeP1/u+b3+lCQjPzIH6mDyx7z5g9CBrH3d5yHwAm0sJsXKl
	EX+L5v2HN75MciLu/oLpknvc6UAjXRXA2N9WheuNvHFGm6/vOY8rLEaDK2cMp8Vv2PsjHpYqRql
	WRyfZEiWDzdQVTC+vxqXaj9+Nf9FwH+A3X6ukCY2pZI4rkt5ktbcCvIhPeTSyDYrQrDQgCOv7OT
	pN5sguuzCWHU6MJVKjGNscsll1SNvRq03p1fJYuXv1pL15Wd0YGID33tT9TTRviER8DmpWg75cV
	wdyiOHU27QqFYuuqUmH7c9Hrff1QrnsBK6WfgEW7loyC5hulVcHUKavarftObHtAP1tm85deKcx
	6qOeqen+XdPVxpNe+TIN+g3jHnqB9X4jOVjAgrTeK4euE+u1Ox3pPLdA/WyTnbHdYdRpxtrMF9D
	t95W0tGNmz9mf/tzBYam8q/W2ctWq
X-Received: by 2002:a05:600c:674f:b0:4a1:dda8:eb73 with SMTP id 5b1f17b1804b1-4bc0ed53296mr76437235e9.27.1796855570311;
        Wed, 09 Dec 2026 14:32:50 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.49
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:49 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 24/76] expat: fix CVE-2026-118370
Date: Wed,  9 Dec 2026 23:31:25 +0100
Message-ID: <4fa33ce9e7de9a6079ed026ed8369c263d6e6591.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252430
Content-Type: text/plain; charset="utf-8"

From: João Marcos Costa (Schneider Electric) <joaomarcos.costa@bootlin.com>

This vulnerability, marked as High [1], was fixed upstream [2] since
2.10.0.

Backport the fix to expat v2.8.5.

[1] https://nvd.nist.gov/vuln/detail/cve-2026-118370
[2] https://github.com/libexpat/libexpat/pull/1450

Signed-off-by: João Marcos Costa (Schneider Electric) <joaomarcos.costa@bootlin.com>
[FT: fix comment. This is a backport to v2.8.5 not v2.8.3]
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../expat/expat/CVE-2026-118370-01.patch      | 58 +++++++++++++++++++
 .../expat/expat/CVE-2026-118370-02.patch      | 29 ++++++++++
 meta/recipes-core/expat/expat_2.8.5.bb        |  2 +
 3 files changed, 89 insertions(+)
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-118370-01.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-118370-02.patch

diff --git a/meta/recipes-core/expat/expat/CVE-2026-118370-01.patch b/meta/recipes-core/expat/expat/CVE-2026-118370-01.patch
new file mode 100644
index 00000000000..aa4fe2df281
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-118370-01.patch
@@ -0,0 +1,58 @@
+From a135244f77776c56d825cd81efd8f98abe014841 Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Tue, 27 Oct 2026 15:20:33 +0100
+Subject: [PATCH] lib: Protect `attIndex` in `storeAtts` from signed integer
+ overflow
+
+.. by migrating to `size_t`
+
+CVE: CVE-2026-118370
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/pull/1450]
+
+Signed-off-by: João Marcos Costa <joaomarcos.costa@bootlin.com>
+---
+ lib/xmlparse.c | 15 ++++++++++-----
+ 1 file changed, 10 insertions(+), 5 deletions(-)
+
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index cb8839be..dadf647a 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -3858,7 +3858,7 @@ storeAtts(XML_Parser parser, const ENCODING *enc, const char *attStr,
+           TAG_NAME *tagNamePtr, BINDING **bindingsPtr,
+           enum XML_Account account) {
+   DTD *const dtd = parser->m_dtd; /* save one level of indirection */
+-  int attIndex = 0;
++  size_t attIndex = 0;
+   XML_Char *uri;
+   int nPrefixes = 0;
+   BINDING *binding;
+@@ -4037,11 +4037,16 @@ storeAtts(XML_Parser parser, const ENCODING *enc, const char *attStr,
+   }
+ 
+   /* set-up for XML_GetSpecifiedAttributeCount and XML_GetIdAttributeIndex */
+-  parser->m_nSpecifiedAtts = attIndex;
++  // Detect and reject integer overflow
++  if (attIndex > INT_MAX)
++    return XML_ERROR_NO_MEMORY;
++  parser->m_nSpecifiedAtts = (int)attIndex;
+   if (elementType->idAtt && (elementType->idAtt->name)[-1]) {
+-    for (int i = 0; i < attIndex; i += 2)
++    for (size_t i = 0; i < attIndex; i += 2)
+       if (appAtts[i] == elementType->idAtt->name) {
+-        parser->m_idAttIndex = i;
++        if (i > INT_MAX)
++          return XML_ERROR_NO_MEMORY;
++        parser->m_idAttIndex = (int)i;
+         break;
+       }
+   } else
+@@ -4074,7 +4079,7 @@ storeAtts(XML_Parser parser, const ENCODING *enc, const char *attStr,
+ 
+   /* expand prefixed attribute names, check for duplicates,
+      and clear flags that say whether attributes were specified */
+-  int i = 0;
++  size_t i = 0;
+   if (nPrefixes) {
+     unsigned int j; /* hash table index */
+     unsigned long version = parser->m_nsAttsVersion;
diff --git a/meta/recipes-core/expat/expat/CVE-2026-118370-02.patch b/meta/recipes-core/expat/expat/CVE-2026-118370-02.patch
new file mode 100644
index 00000000000..1d8d1d49071
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-118370-02.patch
@@ -0,0 +1,29 @@
+From d39404514bc51901b1e673b88bf5ec5bc6bf657a Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Tue, 27 Oct 2026 17:57:19 +0100
+Subject: [PATCH] lib: Protect `nPrefixes` in `storeAtts` from signed integer
+ overflow
+
+.. by migrating to `size_t`
+
+CVE: CVE-2026-118370
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/pull/1450]
+
+Signed-off-by: João Marcos Costa <joaomarcos.costa@bootlin.com>
+---
+ lib/xmlparse.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index dadf647a..e248043e 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -3860,7 +3860,7 @@ storeAtts(XML_Parser parser, const ENCODING *enc, const char *attStr,
+   DTD *const dtd = parser->m_dtd; /* save one level of indirection */
+   size_t attIndex = 0;
+   XML_Char *uri;
+-  int nPrefixes = 0;
++  size_t nPrefixes = 0;
+   BINDING *binding;
+   const XML_Char *localPart;
+ 
diff --git a/meta/recipes-core/expat/expat_2.8.5.bb b/meta/recipes-core/expat/expat_2.8.5.bb
index 125d0e1f82e..cca713d95f5 100644
--- a/meta/recipes-core/expat/expat_2.8.5.bb
+++ b/meta/recipes-core/expat/expat_2.8.5.bb
@@ -12,6 +12,8 @@ SRC_URI = "${GITHUB_BASE_URI}/download/R_${VERSION_TAG}/expat-${PV}.tar.bz2  \
            file://run-ptest \
            file://CVE-2026-102633.patch \
            file://CVE-2026-77214.patch \
+           file://CVE-2026-118370-01.patch \
+           file://CVE-2026-118370-02.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/libexpat/libexpat/releases/"
