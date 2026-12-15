Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1506.1797377977509825599
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jQnYA+wo;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so876955f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377976; x=1797982776; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kt2JjUWt1jRK1Zxl4oge5yzBaakaYZyi0zbsORVRA2c=;
        b=jQnYA+woE3m5LbLfovE25CORMCV/bx9lDi7E7kwA8VBdLiRFvPVKkFCGhUvR05O+3r
         vKVZ84GMYTJCASJMEEKHvFRyBp4Oiapvp+YFZarlr/OcuEp6rJDIGYN+4gGbEXO8YKdh
         EpYAtWzJ+wL5CavjvuN3yQ9JfSjFpZpfVHbk0Q3N6KLJrtIF0/Dld0zHyADFLVYCo7WJ
         a8XWCFJ2xnDxOiU7uA8CRBZws0OWwdspr8ovlSuu37zZAQkoQxonrMg8YB1X5a8VmbrS
         QquQz96/P7djVTLxflIC8Ar9dJKoJLFffjVeWqOGsSGj2iLdsggCtZurduAcU1WmgZ8Q
         0Dew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377976; x=1797982776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kt2JjUWt1jRK1Zxl4oge5yzBaakaYZyi0zbsORVRA2c=;
        b=Hz0zSSxiUkLYvQahD4xtq/ya9Sm/ki0wFBgOplVk08oB0oHfJX9R4o6JUXuq9fNZQd
         06bAAE/bq46urG0ePz1yex/0xLZ4Uh2JnpBETD/gSgzrvPzzVQ/Hc7bIhw5QifRb8J5X
         WCqsdQJxDsA1Px/V7s0H+4iZZmnLpIy2KISYZ7HlpiKyCHtfpbrXNYvVPpcWNN9OurSU
         AfKkes5zPn79Llf4qP4SfXy2xIaFJriN5OyYGvklCetqde9G/m7inp4Rrr0tig0/fwtr
         GssJiyGk388tr2KHBKZH1IUbCjIHgI52+GCcTJJS/FjFXyJiYTGkbSmHbHxahgUzV5bR
         VBsQ==
X-Gm-Message-State: AB4q+uHl/41RTpHxMY3yOTO3MnBmQ/4fUBk09ZxSuvw8LjuMMLDNaZcT
	78R11KUcV6al4fVS1sXgnlip8QNQkuReF0PIfn2+coeYdlzT0gpzfCOupqBt3Q+tljqe9FxnC1I
	LC6BseIU=
X-Gm-Gg: AZFdTZe01O/jmPkhShXJQcE3vUvRZva4fZnMJDMdIHiFa4Hbdgjsy1/AmTSuxM58U6I
	S+DAsi+n7aMIPWlYWjAbpswFxfY2zgJls/OnGbNt5ZryLhdlV0pTtbfpEdpR/Mu8BgoSHpexr1d
	IJmJNSG8ScqeprJwEecXfVVXc7gW/vzs/H7xddPhZAfCrM9KAgEZUJL3DzVLA+1hhjA5Az9tpCU
	Bez+gYyHEoK0B7TVrj/IbbGblbfRLxh0V3aKpN942sFcM8dpYoiJyE5B+g+4DHSiF1XS6C3KFmy
	FjBe7BI/0ukjWU0LUvRytAYbgnO2DXd7qIhHwusiRJu9ZbsJ9FfcNAxs9/DirBGnfsSHwvgb8aH
	UnhnOztTlu3Iujl0U+ZfjM4K7SfRfaH9L4ddhIA2LEkwjBE3uwgTJxUrsIs5M7BH8oBpIfA14ZU
	k4OAqZsdlJ/VP0BWBFyu8L/9YruJ/oRmA+m5FhZL+tcZrjwXFVs0mM5hJLCya4RSAPpOuuZjlr0
	aZCCcC/4UsUcDbNBJBbx7xeEH4K0R/liQksYQKcxsW5XRaPKErJhy13ptQWWkuH2TZHX6q9mA2p
	nAJjrhGnJB1f+PJsu6355zRyedYzmkvpTGSU1Kv77O0EhWIKecILVzUwjOjeHfm98gEOb5/PW9I
	D9759wbDpCD1b6BYU6HzPutcBOGlvjX64OxOo3RP+Y5w2w7q9mlc/qUSk/swcUEjayOupGxc=
X-Received: by 2002:a05:600d:8402:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd93ef2745mr3744015e9.21.1797377975727;
        Tue, 15 Dec 2026 15:39:35 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.35
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:35 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 01/78] cups: Fix CVE-2026-55453
Date: Wed, 16 Dec 2026 00:37:56 +0100
Message-ID: <cede9bb5778d8eb78b313bdcdf2f95d5c104b179.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252958
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix referenced in [2], using the commit
shown in [1].

[1] https://github.com/OpenPrinting/cups/commit/d41cf0616688721e9d435d54118c4c8a36ed596a
[2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-7hqf-mfhx-7r3v

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/cups/cups.inc           |  1 +
 .../cups/cups/CVE-2026-55453.patch            | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-55453.patch

diff --git a/meta/recipes-extended/cups/cups.inc b/meta/recipes-extended/cups/cups.inc
index 9f5d5fe7261..c635e950151 100644
--- a/meta/recipes-extended/cups/cups.inc
+++ b/meta/recipes-extended/cups/cups.inc
@@ -25,6 +25,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/cups-${PV}-source.tar.gz \
            file://CVE-2026-27447-regression_p1.patch \
            file://CVE-2026-27447-regression_p2.patch \
            file://CVE-2026-41079.patch \
+           file://CVE-2026-55453.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/OpenPrinting/cups/releases"
diff --git a/meta/recipes-extended/cups/cups/CVE-2026-55453.patch b/meta/recipes-extended/cups/cups/CVE-2026-55453.patch
new file mode 100644
index 00000000000..f1cd4861344
--- /dev/null
+++ b/meta/recipes-extended/cups/cups/CVE-2026-55453.patch
@@ -0,0 +1,45 @@
+From 38ca699a2c7e1884ba02f28968b5d47852beaeb1 Mon Sep 17 00:00:00 2001
+From: Michael R Sweet <msweet@msweet.org>
+Date: Fri, 12 Jun 2026 14:45:48 -0400
+Subject: [PATCH] Sanitize IPP attribute strings.
+
+CVE: CVE-2026-55453
+Upstream-Status: Backport [https://github.com/OpenPrinting/cups/commit/d41cf0616688721e9d435d54118c4c8a36ed596a]
+
+Backport Changes:
+- Omit the CHANGES.md release-note hunk for the newer upstream release.
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ backend/ipp.c | 8 +++++++-
+ 1 file changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/backend/ipp.c b/backend/ipp.c
+index 08a41efe..f1c1fa12 100644
+--- a/backend/ipp.c
++++ b/backend/ipp.c
+@@ -66,6 +66,7 @@ typedef struct _cups_monitor_s		/**** Monitoring data ****/
+ /*
+  * Globals...
+  */
++
+ #if defined(HAVE_GSSAPI) && defined(HAVE_XPC)
+ static pid_t		child_pid = 0;	/* Child process ID */
+ #endif /* HAVE_GSSAPI && HAVE_XPC */
+@@ -3125,7 +3126,12 @@ quote_string(const char *s,		/* I - String */
+         break;
+     }
+ 
+-    *qptr++ = *s++;
++    if ((*s & 255) < ' ' || *s == 127)
++      *qptr++ = ' ';
++    else
++      *qptr++ = *s;
++
++    s ++;
+   }
+ 
+   *qptr++ = '\"';
+-- 
+2.35.6
+
