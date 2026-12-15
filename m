Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1499.1797377982201922872
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=gunq31Yj;
 spf=pass (domain: smile.fr, ip: 209.85.221.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so937019f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377981; x=1797982781; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dTx9oAOMOMrffLGERg5h6eNjnsPenOxeXaPzahgeq0E=;
        b=gunq31YjDKytguFqIkKPqqVEph7SkgE40nnq8Dv+dKF7MjV7o9HIlHKBgyBNt+OZh8
         /fmVLgye1w3N+wgRuFLaFZ1xt/MSZ1KSaLnzmvMaO/x6GvUSj6dPstksJCdcePEMhIT5
         zA57VIyw3w6Ksx3TB1MTCqxklCdsFA2fXSx0yGYX0vYXGOT2XyKlsY46zz7PZpyObm6t
         vQ/+4VvauJaOBBC5m8iXrDXZzZMsdHm8KZjyrYfHy3omm8gz88I4KvHdo2lGoZEiFrXu
         NX+3z62a1cvrp5a/mgdA9zctMsNNrGlWC96hCZKgdxBaElBr7H89QETpJbbSxSHrE4rM
         eIUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377981; x=1797982781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dTx9oAOMOMrffLGERg5h6eNjnsPenOxeXaPzahgeq0E=;
        b=x+9NK0jQsZ261v6A0t9EZGeONF0gelk9zAx2Me6+aHHd9VHPtlYZRnntA41F//1u76
         Z04bwPl0A9qTY4Dcjg97Xf3lbQd9C2hEggn0QOaf11Wwq/3jNGtLTKddlMhg8RH/Wjn1
         qWXVcPWGcUzreNCPq1u1ah9sKIw+LarGM7EKS4OS0zBWThnMyOqLDL1Q7pONASEzXPkF
         cUtrv4OzGXHCkjEyojwDhD4kbPr7ODL0WfWLxs3hdwh59kdNEK0oA+73ZmqPuNRk2R1i
         dFHK6TBtDZG+XSNLvQyIFKmTQx+HKSPRsQpyaUVWedI0724V9A1QqsMoz/Z0ibkFmkAS
         soyA==
X-Gm-Message-State: AB4q+uFgViyLhE2oXeDIZaObwMzQcNF6P+kG8NEi0iw2buchjKUAhpDU
	O4menO1cn9lfk69JNTxGdMd0tLyJi02qm6xHo2z/1FbqLooYtlYtUtQLr1fkOIjzJ81OM3CDyuL
	Or+hUss8=
X-Gm-Gg: AZFdTZf2KsI5oohbOvbP/v5Z5r8QnLZY/yeaFNdq4fN3XsuiKqc3/DO1Ys8Ui87Xs+o
	+nKAR7C/uqjBFkpk/G+wgVKQDZ5aTgYDiJjhS5Y3S7iocDLR+u4kcK7eR9ixRrkzkilyuJPc05Y
	rJECszTmTBw+xJHp6lGum3QovJwz1a+RwC+02oKEtdDKI2mZPHguV242XKaHHxUyiAGIRa3xnI0
	Xukz1X75WqKOgEJiWEkPgVSI0kVpTruDeK4KRUaLd1jdHJHnYwApw+oDssyH1MhNNKXy+LFIYXW
	oOW0jU/FkCgK4SEotiUZgaAc7aHtE8Zx7Da2/KFZu/RJjttmYbtWZR4BFPUL5aZQQYZhPA+vvSO
	NqSNrozZuI0kS+0dpW5KWErzCBI1lIJ3CdmzvTc0S6H/I5yEOhVl/87tAw5ex2Tph1dcuGhMzQk
	XpwIH5PQnbt+1Wtfhh0aQ6gTxK0qcMXPawsvRjv96Xgy4L0nkgcbk8DIxfW5zcg3R9P3OK/jWQT
	HH8Vqt84i34fjj4FY9HT9LwNrN9X+B1LV8zSNAahpX07XnW1eXi6Iw5RtLaQdXME2k32kfqsEiP
	w8v/LzuVzhcIa4uEjHZPA5qn4kDhzS4IoKGWkqLvm4/rwBIRNlkk+yOa0l+NGcytqe7nQjJO/0/
	dMMJm1F5F1MGuXhpGcZPzGdPBj1qxEOOcqn7TWiAK/6uxbsv3Vg==
X-Received: by 2002:a05:6000:268a:b0:4a6:c5f4:cdf7 with SMTP id ffacd0b85a97d-4ea7ad5ec45mr795653f8f.5.1797377980673;
        Tue, 15 Dec 2026 15:39:40 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.40
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:40 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 10/78] zlib: patch CVE-2026-85091
Date: Wed, 16 Dec 2026 00:38:05 +0100
Message-ID: <4974d12f22162cf219837af1c98fc02b53cae605.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252967
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick path per [1].

[1] https://security-tracker.debian.org/tracker/CVE-2026-85091

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../zlib/zlib/CVE-2026-85091.patch            | 31 +++++++++++++++++++
 meta/recipes-core/zlib/zlib_1.3.2.bb          |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 meta/recipes-core/zlib/zlib/CVE-2026-85091.patch

diff --git a/meta/recipes-core/zlib/zlib/CVE-2026-85091.patch b/meta/recipes-core/zlib/zlib/CVE-2026-85091.patch
new file mode 100644
index 00000000000..b39aa057331
--- /dev/null
+++ b/meta/recipes-core/zlib/zlib/CVE-2026-85091.patch
@@ -0,0 +1,31 @@
+From df84af25dc1942490e1d1c899a07619152a46148 Mon Sep 17 00:00:00 2001
+From: Mark Adler <git@madler.net>
+Date: Wed, 16 Sep 2026 16:26:14 -0700
+Subject: [PATCH] Fix buffer overflow bug in non-blocking gzwrite.
+
+This addresses CVE-2026-85091.
+
+CVE: CVE-2026-85091
+Upstream-Status: Backport [https://github.com/madler/zlib/commit/df84af25dc1942490e1d1c899a07619152a46148]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ gzwrite.c | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/gzwrite.c b/gzwrite.c
+index b217b85..5123292 100644
+--- a/gzwrite.c
++++ b/gzwrite.c
+@@ -242,8 +242,11 @@ local z_size_t gz_write(gz_statep state, voidpc buf, z_size_t len) {
+             n -= state->strm.avail_in;
+             state->x.pos += n;
+             len -= n;
+-            if (ret == -1)
++            if (ret == -1) {
++                state->strm.avail_in = 0;
++                state->strm.next_in = state->in;
+                 return state->again ? put - len : 0;
++            }
+         } while (len);
+     }
+ 
diff --git a/meta/recipes-core/zlib/zlib_1.3.2.bb b/meta/recipes-core/zlib/zlib_1.3.2.bb
index 8a23d98cd3e..c6619f81ccb 100644
--- a/meta/recipes-core/zlib/zlib_1.3.2.bb
+++ b/meta/recipes-core/zlib/zlib_1.3.2.bb
@@ -9,6 +9,7 @@ LIC_FILES_CHKSUM = "file://zlib.h;beginline=6;endline=23;md5=5377232268e952e9ef6
 # The source tarball needs to be .gz as only the .gz ends up in fossils/
 SRC_URI = "https://zlib.net/${BP}.tar.gz \
            file://run-ptest \
+           file://CVE-2026-85091.patch \
            "
 UPSTREAM_CHECK_URI = "http://zlib.net/"
 
