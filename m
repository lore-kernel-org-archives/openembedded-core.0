Received: from rcdn-iport-9.cisco.com (rcdn-iport-9.cisco.com [173.37.86.80])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10560.1798610273546703783
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:57:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=XMtmBP3M;
 spf=pass (domain: cisco.com, ip: 173.37.86.80, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2786; q=dns/txt;
  s=iport01; t=1798610273; x=1799819873;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=iTbdcKxFYiUMUGPJwyVHWQYR6tlpRgAHYX+FynKzfVE=;
  b=XMtmBP3M1bbAxqaWY3bRGL9pkxj/3IJr/DaHQWrglPYN/lq0qP7W33p+
   VssJx9uzbLs4gJezifeBJOmmvL32/de26z5As0jLYm+4poh9YkmLzqtqU
   YK9mziV7AnH2awR4EfLDG0bndf2KtZO6EXXJLfOpD2AOvuyt3yrng+CG5
   SlM3xvfGJr6hukRc/ynuP3Tgw7nWqs3WDC+UZ8O/RU1dG/gfJXKmYSiFU
   44B6YhE4SBY3m7JX71sKlNZu4k+d4mXHB2W1YV5Ja6d3G9j0mvcoQbEgV
   NOaD1P0SGqetQAUfTNIKsyiO5s6vUIvPS6+FMMQSTt1SXO6AlejDo2Mw2
   w==;
X-CSE-ConnectionGUID: SS6xtxNZSHmNqMXK11QNNQ==
X-CSE-MsgGUID: +UaxwUVXTIqaX1wRyEVL7g==
X-IPAS-Result: =?us-ascii?q?A0BFAgAlnDRr/5P/Ja1aglmCV3VgQ0kDlCmCIQOeKYF+C?=
 =?us-ascii?q?wEBAQ83DQQBAYQ/RgKOKgImNAkOAQIGBQEBAQEBCgEBBQEBAQIBBwWBDhOGT?=
 =?us-ascii?q?w2QEgECAQMnCwEYAT0cAwECLysjCBmDAgGCdAMRuR+BeTOBAYMpAT8CQ1DbN?=
 =?us-ascii?q?AELFAGBOIVCiCpdGAGFACcbG4FyhH+BBYFcAgOCKoV5BIIiehKBVB6MbAKBR?=
 =?us-ascii?q?YpCSIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbg?=
 =?us-ascii?q?SsmXiGBBoF1AoJQggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VD?=
 =?us-ascii?q?GcLGgVgCAINDHE5EDAcJC8FFyY8GweBDCccGhYOAiUGEx8LgQAYBQdmBxUnK?=
 =?us-ascii?q?EcNSBEsNxUZBD5uB5VteIIoBwF6EwErgiyTOJI9oREKKIN7jCaVPBozhASmb?=
 =?us-ascii?q?wuYfYJZizKVbWiEa4FoPIFZcBWDIglKGQ+OOYNrhRO+FCcyCwMvAQEHAgcOA?=
 =?us-ascii?q?wuBaJIAAQE?=
IronPort-Data: A9a23:HrWep6pR54u3ID5hzAzbHgzMk8xeBmJOZBIvgKrLsJaIsI4StFCzt
 garIBmEPfmPMDSkLdh2bd+0pkkE6MPSnYRrGVdsrSk3Rn5A8OPIVI+TRqvS04x+DSFioGZPt
 Zh2hgzodZhsJpPkjk7zdOWn9T8sj/zgqoPUUIbsIjp2SRJvVBAvgBdin/9RqoNziLBVOSvV0
 T/Ji5OZYg7NNwJcaDpOtfvZ8kI355wehRtB1rAATaET1LPhvyF94KI3fcmZM3b+S49IKe+2L
 86r5K255G7Q4yA2AdqjlLvhGmVSKlIFFVHT4pb+c/HKbilq/kTe4I5iXBYvQRs/ZwGyojxE4
 I4lWapc5useFvakdOw1C3G0GszlVEFM0OevzXOX6aR/w6BaGpfh660GMa04AWEX0t1MX3FS5
 doqExAISAmmt8HvmYudbNA506zPLOGzVG8ekmtrwTecCbMtRorOBvySo9RZxzw3wMtJGJ4yZ
 eJANmEpN0uGOUASfA5LV/rSn8/w7pX7Wz1EqFuWrLAf6GnIxws327/oWDbQUoHUHZ0IwxrC/
 goq+Uy6PxgKK+Gh+Qak63uc3/D1jA7FfN0dQejQGvlCxQf7KnYoIBoOWF22pPO0hkKzV5dUL
 FYZ0i4vtrQpskuzQ9/wWhe1rHKJslgbQdU4LgEhwBuGxqyR50OSAXIJC2cZLtcnr8QxAzct0
 zdlgu/UONCmi5XNIVr1y1tehWra1fQ9RYPaWRI5cA==
IronPort-HdrOrdr: A9a23:VWwsua2iH+TWs41yk60vBgqjBJ4kLtp133Aq2lEZdPUzSL39qy
 nAppomPHPP5Qr5HUtQ+uxoW5PwJE80i6QV3WB5B97LN2PbUSmTXeNfBODZrAEIdReTygck78
 ddWpk7LsHsBl5nisu/ygy5H9E8hOSjysmT9IDjJ7MHd3ASV0mmhD0JbDqmLg==
X-Talos-CUID: 9a23:fXJ8H2+FQEnfBAy9Oz+Vv3UvRNA5Ylvv91fVBVadOUUwEYSzb2bFrQ==
X-Talos-MUID: 9a23:xpRhewlBpyWKKQrf+W0MdnohCc54/JmQOHwsiJw24ta+JAFOH2iS2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="560055420"
Received: from rcdn-l-core-10.cisco.com ([173.37.255.147])
  by rcdn-iport-9.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:57:52 +0000
Received: from sjc-ads-5245.cisco.com (sjc-ads-5245.cisco.com [10.28.23.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-10.cisco.com (Postfix) with ESMTPS id 92B62180008A3
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:57:52 +0000 (GMT)
Received: by sjc-ads-5245.cisco.com (Postfix, from userid 1887505)
	id DF73CCBF21E; Tue, 29 Dec 2026 21:57:51 -0800 (PST)
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <hthakar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose][PATCH v2 5/9] openssh: fix CVE-2026-106585
Date: Tue, 29 Dec 2026 21:57:47 -0800
Message-Id: <20261230055751.3584905-6-hthakar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230055751.3584905-1-hthakar@cisco.com>
References: <20261230055751.3584905-1-hthakar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5245.cisco.com [10.28.23.9];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.23.9, sjc-ads-5245.cisco.com
X-Outbound-Node: rcdn-l-core-10.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:57:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253823
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

This patch applies the upstream fix as referenced in [2], using the
commit shown in [1].

[1] https://github.com/openssh/openssh-portable/commit/e0f85d83ccc15b1b218fa8a000fc29a2e3d2defd
[2] https://ubuntu.com/security/CVE-2026-106585

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
---
 .../openssh/openssh/CVE-2026-106585.patch     | 42 +++++++++++++++++++
 .../openssh/openssh_10.3p1.bb                 |  1 +
 2 files changed, 43 insertions(+)
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106585.patch

diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106585.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106585.patch
new file mode 100644
index 0000000000..92357b4a4f
--- /dev/null
+++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106585.patch
@@ -0,0 +1,42 @@
+From e0f85d83ccc15b1b218fa8a000fc29a2e3d2defd Mon Sep 17 00:00:00 2001
+From: "job@openbsd.org" <job@openbsd.org>
+Date: Tue, 22 Sep 2026 22:51:43 +0000
+Subject: [PATCH] upstream: Check that compressed payloads don't inflate beyond the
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
+Backport Changes:
+- Omit the upstream $OpenBSD revision-header update in packet.c.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ packet.c | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/packet.c b/packet.c
+--- a/packet.c
++++ b/packet.c
+@@ -907,10 +907,12 @@ uncompress_buffer(struct ssh *ssh, struct sshbuf *in, struct sshbuf *out)
+ 		switch (status) {
+ 		case Z_OK:
+ 			if ((r = sshbuf_put(out, buf, sizeof(buf) -
+ 			    ssh->state->compression_in_stream.avail_out)) != 0)
+ 				return r;
++			if (sshbuf_len(out) >= PACKET_MAX_SIZE)
++				return SSH_ERR_INVALID_FORMAT;
+ 			break;
+ 		case Z_BUF_ERROR:
+ 			/*
+ 			 * Comments in zlib.h say that we should keep calling
+ 			 * inflate() until we get an error.  This appears to
+-- 
+2.43.0
diff --git a/meta/recipes-connectivity/openssh/openssh_10.3p1.bb b/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
index ddf2483728..39ed9adc64 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.3p1.bb
@@ -41,6 +41,7 @@ SRC_URI = "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-${PV}.ta
            file://CVE-2026-106586_p3.patch \
            file://CVE-2026-106587.patch \
            file://CVE-2026-106582.patch \
+           file://CVE-2026-106585.patch \
            "
 SRC_URI[sha256sum] = "56682a36bb92dcf4b4f016fd8ec8e74059b79a8de25c15d670d731e7d18e45f4"
 
-- 
2.35.6

