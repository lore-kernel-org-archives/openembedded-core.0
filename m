Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1520.1797377989663183096
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=NUSpoQh4;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso8263525e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377988; x=1797982788; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3fDcf6/38RN9weUP4MIDFwymulE6OtoOT5PwI/Y6mQk=;
        b=NUSpoQh4Mvefe2TS89t02f5S11hEC3yRJmFQrpWPr6FmbYUGZ97bLkWjzFBO/kniUD
         YSXShRgCs0Lt17Yk4gAaXhkPGWlcO5lWYwxqlEyqoIH1s/Jh7SH+5zrC3g61tN9ctYFN
         NHvj97mzjJV9SXVV/QnStRpe1vz4Apj7j0PuIT3iLZT3SYIvd3TY5jPWJjjDuFgKw71L
         KAHxLIHF+vXuWXvdPLOhfDpWpnoXm/xUBh/0ZOjhzgtf3nxJhbrZCfBVeXfoGVqX+DFg
         ibbu71/+bSTlV6QPwKXu0RZjMVCzkyfAjuRf+WBQ/Odqq62edzIu3GK4cvHnuzXCYWAY
         IOrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377988; x=1797982788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3fDcf6/38RN9weUP4MIDFwymulE6OtoOT5PwI/Y6mQk=;
        b=RknJOn5MTDuYhGCMls64kke9bdAva9WGucK5kQMIkcghivv3qj4AubX7UfFzkkIta2
         xNVJ3TbBv+bMPD4HHgm1VxssQ+Ob/MWQHMIuG+zCf/8tv5g7lZ4csfcrrNbhi0a6pgBH
         caSBB01r/vhFM4NvTGLchX6VgWxORLPUrDuegwC6FaHMhiKnAz5Cjv+6OQC4jJjTD2BD
         2dDh2CszYgj3o+YH5ugXUp/6Fy+hk7ifmaRbkq78dGqvapVKUOF2IgdTywRRhhkml2XK
         8Z+3i+e4/0JPOTRmHi/1HeSAcOpK8l5bEgN8pb1C/oIGleVxOIdO50e2dqKb1UVW3t7c
         ZRYw==
X-Gm-Message-State: AB4q+uGcDh33nFcM17AUb+w6+MAw8cP5gqVdBRnLZ3ckcgCbkgAcY7Up
	340CiU9hlSA5TYXx/GByaqQyFBa4dcaN9bZaOg/5U6Dyz+alSgkWpkzQpxslHaQwullON5yv8RX
	ckriqNdE=
X-Gm-Gg: AZFdTZf8TaZZnHwKiWr1471XBBeGZ58+akDOe+nbZT7Q+d/K1Gk74K3n/HOwImaG/VI
	LT6B56Ofn/La9xJ8gu5LX3vFklsyeAhusJ7oQpgmJWTR5/TqjWrl1uGItQi77EJPZr+aJmCHPJh
	RcXPH+2q3nAGKJbuPtQTpLnud5gHATIYbSIldK+epgV/m3e+o6FOJ7f5FHpvDoku/5g+c56VIua
	OjRfqY9XYuCpC50dSMIudwG9oCdqPorXvkxRT8YdOIg5+gE8nNMrUpm2JFoS0rKeP3K7ovWFnQT
	HfAnET/maKCl5CloeKYiBmBZ6oZBq/1mo5/+rmq+NITSGfsVWvzsYG5nlqaMtb2408HHnxaSEZ/
	3q5HwZdwo/PEKb9uEsmp/3nGqCQdVcUTMRmF0OYxV4ORB6LVdSpqI4gU6oBT+C9ZmdLl/cp/61Q
	NfOahr80foWumId4jP0tueEAcQBzDm5xGI85DQarsCAAu8r4rXjk2nkHQeQhLjkoBijHz0Fu0vN
	luXR9d/GHCW7Cim9u6J71sDS0A7Sz83uOOGHhBDSebI9VnnSbjeLJ9Y/zf0vqrbd2N+sfhJQh4t
	/qVL3o8Y75wgUNDmW5TAYlONs+BBlfAQRfSmGcsdsKiMETrl48E/R3qBuwZYwDSTF+DwRi2S4TB
	tdPCY44Sos7/ytviRyudlqXNYzZZLoDqilDrFO4auyAmLwqBPeA==
X-Received: by 2002:a05:600c:8b55:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bd92e40602mr15043675e9.29.1797377988153;
        Tue, 15 Dec 2026 15:39:48 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.47
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:47 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 24/78] checklayer: Improve debug output
Date: Wed, 16 Dec 2026 00:38:19 +0100
Message-ID: <b1481e6daedb97d34afacd1c4f8ea97b7a5c49f9.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252981
Content-Type: text/plain; charset="utf-8"

From: Richard Purdie <richard.purdie@linuxfoundation.org>

When tasks don't match, the printdiff output alone can be misleading about
which tasks didn't match. Print the mismatches explicitly to aid debugging.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit a2e37fab7c7f8aac4a5b1bcfb696a3fe263326bc)
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 scripts/lib/checklayer/__init__.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/scripts/lib/checklayer/__init__.py b/scripts/lib/checklayer/__init__.py
index 274dc7578fd..aa19a8e2ae1 100644
--- a/scripts/lib/checklayer/__init__.py
+++ b/scripts/lib/checklayer/__init__.py
@@ -422,6 +422,9 @@ def compare_signatures(old_sigs, curr_sigs):
     if not sig_diff:
         return None
 
+    for task in sig_diff:
+        print("%s changed %s -> %s" % (task, sig_diff[task][0], sig_diff[task][1]))
+
     # Beware, depgraph uses task=<pn>.<taskname> whereas get_signatures()
     # uses <pn>:<taskname>. Need to convert sometimes. The output follows
     # the convention from get_signatures() because that seems closer to
