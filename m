Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.60279.1797189394072400117
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 11:16:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm2 header.b=JqaZ4rnO;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-256628-20261213191631ccffe2e8d500020745-ttmrut@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261213191631ccffe2e8d500020745
        for <openembedded-core@lists.openembedded.org>;
        Sun, 13 Dec 2026 20:16:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=ju6NTWDDiTfmKYJx3SXso9IWAKfrmjK2HBKptXY3jCI=;
 b=JqaZ4rnOB/CKDgUSIIf8F6ZMmMdvg5OXrYpeYuIOcb8TsPhD6IR5bHo8DgT2+CV/04e7fo
 XlVEpzMp64SNX7eoYQn906orAdshI1W9dK7hErByV1qHc2ysu4qtYtSJ/AubHLmF+/3KxhK7
 e56IukWZtohgSUx1R7/DjKK09DEvgtfRuECppg3dg/7npXfigLfkRL5vLFA78wavdEvut/FF
 ktS4sE+yphiSXsKIWpgJOIzVS7evWldBw4ahAu1JTsUXOKlJt8GAowXmDepaXZDJAy5rQXvA
 7TQcsc463aqDhT9kDDqIUeewyehFGlQx9X3Fxocj9Xr9+VDSrDQkzibQ==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] grub: patch CVE-2026-103945
Date: Sun, 13 Dec 2026 20:15:42 +0100
Message-ID: <20261213191542.1941913-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 19:16:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252716
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch mentioned in CVE reposrt and referecnsing the CVE ID.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 .../grub/files/CVE-2026-103945.patch          | 155 ++++++++++++++++++
 meta/recipes-bsp/grub/grub2.inc               |   1 +
 2 files changed, 156 insertions(+)
 create mode 100644 meta/recipes-bsp/grub/files/CVE-2026-103945.patch

diff --git a/meta/recipes-bsp/grub/files/CVE-2026-103945.patch b/meta/recipes-bsp/grub/files/CVE-2026-103945.patch
new file mode 100644
index 0000000000..ec1d166f12
--- /dev/null
+++ b/meta/recipes-bsp/grub/files/CVE-2026-103945.patch
@@ -0,0 +1,155 @@
+From bb490645a1cca7f8512dc9c5f82e91ea609e8b4b Mon Sep 17 00:00:00 2001
+From: Rui Marques <rui.marques@canonical.com>
+Date: Fri, 25 Sep 2026 15:19:00 +0100
+Subject: [PATCH] net/tcp: bound out-of-order segment retention and make
+ sequence comparisons wrap-aware
+
+Three changes to grub-core/net/tcp.c:
+
+1. Wrap-aware sequence comparisons: add GRUB_TCP_SEQ_LT/GRUB_TCP_SEQ_GEQ
+   (RFC 1982 style) and use them in the priority queue cmp() (removing
+   the 'FIXME: overflow') and in the old-segment test in
+   grub_net_recv_tcp_packet, so sequence arithmetic is correct across
+   the 2^32 wrap boundary.
+
+2. Window check: drop segments at or beyond their_cur_seq + my_window
+   before queueing, instead of retaining them unboundedly.  Such
+   segments can never be delivered, so ack and free them immediately.
+
+3. Retention bound: track pq_bytes/pq_count per socket and refuse to
+   queue out-of-order segments once the queued payload exceeds
+   my_window or GRUB_TCP_MAX_QUEUED_SEGMENTS (256) segments are held.
+   In-order segments (seqnr == their_cur_seq) are always admitted so
+   the queue can drain.  Accounting is decremented at both
+   grub_priority_queue_pop sites in the drain path.
+
+This fixes unbounded heap growth when a peer floods out-of-window or
+duplicate/out-of-order segments during a TCP (e.g. HTTP) transfer,
+which previously exhausted the pre-OS heap ('out of memory').
+
+Fixes: CVE-2026-103945
+
+Co-authored-by: aniziki <ani@aniziki.com>
+Co-authored-by: Artie Poole <stuart.poole@canonical.com>
+Signed-off-by: Rui Marques <rui.marques@canonical.com>
+Reviewed-by: Andrew Hamilton <adhamilt@gmail.com>
+Reviewed-by: Leo Sandoval <lsandova@redhat.com>
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+
+CVE: CVE-2026-103945
+Upstream-Status: Backport [https://gitlab.freedesktop.org/gnu-grub/grub/-/commit/bb490645a1cca7f8512dc9c5f82e91ea609e8b4b]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ grub-core/net/tcp.c | 42 +++++++++++++++++++++++++++++++++++++-----
+ 1 file changed, 37 insertions(+), 5 deletions(-)
+
+diff --git a/grub-core/net/tcp.c b/grub-core/net/tcp.c
+index 064c0ff08..746827c74 100644
+--- a/grub-core/net/tcp.c
++++ b/grub-core/net/tcp.c
+@@ -29,6 +29,12 @@
+ #define TCP_RETRANSMISSION_TIMEOUT GRUB_NET_INTERVAL
+ #define TCP_RETRANSMISSION_COUNT GRUB_NET_TRIES
+ 
++/* Wrap-aware TCP sequence number comparisons (RFC 1982).  */
++#define GRUB_TCP_SEQ_LT(a,b) ((grub_int32_t)((grub_uint32_t)(a) - (grub_uint32_t)(b)) < 0)
++#define GRUB_TCP_SEQ_GEQ(a,b) ((grub_int32_t)((grub_uint32_t)(a) - (grub_uint32_t)(b)) >= 0)
++/* Bound on out-of-order segments retained per socket.  */
++#define GRUB_TCP_MAX_QUEUED_SEGMENTS 256
++
+ struct unacked
+ {
+   struct unacked *next;
+@@ -79,6 +85,8 @@ struct grub_net_tcp_socket
+   struct grub_net_network_level_interface *inf;
+   grub_net_packets_t packs;
+   grub_priority_queue_t pq;
++  grub_uint32_t pq_bytes;
++  grub_uint32_t pq_count;
+ };
+ 
+ struct grub_net_tcp_listen
+@@ -461,7 +469,6 @@ grub_net_ip_transport_checksum (struct grub_net_buff *nb,
+   return grub_cpu_to_be16 (~c);
+ }
+ 
+-/* FIXME: overflow. */
+ static int
+ cmp (const void *a__, const void *b__)
+ {
+@@ -470,9 +477,9 @@ cmp (const void *a__, const void *b__)
+   struct tcphdr *a = (struct tcphdr *) a_->data;
+   struct tcphdr *b = (struct tcphdr *) b_->data;
+   /* We want the first elements to be on top.  */
+-  if (grub_be_to_cpu32 (a->seqnr) < grub_be_to_cpu32 (b->seqnr))
++  if (GRUB_TCP_SEQ_LT (grub_be_to_cpu32 (a->seqnr), grub_be_to_cpu32 (b->seqnr)))
+     return +1;
+-  if (grub_be_to_cpu32 (a->seqnr) > grub_be_to_cpu32 (b->seqnr))
++  if (GRUB_TCP_SEQ_LT (grub_be_to_cpu32 (b->seqnr), grub_be_to_cpu32 (a->seqnr)))
+     return -1;
+   return 0;
+ }
+@@ -905,7 +912,7 @@ grub_net_recv_tcp_packet (struct grub_net_buff *nb,
+ 	  sock->unack_last = NULL;
+       }
+ 
+-    if (grub_be_to_cpu32 (tcph->seqnr) < sock->their_cur_seq)
++    if (GRUB_TCP_SEQ_LT (grub_be_to_cpu32 (tcph->seqnr), sock->their_cur_seq))
+       {
+ 	ack (sock);
+ 	grub_netbuff_free (nb);
+@@ -918,12 +925,33 @@ grub_net_recv_tcp_packet (struct grub_net_buff *nb,
+ 	reset (sock);
+       }
+ 
++    /* Drop segments entirely beyond the receive window (wrap-aware).  */
++    if (GRUB_TCP_SEQ_GEQ (grub_be_to_cpu32 (tcph->seqnr),
++			  sock->their_cur_seq + sock->my_window))
++      {
++	ack (sock);
++	grub_netbuff_free (nb);
++	return GRUB_ERR_NONE;
++      }
++    /* Bound retention of out-of-order segments; always admit the
++       in-order segment so the queue can drain.  */
++    if (grub_be_to_cpu32 (tcph->seqnr) != sock->their_cur_seq
++	&& (sock->pq_bytes + (grub_uint32_t)(nb->tail - nb->data) > sock->my_window
++	    || sock->pq_count >= GRUB_TCP_MAX_QUEUED_SEGMENTS))
++      {
++	ack (sock);
++	grub_netbuff_free (nb);
++	return GRUB_ERR_NONE;
++      }
++
+     err = grub_priority_queue_push (sock->pq, &nb);
+     if (err)
+       {
+ 	grub_netbuff_free (nb);
+ 	return err;
+       }
++    sock->pq_bytes += nb->tail - nb->data;
++    sock->pq_count++;
+ 
+     {
+       struct grub_net_buff **nb_top_p, *nb_top;
+@@ -936,8 +964,10 @@ grub_net_recv_tcp_packet (struct grub_net_buff *nb,
+ 	    return GRUB_ERR_NONE;
+ 	  nb_top = *nb_top_p;
+ 	  tcph = (struct tcphdr *) nb_top->data;
+-	  if (grub_be_to_cpu32 (tcph->seqnr) >= sock->their_cur_seq)
++	  if (GRUB_TCP_SEQ_GEQ (grub_be_to_cpu32 (tcph->seqnr), sock->their_cur_seq))
+ 	    break;
++	  sock->pq_bytes -= nb_top->tail - nb_top->data;
++	  sock->pq_count--;
+ 	  grub_netbuff_free (nb_top);
+ 	  grub_priority_queue_pop (sock->pq);
+ 	}
+@@ -956,6 +986,8 @@ grub_net_recv_tcp_packet (struct grub_net_buff *nb,
+ 
+ 	  if (grub_be_to_cpu32 (tcph->seqnr) != sock->their_cur_seq)
+ 	    break;
++	  sock->pq_bytes -= nb_top->tail - nb_top->data;
++	  sock->pq_count--;
+ 	  grub_priority_queue_pop (sock->pq);
+ 
+ 	  err = grub_netbuff_pull (nb_top, (grub_be_to_cpu16 (tcph->flags)
diff --git a/meta/recipes-bsp/grub/grub2.inc b/meta/recipes-bsp/grub/grub2.inc
index ad5708d582..2812072a3d 100644
--- a/meta/recipes-bsp/grub/grub2.inc
+++ b/meta/recipes-bsp/grub/grub2.inc
@@ -18,6 +18,7 @@ SRC_URI = "https://gitlab.freedesktop.org/api/v4/projects/26558/packages/generic
            file://0002-grub-module-explicitly-keeps-symbole-.module_license.patch \
            file://0003-grub.d-10_linux.in-add-oe-s-kernel-name.patch \
            file://0001-Revert-arm64-Limit-memory-allocations-to-4GB-boundar.patch \
+           file://CVE-2026-103945.patch \
 "
 
 SRC_URI[sha256sum] = "f0db0104927df0b9a48bc41b735c702936190d17eb2d73d3018fa77474a0cabe"
