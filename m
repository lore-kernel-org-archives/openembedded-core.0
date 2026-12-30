Received: from rcdn-iport-8.cisco.com (rcdn-iport-8.cisco.com [173.37.86.79])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10240.1798608380777873827
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:26:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=WHilB8TN;
 spf=pass (domain: cisco.com, ip: 173.37.86.79, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1240; q=dns/txt;
  s=iport01; t=1798608381; x=1799817981;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=WDygMftQP5tSkNnlNRmEH2iPpKrNCyvUgBgWTSGsU+Y=;
  b=WHilB8TNoo3oF3nolfQvg4KHuotcmfw4/HnrKDZyT4GhJu2sqGimf8bh
   l90qYDzi+VhTgQcV8h3CC/fH+6eyTZc/fxaB/ohAtq2wIXq60NfXLsG0g
   6RUqj7BOrA1j8Vb1Z+LLYSQU5sFhiZurMfSXC/BX6uh8fVciZ7EeOk7C3
   oK/FxUqzLye/uNJxMLPpDAzLF2mc6BTGsA3WFEjdXfqYqU9RxRaq/Ip7z
   jpgFJmpk5iznJFmGewFaJL976g62nB24klpIbtL6bO76hcUqx90eXZAKS
   7iYbB9Z3cbdHNRzBNJijq1E1hx0DFx5Y/Koi3D74GdGyUYXDMQjKbhr7N
   Q==;
X-CSE-ConnectionGUID: oL7gFq8/QcmTs1Rj9zdtWw==
X-CSE-MsgGUID: JUVi7A66QbWoAWQPoqxtrw==
X-IPAS-Result: =?us-ascii?q?A0BDAgCilDRr/5H/Ja1aHgE8DAILgWWCV3VhQkkDlCmCJ?=
 =?us-ascii?q?J4pgX4LAQEBDzAUBAEBhQUCjioCJjQJDgECBgUBAQEBAQoBAQUBAQECAQcFg?=
 =?us-ascii?q?Q4Thk8NkBMCAQMyARgBPSAxKysZgwIBgnQCARG5LoIsgQGDKQE/AkNQ2zQBC?=
 =?us-ascii?q?xQBgTiFQogqdQGFACcbG4FygRWDaoEFhAuFeQSCInoSjl6MCUiBHgNZLAFVE?=
 =?us-ascii?q?w0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdQKCU?=
 =?us-ascii?q?IIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYAgCDQxxO?=
 =?us-ascii?q?RAwHCQvBRcmPBsHgQwnHBoWDgIlBhMfC4EAGAUHZgcVJyhHDUgRLDcVGQQ+b?=
 =?us-ascii?q?geVbXiCL4EOLAQcgWUnpXWhEQoog3uMJpU8GjOqcwuYfY4LllWEa4FoPIFZc?=
 =?us-ascii?q?BWDIglKGQ+OOYNrwx4kNQ4vAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:Cfy1F6031a55E35/+vbD5YJwkn2cJEfYwER7XKvMYLTBsI5bpzQDy
 zRMXm3UaKzYZDahL9F/YYziox4Pu5aDndBlSlRk3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQuYzpPg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGC2VpMqMBqqFOCmRy7
 qUiKmEfYgy8mLfjqF67YrEEasULNsLnOsYb/3pn1zycVaZgSpHYSKKM7thdtNsyrpkRRrCFO
 IxDNGcpNUidC/FMEg9/5JYWlfywj2P6eidwo1OOrq1x6G/WpOB0+OWwaoqOIYfTGq25mG66m
 1zHoE2nXCgQC9u29gO99Wu8mvXQyHaTtIU6UefQGuRRqFqLy2oeDRcbWVe2rbyyjVSzc9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHsg/IHc8BbH+t/7ESGzbDZpl7JQGMFVTVGLtchsafaWAAX6
 7NApPuxbRQHjVFfYSj1Gmu8xd9qBRUoEA==
IronPort-HdrOrdr: A9a23:K8nsGKHoAWQfn7HlpLqExMeALOsnbusQ8zAXPidKOHhom6Oj+f
 xG8M536fawskdzZJhCo6HkBED/exLhHPdOiOF7V4tKHjOW2ldAR7sM0WKN+VHd8lXFltJ15O
 NHb7V0DsH2ABxRiMb35xT9LvMbqeP3l5xBQYzlvg5QpcYAUdAH0ztE
X-Talos-CUID: =?us-ascii?q?9a23=3AuotRoGlEgkPXEClHvtruNwQPTAnXOXr5k3j+Oh/?=
 =?us-ascii?q?/MG1sdKbMc13B6q94rNU7zg=3D=3D?=
X-Talos-MUID: 9a23:fxRSOQtsIixBgX0zfs2npgxcNZhBvfqXAn8KuKo/g86dJTBqJGLI
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="552833317"
Received: from rcdn-l-core-08.cisco.com ([173.37.255.145])
  by rcdn-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:26:20 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-08.cisco.com (Postfix) with ESMTPS id 26F07180001E5
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:20 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 76FD6CBF22E; Tue, 29 Dec 2026 21:26:19 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH v2 06/09] openssh: Ignore CVE-2026-106588
Date: Tue, 29 Dec 2026 21:26:06 -0800
Message-Id: <20261230052609.3623151-7-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230052609.3623151-1-asparmar@cisco.com>
References: <20261230052609.3623151-1-asparmar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-08.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253816
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

Analysis:
- This issue requires OpenSSH built with the macOS 27 or later SDK.
- Blacksail targets Linux and cannot select the Darwin sandbox.

Reference:
[1] https://ubuntu.com/security/CVE-2026-106588

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 meta/recipes-connectivity/openssh/openssh_10.5p1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
index 738c34f..f4c3ad6 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
@@ -49,6 +49,7 @@ CVE_STATUS[CVE-2026-3497] = "not-applicable-platform: Only affects GSSAPI Key Ex
 CVE_STATUS[CVE-2026-55653] = "not-applicable-platform: Only applies to RHEL FIPS patches."
 CVE_STATUS[CVE-2026-55654] = "not-applicable-platform: Only applies to RHEL patches."
 CVE_STATUS[CVE-2026-55655] = "not-applicable-platform: Only applies to RHEL patches."
+CVE_STATUS[CVE-2026-106588] = "not-applicable-platform: Requires the macOS 27 or later SDK and Darwin sandbox; this recipe targets Linux."
 
 PAM_SRC_URI = "file://sshd"
 
-- 
2.35.6

