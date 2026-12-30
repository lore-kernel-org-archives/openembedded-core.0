Received: from rcdn-iport-4.cisco.com (rcdn-iport-4.cisco.com [173.37.86.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10243.1798608380951682750
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:26:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=W15j9Fkw;
 spf=pass (domain: cisco.com, ip: 173.37.86.75, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2582; q=dns/txt;
  s=iport01; t=1798608381; x=1799817981;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=gvi+a2MfHb8J9Fk4E8D/sd4rv3cx1lvv6EKIFfYBwMI=;
  b=W15j9FkwYw6InQKRkR+BBPt9/s50E1MLWTIPmE4425Eqx1eEb/cgdO70
   4IpyhauVgdRmei2JdU/JrrdEmI8fOJcSGY8z7jdOcADn7xUvOl6X8MVW+
   tKbklDWW4WDJC5UHBjGt1pYGLuIM8X1an5pizvwiAjcQiJEf5xqLA/R2d
   VYB0bLPD8qoxisKzjyE1OBnhFqoKS0/6vT9L+le11eMNIVVftbKk7lKaA
   xCWyfM7vW5+xggdbippR3mTK669O7666+4uG2zWDkUu1gtLg/wS3UvmBP
   CsDZvUGnqRum1kC4Wr6wlOvKkBuotw7jVHR+6F0b6LGMHGSALfTWBvzqq
   g==;
X-CSE-ConnectionGUID: mKra6KWNQhGtB4DOXSSNcQ==
X-CSE-MsgGUID: bMt9uKkVQGOd7Kuu876DTg==
X-IPAS-Result: =?us-ascii?q?A0BFAgCilDRr/5D/Ja1aglmCV3VhQkkDlCmCIQOeKYF+C?=
 =?us-ascii?q?wEBAQ83DQQBAYQ/RgKOKgImNAkOAQIGBQEBAQEBCgEBBQEBAQIBBwWBDhOGT?=
 =?us-ascii?q?w2QEgECAQMnCwEYAT0cAwECLysjCBmDAgGCdAIBEbkugXkzgQGDKQE/AkNQ2?=
 =?us-ascii?q?zQBCxQBgTiFQogqXRgBhQAnGxuBcoR/gQWBXAIDgiqFeQSCInoSgVQejGwCg?=
 =?us-ascii?q?UWKQkiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW?=
 =?us-ascii?q?4ErJl4hgQaBdQKCUIIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/F?=
 =?us-ascii?q?QxnCxoFYAgCDQxxORAwHCQvBRcmPBsHgQwnHBoWDgIlBhMfC4EAGAUHZgcVJ?=
 =?us-ascii?q?yhHDUgRLDcVGQQ+bgeVbXiCKAcBgQ0BK4IskziSPaERCiiDe4wmlTwaM6pzC?=
 =?us-ascii?q?5h9jguWVYRrgWg8gVlwFYMiCUoZD445g2uFE74LJDULAy8BAQcCBw4DC4Fok?=
 =?us-ascii?q?gABAQ?=
IronPort-Data: A9a23:BEl+jaoU1vKcLUeqjbDrJGOEGbBeBmJJZBIvgKrLsJaIsI4StFCzt
 garIBnUaavYYDOket8lPYni80hS7cTSxtRhHgtp+H81RH9DoOPIVI+TRqvS04x+DSFioGZPt
 Zh2hgzodZhsJpPkjk7zdOWn9T8sj/zgqoPUUIbsIjp2SRJvVBAvgBdin/9RqoNziLBVOSvV0
 T/Ji5OZYg7NNwJcaDpOtfvZ8kI355wehRtB1rAATaET1LPhvyF94KI3fcmZM3b+S49IKe+2L
 86r5K255G7Q4yA2AdqjlLvhGmVSKlIFFVHT4pb+c/HKbilq/kTe4I5iXBYvQRs/ZwGyojxE4
 I4lWapc5useFvakdOw1C3G0GszlVEFM0OevzXOX6aR/w6BaGpfh660GMa04AWEX0uNUG2gQ1
 sM+ETAicjrfq8WG+4mdQdA506zPLOGzVG8ekmtrwTecCbMtRorOBv2Vo9RZxzw3wMtJGJ4yZ
 eJANmEpN0uGOUASfA5LVPrSn8/w7pX7WzRDsFuPoKMty2PS1wd2lrPqNbI5f/TXG50ExxfA/
 DquE2LRCDQGZcG8ygS83VWg2czSgHOkBq4uG+jtnhJtqBjJroAJMzURTVa9rPyzh0KyVt4aI
 EsO9wIqrLMu7wqsVtT7UhiyrXKIsxJaXMBfe9DW8ymXwabSpgLcDW8eQ3sZN5ottdQ9Qnoh0
 Vrhc87VOAGDeYa9ERq1nop4ZxvrUcTJBQfuvRM5cDY=
IronPort-HdrOrdr: A9a23:hhSJja1KyOKU9hN5bESQuAqjBJ4kLtp133Aq2lEZdPUzSL39qy
 nAppomPHPP5Qr5HUtQ+uxoW5PwJE80i6QV3WB5B97LN2PbUSmTXeNfBODZrAEIdReTygck78
 ddWpk7LsHsBl5nisu/ygy5H9E8hOSjysmT9IDjJ7MHd3ASV0mmhD0JbDqmLg==
X-Talos-CUID: =?us-ascii?q?9a23=3AxmDElWheExAYeHr5LQBzwH21MzJud17HxSnzHGm?=
 =?us-ascii?q?BCUl1YuG5bm+rw4Vvqp87?=
X-Talos-MUID: 9a23:b2aBYQaC4/D5jeBTvRrw1SxBN/lRzIOiV2MQjMVZ5eW4Onkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="560919020"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:26:20 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 24D35180003C6
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:20 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 73D20CBF224; Tue, 29 Dec 2026 21:26:19 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH v2 05/09] openssh: Fix CVE-2026-106585
Date: Tue, 29 Dec 2026 21:26:05 -0800
Message-Id: <20261230052609.3623151-6-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230052609.3623151-1-asparmar@cisco.com>
References: <20261230052609.3623151-1-asparmar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-07.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253818
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix as referenced in [2], using the
commit shown in [1].

[1] https://github.com/openssh/openssh-portable/commit/e0f85d83ccc15b1b218fa8a000fc29a2e3d2defd
[2] https://ubuntu.com/security/CVE-2026-106585

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 .../openssh/openssh/CVE-2026-106585.patch     | 35 +++++++++++++++++++
 .../openssh/openssh_10.5p1.bb                 |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106585.patch

diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106585.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106585.patch
new file mode 100644
index 0000000..b606656
--- /dev/null
+++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106585.patch
@@ -0,0 +1,35 @@
+From 40f595478866ec451a1d7fba55b540f533831f4b Mon Sep 17 00:00:00 2001
+From: "job@openbsd.org" <job@openbsd.org>
+Date: Tue, 22 Sep 2026 22:51:43 +0000
+Subject: [PATCH] upstream: Check that compressed payloads don't inflate beyond
+ the
+
+maximum payload length
+
+From a report by Oleh Konko (1seal)
+
+OK djm@
+
+OpenBSD-Commit-ID: a0d3e7aa432777c28bfe23e5447ac117d6c151d9
+
+CVE: CVE-2026-106585
+Upstream-Status: Backport [https://github.com/openssh/openssh-portable/commit/e0f85d83ccc15b1b218fa8a000fc29a2e3d2defd]
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ packet.c | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/packet.c b/packet.c
+index 4c0cfb9..a89f95a 100644
+--- a/packet.c
++++ b/packet.c
+@@ -912,6 +912,8 @@ uncompress_buffer(struct ssh *ssh, struct sshbuf *in, struct sshbuf *out)
+ 			if ((r = sshbuf_put(out, buf, sizeof(buf) -
+ 			    ssh->state->compression_in_stream.avail_out)) != 0)
+ 				return r;
++			if (sshbuf_len(out) >= PACKET_MAX_SIZE)
++				return SSH_ERR_INVALID_FORMAT;
+ 			break;
+ 		case Z_BUF_ERROR:
+ 			/*
diff --git a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
index 5e1e7fd..738c34f 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
@@ -32,6 +32,7 @@ SRC_URI = "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-${PV}.ta
            file://CVE-2026-106587_p1.patch \
            file://CVE-2026-106587_p2.patch \
            file://CVE-2026-106582.patch \
+           file://CVE-2026-106585.patch \
            "
 SRC_URI[sha256sum] = "d44d28a839ea9daf969cc69150fde59910b2b39361dad81a3bd6cbd19218db11"
 
-- 
2.35.6

