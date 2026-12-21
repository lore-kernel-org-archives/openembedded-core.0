Received: from rcdn-iport-1.cisco.com (rcdn-iport-1.cisco.com [173.37.86.72])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.44469.1797831957002396430
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 21:45:57 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=RMr8Ai89;
 spf=pass (domain: cisco.com, ip: 173.37.86.72, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5049; q=dns/txt;
  s=iport01; t=1797831957; x=1799041557;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+bjpqa1I+quQNLIicZyOF45exAsZGjyN3W4AM5B9iI8=;
  b=RMr8Ai89faRioRLBZTaAwIakArGbn52h93waw4UBEV8oK0munK4uiDGs
   rzfiA8yuOkIJK7yHzLjww4grnZ9yynAlTendYSkN/KPCNOoebvuuNT0zP
   5a0k1U4FNtswA/rlhzcWjFU+mx8x/nsgZVK/AOeAB4WSWs4RG6541X6p3
   BsLKCz8zMSXGnS3JUhGHAnhLRS9TaP9H40+/c6lhHbAxmLl7OqABPWdWy
   CZfCj0E706fB+Q9k5jzoh0zw2z/agXk8TvexG/BTbyVrfYz84OgVxMkHa
   qtWRO7/ErInpjTKWDUrPx+FYvwEuBGUWw8quNJlw2Pa6CDDH0xQoMtMMU
   A==;
X-CSE-ConnectionGUID: ujGArdddRd+JXWcurhjcBg==
X-CSE-MsgGUID: zNtAjOnnQPqYVOcFFH2bYQ==
X-IPAS-Result: =?us-ascii?q?A0BFAgCkuyhr/5P/Ja1aglmCGD91YENJlk0Di2aSQ4F+C?=
 =?us-ascii?q?wEBAQ83DQQBAYUFAo4mAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE4ZPD?=
 =?us-ascii?q?ZASAQIBAycLARgBLRAcAwECLyALIwgZgwIBgjoDNwMRvFEbN4F5M4EBgykBg?=
 =?us-ascii?q?VTYTA2CWwELFAGBOIVCgwKFKF0YAYUAJxsbgXKEf4IfQgICAReIDASCInoSg?=
 =?us-ascii?q?VQejGwCgUeKGUiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcg?=
 =?us-ascii?q?R6BEoEDW4ErJl0BIYEGgXUCglCCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKg?=
 =?us-ascii?q?Ro1PAkmPxUMZwsaBWAIAg0MbzkQMBwkLwUXJjwbB4EMJxwaFg4CJQYTHwuBA?=
 =?us-ascii?q?xgFB2gHFScZAQQYDUgRLDcVGQQ+bgeVQ3iCKYEOASsggV2UKpF6oCBxCiiDe?=
 =?us-ascii?q?4wmj0CFfBozhVulGJkIjguEC5FtXSuEQIFoPIFZcBWDIglKGQ+OLhaBFAEHg?=
 =?us-ascii?q?kSCVoI9gT3ICycyAgkyAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:qscHvqJ+UxFZPIuSFE+RrJQlxSXFcZb7ZxGr2PjKsXjdYENSgzBUn
 TcfUTrXbPnYa2HzLd4iaYW+8xtQ7JWEyYUyGlEd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWQsajh8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1zDm4fJ4EU9tx7QkN+y
 vcFMjAPZTqM0rfeLLKTEoGAh+w5J8XteYdasXZ6wHSAVbAtQIvIROPB4towMDUY358VW62BI
 ZBENHw2MEuojx5nYj/7DLoyn+qsj3juehVTqUmeouw85G27IAlZjeWya4OJI43XLSlTtlS+u
 kvE2GL/OykDBeK4whSr0iimt9aayEsXX6pXTtVU7MVCmlyYxmUJBFsOSEG3oPSRjk+4RsJRL
 FES9iMyrK80skuxQbHVWAW1pnOBtBMQV9dcVuY98gylzqvP/x3fAXAJSDNEYtEquMI6Azsw2
 Te0c8jBHzdjtviRDHma7LrR9Gv0MikOJmhEbigBJecY3+TeTEgIpkqnZr5e/GSd1LUZxRmYL
 +i2kRUD
IronPort-HdrOrdr: A9a23:Hs2QIqreufkqo3M36XjLjbEaV5oJeYIsimQD101hICG9vPb2qy
 nIpoV96faaslcssR0b9OxofZPwI080lqQFhbX5Q43DYOCOggLBR+tfBMnZsljd8kbFmNK1u5
 0NT0EHMqySMXFKyeDn/QK/D9EshPOD8KyumKPi6k0Fd3ANV0mlhD0Jcjpy1SZNNXB7OaY=
X-Talos-CUID: 9a23:395tp2G98/g+jzb6qmJ69mE9AMwpfkfRj1XgHESlE2ZrQ5eaHAo=
X-Talos-MUID: 9a23:dFhQ+ggFl5KD4x4Uhuai1sMpJuF0yqaJDkY0qYw3he6PGwJQYT2stWHi
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,117,1794873600"; 
   d="scan'208";a="557314195"
Received: from rcdn-l-core-10.cisco.com ([173.37.255.147])
  by rcdn-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 21 Dec 2026 05:45:56 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-10.cisco.com (Postfix) with ESMTPS id CBB471800089A;
	Mon, 21 Dec 2026 05:45:55 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 7513FCBF204; Sun, 20 Dec 2026 21:45:55 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>,
	Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][scarthgap][PATCH v2 4/6] rsync: upgrade 3.4.2 -> 3.4.4
Date: Sun, 20 Dec 2026 21:45:50 -0800
Message-Id: <20261221054552.1558403-5-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261221054552.1558403-1-dkelaiya@cisco.com>
References: <20261221054552.1558403-1-dkelaiya@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: rcdn-l-core-10.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 05:46:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253435
Content-Type: text/plain; charset="utf-8"

From: Richard Purdie <richard.purdie@linuxfoundation.org>

Cherry pick the OE-core master commit [1] on Scarthgap.

[1] https://git.openembedded.org/openembedded-core/commit/?id=3f583855eece3b022dec3703e6622eedac0159e9

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 3f583855eece3b022dec3703e6622eedac0159e9)
Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
 ...-Add-missing-prototypes-to-function-declarations.patch | 8 ++++----
 meta/recipes-devtools/rsync/files/determism.patch         | 4 ++--
 .../rsync/files/makefile-no-rebuild.patch                 | 6 +++---
 .../rsync/{rsync_3.4.2.bb => rsync_3.4.4.bb}              | 2 +-
 4 files changed, 10 insertions(+), 10 deletions(-)
 rename meta/recipes-devtools/rsync/{rsync_3.4.2.bb => rsync_3.4.4.bb} (96%)

diff --git a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch b/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch
index e6d3578e85c..ede0238b2ef 100644
--- a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch
+++ b/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch
@@ -1,4 +1,4 @@
-From 46cbe5b70b5cbf981cf693137ac081cacbbb2e2a Mon Sep 17 00:00:00 2001
+From c05cc113f925bda645c8e51b83e9dc30b0543bad Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Mon, 29 Aug 2022 19:53:28 -0700
 Subject: [PATCH] Add missing prototypes to function declarations
@@ -50,7 +50,7 @@ index 24de64f..a787488 100644
  	if (partial_string_buf) {
  		if (partial_string_len)
 diff --git a/log.c b/log.c
-index e4ba1cc..8482b71 100644
+index b948f16..afca81d 100644
 --- a/log.c
 +++ b/log.c
 @@ -131,7 +131,7 @@ static void logit(int priority, const char *buf)
@@ -63,11 +63,11 @@ index e4ba1cc..8482b71 100644
  	int options = LOG_PID;
  
 diff --git a/main.c b/main.c
-index ccad28a..bbb09ba 100644
+index 229a889..aa158ad 100644
 --- a/main.c
 +++ b/main.c
 @@ -246,7 +246,7 @@ void read_del_stats(int f)
- 	stats.deleted_files += stats.deleted_specials = read_varint(f);
+ 	stats.deleted_files += stats.deleted_specials = read_varint_bounded(f, 0, MAX_WIRE_DEL_STAT, "deleted_specials");
  }
  
 -static void become_copy_as_user()
diff --git a/meta/recipes-devtools/rsync/files/determism.patch b/meta/recipes-devtools/rsync/files/determism.patch
index fd96b873c85..a8fee5ba0af 100644
--- a/meta/recipes-devtools/rsync/files/determism.patch
+++ b/meta/recipes-devtools/rsync/files/determism.patch
@@ -1,4 +1,4 @@
-From b810d78a9327b5b313ebc0aa1a0b155de7c10afd Mon Sep 17 00:00:00 2001
+From 32852028e95cdf78d09f1bd867f3b46b4728f9e3 Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Sun, 21 Feb 2021 09:45:48 +0000
 Subject: [PATCH] rsync: Fix a file sorting determinism issue
@@ -25,7 +25,7 @@ https://github.com/WayneD/rsync/commit/d3085f7add38a5cf833a0b31cb0637ff46c80f8d
  1 file changed, 5 insertions(+)
 
 diff --git a/Makefile.in b/Makefile.in
-index 80e9d72..a7d313c 100644
+index 0ba2d5c..b9c5438 100644
 --- a/Makefile.in
 +++ b/Makefile.in
 @@ -27,6 +27,11 @@ MKDIR_P=@MKDIR_P@
diff --git a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
index fb195b1e685..914b50a7b7e 100644
--- a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
+++ b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
@@ -1,4 +1,4 @@
-From 0608f5ebb26e2e474867bec6c3d67dfd0a7663f0 Mon Sep 17 00:00:00 2001
+From 50ef5ccd9149cee27bae29e767ff1c2e76bdc879 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Tue, 12 Apr 2016 15:51:54 +0100
 Subject: [PATCH] rsync: remove upstream's rebuild logic
@@ -13,10 +13,10 @@ Signed-off-by: Ross Burton <ross.burton@intel.com>
  1 file changed, 54 deletions(-)
 
 diff --git a/Makefile.in b/Makefile.in
-index c2fe775..80e9d72 100644
+index 79060b3..0ba2d5c 100644
 --- a/Makefile.in
 +++ b/Makefile.in
-@@ -185,60 +185,6 @@ conf: configure.sh config.h.in
+@@ -200,60 +200,6 @@ conf: configure.sh config.h.in
  .PHONY: gen
  gen: conf proto.h man git-version.h
  
diff --git a/meta/recipes-devtools/rsync/rsync_3.4.2.bb b/meta/recipes-devtools/rsync/rsync_3.4.4.bb
similarity index 96%
rename from meta/recipes-devtools/rsync/rsync_3.4.2.bb
rename to meta/recipes-devtools/rsync/rsync_3.4.4.bb
index 8fbd51f67f8..c3002a3237d 100644
--- a/meta/recipes-devtools/rsync/rsync_3.4.2.bb
+++ b/meta/recipes-devtools/rsync/rsync_3.4.4.bb
@@ -16,7 +16,7 @@ SRC_URI = "https://download.samba.org/pub/${BPN}/src/${BP}.tar.gz \
            file://determism.patch \
            file://0001-Add-missing-prototypes-to-function-declarations.patch \
            "
-SRC_URI[sha256sum] = "ff10aa2c151cd4b2dbbe6135126dbc854046113d2dfb49572a348233267eb315"
+SRC_URI[sha256sum] = "bd88cf82fa653da32314fb229136407c5c90f80d1758d8f4b091767877d8fa96"
 
 inherit autotools-brokensep
 
-- 
2.35.6
