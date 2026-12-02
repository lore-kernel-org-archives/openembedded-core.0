Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30475.1796192894000509640
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:28:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fB5HkA/8;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: ragaprasanth@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3863db981d4so17431002eec.0
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 22:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192893; x=1796797693; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/aMfF602ERLBKawTtvtyhbPG1Fb4/qpTciBPXVZYYY=;
        b=fB5HkA/8wh4H4fa0btugy7vgYeECU7MBkVjSJRt2gt/idZ0zlYSaYsW3IRpbHTjCd7
         6CPXYtAxczMno6aJIzZVAtzpXSMCLbsCTGRNts0Vp/s5HcLvjsdhTi7GPijObFFlmtyk
         Pn1GZ6UUhj1AiLenD3RzLlFoFzI8KuwzUhFZO2eW0XXBcTIMEUuiY+ZLy9n1R9jZoHTE
         FCWe1TnBq/8WBdyObj1I5Yu43Bolvbv/WuNYtbaModdP9gKjaOG4JUveMiQZI5sjoj1J
         wFVGtxGOvky125ofkB2Z2n3ja8NdLarwJRw6Lz15cavuuO83wu0lQQmwt/GMutstuq7q
         +k9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192893; x=1796797693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/aMfF602ERLBKawTtvtyhbPG1Fb4/qpTciBPXVZYYY=;
        b=ZHuTiKd4FzsdN4tculqHZ4obBeK749E0XV0zO/p4HtVk9fPlDtW+Wimlt/eJjPoBRI
         Snb3ECKF32zBzJxBsnogPr3+bJjtENIeAe5rqobh3/WJkH6hwAsv3Ok3bKqaadYcV2zu
         6lj8UJV3g3nLBBRb+jiRo3ip4MGTAfEaAxP8alwDTKdfPALviz2oV1d2KY3TeU9Y+lRU
         0X7yANNnSxhatDe+KgLXCc0z5X0il8Him5CIA6syk37jqyqa8NWuBYxBoxN7P2wT5BYW
         X0e0DXarf/6ZIdlo4rPS/gz49yrY6AvihbV2FaB2Ot5WR8Ore4RAKS1tqycahIqQ3Aiv
         nh9Q==
X-Gm-Message-State: APuU4Z/iZaLB5M3eAvGBbJgoKhq2LKSiDLtdPllu04YloJkWECrD0es8
	CGkHMGR1D47u6jUvi7O20eOGUYeFyZKCwsXRHM5sbTrgU7mGh3qowiJ/DvmSgg==
X-Gm-Gg: AZFdTZesCi5v4iR+HfqT9XlwxC9Cc5Nm46Hgf2mBcgVe8EAArs/1qR4nt/z/oKJgfYq
	1o5DnX4kel70tzWgySn5V/igqKpKVJ3H1uDtxxl65SmJfqHwJpEWSpfwM/KhBD3F42MZ3fzD7Wr
	9yuBO3tHu39YBqr/0pQ+sDVq1n7KqesyQuUFNMZViLdGRl0oETNKaGJrfeuVx2XLs3ZvPWXQtm9
	5ZOFmfG/egXg31g6tkep2SsiPJI3dT9vx/+hxNfEMQPbs+Nq1cG6CT5A1n9zxU7YyOJpdMIgsf4
	cIaMpPZRoUBUi8Ai3MyKmUQmHzpQs+g35/0qj8XvsAi53wsulk/wAljxA3Ww3huI9PJnphY2Az9
	ky7A/IMnSTCwh+/9+MhxU1ofHDyiqT6YD5EoVVrHMgVL9qL/jENnWtzt2OyTS/j80ND1kZfQKOt
	BCjfZCoHTAegD95BMtONJX5AVHATuwaMU3/1AsK/wo07sGa7lp99KI3La/ZnvlWLcYxcNTqb+W9
	MVNVCyoQPh0Y3bmJg9G4RQagZFYwZJXd/Tr0A37qbiLasYD+jneAHImvWpbTOwN0jX/EyIGB67M
	9lZa8fssD59ck42kg5vNK/sWGuCcbGuBLDZIXxUR/6XhCw9jCGmYwwUyynARJ4An
X-Received: by 2002:a05:7300:cf8f:b0:386:a728:6c12 with SMTP id 5a478bee46e88-386a72873femr29410716eec.8.1796192892987;
        Tue, 01 Dec 2026 22:28:12 -0800 (PST)
Return-Path: <ragaprasanth@gmail.com>
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm55544405eec.2.2026.12.01.22.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:28:12 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Fabio Estevam <festevam@gmail.com>,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH 1/2] u-boot: fix CVE-2026-29007 and CVE-2026-29008
Date: Wed,  2 Dec 2026 15:28:02 +0900
Message-Id: <20261202062803.3544411-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 06:28:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251779
Content-Type: text/plain; charset="utf-8"

Backport my fixes for the legacy TCP stack from U-Boot main.

AI-Generated: Uses Claude
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
 .../u-boot/files/CVE-2026-29007.patch         | 94 +++++++++++++++++++
 .../u-boot/files/CVE-2026-29007_29008.patch   | 66 +++++++++++++
 meta/recipes-bsp/u-boot/u-boot_2026.10.bb     |  4 +
 3 files changed, 164 insertions(+)
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2026-29007.patch
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2026-29007_29008.patch

diff --git a/meta/recipes-bsp/u-boot/files/CVE-2026-29007.patch b/meta/recipes-bsp/u-boot/files/CVE-2026-29007.patch
new file mode 100644
index 0000000000..b58c300dd8
--- /dev/null
+++ b/meta/recipes-bsp/u-boot/files/CVE-2026-29007.patch
@@ -0,0 +1,94 @@
+From cf248526dbd1da6622b58483c307cb837fb76165 Mon Sep 17 00:00:00 2001
+From: Prasanth R <ragaprasanth@gmail.com>
+Date: Tue, 17 Nov 2026 17:56:45 +0900
+Subject: [PATCH] net: tcp: check option lengths in tcp_parse_options()
+
+tcp_parse_options() reads the length byte of an option without checking
+that it is inside the option area, and reads the window scale and
+timestamp values without checking the option length. A truncated or
+malformed option makes it read past the end of the options.
+
+Check that each option and its length byte fit in the remaining
+options, and only use the window scale and timestamp when the option
+has the expected size. Limit the window scale to 14 as RFC 7323 says,
+so the window shift in tcp_rx_state_machine() stays defined.
+
+Fixes: a3bf193bf4ea ("net: Add TCP protocol")
+
+CVE: CVE-2026-29007
+Upstream-Status: Backport [https://git.u-boot-project.org/u-boot/u-boot/-/commit/cf248526dbd1da6622b58483c307cb837fb76165]
+
+Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
+---
+ net/tcp.c | 42 +++++++++++++++++++++++-------------------
+ 1 file changed, 23 insertions(+), 19 deletions(-)
+
+diff --git a/net/tcp.c b/net/tcp.c
+index 737a079ec5..cde3319bc4 100644
+--- a/net/tcp.c
++++ b/net/tcp.c
+@@ -776,38 +776,42 @@ void tcp_parse_options(struct tcp_stream *tcp, uchar *o, int o_len)
+ {
+ 	struct tcp_t_opt  *tsopt;
+ 	struct tcp_scale  *wsopt;
++	uchar *end = o + o_len;
+ 	uchar *p = o;
++	u8 len;
+ 
+-	/*
+-	 * NOPs are options with a zero length, and thus are special.
+-	 * All other options have length fields.
+-	 */
+-	for (p = o; p < (o + o_len); ) {
+-		if (!p[1])
+-			return; /* Finished processing options */
++	while (p < end) {
++		if (p[0] == TCP_O_END)
++			return;
++		if (p[0] == TCP_1_NOP) {
++			p++;
++			continue;
++		}
+ 
+-		switch (p[0]) {
+-		case TCP_O_END:
++		/* All other options have a length byte covering kind and len */
++		if (end - p < TCP_OPT_LEN_2)
+ 			return;
+-		case TCP_O_MSS:
+-		case TCP_P_SACK:
+-		case TCP_V_SACK:
+-			break;
++		len = p[1];
++		if (len < TCP_OPT_LEN_2 || len > end - p)
++			return;
++
++		switch (p[0]) {
+ 		case TCP_O_SCL:
++			if (len != TCP_OPT_LEN_3)
++				break;
+ 			wsopt = (struct tcp_scale *)p;
+-			tcp->rmt_win_scale = wsopt->scale;
++			/* RFC 7323: a shift count above 14 is treated as 14 */
++			tcp->rmt_win_scale = wsopt->scale > 14 ? 14 : wsopt->scale;
+ 			break;
+ 		case TCP_O_TS:
++			if (len != TCP_OPT_LEN_A)
++				break;
+ 			tsopt = (struct tcp_t_opt *)p;
+ 			tcp->rmt_timestamp = tsopt->t_snd;
+ 			break;
+ 		}
+ 
+-		/* Process optional NOPs */
+-		if (p[0] == TCP_1_NOP)
+-			p++;
+-		else
+-			p += p[1];
++		p += len;
+ 	}
+ }
+ 
+-- 
+2.43.0
+
diff --git a/meta/recipes-bsp/u-boot/files/CVE-2026-29007_29008.patch b/meta/recipes-bsp/u-boot/files/CVE-2026-29007_29008.patch
new file mode 100644
index 0000000000..90ad049c27
--- /dev/null
+++ b/meta/recipes-bsp/u-boot/files/CVE-2026-29007_29008.patch
@@ -0,0 +1,66 @@
+From a0e2935a4bdeb982e48a8f13fa257bbfc6d8e657 Mon Sep 17 00:00:00 2001
+From: Prasanth R <ragaprasanth@gmail.com>
+Date: Tue, 17 Nov 2026 17:56:44 +0900
+Subject: [PATCH] net: tcp: drop segments with an invalid data offset
+
+rxhand_tcp_f() trusts the data offset of a received segment.
+tcp_rx_state_machine() then passes tcp_hdr_len - TCP_HDR_SIZE bytes of
+options to tcp_parse_options() and computes payload_len as
+tcp_len - tcp_hdr_len, without checking that the header fits in the
+segment.
+
+A data offset larger than the segment makes tcp_parse_options() read
+past the end of the packet (CVE-2026-29007) and makes payload_len
+negative. In TCP_SYN_SENT the negative length reaches
+tcp_rx_user_data() and the receive handler, where it wraps to a huge
+memcpy() size (CVE-2026-29008).
+
+Drop segments that are shorter than a TCP header, or whose data offset
+is below the header size or beyond the segment. Also ignore the
+reserved bits when reading the data offset.
+
+Fixes: a3bf193bf4ea ("net: Add TCP protocol")
+
+CVE: CVE-2026-29007 CVE-2026-29008
+Upstream-Status: Backport [https://git.u-boot-project.org/u-boot/u-boot/-/commit/a0e2935a4bdeb982e48a8f13fa257bbfc6d8e657]
+
+Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
+---
+ net/tcp.c | 14 +++++++++++++-
+ 1 file changed, 13 insertions(+), 1 deletion(-)
+
+diff --git a/net/tcp.c b/net/tcp.c
+index 8740150365..737a079ec5 100644
+--- a/net/tcp.c
++++ b/net/tcp.c
+@@ -58,7 +58,7 @@ static int (*tcp_stream_on_create)(struct tcp_stream *tcp);
+ #define ROUND_TCPHDR_LEN(x) (LEN_B_TO_DW((x) + 3))
+ #define ROUND_TCPHDR_BYTES(x) (((x) + 3) & ~3)
+ #define SHIFT_TO_TCPHDRLEN_FIELD(x) ((x) << 4)
+-#define GET_TCP_HDR_LEN_IN_BYTES(x) ((x) >> 2)
++#define GET_TCP_HDR_LEN_IN_BYTES(x) (((x) & 0xf0) >> 2)
+ 
+ #define RANDOM_PORT_START 1024
+ #define RANDOM_PORT_RANGE 0x4000
+@@ -1162,6 +1162,18 @@ void rxhand_tcp_f(union tcp_build_pkt *b, unsigned int pkt_len)
+ 	u16 tcp_rx_xsum = b->ip.hdr.ip_sum;
+ 	struct tcp_stream *tcp;
+ 	struct in_addr src;
++	int tcp_hdr_len;
++
++	/*
++	 * The data offset must cover the fixed TCP header and must not point
++	 * past the end of the segment. Otherwise the options parser reads
++	 * beyond the packet and the payload length becomes negative.
++	 */
++	if (tcp_len < (int)TCP_HDR_SIZE)
++		return;
++	tcp_hdr_len = GET_TCP_HDR_LEN_IN_BYTES(b->ip.hdr.tcp_hlen);
++	if (tcp_hdr_len < (int)TCP_HDR_SIZE || tcp_hdr_len > tcp_len)
++		return;
+ 
+ 	/* Verify IP header */
+ 	debug_cond(DEBUG_DEV_PKT,
+-- 
+2.43.0
+
diff --git a/meta/recipes-bsp/u-boot/u-boot_2026.10.bb b/meta/recipes-bsp/u-boot/u-boot_2026.10.bb
index eed5127004..5132a81b9b 100644
--- a/meta/recipes-bsp/u-boot/u-boot_2026.10.bb
+++ b/meta/recipes-bsp/u-boot/u-boot_2026.10.bb
@@ -3,6 +3,10 @@ require u-boot.inc
 
 DEPENDS += "bc-native dtc-native gnutls-native python3-pyelftools-native"
 
+SRC_URI += "file://CVE-2026-29007_29008.patch \
+            file://CVE-2026-29007.patch \
+"
+
 # workarounds for aarch64 kvm qemu boot regressions
 SRC_URI:append:qemuarm64 = " file://disable-CONFIG_BLOBLIST.cfg"
 SRC_URI:append:genericarm64 = " file://disable-CONFIG_BLOBLIST.cfg"
-- 
2.43.0

