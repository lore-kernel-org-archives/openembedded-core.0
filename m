Received: from rcdn-iport-9.cisco.com (rcdn-iport-9.cisco.com [173.37.86.80])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10242.1798608380810238287
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:26:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=LZ3adnBX;
 spf=pass (domain: cisco.com, ip: 173.37.86.80, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5968; q=dns/txt;
  s=iport01; t=1798608380; x=1799817980;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=37LkkaR3cQtu0tKXbODyR8lEwnatVKJltPrugdfknbY=;
  b=LZ3adnBXXIA9Cy0C2NEYOkkohZELDxiI9wWDq2/noZnEqsWC8sJ+Z+Vp
   i/CSNscXgwPMq619UrzI7ggslREEwqSW9dFpnBWldmpjob3oeGwZlASOM
   UP//Dh2J+0ZngglJFyy1ekIiE7naoL3fKVDtqrl1zadjHwiRbmPzgC3HF
   nYZ+Q28LvI+pparlIo/f37RviLJ15SaSBmYBfHgZ6zinsu5CeqP+S8SMT
   pMFcOeJ4bpF2myG37gAKy0sZstTcOVMPkwi0VnRWjcX7Ml2YxOa7QDGuS
   RD636xph/w+7t2xVVifyB43gJ2y0e16laAI80Uf7g19AeAWRcxSrJap0X
   g==;
X-CSE-ConnectionGUID: L+x8XzRaQH6JmFqkGmrdMw==
X-CSE-MsgGUID: zAHKmszrRDGDhCqcTG6NKg==
X-IPAS-Result: =?us-ascii?q?A0BHAgCilDRr/5T/Ja1aglmCV3VhQkkDhFaPU4IhA54pg?=
 =?us-ascii?q?X4LAQEBDzcNBAEBhD9GAo4qAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE?=
 =?us-ascii?q?4ZPDZASAQIBAyMECwEYAT0cAwECAwImAgIrIwgZgwIBgnQCARG5Lnp/M4EBg?=
 =?us-ascii?q?ykBPwJDUNs0AQsUAYEKLoVCgyIBhQddGAGFACcbG4FygRWDaoEFgVwCA4U5g?=
 =?us-ascii?q?moEgiJ6EoFUHoxsAoFFikJIgQIcA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F?=
 =?us-ascii?q?y9YGwYFgRyBHoESgQNbgSsmXiGBBoF1AoJQggACAUZBDgdFUwklQxJHJCIIE?=
 =?us-ascii?q?gkBExosCoEaNTwJJj8VDGcLGgVgCAINDHE5EDAcJC8FFyY8GweBDCccGhYOA?=
 =?us-ascii?q?iUGEx8LgQAYBQdmBxUnKEcNSBEsNxUZBD0BbgeVbXiCDyBZNQEHDBiBNHiTN?=
 =?us-ascii?q?ZJAoREKKIN7jCaVPBozqnMLmH2OC5U7gRqEa4FoPIFZcBWDIglKGQ+OOYNrh?=
 =?us-ascii?q?RO+CyQ1CwMvAQEHAgcOAwuBaJAAKoFWAQE?=
IronPort-Data: A9a23:FUwu+6C8mx5BlhVW/3jiw5YqxClBgxIJ4kV8jS/XYbTApGlx0zJVy
 WVKC2rVMv6JMDT8ft91PIuz9E8E6JbUn9dgOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX/imYvWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE57Z+XHEkB4Qh2rhVBE9X9
 tMdMjwocUXW7w626OrTpuhEnM8vKozveYgYoHwllGifBvc9SpeFSKLPjTNa9G5v3YYVQrCEO
 pdfMGY/BPjDS0Un1lM/AYkmlf2tj2PXeDxDo1XTrq0yi4TW5FEviOCwaIONILRmQ+1Ht2a7o
 3nU5V7VLT0aH8WU9RXb1FGj07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR6wpuO0okq/QM5Eb
 UsM9ywjqKI/+ECmQp/6RRLQnZKflgQXV9wVF6gx7xuAj/ONpQ2YHWMDCDVGbbTKqfMLeNDj7
 XfR9/uBONClmOb9pa61nltMkQ6PBA==
IronPort-HdrOrdr: A9a23:E0ANHq3zCJ7UKYqhlMyr1QqjBJAkLtp133Aq2lEZdPUzSL3+qy
 nOpoV+6faaslgssR0b9OxofZPwIk80lqQFhLX5Q43CYOCOggLBR+tfBMnZsl/d8kbFmdK1u5
 0NT0EHMr3NJGk/q9rm6w+lFNtl6tyG/Ke0wdr69R5WPGdXg2UK1XYANu5deXcGPTV7OQ==
X-Talos-CUID: =?us-ascii?q?9a23=3A7m/6uGn31oYEhJfJocO4FAggDDDXOVme3CfgMXW?=
 =?us-ascii?q?xMEY3ari7UFy//blottU7zg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AS08bxg16mXZ2SAkYz/jc/ETyGjUj8Y2OK0UWg48?=
 =?us-ascii?q?8l+aoNQdpMAuy0hKUTdpy?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="560050102"
Received: from rcdn-l-core-11.cisco.com ([173.37.255.148])
  by rcdn-iport-9.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:26:19 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-11.cisco.com (Postfix) with ESMTPS id C0C231800016B
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:19 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 6B5CFCBF222; Tue, 29 Dec 2026 21:26:19 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH v2 03/09] openssh: Fix CVE-2026-106587
Date: Tue, 29 Dec 2026 21:26:03 -0800
Message-Id: <20261230052609.3623151-4-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230052609.3623151-1-asparmar@cisco.com>
References: <20261230052609.3623151-1-asparmar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-11.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253811
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

Backport the scalar Match-option "none" fix [1] cited by the advisory
[2]; this fix shipped in OpenSSH 10.6p1. Separately backport the later
post-10.6p1 upstream follow-up [3], which clears singleton "none"
RevokedKeys and ChannelTimeout arrays before pre-authentication use.

[1] https://github.com/openssh/openssh-portable/commit/526fd2771342f36142099bec82c49ce0457c5016
[2] https://ubuntu.com/security/CVE-2026-106587
[3] https://github.com/openssh/openssh-portable/commit/e7b23fc20f9d8dbbadddae5f6015c622a7af19f6

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 .../openssh/openssh/CVE-2026-106587_p1.patch  | 57 +++++++++++++++++++
 .../openssh/openssh/CVE-2026-106587_p2.patch  | 48 ++++++++++++++++
 .../openssh/openssh_10.5p1.bb                 |  2 +
 3 files changed, 107 insertions(+)
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106587_p1.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106587_p2.patch

diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587_p1.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587_p1.patch
new file mode 100644
index 0000000..1984614
--- /dev/null
+++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587_p1.patch
@@ -0,0 +1,57 @@
+From 9dd5c97d3bd307207eb9a49ecb53e21dfdc329f2 Mon Sep 17 00:00:00 2001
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
+- Preserve OpenSSH 10.5p1's existing ForceCommand and ChrootDirectory
+  handling, which already clears "none" after authentication. This
+  limits the backport to the affected pre-authentication options;
+  undefine CLEAR_ON_NONE after its final use.
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ servconf.c | 17 +++++++++++++++++
+ 1 file changed, 17 insertions(+)
+
+diff --git a/servconf.c b/servconf.c
+index ac0c31d..79afa7c 100644
+--- a/servconf.c
++++ b/servconf.c
+@@ -3949,6 +3949,23 @@ copy_set_server_options(ServerOptions *dst, ServerOptions *src, int preauth)
+ 	/* Arguments that accept '+...' need to be expanded */
+ 	assemble_algorithms(dst);
+ 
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
++
+ 	/*
+ 	 * The only things that should be below this point are string options
+ 	 * which are only used after authentication.
diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587_p2.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587_p2.patch
new file mode 100644
index 0000000..e796e28
--- /dev/null
+++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587_p2.patch
@@ -0,0 +1,48 @@
+From c5db3fe0103067a58f57c474d80c9d537a05b757 Mon Sep 17 00:00:00 2001
+From: "djm@openbsd.org" <djm@openbsd.org>
+Date: Fri, 30 Oct 2026 03:28:03 +0000
+Subject: [PATCH] upstream: make `RevokedKeys none` inside a `Match` block do
+ what
+
+it is supposed to do, rather than try to load a file called `none`, fail and
+refuse all connections
+
+Anthropic ANT-2026-NBFF2HDP
+
+OpenBSD-Commit-ID: 92eeae14cfa82d155135433be2df131e3b5582f8
+
+CVE: CVE-2026-106587
+Upstream-Status: Backport [https://github.com/openssh/openssh-portable/commit/e7b23fc20f9d8dbbadddae5f6015c622a7af19f6]
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ servconf.c | 13 +++++++++++++
+ 1 file changed, 13 insertions(+)
+
+diff --git a/servconf.c b/servconf.c
+index 79afa7c..e26dd7d 100644
+--- a/servconf.c
++++ b/servconf.c
+@@ -3961,9 +3961,22 @@ copy_set_server_options(ServerOptions *dst, ServerOptions *src, int preauth)
+ 			v = NULL; \
+ 		} \
+ 	} while(0)
++#define CLEAR_ON_NONE_ARRAY(v, nv, none) \
++	do { \
++		if (dst->nv == 1 && \
++		    strcasecmp(dst->v[0], none) == 0) { \
++			free(dst->v[0]); \
++			free(dst->v); \
++			dst->v = NULL; \
++			dst->nv = 0; \
++		} \
++	} while (0)
+ 	CLEAR_ON_NONE(dst->authorized_principals_file);
+ 	CLEAR_ON_NONE(dst->trusted_user_ca_keys);
+ 	CLEAR_ON_NONE(dst->banner);
++	CLEAR_ON_NONE_ARRAY(channel_timeouts, num_channel_timeouts, "none");
++	CLEAR_ON_NONE_ARRAY(revoked_keys_files, num_revoked_keys_files, "none");
++#undef CLEAR_ON_NONE_ARRAY
+ #undef CLEAR_ON_NONE
+ 
+ 	/*
diff --git a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
index 5b546e4..4ea7fbd 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
@@ -29,6 +29,8 @@ SRC_URI = "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-${PV}.ta
            file://CVE-2026-106586_p1.patch \
            file://CVE-2026-106586_p2.patch \
            file://CVE-2026-106586_p3.patch \
+           file://CVE-2026-106587_p1.patch \
+           file://CVE-2026-106587_p2.patch \
            "
 SRC_URI[sha256sum] = "d44d28a839ea9daf969cc69150fde59910b2b39361dad81a3bd6cbd19218db11"
 
-- 
2.35.6

