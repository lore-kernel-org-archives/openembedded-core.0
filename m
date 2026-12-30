Received: from rcdn-iport-3.cisco.com (rcdn-iport-3.cisco.com [173.37.86.74])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10558.1798610273233667334
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:57:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=OfsQS2Ik;
 spf=pass (domain: cisco.com, ip: 173.37.86.74, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=3640; q=dns/txt;
  s=iport01; t=1798610273; x=1799819873;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=FKVp+WLT1lBxYqxv5dnxsgDC2LBA5fTvmZ8b3ZPXdEo=;
  b=OfsQS2IkKcyvo7XiD3MZDPn38Ln9323pn4LECDBzGAxzRNFXCDNcO/+I
   8om0KgFXXQek+l2AOsZjIf1AFYEMCtkXKRWBre3WnvIqTnt9LVMpzxHU4
   uOUFEUDfUNSZp/+k5oNXMj0tzlRwCZUQ2+IXdD2k6o3NXCxmNBMlkisv+
   1OtofNJ6VXhNhy9gpiizq9igMf9nwTSCrG+yj7NxCbWElJ+4vlo7ZCvTQ
   T4C2GLrPxj7qHHjhFA2m9YTLxbcW4+38I5CCJxW4M3/r/9ye2yyyro2p4
   9sf5pCSqVOj4yh+7+f8bmY/4TU9erfYQy0WoR/mJSj6xbVH6l+xkNmaZg
   Q==;
X-CSE-ConnectionGUID: OMhh82nnQy+oiVGGZxgyUg==
X-CSE-MsgGUID: w0lAB80DTuyMLi2Vd3eR2w==
X-IPAS-Result: =?us-ascii?q?A0BHAgAlnDRr/47/Ja1aglmCV3VgQ0kDhFaPU4IhA54pg?=
 =?us-ascii?q?X4LAQEBDzcNBAEBhD9GAo4qAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE?=
 =?us-ascii?q?4ZPDZASAQIBAyMECwEYAT0cAwECAwImAgIrIwgZgwIBgnQDEbkfen8zgQGDK?=
 =?us-ascii?q?QE/AkNQ2zQBCxQBgQouhUKDIgGFB10YAYUAJxsbgXKBFYNqgQWBXAIDhTmCa?=
 =?us-ascii?q?gSCInoSgVQejGwCgUWKQkiBAhwDWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXL?=
 =?us-ascii?q?1gbBgWBHIEegRKBA1uBKyZeIYEGgXUCglCCAAIBRkEOB0VTCSVDEkckIggSC?=
 =?us-ascii?q?QETGiwKgRo1PAkmPxUMZwsaBWAIAg0McTkQMBwkLwUXJjwbB4EMJxwaFg4CJ?=
 =?us-ascii?q?QYTHwuBABgFB2YHFScoRw1IESw3FRkEPQFuB5VteIIvWTUBExiBNHiTNZJAo?=
 =?us-ascii?q?REKKIN7jCaVPBozhASmbwuYfYJZizKVOzJohGuBaDyBWXAVgyIJShkPjjmDa?=
 =?us-ascii?q?4UTvhQnMgsDLwEBBwIHDgMLgWiSAAEB?=
IronPort-Data: A9a23:eA4oFq2Eb7b7D5rCAvbD5YVwkn2cJEfYwER7XKvMYLTBsI5bpzcFz
 GAfCmrSaPmKY2P9fY1/atu380NV78LSndE2GwA/3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQuYzpPg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGK2Q2Pd1C/OBOECJJ9
 MI3BwIdYQG+iLfjqF67YrEEasULNsLnOsYb/3pn1zycVatgSpHYSKKM7thdtNsyrpkRRrCFO
 IxDNGcpNUiaC/FMEg9/5JYWnPuoj3r2aRVTqUmeouw85G27IAlZjea0a4uMKoTaLSlTtlnAo
 kvsrzzVPgwLEfiekwSJqX+W3PCayEsXX6pXTtVU7MVCh0WewGEWAhAaWVa35PK+kEOWX9NEN
 1dS/TIjq6U3/kGnQtTxGRqirxa5UgU0QdFcFag+rQqK0KeRu1vfDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9EBpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:nvu9PK1fomeP9pIfqVz5qAqjBJAkLtp133Aq2lEZdPUzSL3+qy
 nOpoV+6faaslgssR0b9OxofZPwIk80lqQFhLX5Q43CYOCOggLBR+tfBMnZsl/d8kbFmdK1u5
 0NT0EHMr3NJGk/q9rm6w+lFNtl6tyG/Ke0wdr69R5WPGdXg2UK1XYANu5deXcGPTV7OQ==
X-Talos-CUID: 9a23:cz6fBW8s/n026DK3Y3OVv2kxGsB1KHvb9WaTJE6GJklbWLKEdFDFrQ==
X-Talos-MUID: =?us-ascii?q?9a23=3Ab0yylw+EN00Ai6Z/VbAuUgWQf9gw542EWBghrYg?=
 =?us-ascii?q?Xnu2FbxJ8YDqn1iviFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="561391808"
Received: from rcdn-l-core-05.cisco.com ([173.37.255.142])
  by rcdn-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:57:52 +0000
Received: from sjc-ads-5245.cisco.com (sjc-ads-5245.cisco.com [10.28.23.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-05.cisco.com (Postfix) with ESMTPS id 36A0F18000225
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:57:52 +0000 (GMT)
Received: by sjc-ads-5245.cisco.com (Postfix, from userid 1887505)
	id D695BCBF203; Tue, 29 Dec 2026 21:57:51 -0800 (PST)
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <hthakar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose][PATCH v2 3/9] openssh: fix CVE-2026-106587
Date: Tue, 29 Dec 2026 21:57:45 -0800
Message-Id: <20261230055751.3584905-4-hthakar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230055751.3584905-1-hthakar@cisco.com>
References: <20261230055751.3584905-1-hthakar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5245.cisco.com [10.28.23.9];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.23.9, sjc-ads-5245.cisco.com
X-Outbound-Node: rcdn-l-core-05.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:58:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253820
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

This patch applies the upstream fix as referenced in [2], using the
commit shown in [1].

[1] https://github.com/openssh/openssh-portable/commit/526fd2771342f36142099bec82c49ce0457c5016
[2] https://ubuntu.com/security/CVE-2026-106587

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
---
 .../openssh/openssh/CVE-2026-106587.patch     | 59 +++++++++++++++++++
 .../openssh/openssh_10.3p1.bb                 |  1 +
 2 files changed, 60 insertions(+)
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106587.patch

diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587.patch
new file mode 100644
index 0000000000..ea1798fda1
--- /dev/null
+++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587.patch
@@ -0,0 +1,59 @@
+From 526fd2771342f36142099bec82c49ce0457c5016 Mon Sep 17 00:00:00 2001
+From: "djm@openbsd.org" <djm@openbsd.org>
+Date: Wed, 16 Sep 2026 00:35:09 +0000
+Subject: [PATCH] upstream: Correctly handle some options that accept "none"
+
+Some options, including AuthorizedPrincipalsFile were documented as accepting
+"none" as a way to disable them, however when overriddes by a ssh_config(5)
+Match keyword, this argument was being interpreted as a literal file.
+
+With Chris Rohlf in collaboration with Claude and Anthropic Research
+
+ok markus, deraadt
+
+OpenBSD-Commit-ID: 802f3a7695eba20924c05e500b0ecd34ec877756
+
+CVE: CVE-2026-106587
+Upstream-Status: Backport [https://github.com/openssh/openssh-portable/commit/526fd2771342f36142099bec82c49ce0457c5016]
+
+Backport Changes:
+- Omit the upstream $OpenBSD revision-header update in servconf.c.
+- OpenSSH 10.3p1 already clears "none" for ForceCommand and
+  ChrootDirectory after authentication. Keep that cleanup and use
+  CLEAR_ON_NONE for AuthorizedPrincipalsFile, TrustedUserCAKeys, and
+  Banner before the pre-authentication return. Undefine the macro
+  after its last use.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ servconf.c | 16 ++++++++++++++++
+ 1 file changed, 16 insertions(+)
+
+diff --git a/servconf.c b/servconf.c
+--- a/servconf.c
++++ b/servconf.c
+@@ -2884,6 +2884,22 @@ copy_set_server_options(ServerOptions *dst, ServerOptions *src, int preauth)
+ 
+ 	/* Arguments that accept '+...' need to be expanded */
+ 	assemble_algorithms(dst);
++	/*
++	 * These options may be "none" to clear a global setting.  They are
++	 * consulted before authentication, so they must be cleared here
++	 * rather than in the post-auth section below.
++	 */
++#define CLEAR_ON_NONE(v) \
++	do { \
++		if (option_clear_or_none(v)) { \
++			free(v); \
++			v = NULL; \
++		} \
++	} while(0)
++	CLEAR_ON_NONE(dst->authorized_principals_file);
++	CLEAR_ON_NONE(dst->trusted_user_ca_keys);
++	CLEAR_ON_NONE(dst->banner);
++#undef CLEAR_ON_NONE
+ 
+ 	/*
+ 	 * The only things that should be below this point are string options
+-- 
+2.43.0
diff --git a/meta/recipes-connectivity/openssh/openssh_10.3p1.bb b/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
index 9941487026..6037efb62c 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
@@ -39,6 +39,7 @@ SRC_URI = "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-${PV}.ta
            file://CVE-2026-106586_p1.patch \
            file://CVE-2026-106586_p2.patch \
            file://CVE-2026-106586_p3.patch \
+           file://CVE-2026-106587.patch \
            "
 SRC_URI[sha256sum] = "56682a36bb92dcf4b4f016fd8ec8e74059b79a8de25c15d670d731e7d18e45f4"
 
-- 
2.35.6

