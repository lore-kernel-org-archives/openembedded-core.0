Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62566.1797898952244868994
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=KD4UgQub;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso2442805e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898951; x=1798503751; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r60AX71s2wxW5aK2mNkLNrqMDP+yf3eD/NL0pHhIQFo=;
        b=KD4UgQubf97HllZDsm6I4ct78hkSAOL5KV/l4QneogElfWybzBbraYKqFGfrQbQQfM
         i+wVVQM2W+m/66gYvt4W0HCqacXLAtOjS813wdE9PWk7vbgeUtzVsLK/3X3W3uIOkeFc
         uCZqTnToS/5vJBI1MuP2X59sExE/bVeXAqC72/jZS1SvukwMdX9eAoDh26OZFS0bKNv6
         DH7iwwkWTszQlVUkKD2hFdKVPi+E4HDI0Ex1WFUTGp9N0+PHDqbhwCrvwDllKt95aNA2
         CADTVOOcFEyg3ivpojBMXDIpdK09ovrLiVQox4RQiwQn1hjMZM+9io7Su2zl4Xgmmzzx
         zLXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898951; x=1798503751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r60AX71s2wxW5aK2mNkLNrqMDP+yf3eD/NL0pHhIQFo=;
        b=aOCALSvbaQiJm6kr1/dh7YJXGicJEfV+WcW3OFWwHmwART3cYraWQfSP6fgWo9IUJz
         U3jFuNVdLiOrOTizTEJE9Hu9x9ggYAyj7HX3eRuMDRYoDH2lXOgowPlVWN3SwnTzRmUO
         p48jlnwZdm775fvRwObZ4cuvYtJfZ1WYwgXr3oJmP4JiCk5IWvMrLgo/xiL6gpmNQJik
         sCAH3C7bdJ9INiCwLVO7DXRLgCgVfxideHYdqqW6Lsxgecded/Ax3ZT2gmsgvS0ZJLRi
         8LoLUUDRwfuGkxFW/BO2haND/Aze5WXZA3vchiOndzwHS8nkzZt2S8qL/HIHB6vHmUUE
         e+NQ==
X-Gm-Message-State: AB4q+uFvg1kHbs1MWtNmI6G/LZzFnbAFdgeqR+/hgi2S99l14CcJh4q/
	Eo84SuywwrdloLbM5wzh4ZhUEX0vr8UmpwNAANwvB2/4aBAG0dUejcGV9EcP4FjefQo0l3duugd
	rnQaMlYA=
X-Gm-Gg: AZFdTZc1sR5GQvUOKl6RthiJOQt/rOj/73lg4TcC87v6S9S0XiWvwAhxZi5+y0gsrrL
	kc83nk6BlTO75yY9jb3mzC9QZ57kTUloda5QsLwWS1PMMnKPYeXc2FIdEe/lJTReO7lhHmsQfUu
	KZn1KTw1CTaz5oTtkIUN2wHeDAFOIjIFxg3I49AiQ9BOIaHhuO34MXlWoN5usG0x/iAj9JqIPjq
	J9GfOyyZDwG2VB9qQG3tqoUKQgkqXclflm2YLAqGnTi8S87mmVbsqD8CsF6zBxTIDOlF0Uo/E3o
	I8YP9cGgd+OToDsD9u8nSHCu36A79h4LGblQFh1tQzY5bqlBV2htlZcAhFfNTtT/amWXfDGCL1L
	E1mRQeqvx30ADY8kDcl8eTLD1631z2QtRaB43w6/yvPWW851O2Uvt4l2uShac8NQqDOrIvR5UT0
	54qu6kcwT4IBV/RJzUtO6RzQZAxalAPmub5zPAyhlXyYYoalsvVCmMsovz/HmXIGAuQGK6AGwt3
	DyHMPo2wEV2thDEMBj7n3uj6HuHEFQlwgL6z9Ok5XysxIPbdcRG4sQmfLXHVXy57a5pIIpmqI/b
	eP7O44iNCd9O8pCUDrIzhjxY3u/pua5oU9lMmlWkTP7ky1IVf7uLZ0Xzv7CCbUSe8UeWq8J4KLZ
	eE/EcbV+FcTxwpdi/y0xhWOmhH6KKf7ruHZYViKK2qQbCyIflkg==
X-Received: by 2002:a05:600c:8286:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bdcf8e6505mr5483065e9.33.1797898950742;
        Mon, 21 Dec 2026 16:22:30 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.29
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:29 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 09/34] grub: patch CVE-2026-103945
Date: Tue, 22 Dec 2026 01:21:41 +0100
Message-ID: <4e2e9da7ec5c3ef658f156778cc46aaeaa0f878f.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253514
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch mentioned in CVE reposrt and referecnsing the CVE ID.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit dbfb62f998b672dad368fc67343298e7dc53695e)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../grub/files/CVE-2026-103945.patch          | 155 ++++++++++++++++++
 meta/recipes-bsp/grub/grub2.inc               |   1 +
 2 files changed, 156 insertions(+)
 create mode 100644 meta/recipes-bsp/grub/files/CVE-2026-103945.patch

diff --git a/meta/recipes-bsp/grub/files/CVE-2026-103945.patch b/meta/recipes-bsp/grub/files/CVE-2026-103945.patch
new file mode 100644
index 00000000000..ec1d166f129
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
index 3297f4ab66f..2a190354742 100644
--- a/meta/recipes-bsp/grub/grub2.inc
+++ b/meta/recipes-bsp/grub/grub2.inc
@@ -20,6 +20,7 @@ SRC_URI = "${GNU_MIRROR}/grub/grub-${PV}.tar.gz \
            file://0001-Revert-configure-Check-linker-for-image-base-support.patch \
            file://0002-Revert-configure-Print-a-more-helpful-error-if-autoc.patch \
            file://CVE-2026-97876.patch \
+           file://CVE-2026-103945.patch \
 "
 
 SRC_URI[sha256sum] = "d0415fbb3e739237064e173743a6e5f60c33a81ec02a069cc9152d80efff4967"
