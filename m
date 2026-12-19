Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19127.1797702981808978170
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Bg+J4Mhf;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so25438605e9.3
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702980; x=1798307780; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aTzFZVNLYvGMN5Tk2WbQ9NgO2HnH92lfTYHG5n4Ladw=;
        b=Bg+J4MhfxXSiBZRNqnWx3VhCbOA+j1xu/DfAklHVx/8qOh+xhhhyv82UpV9IB7m0Cl
         DENa9mwHv3EwIM89AS2TLNBlUmKZvLHsB1UxWM8W99tcn+r66QPzpHwC50mzgk9znEbe
         /jP69YtV5aZU77XkYjjt5/QL9bOUBy+5vDFCDWhoDbyf8SDnvbGzu52h3aXVTpTx1Llw
         ORmSZV+ObbhJdFtoqFRtOy+3QZY4ZGOpZ4mGUK1TdeIdRttzdnKGnTCePotT4ghigpsM
         V/2R6zHEyDm0S52J2exmfaXXyvy9fwRxLZ2Z/kLXsSbgCox0vKZRbON2+lJfBuQ3Y2oA
         MXIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702980; x=1798307780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aTzFZVNLYvGMN5Tk2WbQ9NgO2HnH92lfTYHG5n4Ladw=;
        b=Lhss0rsr34LdalIT5wxMgL3MFDM5Stv3iDuU+ZAocRX6WiuVB2x+RF3NI9oKiV5Dzn
         +VFIDonCKyyEhY5WJZumA1ft6FS3LEBWKWGLC33fobAgux3JLf8SsGXfbGHduZROEOL+
         6Crtvvy3n50GEaOlX+glVwHP7l9zS+XUYjZQqXazg64kB38Sssjjy6TEDF2f3Th6UMOh
         mEKCaAzHICqZNPcSC29CI83lf070P8a+eIoewFXNwMm+fgouxhibQAFYoyshfAnknkOs
         PxLJduJRKxP6R6HjvFhpsmcRpE+CoVP0/OCicj0w1xbIC1WA6L1Eod39ekdks5a9UIXd
         1wfA==
X-Gm-Message-State: AB4q+uF0lY7INW9zA1WSpBjm2LWiEjw1JeYs04srNud7Wy1H8jVZ7u/e
	0Oy5yjpKazE2sancTHjT2uKs10WekPMHjIUS34EIkJ0J3kvpGUXdDEATti40gI0ECiIBIst26x6
	Zi10J+SA=
X-Gm-Gg: AZFdTZfngr8T75zqBGwXSVnA3gvV6GrcgDq0kaJ4qjyFNcCBYKv+umuBxnybjLxd2mm
	H+SEJ7pTvJcDct25VNIjM0CoEVRc8I29NNfZpmQCzNaxXXvztxs3E+vDJaWEpTC6+wYVownIQqs
	gBvvn0D16/4RbW/+aMMq6tfVzdYkI0NWXOdHGulAPYut1L4vpus72igt9wCKyp8cOdoIia/+A7h
	x5DKwTazWbCrUTPMrp4LSpaJbXm55nMTyK4mpTZnsJCdGsau7ZM9TLZyqdJ2HEavSoS4AIBDxoA
	N66Ryu3LYc5i+WmWIpaAE2gzVmjL3ANMTUCCu5dCe074R/rOgE4GhNg7q83DWy0E5GzxtiwBwlV
	GOKQNBKnwoKus0ZL2EQDZ0syw4Ym3z1Mvfo/8tC+sRuwp4dklVoU+F2UXsCmLMlQ9LGgIg5QMuG
	V2b8BAV48gmNsY/oHgHe8LIK4r5hJI4ZVDg3aHkFFLrcb1C4mbAnHCMsHFe400PNcq/5GAkTdxV
	VibJxYNQ+rkSTW5WNTZ5Wa+0BBrT2gX6fmT+sMxRY4bUHUQDetf2Flk0wVRw0A7MfZe08tAUmtq
	annyXKHj37Lcs0a+MYLlT5id03pyd2z2lFxtBhupBQnHMvRqwvmctoXE7vYXjCFTPpFEiBhCsIE
	dDqStnnQCd4N4x3w6gC/tRDG7ToUk+H60AF2vaKHZa0On4pi0FA==
X-Received: by 2002:a05:600c:a47:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bdb247f059mr41637825e9.0.1797702980256;
        Sat, 19 Dec 2026 09:56:20 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.19
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:19 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 25/25] expat: fix CVE-2026-118370
Date: Sat, 19 Dec 2026 18:54:28 +0100
Message-ID: <85c7220a16f59fa95e741509a02da084691b2e51.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253407
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Backport the upstream prefix and attribute-index fixes [1,2]
identified by the release announcement [3]. Use size_t for storeAtts
bookkeeping and reject values that cannot be represented by the
existing public int attribute-count interfaces.

[1] https://github.com/libexpat/libexpat/commit/621cb2c78b253ee023a86bc91d6ddb048481c04c
[2] https://github.com/libexpat/libexpat/commit/1bac53c4fc460a03cd9860f39501c7979f6750ae
[3] https://www.openwall.com/lists/oss-security/2026/11/02/6

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../expat/expat/CVE-2026-118370_p1.patch      | 29 ++++++++++
 .../expat/expat/CVE-2026-118370_p2.patch      | 58 +++++++++++++++++++
 meta/recipes-core/expat/expat_2.8.3.bb        |  2 +
 3 files changed, 89 insertions(+)
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-118370_p1.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-118370_p2.patch

diff --git a/meta/recipes-core/expat/expat/CVE-2026-118370_p1.patch b/meta/recipes-core/expat/expat/CVE-2026-118370_p1.patch
new file mode 100644
index 00000000000..0b2e5f48d6b
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-118370_p1.patch
@@ -0,0 +1,29 @@
+From 621cb2c78b253ee023a86bc91d6ddb048481c04c Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Tue, 27 Oct 2026 17:57:19 +0100
+Subject: [PATCH] lib: Protect `nPrefixes` in `storeAtts` from signed integer
+ overflow
+
+.. by migrating to `size_t`
+
+CVE: CVE-2026-118370
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/621cb2c78b253ee023a86bc91d6ddb048481c04c]
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/xmlparse.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index b17f5e0..6fdfbc8 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -3871,7 +3871,7 @@ storeAtts(XML_Parser parser, const ENCODING *enc, const char *attStr,
+   DTD *const dtd = parser->m_dtd; /* save one level of indirection */
+   int attIndex = 0;
+   XML_Char *uri;
+-  int nPrefixes = 0;
++  size_t nPrefixes = 0;
+   BINDING *binding;
+   const XML_Char *localPart;
+ 
diff --git a/meta/recipes-core/expat/expat/CVE-2026-118370_p2.patch b/meta/recipes-core/expat/expat/CVE-2026-118370_p2.patch
new file mode 100644
index 00000000000..0015f4f1cde
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-118370_p2.patch
@@ -0,0 +1,58 @@
+From 1bac53c4fc460a03cd9860f39501c7979f6750ae Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Tue, 27 Oct 2026 15:20:33 +0100
+Subject: [PATCH] lib: Protect `attIndex` in `storeAtts` from signed integer
+ overflow
+
+.. by migrating to `size_t`
+
+CVE: CVE-2026-118370
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/1bac53c4fc460a03cd9860f39501c7979f6750ae]
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/xmlparse.c | 15 ++++++++++-----
+ 1 file changed, 10 insertions(+), 5 deletions(-)
+
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index 6fdfbc8..6c97639 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -3869,7 +3869,7 @@ storeAtts(XML_Parser parser, const ENCODING *enc, const char *attStr,
+           TAG_NAME *tagNamePtr, BINDING **bindingsPtr,
+           enum XML_Account account) {
+   DTD *const dtd = parser->m_dtd; /* save one level of indirection */
+-  int attIndex = 0;
++  size_t attIndex = 0;
+   XML_Char *uri;
+   size_t nPrefixes = 0;
+   BINDING *binding;
+@@ -4048,11 +4048,16 @@ storeAtts(XML_Parser parser, const ENCODING *enc, const char *attStr,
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
+@@ -4085,7 +4090,7 @@ storeAtts(XML_Parser parser, const ENCODING *enc, const char *attStr,
+ 
+   /* expand prefixed attribute names, check for duplicates,
+      and clear flags that say whether attributes were specified */
+-  int i = 0;
++  size_t i = 0;
+   if (nPrefixes) {
+     unsigned int j; /* hash table index */
+     unsigned long version = parser->m_nsAttsVersion;
diff --git a/meta/recipes-core/expat/expat_2.8.3.bb b/meta/recipes-core/expat/expat_2.8.3.bb
index 4f2672c9559..b9c6f81641a 100644
--- a/meta/recipes-core/expat/expat_2.8.3.bb
+++ b/meta/recipes-core/expat/expat_2.8.3.bb
@@ -25,6 +25,8 @@ SRC_URI = "${GITHUB_BASE_URI}/download/R_${VERSION_TAG}/expat-${PV}.tar.bz2 \
            file://CVE-2026-113351_p3.patch \
            file://CVE-2026-113351_p4.patch \
            file://CVE-2026-113351_p5.patch \
+           file://CVE-2026-118370_p1.patch \
+           file://CVE-2026-118370_p2.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/libexpat/libexpat/releases/"
