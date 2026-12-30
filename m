Received: from rcdn-iport-4.cisco.com (rcdn-iport-4.cisco.com [173.37.86.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10561.1798610274915468643
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:57:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=MJ6+6r6q;
 spf=pass (domain: cisco.com, ip: 173.37.86.75, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1339; q=dns/txt;
  s=iport01; t=1798610275; x=1799819875;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=Iz4O2GkULLH8aTmKe15pPYA1rciCrwY8t3lmpi5mc/c=;
  b=MJ6+6r6qvIBBH8qtPEDqPQqCqPINF5atgzxsmuqm/FbaS3OMw4gZD6V5
   sOlqg4rxMW9ENRuqs1PwCtsHZf/U/mrzIvF0IS8z5VGrP92zgGtL+Ti8f
   yltvnI0CtpHr+XhRqNyI5c+TYQH6X36VjLratHj6NO1EsfGai5mQwOA9X
   qyhwikjkK/pYtFQwV/BJiY0B4FV5DfYML2BB/GXEaO0dsIOFZPhazt0rj
   YPywm1UenNKxz9IlhLXfwa0mzS7R6fzJ9EWl2NbK1AvZEbmpMgjyath50
   LMxEiwIQy0Xc5mSNC3ZtZ0GSegvQOZZRYm6DuUWzA6u4eSM1aV1EnAhGe
   w==;
X-CSE-ConnectionGUID: lOsBcXvURzCbDWB9HOfzsA==
X-CSE-MsgGUID: eyktewzZToq06PISFcFYow==
X-IPAS-Result: =?us-ascii?q?A0BCAgCvnDRr/5P/Ja1aglmCV3VgQ0kDlCmCIQOeKYF+C?=
 =?us-ascii?q?wEBAQ8wFAQBAYUFAo4qAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE4ZPD?=
 =?us-ascii?q?ZATAgEDMgEYAT0gMSsrGYMCAYJ0AxG5H4IsgQGDKQE/AkNQ2zQBCxQBgTiFQ?=
 =?us-ascii?q?ogqdQGFACcbG4FygRWDaoEFhAuFeQSCInoSgXKMbIwJSIEeA1ksAVUTDQoLB?=
 =?us-ascii?q?wWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXiGBBoF1AoJQggACA?=
 =?us-ascii?q?UZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVgCAINDHE5EDAcJ?=
 =?us-ascii?q?C8FFyY8GweBDCccGhYOAiUGEx8LgQAYBQdmBxUnKEcNSBEsNxUZBD5uB5Vte?=
 =?us-ascii?q?IIvWjQsBByBZScRpWShEQoog3uMJpU8GjOqcwuYfY4LllWEa4FoPIFZcBWDI?=
 =?us-ascii?q?glKGQ+OOYNrwycnMg4vAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:/spbuqjySpY7vMZRyOEhGS8rX161NhEKZh0ujC45NGQN5FlHY01je
 htvWj+EPa2JMGbwfNolbIvn9UoBsMeEyd81QQNvrSphHiJjpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeOULOZ82QsaDxNsfjS8EgHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUc3f1dClFQy
 MYKAzohUTrSp8W40qmSH7wEasQLdKEHPasFsX1miDWcBvE8TNWaG+PB5MRT23E7gcUm8fT2P
 pVCL2EwKk6dPlsWZgh/5JEWxI9EglH/bz1Rq1uPjaE2+GPUigd21dABNfKIJITbH5kOxhzwS
 mTu8nX6HhwFJu6jziPdrEqNvcHEsxL8R9dHfFG/3rsw6LGJ/UQUEBAQWF6xrPW1h0L7UNVFJ
 mQQ+zEytu417EGtQ9z3UhG0rXLCuQQTM+e8CMUg4w2Lj66R6AGDCy1dFnhKaccts4k9QjlCO
 kK1ou4FzAdH6NW9IU9xPJ/Ixd9uEUD59VM/WBI=
IronPort-HdrOrdr: A9a23:sT5UaaEH4skpDTSnpLqExMeALOsnbusQ8zAXPidKOHhom6Oj+f
 xG8M536fawskdzZJhCo6HkBED/exLhHPdOiOF7V4tKHjOW2ldAR7sM0WKN+VHd8lXFltJ15O
 NHb7V0DsH2ABxRiMb35xT9LvMbqeP3l5xBQYzlvg5QpcYAUdAH0ztE
X-Talos-CUID: 9a23:z4EpOmH/qunaCZwsqmJj01U+EfA7T0fP5338HGXpKUFnWqa8HAo=
X-Talos-MUID: 9a23:LjXvNAsIpGArhOL/mM2niSBhKMp38ZaSD1lVz60ngOePGx13JGLI
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="560924302"
Received: from rcdn-l-core-10.cisco.com ([173.37.255.147])
  by rcdn-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:57:52 +0000
Received: from sjc-ads-5245.cisco.com (sjc-ads-5245.cisco.com [10.28.23.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-10.cisco.com (Postfix) with ESMTPS id 927F818000243
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:57:52 +0000 (GMT)
Received: by sjc-ads-5245.cisco.com (Postfix, from userid 1887505)
	id E3C83CBF234; Tue, 29 Dec 2026 21:57:51 -0800 (PST)
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <hthakar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose][PATCH v2 6/9] openssh: Ignore CVE-2026-106588
Date: Tue, 29 Dec 2026 21:57:48 -0800
Message-Id: <20261230055751.3584905-7-hthakar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230055751.3584905-1-hthakar@cisco.com>
References: <20261230055751.3584905-1-hthakar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5245.cisco.com [10.28.23.9];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.23.9, sjc-ads-5245.cisco.com
X-Outbound-Node: rcdn-l-core-10.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:57:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253829
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

Analysis:
- This issue requires OpenSSH built with the macOS 27 or later SDK.
- Wrynose targets Linux and cannot select the Darwin sandbox.

Reference:
https://ubuntu.com/security/CVE-2026-106588

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
---
 meta/recipes-connectivity/openssh/openssh_10.3p1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-connectivity/openssh/openssh_10.3p1.bb b/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
index 39ed9adc64..76ae969b8a 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
@@ -59,6 +59,7 @@ CVE_STATUS[CVE-2026-55653] = "not-applicable-platform: Only applies to RHEL FIPS
 CVE_STATUS[CVE-2026-59998] = "${@bb.utils.contains('PACKAGECONFIG', 'kerberos', 'unpatched', 'not-applicable-config: GSSAPI/Kerberos support is disabled in the default OpenSSH configuration', d)}"
 CVE_STATUS[CVE-2026-55654] = "not-applicable-platform: Only applies to RHEL patches."
 CVE_STATUS[CVE-2026-55655] = "not-applicable-platform: Only applies to RHEL patches."
+CVE_STATUS[CVE-2026-106588] = "not-applicable-platform: Requires the macOS 27 or later SDK and Darwin sandbox; Wrynose builds OpenSSH for Linux."
 
 PAM_SRC_URI = "file://sshd"
 
-- 
2.35.6

