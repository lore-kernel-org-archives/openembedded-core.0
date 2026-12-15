Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1535.1797378005044564749
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=YYUq/rcM;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1071074f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378003; x=1797982803; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=io5wpUt7uQEIplAWnBk4b1OTB8Jfe5G+yW8EVgtawBE=;
        b=YYUq/rcMH4IV837muaj6XFhyrYe5RoD4/sakExsnmWbdRDfxTF2y6VrVeRFDsxQxxn
         udYo69CzSznpUX1vsW+Y5/0Rr1BbVisO5+INCgAVQqzCjyKaafOAvmSfAACThSIj0eQ8
         zeaoP2OR/di4dvhLlUPvZn+Q9H5JrCh7SE8cT8XR8RI1xwbJt43iMRXu7kyivQvMEV0q
         mjKIK6OPpQ2sQvDeNdaLY83MvdueS7vhTWH6q6p+XYhH4jtylHg/A83P1VKRq4F+Om9/
         0OZx5uJ/M+zsNXZxi0728a+CePWHn6xVvksjeVZDdPTxjb6benviTvOQf9sZjE1T7mz0
         nQEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378003; x=1797982803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=io5wpUt7uQEIplAWnBk4b1OTB8Jfe5G+yW8EVgtawBE=;
        b=uJ7SeUKcjJ0qayslyhLb3yHYIW46CvYX70P1xqckk6KcHTjZmMmwcLti7D55M4TCR0
         uijGj5YlogDcTJDS1kIEEcpnCbGlCnZ6/jCKGFt0cjwrhUyD3YH2tODwverP1lUS4c+K
         +Tx6RXzZTBajtebgwmO2CfVRO0Df3LE7o3Akwy5zSn71SrIZQTO4ReSqOsVhpqWlCfRg
         ouE2TO9p1fMYgJpk86LzUwMdrHshMDz7JsThJExePKF9jk+S7MLfvm83oQnR7hrkQeqD
         BR5s3BBX7rbjbUmYUHgdGP9AMGs/zhIzjiOhZyGcMw/JEpjZS5DzZz8zbYz7QMCLuAXH
         r97A==
X-Gm-Message-State: AB4q+uFRxv9UaCGqtydqrzqv8wteD9WdGt8ZC0mCJrkQ3PJtiH4qTd//
	2jZCUWBFzCoIDiYY8DDpl9HD1UdHxwinu5H5WdwCMJxRmzxZWKuaLz1vOI6/WjXKdN6XZ1kYWaz
	uI73W0jg=
X-Gm-Gg: AZFdTZcHtcMPmf48aMMDwe4/8wDwtXUnTPJ84konQA6ovSURyWuH76cpRStj11FQZCV
	lcMctSBbPqcSi+oVbcfk42azdG5m7VsjO64gQeLT4o52Yd2BtFOKehcjszDsOQ/m795S/4SN+5k
	dAYemH8SYkpLYpj8tyAh5pGCWJTVjWyiovC6cDbERY1C1zS8mq6e0p1+BSMGwABpLkxup4MNwEQ
	+u+rtiJ1DRxxH5dnvYPT0HzuBgwm2o3SwApCv6AbSh5pQjNxiOLqpyq0riVnewCoC8xTQBRIp/z
	YzSFi5UbkdzA+ulPCuuZjpmc8I14No9oxflvEKl+eRfyQujHl8Nsm5Z2MwfMEXHoArVASvEVnmH
	Po2G6sRYrroticNdVjDl44sottmvM7lH9fPbitFnGLTqDG5dRaUw2KMOK+CIlvP7MJjpgj8ZS1P
	ON5Lo7p/w96ZvXebIiDqsA06ui6FN+czzWYLUtEJB/zCVX1kLhb86G9ODRzg0Wvo0qt7L2w+rN9
	P+IPUNrGyy3YsH+bD7hgHtzamGttzKttPgG1yluaV3ROH+kosdJcN0QvfRXE4VVK46p/GLVseC/
	On0UA1s5FawHRXJ/zgCxDjaMqnk2Jpr/h9ojhVH+yI5++EFuLsaQbs7wro+xIzc8G97Y6x8PHo8
	9qfPjvDGXEtSJwJXDaE7m+0KFw2PNEv97MBy/Cz6EcxwX0jNELg==
X-Received: by 2002:a05:6000:2289:b0:4a3:8b21:51c1 with SMTP id ffacd0b85a97d-4ea807b34a5mr697602f8f.53.1797378003590;
        Tue, 15 Dec 2026 15:40:03 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.03
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:03 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 52/78] avahi: set status for CVE-2026-58406
Date: Wed, 16 Dec 2026 00:38:47 +0100
Message-ID: <2064dfb080b91e22031563ba3845b9b5c7f08cd6.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253009
Content-Type: text/plain; charset="utf-8"

From: Yogita Urade <yurade@cisco.com>

According to the upstream advisory [1], the crash requires
NetBSD-specific ctype guard-page behavior and does not affect
the Linux glibc or musl targets supported by OpenEmbedded.

Therefore, mark CVE-2026-58406 as not applicable.

[1] https://github.com/avahi/avahi/security/advisories/GHSA-8pmv-23p5-92mw

Signed-off-by: Yogita Urade <yurade@cisco.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-connectivity/avahi/avahi_0.8.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-connectivity/avahi/avahi_0.8.bb b/meta/recipes-connectivity/avahi/avahi_0.8.bb
index 0042c3c2e3d..7c4ec2b935b 100644
--- a/meta/recipes-connectivity/avahi/avahi_0.8.bb
+++ b/meta/recipes-connectivity/avahi/avahi_0.8.bb
@@ -49,6 +49,7 @@ GITHUB_BASE_URI = "https://github.com/avahi/avahi/releases/"
 SRC_URI[sha256sum] = "060309d7a333d38d951bc27598c677af1796934dbd98e1024e7ad8de798fedda"
 
 CVE_STATUS[CVE-2021-26720] = "not-applicable-platform: Issue only affects Debian/SUSE"
+CVE_STATUS[CVE-2026-58406] = "not-applicable-platform: Requires NetBSD-specific ctype guard-page behavior; not applicable to OpenEmbedded Linux glibc/musl targets"
 
 DEPENDS = "expat libcap libdaemon glib-2.0 glib-2.0-native"
 
