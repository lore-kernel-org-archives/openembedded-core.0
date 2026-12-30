Received: from rcdn-iport-7.cisco.com (rcdn-iport-7.cisco.com [173.37.86.78])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10241.1798608380785624145
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:26:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=AxPQ7GmP;
 spf=pass (domain: cisco.com, ip: 173.37.86.78, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=3388; q=dns/txt;
  s=iport01; t=1798608380; x=1799817980;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=QTxuwwHWo6K8IrkPAL+Sjt/fjTByrV5jld/WITl/ia4=;
  b=AxPQ7GmPWoTSIBOYhUIpwFbMoO9WbhZfJMut4Pgy1VlsOJ5YiGUszE22
   Yh0Jpas8G7UkPx9qniYCuscWd9WvYrrUbBZOehKwmoSLROfsopaE71JQs
   VSa4hd9f/OW6TrRftJKp5WTSAR+D9akp1DIFQyxi6cpS3UKugaRl509HU
   z8si3gY8vfQh85qZnXWsqfAA2kVJkQnMx+KGfTn5M72aT1ucPafjLDNMy
   jeIZjI9ZN0e/tMUGW00KRoi6coHOMCQLvHLUJdW5jbjtu05vCyY1loOl6
   Sd1WXiOhhV4krhsUvIPMOPPJHl/ffpbog8u7ZhzrekkBNzin1sre1ipe3
   Q==;
X-CSE-ConnectionGUID: CM6HkNk/TgyK4MXzo3Wafw==
X-CSE-MsgGUID: 3RHgGIeZTgC2PoRlcWBMuQ==
X-IPAS-Result: =?us-ascii?q?A0BEAgCilDRr/5H/Ja1aglmCV3VhQkkDlCmCIQOeKYF+C?=
 =?us-ascii?q?wEBAQ83DQQBAYQ/RgKOKgImNAkOAQIGBQEBAQEBCgEBBQEBAQIBBwWBDhOGT?=
 =?us-ascii?q?w2QEgECAQMyARgBPRwDAQIvKyMIGYMCAYJ0AgERuS6CLIEBgykBPwJDUNs0A?=
 =?us-ascii?q?QsUAYE4hUKIKl0YAYUAJxsbgXKEf4EFgVwCA4gjBIIiehKBVB6MbAKBRYpCS?=
 =?us-ascii?q?IEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmX?=
 =?us-ascii?q?iGBBoF1AoJQggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLG?=
 =?us-ascii?q?gVgCAINDHE5EDAcJC8FFyY8GweBDCccGhYOAiUGEx8LgQAYBQdmBxUnKEcNS?=
 =?us-ascii?q?BEsNxUZBD5uB5VteIItAnsTASuBbECldaERCiiDe4wmlTwaM6pzC5h9jguWV?=
 =?us-ascii?q?YRrgWg8gVlwFYMiCUoZD445g2uFE74LJDULAy8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:1rsvUKOOvnDpQhvvrR30lsFynXyQoLVcMsEvi/4bfWQNrUon32FTn
 GBNCjyHM/6KZGv9LYwjYYi0/E5UvJCGx4NmT3M5pCpnJ55oRWUpJjg4wmPYZX76whjrFRo/h
 ykmQoCeap1yFjmM/ErF3oHJ9RFUzbuPSqf3FNnKMyVwQR4MYCo6gHqPocZh6mJTqYb/WVLlV
 e/a+ZWFZgb/gW8saQr41orawP9RlKWq0N8nlgRWicBj5Df2i3QTBZQDEqC9R1OQapVUBOOzW
 9HYx7i/+G7Dlz91Yj9yuu+mGqGiaue60Tmm0hK6aYD76vRxjnBaPpIACRYpQRw/ZwNlMDxG4
 I4lWZSYEW/FN0BX8QgXe0Ew/ypWZcWq9FJbSJSymZT78qHIT5fj695LUmE1G45fxulmIj1rx
 e4fcw8EYA/W0opawJrjIgVtrt4oIM+uOMYUvWttiGmJS/0nWpvEBa7N4Le03h9p2ZsIRqmYP
 ZdEL2MzMXwsYDUXUrsTIJslhO6yg3DlWzZZs1mS46Ew5gA/ySQsjuC3bYePKoHiqcN9xXy4q
 U3n8lbFDTpADNulzTG62Fexv7qa9c/8cMdIfFGizdZtmFCVy2kZBREaWFf+qv6jh2a6WslDM
 AoT4icooK04+UCnQ9W7WAe3yENopTYGUNZWVul/4waXx++Ms0CSB3MPSXhKb9lOWNIKeAHGH
 2Shx7vBbQGDepXMIZ5B3t94dQ+PBBU=
IronPort-HdrOrdr: A9a23:fep0M6/9j1gGQ/TKFGhuk+D0I+orL9Y04lQ7vn2ZLiYlFvBw+P
 rBoB1273LJYXMqKRIdcLO7Scy9qA3nlKKdiLN5VdzJYOClghrLEGgI1+TfKlPbdxEWjtQ86Y
 5QN45jFdb3EV92yez+4AW+DpIc5ePvytHOuQ8bpE0dND2DrMpbnmFENjo=
X-Talos-CUID: 9a23:00LGCm3cMPg6D0lPvmEsnLxfMeV7Un77zzDsLF6bVUNZWrrOdlae5/Yx
X-Talos-MUID: =?us-ascii?q?9a23=3ArbXmAQyhMRQ/LRrTdxAOWKnorrmaqP+UKE8isJg?=
 =?us-ascii?q?0h8avbxR3ATOWsx6SX7Zyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="560255285"
Received: from rcdn-l-core-08.cisco.com ([173.37.255.145])
  by rcdn-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:26:19 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-08.cisco.com (Postfix) with ESMTPS id B9DD618000466
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:19 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 60F68CC2EF1; Tue, 29 Dec 2026 21:26:19 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH v2 01/09] openssh: Fix CVE-2026-106584
Date: Tue, 29 Dec 2026 21:26:01 -0800
Message-Id: <20261230052609.3623151-2-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230052609.3623151-1-asparmar@cisco.com>
References: <20261230052609.3623151-1-asparmar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-08.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253812
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

Backport the upstream DST correction [1] referenced by the CVE record
[3]. Include the later upstream negative-timestamp guard [2] because
DST conversion can move a local date before the Unix epoch. Without
the guard, parse_absolute_time() casts a negative time_t to its
unsigned certificate validity result.

[1] https://github.com/openssh/openssh-portable/commit/aef20dfe30e68a469911a229b9117e7134766311
[2] https://github.com/openssh/openssh-portable/commit/407de08cb84fe354ffc6735f1728c41f205d7987
[3] https://ubuntu.com/security/CVE-2026-106584

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 .../openssh/openssh/CVE-2026-106584.patch     | 46 +++++++++++++++++++
 .../openssh/openssh_10.5p1.bb                 |  1 +
 2 files changed, 47 insertions(+)
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106584.patch

diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106584.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106584.patch
new file mode 100644
index 0000000..81b8f57
--- /dev/null
+++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106584.patch
@@ -0,0 +1,46 @@
+From cde48ea5e2c2ed9f2d8e464c962ebcb52870e40d Mon Sep 17 00:00:00 2001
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
+- Fold the pre-epoch guard from
+  https://github.com/openssh/openssh-portable/commit/407de08cb84fe354ffc6735f1728c41f205d7987
+  into this patch; DST conversion can cross the epoch.
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ misc.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/misc.c b/misc.c
+index 517fa7a..9a5778f 100644
+--- a/misc.c
++++ b/misc.c
+@@ -2593,9 +2593,13 @@ parse_absolute_time(const char *s, uint64_t *tp)
+ 			return SSH_ERR_INVALID_FORMAT;
+ 	} else {
+ 		tm.tm_wday = -1;	/* sentinel for error */
++		tm.tm_isdst = -1;	/* mktime decides DST */
+ 		if ((tt = mktime(&tm)) == -1 && tm.tm_wday == -1)
+ 			return SSH_ERR_INVALID_FORMAT;
+ 	}
++	/* *tp is unsigned, so times before the epoch can't be represented */
++	if (tt < 0)
++		return SSH_ERR_INVALID_FORMAT;
+ 	/* success */
+ 	*tp = (uint64_t)tt;
+ 	return 0;
+-- 
+2.35.6
+
diff --git a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
index 297caac..dc1dc8e 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
@@ -25,6 +25,7 @@ SRC_URI = "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-${PV}.ta
            file://sshd_check_keys \
            file://0001-regress-banner.sh-log-input-and-output-files-on-erro.patch \
            file://CVE-2026-123158.patch \
+           file://CVE-2026-106584.patch \
            "
 SRC_URI[sha256sum] = "d44d28a839ea9daf969cc69150fde59910b2b39361dad81a3bd6cbd19218db11"
 
-- 
2.35.6

