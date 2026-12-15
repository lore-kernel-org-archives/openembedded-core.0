Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1497.1797377978509864961
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=BXXQcA0Q;
 spf=pass (domain: smile.fr, ip: 209.85.221.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so936965f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377977; x=1797982777; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jlY/OOGGjuSpnmadv2NPJ3fexUp0y6BDgnGLqQCkSVA=;
        b=BXXQcA0QC+mgES3cAqWGW4fN0N3ZyFu8OXfbUVqupQlSiZtLYCqIjuOCkQzlgJcGOA
         27wwn02RjeuxgXGPS2RIsnDSCg8dyphaDkAcLm9RnoOfLSKaDV0AJhJQimuAXAFWIPON
         gv/3tGl5c0OMLrOcPc2h2qY96PWKHPV8xVBxS09laJHNHASrm0G+BBpYWRlTJyk8+eto
         AZ7Sy0fWF7JsZRJAUp6xFjonVqb6ebISeFsGMcltxla2JucJmQRf71Ea89j6K6/bKD6Q
         PMW7/Z4TrsmlXASBwyVdtc182YIjWK/a/vD9qQ5kJlzfGASr/JmKkKijpvFDutUF7TzL
         ROIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377977; x=1797982777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jlY/OOGGjuSpnmadv2NPJ3fexUp0y6BDgnGLqQCkSVA=;
        b=PH0CCwImJB4kLBExMaLh208JdPwXmmafVUp0Xjln6zYzj1q1qTUmRZTJOOf/mB+K8m
         tCrPUh2ufSMbxqXUiEd22c17tdrGzVxL4+bd/vykim8ptue5m5ZuhHs+Sd2R82OiC62I
         RRY8OYdyWFc4Y4Fr33c0ymVp/f/Ff1ulS7GlAKQO7vLC9hykHOZXasHxoZTGBghIaXSl
         TrclbPhIz0DtsLzwnpmFBAVQnj9BDOA1xIdzSsRCFQs0YEon2Mod8z5SjDttOX6WGHol
         hNDOsVbGzSV7IEcLviumuD7Uga20jOHAI0+nNDb45C/QA97MdJ3YaaUl77pZ7Ii5TY8Z
         yPjw==
X-Gm-Message-State: AB4q+uEt2IjC+IAf3WO5JjJffEbGFJV/FcxFpjmWVVcf8jPMGidEVehL
	ugGUpWUicR05DlAs1DZYoz4/lgaXBTnW9I5gE66yBcuPkLHJurhKBPIKfuuszbNteE5L44a3aSG
	SuMGwSOg=
X-Gm-Gg: AZFdTZfMUY2Lqf8yeQqhRWGtrPk0nnLn9jlH6i7r/S/e0CqGdKUYux4w3zY/Z0VtbBI
	UZ3m2e5kuFAVWPrIbTSiOs0YUJCKc2jPzP8eEC6YpYKL1N5N0cKOyfvR/3V3kQSg1gUjzA3o09d
	s+RNZv826Yk2pHLdCWQm+eB4+eP4zpGE1OFUbac1GkQrQeAhjQnX5dXV0kGsSXIj7tNliPHRWpg
	SmQVSBVoA4umuv+xlTxHqKD/gSS+jRTtMoJvRnuwZbs1TfOL9kGHgm+gzDu2x5dPE9OFNyT7peD
	EK/67u0JpcOvHfa9VWnq7SozGGQ5HwfG9Tw7EQ1mmrr8WKnQ/bO8lDklkWLgmfEcXcZ+d+JwEDV
	fm4jhhkatTCKCKsAtLl5+n8Au5DRlpgzFJjWvSaL+cZxbTx7IQaS6FlOs7m+ihKe5dYmIk7oCk3
	S7Cs9z8rfnU9+LnPEIzpB02auTTVAKREbN0Dxff+2oG4N1DR/CBjjUvf9g7m4Dy8b61kRutQgw+
	xRn9vH8mRRVbiO8XvS40nShXxzLVAkFyYfnTHn1nIDgbzMVIYEbD1/CGsN6zRmkus3zDpIGX/5b
	vd8uUithlbIsFKFdP4xmBaJ6ViEhfJmHdRXVH/uxsKzgKouh+4wxLXAV8JT0KuFvAynizDEiyy3
	p7X0H7qAAT7fon0GGInlTdNwA2wsi89KGBLmtSOP74mpZcRVqUOTk7V3dzFHiItPhplphAzM=
X-Received: by 2002:a05:6000:388:b0:4ea:2b86:794 with SMTP id ffacd0b85a97d-4ea7fc2ccbemr698543f8f.53.1797377976952;
        Tue, 15 Dec 2026 15:39:36 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.36
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:36 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 04/78] cups: Fix CVE-2026-61702
Date: Wed, 16 Dec 2026 00:37:59 +0100
Message-ID: <166710ba94c59158d44d22e1bac960a2cffc13ed.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252961
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix referenced in [2], using the commit
shown in [1].

[1] https://github.com/OpenPrinting/cups/commit/08a8a277ce2a8948a1af33552247a1ac53b72df3
[2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-gq9p-4w7m-2f5g

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/cups/cups.inc           |  1 +
 .../cups/cups/CVE-2026-61702.patch            | 76 +++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-61702.patch

diff --git a/meta/recipes-extended/cups/cups.inc b/meta/recipes-extended/cups/cups.inc
index 482eb9c85d1..dad2ce88baf 100644
--- a/meta/recipes-extended/cups/cups.inc
+++ b/meta/recipes-extended/cups/cups.inc
@@ -28,6 +28,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/cups-${PV}-source.tar.gz \
            file://CVE-2026-55453.patch \
            file://CVE-2026-55467.patch \
            file://CVE-2026-55480.patch \
+           file://CVE-2026-61702.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/OpenPrinting/cups/releases"
diff --git a/meta/recipes-extended/cups/cups/CVE-2026-61702.patch b/meta/recipes-extended/cups/cups/CVE-2026-61702.patch
new file mode 100644
index 00000000000..d2f892f406c
--- /dev/null
+++ b/meta/recipes-extended/cups/cups/CVE-2026-61702.patch
@@ -0,0 +1,76 @@
+From 2438c50c72f77c953702f0755f373d8654006f28 Mon Sep 17 00:00:00 2001
+From: Michael R Sweet <msweet@msweet.org>
+Date: Tue, 23 Jun 2026 11:00:50 -0400
+Subject: [PATCH] Validate attributes-natural-language, and normalize the
+ logging punctuation.
+
+CVE: CVE-2026-61702
+Upstream-Status: Backport [https://github.com/OpenPrinting/cups/commit/08a8a277ce2a8948a1af33552247a1ac53b72df3]
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ scheduler/ipp.c | 30 +++++++++++++++++++-----------
+ 1 file changed, 19 insertions(+), 11 deletions(-)
+
+diff --git a/scheduler/ipp.c b/scheduler/ipp.c
+index 1c9798cb..0e44ec46 100644
+--- a/scheduler/ipp.c
++++ b/scheduler/ipp.c
+@@ -295,10 +295,19 @@ cupsdProcessIPPRequest(
+         * Bad character set...
+ 	*/
+ 
+-        cupsdLogMessage(CUPSD_LOG_ERROR, "Unsupported character set \"%s\"",
+-	                charset->values[0].string.text);
+-	cupsdAddEvent(CUPSD_EVENT_SERVER_AUDIT, NULL, NULL, "%04X %s Unsupported attributes-charset value \"%s\".", IPP_STATUS_ERROR_CHARSET, con->http->hostname, charset->values[0].string.text);
+-	send_ipp_status(con, IPP_STATUS_ERROR_CHARSET, _("Unsupported character set \"%s\"."), charset->values[0].string.text);
++        cupsdLogClient(con, CUPSD_LOG_ERROR, "Unsupported \"attributes-charset\" value '%s'.", charset->values[0].string.text);
++	cupsdAddEvent(CUPSD_EVENT_SERVER_AUDIT, NULL, NULL, "%04X %s Unsupported \"attributes-charset\" value '%s'.", IPP_STATUS_ERROR_CHARSET, con->http->hostname, charset->values[0].string.text);
++	send_ipp_status(con, IPP_STATUS_ERROR_CHARSET, _("Unsupported \"attributes-charset\" value '%s'."), charset->values[0].string.text);
++      }
++      else if (language && !ippValidateAttribute(language))
++      {
++       /*
++        * Bad natural language...
++        */
++
++        cupsdLogClient(con, CUPSD_LOG_ERROR, "Bad \"attributes-natural-language\" value '%s'.", language->values[0].string.text);
++	cupsdAddEvent(CUPSD_EVENT_SERVER_AUDIT, NULL, NULL, "%04X %s Bad \"attributes-natural-language\" value '%s'.", IPP_STATUS_ERROR_BAD_REQUEST, con->http->hostname, language->values[0].string.text);
++	send_ipp_status(con, IPP_STATUS_ERROR_BAD_REQUEST, _("Bad \"attributes-natural-language\" value '%s'."), language->values[0].string.text);
+       }
+       else if (!charset || !language ||
+ 	       (!uri &&
+@@ -316,24 +325,23 @@ cupsdProcessIPPRequest(
+ 
+         if (!charset)
+ 	{
+-	  cupsdLogMessage(CUPSD_LOG_ERROR, "Missing attributes-charset attribute.");
++	  cupsdLogMessage(CUPSD_LOG_ERROR, "Missing \"attributes-charset\" attribute.");
+ 
+-	  cupsdAddEvent(CUPSD_EVENT_SERVER_AUDIT, NULL, NULL, "%04X %s Missing attributes-charset attribute.", IPP_STATUS_ERROR_BAD_REQUEST, con->http->hostname);
++	  cupsdAddEvent(CUPSD_EVENT_SERVER_AUDIT, NULL, NULL, "%04X %s Missing \"attributes-charset\" attribute.", IPP_STATUS_ERROR_BAD_REQUEST, con->http->hostname);
+         }
+ 
+         if (!language)
+ 	{
+-	  cupsdLogMessage(CUPSD_LOG_ERROR,
+-	                  "Missing attributes-natural-language attribute.");
++	  cupsdLogMessage(CUPSD_LOG_ERROR, "Missing \"attributes-natural-language\" attribute.");
+ 
+-	  cupsdAddEvent(CUPSD_EVENT_SERVER_AUDIT, NULL, NULL, "%04X %s Missing attributes-natural-language attribute.", IPP_STATUS_ERROR_BAD_REQUEST, con->http->hostname);
++	  cupsdAddEvent(CUPSD_EVENT_SERVER_AUDIT, NULL, NULL, "%04X %s Missing \"attributes-natural-language\" attribute.", IPP_STATUS_ERROR_BAD_REQUEST, con->http->hostname);
+         }
+ 
+         if (!uri)
+ 	{
+-	  cupsdLogMessage(CUPSD_LOG_ERROR, "Missing printer-uri, job-uri, or ppd-name attribute.");
++	  cupsdLogMessage(CUPSD_LOG_ERROR, "Missing \"printer-uri\", \"job-uri\", or \"ppd-name\" attribute.");
+ 
+-	  cupsdAddEvent(CUPSD_EVENT_SERVER_AUDIT, NULL, NULL, "%04X %s Missing printer-uri, job-uri, or ppd-name attribute.", IPP_STATUS_ERROR_BAD_REQUEST, con->http->hostname);
++	  cupsdAddEvent(CUPSD_EVENT_SERVER_AUDIT, NULL, NULL, "%04X %s Missing \"printer-uri\", \"job-uri\", or \"ppd-name\" attribute.", IPP_STATUS_ERROR_BAD_REQUEST, con->http->hostname);
+         }
+ 
+ 	cupsdLogMessage(CUPSD_LOG_DEBUG, "Request attributes follow...");
+-- 
+2.35.6
+
