Received: from rcdn-iport-8.cisco.com (rcdn-iport-8.cisco.com [173.37.86.79])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10240.1798608380777873827
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:26:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=O4vLosb1;
 spf=pass (domain: cisco.com, ip: 173.37.86.79, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5139; q=dns/txt;
  s=iport01; t=1798608380; x=1799817980;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=7buOtbTn+j7LCERYGuu3bUhACJBO+yBdJXquUkbYYgo=;
  b=O4vLosb1YHLHIH8c70ztYYcAB0JdwAO03V5jmM1YISckXBF3U8IGGSEw
   8GsFwfB0Myku1T8dVC5sP7X7tOrcUSxXWnNxGPkfPjkFKSw6etIbVwbPH
   +jLpLtubXV10fhvyDFm+q4rP69P51c3Qv1aF5cRLz/UrHP3i+3fejq/Ma
   L5N/3vGuNG6zA4gcDGcCIYEXQ3VpEe9XW2l2YZme8J43j83rq0o3VB6l6
   euSEGw3NimWd85tFVMnbVp3Ngm7Qtquska/WFqh/y65x9HoTQoKXSKw7y
   1Z5SD0X7oUTaVUZlGKtbUgXfJh/RsoYWJfSSX+yn59yi5tIQr0iTN4dMA
   Q==;
X-CSE-ConnectionGUID: zLN+77y+TSKmhrqxbnGdBQ==
X-CSE-MsgGUID: WyXNtfNTQy+iOYcYIbsErA==
X-IPAS-Result: =?us-ascii?q?A0BIAgCilDRr/5P/Ja1aglmCV3VhQkkDhFaPU4IhA54pg?=
 =?us-ascii?q?X4LAQEBDzcNBAEBhD9GAo4qAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE?=
 =?us-ascii?q?4ZPDZASAQIBAyMECwEYAT0cAwECAwImAgIrIwgQCYMCAYJ0AgERuS56fzOBA?=
 =?us-ascii?q?YMpAT8CQ1DbNAELFAGBCi6FQoMiAYUHXRgBgk2CMycbG4FygRWDaoEFgVwCA?=
 =?us-ascii?q?4U5gmoEgg0VehKBVB6DAYlrAoFFikJIgQIcA1ksAVUTDQoLBwWBaAM1EioVb?=
 =?us-ascii?q?jIdgSM7Fy9YGwYFgRyBHoESgQNbgSsmXiGBBoF1AoJQggACAUZBDgdFUwklQ?=
 =?us-ascii?q?xJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVgCAINDHE5EDAcJC8FFyY8GweBD?=
 =?us-ascii?q?CccGhYOAiUGEx8LgQAYBQdmBxUnKEcNSBEsNxUZBD0BbgeVbXiCKAcGUzUBK?=
 =?us-ascii?q?4FrQQ4BkwImAZI9oREKKIN7jCaVPBozqnMLmH2OC5YLSoRrgWg8gVlwFYMiC?=
 =?us-ascii?q?UoZD445g2uFE74LJDULAy8BAQcCBwEMAQMLgWiSAAEB?=
IronPort-Data: A9a23:02W41q2u2PyoekxyYvbD5YJwkn2cJEfYwER7XKvMYLTBsI5bpzMDy
 WIaXmGCbP+PMzShcot2bdnl8EwPucPWx9BiTFM/3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQuYzpPg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGHmUQftJH66VLOkJL9
 eYBODoLQRypvrfjqF67YrEEasULNsLnOsYb/3pn1zycVK5gSpHYSKKM7thdtNsyrpkRRrCFO
 IxDNGcpNUifC/FMEg9/5JYWlfywj2P6eidwo1OOrq1x6G/WpOB0+OWwaoqOIYfTGK25mG6nt
 1Lg42rfPigLd924+DG003i3q/XmyHaTtIU6UefQGuRRqFqLy2oeDRcbWVe2rbyyjVSzc9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHsg/IHc8BbH+t/7ESGzbDZpl/BQGMFVTVGLtchsafaWAAX6
 7NApPuxbRQHjVFfYSv1Gmu8xd9qBRUoEA==
IronPort-HdrOrdr: A9a23:Rf5H5aE2a/6XcaBHpLqEyseALOsnbusQ8zAXPidKOHtom62j5q
 STdZsguyMc5Ax9ZJhko6HiBEDiewK4yXcK2+gs1N6ZNWGM0ldAbrsSj7cKqAeOJ8SRzIJgPN
 9bE5RWOZnXEUVwi9r87U2TFtYtx8TCzYWT7N2uqUuEiWpRGtldB8ATMHfjLnFL
X-Talos-CUID: =?us-ascii?q?9a23=3AAPXi42nL8qh/vLFG6vnPjiLYeyzXOW/56jSPfF7?=
 =?us-ascii?q?7NV1KTb2PUE+a/oxoufM7zg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3Al7/X4wxSwPOcJepY3e1jRNxmVaeaqJu/OGYRn7M?=
 =?us-ascii?q?6gtjHNAtBMAa8hi+aWKZyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="552833315"
Received: from rcdn-l-core-10.cisco.com ([173.37.255.147])
  by rcdn-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:26:19 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-10.cisco.com (Postfix) with ESMTPS id C585318000243
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:19 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 70AB5CBF223; Tue, 29 Dec 2026 21:26:19 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH v2 04/09] openssh: Fix CVE-2026-106582
Date: Tue, 29 Dec 2026 21:26:04 -0800
Message-Id: <20261230052609.3623151-5-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230052609.3623151-1-asparmar@cisco.com>
References: <20261230052609.3623151-1-asparmar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-10.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253810
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix as referenced in [2], using the
commit shown in [1].

[1] https://github.com/openssh/openssh-portable/commit/1d5340fce24526719e32aebc4c721fc228182ace
[2] https://ubuntu.com/security/CVE-2026-106582

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 .../openssh/openssh/CVE-2026-106582.patch     | 95 +++++++++++++++++++
 .../openssh/openssh_10.5p1.bb                 |  1 +
 2 files changed, 96 insertions(+)
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106582.patch

diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106582.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106582.patch
new file mode 100644
index 0000000..326aa16
--- /dev/null
+++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106582.patch
@@ -0,0 +1,95 @@
+From e38a59b1ffca671277a89fb730cb67389c4cef23 Mon Sep 17 00:00:00 2001
+From: "job@openbsd.org" <job@openbsd.org>
+Date: Tue, 22 Sep 2026 04:38:09 +0000
+Subject: [PATCH] upstream: Disable LZ77 dictionary coder to avoid a potential
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+side-channel leak
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+A chosen-plaintext attack method exists which makes use of
+dictionary-based compression to recover secrets from one channel by
+interacting with the SSH session's shared compression dictionary through
+another channel.
+
+Attacker-controlled input can recognizably reflect into the total length
+of transmitted ciphertexts by virtue of LZ77 replacing repeated strings
+with back-references into the SSH session's encoder search buffer,
+which is shared across all channels. For this reason, the documentation
+already recommended against enabling compression for connections that
+share trusted and untrusted traffic.
+
+As an extra precaution, use only Huffman coding when compressing
+plaintexts, as this algorithm does not use a dictionary. But, this
+results in a reduction of compression effectiveness.
+
+Inspired by "Crossing the Streams: SSH Plaintext Recovery via a Common
+Compression Context in Multiplexed Channels." by Fabian Bäumer and
+Marcus Brinkmann, preprint https://arxiv.org/abs/2609.07709 (2026)
+
+OK djm@ dtucker@
+
+OpenBSD-Commit-ID: 839e5e53ad76786d0e90bed530304e4e13acbba0
+
+CVE: CVE-2026-106582
+Upstream-Status: Backport [https://github.com/openssh/openssh-portable/commit/1d5340fce24526719e32aebc4c721fc228182ace]
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ packet.c | 15 +++++++--------
+ 1 file changed, 7 insertions(+), 8 deletions(-)
+
+diff --git a/packet.c b/packet.c
+index 63dcb53..4c0cfb9 100644
+--- a/packet.c
++++ b/packet.c
+@@ -804,14 +804,13 @@ ssh_packet_init_compression(struct ssh *ssh)
+ 
+ #ifdef WITH_ZLIB
+ static int
+-start_compression_out(struct ssh *ssh, int level)
++start_compression_out(struct ssh *ssh)
+ {
+-	if (level < 1 || level > 9)
+-		return SSH_ERR_INVALID_ARGUMENT;
+-	debug("Enabling compression at level %d.", level);
++	debug("Enabling compression.");
+ 	if (ssh->state->compression_out_started == 1)
+ 		deflateEnd(&ssh->state->compression_out_stream);
+-	switch (deflateInit(&ssh->state->compression_out_stream, level)) {
++	switch (deflateInit2(&ssh->state->compression_out_stream,
++	    Z_BEST_SPEED, Z_DEFLATED, 15, 8, Z_HUFFMAN_ONLY)) {
+ 	case Z_OK:
+ 		ssh->state->compression_out_started = 1;
+ 		break;
+@@ -937,7 +936,7 @@ uncompress_buffer(struct ssh *ssh, struct sshbuf *in, struct sshbuf *out)
+ #else	/* WITH_ZLIB */
+ 
+ static int
+-start_compression_out(struct ssh *ssh, int level)
++start_compression_out(struct ssh *ssh)
+ {
+ 	return SSH_ERR_INTERNAL_ERROR;
+ }
+@@ -1043,7 +1042,7 @@ ssh_set_newkeys(struct ssh *ssh, int mode)
+ 		if ((r = ssh_packet_init_compression(ssh)) < 0)
+ 			return r;
+ 		if (mode == MODE_OUT) {
+-			if ((r = start_compression_out(ssh, 6)) != 0)
++			if ((r = start_compression_out(ssh)) != 0)
+ 				return r;
+ 		} else {
+ 			if ((r = start_compression_in(ssh)) != 0)
+@@ -1188,7 +1187,7 @@ ssh_packet_enable_delayed_compress(struct ssh *ssh)
+ 			if ((r = ssh_packet_init_compression(ssh)) != 0)
+ 				return r;
+ 			if (mode == MODE_OUT) {
+-				if ((r = start_compression_out(ssh, 6)) != 0)
++				if ((r = start_compression_out(ssh)) != 0)
+ 					return r;
+ 			} else {
+ 				if ((r = start_compression_in(ssh)) != 0)
diff --git a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
index 4ea7fbd..5e1e7fd 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
@@ -31,6 +31,7 @@ SRC_URI = "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-${PV}.ta
            file://CVE-2026-106586_p3.patch \
            file://CVE-2026-106587_p1.patch \
            file://CVE-2026-106587_p2.patch \
+           file://CVE-2026-106582.patch \
            "
 SRC_URI[sha256sum] = "d44d28a839ea9daf969cc69150fde59910b2b39361dad81a3bd6cbd19218db11"
 
-- 
2.35.6

