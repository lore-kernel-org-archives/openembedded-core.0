Received: from rcdn-iport-8.cisco.com (rcdn-iport-8.cisco.com [173.37.86.79])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10560.1798610274979364610
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:57:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=P+f25PGh;
 spf=pass (domain: cisco.com, ip: 173.37.86.79, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2647; q=dns/txt;
  s=iport01; t=1798610275; x=1799819875;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=iOV2ZSrL3yOyen9yALntKUN6eu3kikeQFN+tkInJY4g=;
  b=P+f25PGhPADjysT2r7XKrSt066TwKm+Tnc5X4tylJFccHc+DFzZc4mGi
   nTucq/jT0wHjKnshx7b2HSc5F2lAi+BKXyq+eBjbgxzaBOVrVtjOgM2rF
   SZPK/uDRIHgrjhERty5FnHxN6yRa5JDmsAEyoMo2T6rmFlY7NGhNTnxPn
   K9ecD0QzFobYclLtwKWflL488j9/AjRfv4oDlbPz1gDfWndJ58WA5itnB
   dUdKE4Zg3c7nQvmPbcCgvGckEAHcj9ceOCmFEMcTM7Bjz0SpAQ/RGyGdc
   TO8kqYsokmT6fmH3lgyIUWeY7BPAmi8xTT/fz4IHowJQi6vcanTjAEeOc
   w==;
X-CSE-ConnectionGUID: FpJuA4rwRTWYbNEbNxfAPA==
X-CSE-MsgGUID: yXao46RqQUWL8g0gX0oZ+w==
X-IPAS-Result: =?us-ascii?q?A0BDAgCvnDRr/4//Ja1aglmCV3VgQ0kDlCmCJJ4pgX4LA?=
 =?us-ascii?q?QEBDzcNBAEBhD9GAo4qAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE4ZPD?=
 =?us-ascii?q?ZASAQIBAzIBGAE9HAMBAi8rIwgZgwIBgnQDEbkfgiyBAYMpAT8CQ1DbNAELF?=
 =?us-ascii?q?AGBOIVCiCpdGAGFACcbG4FyhH+BBYFcAgOCKoV5BIIiehKBVB6MbAKBRYpCS?=
 =?us-ascii?q?IEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmX?=
 =?us-ascii?q?iGBBoF1AoJQggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLG?=
 =?us-ascii?q?gVgCAINDHE5EDAcJC8FFyY8GweBDCccGhYOAiUGEx8LgQAYBQdmBxUnKEcNS?=
 =?us-ascii?q?BEsNxUZBD5uB5VteIIvgQ4BK4IspXWhEQoog3uMJpU8GjOEBKZvC5h9glmLM?=
 =?us-ascii?q?pZVhGuBaDyBWXAVgyIJShkPjjmDa4UTvhQnMgsDLwEBBwIHDgMLgWiSAAEB?=
IronPort-Data: A9a23:tTKMqKsYkPOEMLbXnI9Wqv7vGOfnVABfMUV32f8akzHdYApBsoF/q
 tZmKWvVPPnZamr2KYhxbIjio0pUvpfRztRjSlBor3w9FSMbgMeUXt7xwmUckM+xwmwvaGo9s
 q3yv/GZdJhcokf0/0nrb/656ykmiMlkf5KkYMbcICd9WAR4fykojBNnioYRj5Vh6TSDK1vlV
 eja/YuFaTdJ5xYuajhKsvjZ+Us01BjPkGpwUmIWNKgjUGD2zxH5PLpHTYmtIn3xRJVjH+LSb
 47r0LGj82rFyAwmA9Wjn6yTWhVirmn6ZFXmZtJ+AsBOszAazsAA+v9T2Mk0NS+7vw60c+VZk
 72hg3AfpTABZcUgkMxFO/VR/roX0aduoNcrKlDn2SCfItGvn3bEm51T4E8K0YIw1P5VHEgS7
 +MiFA88ZDaujcSmzpuDY7w57igjBJGD0II3oHpsy3TdSP0hW52GG/uM7t5D1zB2jcdLdRrcT
 5NGMnw0M1KaPkAJYwtMYH49tL/Aan3XcyFYoVGcv4I84nPYy0p6172F3N/9J4HQFZ4ExRrFz
 o7A13XJCxZGauaG8Ae61iKj3uD/xSTJG51HQdVU8dYv2jV/3Fc7DwUbU1a+q/S1hkOyHtlYM
 UE8/is1sbN081SmSNT4VRC0rHOI+BkGVLJt//YS8gqBzO/Qpg2eHGVBFmAHY909v8hwTjsvv
 rOUo+7U6fVUmOX9YRqgGn289Fte5QB9wbc+WBI5
IronPort-HdrOrdr: A9a23:sXzp0aPYsPXsNsBcTu2jsMiBIKoaSvp037BN7TEUdfU7SKKlfq
 yV8cjzkCWE6wr5O0tQ/OxoRpPgfZq0z/cciuMs1PWZLWvbUQCTQ72Kg7GP/9SZIU3D398Y87
 t8eK5jD9C1J117gcHmpDScKb8bsb66GGTCv5am85+rJjsaDZ1d0w==
X-Talos-CUID: 9a23:bf2fcWwbQSSv3yxWdKV9BgU6AuI4WyHH003sHH6yL0tjbq2bYGe5rfY=
X-Talos-MUID: 9a23:zbIHaglw76NDpWEgWivMdnpzBM5vv/qUEXkwrrFWtJGLBXR3CXSC2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="552839345"
Received: from rcdn-l-core-06.cisco.com ([173.37.255.143])
  by rcdn-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:57:52 +0000
Received: from sjc-ads-5245.cisco.com (sjc-ads-5245.cisco.com [10.28.23.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-06.cisco.com (Postfix) with ESMTPS id 30BC11800025B
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:57:52 +0000 (GMT)
Received: by sjc-ads-5245.cisco.com (Postfix, from userid 1887505)
	id CDDD5CBF201; Tue, 29 Dec 2026 21:57:51 -0800 (PST)
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <hthakar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose][PATCH v2 1/9] openssh: fix CVE-2026-106584
Date: Tue, 29 Dec 2026 21:57:43 -0800
Message-Id: <20261230055751.3584905-2-hthakar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230055751.3584905-1-hthakar@cisco.com>
References: <20261230055751.3584905-1-hthakar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5245.cisco.com [10.28.23.9];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.23.9, sjc-ads-5245.cisco.com
X-Outbound-Node: rcdn-l-core-06.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:58:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253826
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

This patch applies the upstream fix as referenced in [2], using the
commit shown in [1].

[1] https://github.com/openssh/openssh-portable/commit/aef20dfe30e68a469911a229b9117e7134766311
[2] https://ubuntu.com/security/CVE-2026-106584

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
---
 .../openssh/openssh/CVE-2026-106584.patch     | 36 +++++++++++++++++++
 .../openssh/openssh_10.3p1.bb                 |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106584.patch

diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106584.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106584.patch
new file mode 100644
index 0000000000..86556042e5
--- /dev/null
+++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106584.patch
@@ -0,0 +1,36 @@
+From aef20dfe30e68a469911a229b9117e7134766311 Mon Sep 17 00:00:00 2001
+From: "djm@openbsd.org" <djm@openbsd.org>
+Date: Tue, 15 Sep 2026 08:31:46 +0000
+Subject: [PATCH] upstream: Correct handling of DST when converting dates
+
+Timestamps conversion was ignoring Daylight Savings Time (DST) causing
+date conversions to be +/-1 hour under some circumstances.
+
+bz4004; from Khush Patel, ok deraadt
+
+OpenBSD-Commit-ID: bd5eb2603c04d4b5072b0e593b137a98ef75b731
+
+CVE: CVE-2026-106584
+Upstream-Status: Backport [https://github.com/openssh/openssh-portable/commit/aef20dfe30e68a469911a229b9117e7134766311]
+
+Backport Changes:
+- Omit the upstream $OpenBSD revision-header update in misc.c.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ misc.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/misc.c b/misc.c
+--- a/misc.c
++++ b/misc.c
+@@ -2591,6 +2591,7 @@ parse_absolute_time(const char *s, uint64_t *tp)
+ 		if ((tt = timegm(&tm)) < 0)
+ 			return SSH_ERR_INVALID_FORMAT;
+ 	} else {
++		tm.tm_isdst = -1;	/* mktime decides DST */
+ 		if ((tt = mktime(&tm)) < 0)
+ 			return SSH_ERR_INVALID_FORMAT;
+ 	}
+-- 
+2.43.0
diff --git a/meta/recipes-connectivity/openssh/openssh_10.3p1.bb b/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
index dfcb77f215..8bdbdcd6bd 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
@@ -35,6 +35,7 @@ SRC_URI = "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-${PV}.ta
            file://CVE-2026-73282.patch \
            file://CVE-2026-73281.patch \
            file://CVE-2026-123158.patch \
+           file://CVE-2026-106584.patch \
            "
 SRC_URI[sha256sum] = "56682a36bb92dcf4b4f016fd8ec8e74059b79a8de25c15d670d731e7d18e45f4"
 
-- 
2.35.6

