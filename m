Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1516.1797377985972017349
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=bIg4UFzr;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso12254195e9.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377984; x=1797982784; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3snF4myx63HHbljBUdz+7bDgT8A1Yn8UDhF6v2XWCmU=;
        b=bIg4UFzrNYtFQSuG5GrNe3Xd+q1uIBZLCJFxJqRslWbXQP+ZodqEVrvsbaino7RU8G
         F9SQf3kI/oTTM6adIzvs/ROly0RcHOFJuGLzyQC2XGPmTzPKK+jTDYVe1Uf49YaP2v3K
         jV6U0OTSX5MtZ4cVQZCzhANbVbmXVvnDtaCC56BnyFAfZvrERTHC2Xc5XphkMJGGoaF0
         1Pf8nyc+OM0x9L6wAhrKFVgku7lzOU9r0+y+pdLO9DrDPHOTFwLqeJQjFewlhtnZPa1w
         PAfFeC15rJ629NM9ocRBQKK75aCNLU+S6OdYI3UJjL/RyjLTqKMdRRn2hT1hvjaM6Hov
         nlbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377984; x=1797982784;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3snF4myx63HHbljBUdz+7bDgT8A1Yn8UDhF6v2XWCmU=;
        b=PGw+E9SFvknNV5bfk/5ER8pb2Y8/e0Sl1AfVgr6to3JZpZ3/c2OQL3Aykfhl86nrXC
         KvdzGiPjwuYraeZ7e2qKsoUOfVryoU1xSEyydeBVXBGr27mcw3tQNFBw+KVeTyXGfCYj
         aGzUVBzR6TM5wYccmyQujiZZqJ75r4CMFxDnmIDYQGFinBWgJkG1+vxf+1HzOuwrFQjn
         H23eAXk67j9WqymZxGv43GltF51JULaoXRAdwwDse/q5qHyskRDUPZxEvlvG2qS7tds8
         ZiOiLPS1Zv81EhajhrhnBj1y7SqLZn4aID4ssW94nK+54eZ/ONX7kSP2w4e5E88xt5LU
         qqgQ==
X-Gm-Message-State: AB4q+uG8w20SOTRPAMyI/sV5d2QA3PORf2b49BDObMmIFTh44OnsDvBr
	9jvV1ldrXRiNnst4+KFxJi45Gbq4FXhUOjj+P0CCj16d5vYibCB+E6QVWAXOGSweuMYTio5+YrO
	8pgsDRUQ=
X-Gm-Gg: AZFdTZexpUzaybuudGQoiKibMbuwsnoDONkurk7Gmn2UMRiVw3+OBxPQrU9YrLMqlt+
	k/oFg4UKlYXAX3AQY8Q5Keby/yanzZKBV8JhHnorS+X1kXmCnjG+CXkfweK07k14/txqB5hhWUR
	RnCBij5kEWXIFEz+jlqX9MmPCcjOyu6pd5RsIvZ8w15Kd7tmblhxrNV72u+9bryUf0aQT/JR6ST
	Xs5IUkTAr3y0x7jOlag7p6OtYw0EB07PdpFvOjocvH4cTR/bWgn3BZMfzhlEh+FzqKC9buWKZFA
	OzihsjsVL0699CD/S5QVD//0M8oW8Ck8SQc87WgKXd3Q7tsO2WCYlp2Yo6gxnzD1me8nT9NusND
	HXuP+C2ZEl2e9ie0CC4jUC49AJFjzXUsS020N0jbiRQ4dwkTm5AdaPWNvlxsiKgvZspdlyeR6ey
	fC7S+diJ9nDAWzl6J273apePbEQDPjXdOAfvKL3ZE79eTC+F4fqiw2HsqisVeZQd5+Bm8Z0tn0V
	TNLPjE6AUlT0hbhkxHmiEVVSlFvf4A8LsRB3Gk7Dl5aDJdOeQro8dPXccusjUk+FSwrQ2cj9beM
	B5Pjq2R1+Waqz092cNL4MREN4P9Me/PhNBnuogaIPzNMitiryIyHc79CsTd3h1zz3QKq0+5RbpB
	5x/sJlCJRxHRIPlcY42FRVjmWG4Jo4wPXjWZ1B/I0e7nBSg68jg==
X-Received: by 2002:a05:600c:3b04:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bd92e3c30cmr14074965e9.29.1797377984431;
        Tue, 15 Dec 2026 15:39:44 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.44
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:44 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 17/78] qemu: fix CVE-2026-3842
Date: Wed, 16 Dec 2026 00:38:12 +0100
Message-ID: <316dea3ca34d08c1b271772f08fd53bba00bf056.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252974
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

This patch applies the upstream stable-10.2 backport for CVE-2026-3842.
The upstream fix commit is referenced in [1], and the public CVE
advisory is referenced in [2]. The individual backported commit links
are recorded in the embedded patch headers when the fix expands to
multiple commits.

[1] https://github.com/qemu/qemu/commit/85af4e937016ed2f20122eb116597d1abb30c5c0
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-3842

Signed-off-by: Devansh Patel <devanshp@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/qemu/qemu.inc           |  1 +
 .../qemu/qemu/CVE-2026-3842.patch             | 87 +++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 meta/recipes-devtools/qemu/qemu/CVE-2026-3842.patch

diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index 3f494e11bb3..e62a6843199 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -46,6 +46,7 @@ SRC_URI = "https://download.qemu.org/${BPN}-${PV}.tar.xz \
            file://CVE-2026-3195_p1.patch \
            file://CVE-2026-3195_p2.patch \
            file://CVE-2026-3196.patch \
+           file://CVE-2026-3842.patch \
            "
 # file index at download.qemu.org isn't reliable: https://gitlab.com/qemu-project/qemu-web/-/issues/9
 UPSTREAM_CHECK_URI = "https://www.qemu.org"
diff --git a/meta/recipes-devtools/qemu/qemu/CVE-2026-3842.patch b/meta/recipes-devtools/qemu/qemu/CVE-2026-3842.patch
new file mode 100644
index 00000000000..d5829415dd0
--- /dev/null
+++ b/meta/recipes-devtools/qemu/qemu/CVE-2026-3842.patch
@@ -0,0 +1,87 @@
+From bb8f9f4c4ad3a0ea1855db2dfee74dcf6eafedc5 Mon Sep 17 00:00:00 2001
+From: Paolo Bonzini <pbonzini@redhat.com>
+Date: Mon, 9 Mar 2026 13:20:35 +0100
+Subject: [PATCH] hyperv/syndbg: check length returned by
+ cpu_physical_memory_map()
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+If cpu_physical_memory_map() returns a length shorter than the one
+that was passed into the function, writing the full out_len bytes
+causes an access beyond the memory allocated to the guest; or in
+the case of the MMIO bounce buffer, an out-of-bounds access in a
+heap-allocated object.
+
+Add a check similar to the one already in handle_send_msg(),
+and take the occasion to remove repeated computations of
+recv_byte_count + UDP_PKT_HEADER_SIZE and clarify that the
+code does not write past out_len bytes.
+
+CVE: CVE-2026-3842
+Upstream-Status: Backport [https://github.com/qemu/qemu/commit/85af4e937016ed2f20122eb116597d1abb30c5c0]
+
+Reported-by: Oleh Konko <https://github.com/1seal>
+Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
+Fixes: CVE-2026-3842
+Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
+(cherry picked from commit 4f28b87fdd24df2049626106b7c24d0180952115)
+Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ hw/hyperv/syndbg.c | 23 +++++++++++------------
+ 1 file changed, 11 insertions(+), 12 deletions(-)
+
+diff --git a/hw/hyperv/syndbg.c b/hw/hyperv/syndbg.c
+index bcdfdf6af..134dadb89 100644
+--- a/hw/hyperv/syndbg.c
++++ b/hw/hyperv/syndbg.c
+@@ -193,7 +193,7 @@ static uint16_t handle_recv_msg(HvSynDbg *syndbg, uint64_t outgpa,
+     uint16_t ret;
+     g_assert(MSG_BUFSZ >= qemu_target_page_size());
+     QEMU_UNINITIALIZED uint8_t data_buf[MSG_BUFSZ];
+-    hwaddr out_len;
++    hwaddr out_len, out_requested_len;
+     void *out_data;
+     ssize_t recv_byte_count;
+ 
+@@ -222,29 +222,28 @@ static uint16_t handle_recv_msg(HvSynDbg *syndbg, uint64_t outgpa,
+     if (is_raw) {
+         out_len += UDP_PKT_HEADER_SIZE;
+     }
++    out_requested_len = out_len;
+     out_data = cpu_physical_memory_map(outgpa, &out_len, 1);
+-    if (!out_data) {
+-        return HV_STATUS_INSUFFICIENT_MEMORY;
++    ret = HV_STATUS_INSUFFICIENT_MEMORY;
++    if (!out_data || out_len < out_requested_len) {
++        goto cleanup_out_data;
+     }
+ 
+     if (is_raw &&
+-        !create_udp_pkt(syndbg, out_data,
+-                        recv_byte_count + UDP_PKT_HEADER_SIZE,
++        !create_udp_pkt(syndbg, out_data, out_len,
+                         data_buf, recv_byte_count)) {
+-        ret = HV_STATUS_INSUFFICIENT_MEMORY;
+         goto cleanup_out_data;
+     } else if (!is_raw) {
+-        memcpy(out_data, data_buf, recv_byte_count);
++        memcpy(out_data, data_buf, out_len);
+     }
+ 
+-    *retrieved_count = recv_byte_count;
+-    if (is_raw) {
+-        *retrieved_count += UDP_PKT_HEADER_SIZE;
+-    }
++    *retrieved_count = out_len;
+     ret = HV_STATUS_SUCCESS;
+ 
+ cleanup_out_data:
+-    cpu_physical_memory_unmap(out_data, out_len, 1, out_len);
++    if (out_data) {
++        cpu_physical_memory_unmap(out_data, out_len, 1, out_len);
++    }
+     return ret;
+ }
+ 
