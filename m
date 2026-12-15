Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1530.1797378002296008436
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=o+g9WOzx;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so937138f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378001; x=1797982801; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0dEYWb6HQO5PQWyiYZzWAHnWzSK3DqBaDFqFjzl+X3g=;
        b=o+g9WOzxLD6UwM2Zb5pgI3aDK5eGAxSCvVWf+is39RQqHqBYKru/WeVC0Tua4sQIdg
         mjRumJU1nTXuvySKc0SS3B2Tevk5xad8gQGdoIJ0BbNnjNn3IRxn1Cfi73aY/QcXgim+
         eje+Dh8J3JLxVdGK47G58uNwmQ3QMofFYHlfokkN8ewbjE6oINUGDWg15zXy0mgfWxCV
         JeOBSo+u0sKNK6bDVN7huMUUAebBSFUiVv4og76Q1xk+vxvltkdorKJ0tCk3P+CguLcJ
         5hFF/RegcVEoMN5+UCELExrG7niNkln2fSSGi9NvPM4qmDejMuPF1NUXKjJ8yBtF5dP8
         h57w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378001; x=1797982801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0dEYWb6HQO5PQWyiYZzWAHnWzSK3DqBaDFqFjzl+X3g=;
        b=s6xucq62qBI52uJS8yWfNxuo7zaxx58Fo9pw7tblxLhN5rGEYQIPCmGhTmRuTaq9Zi
         tB9ztG/Yg7t730oa9yJM3i+xLl7p6cPcTr6Oo9yT0KLLMmEG1As1iqdmNneYF8LsH0gW
         9WKGexKx9LDMWlIdmEeWkNQliztO/6QhSs/39binF+fvEml3qwKmJc2nimjI6aiE/nU9
         bDXpgq3RV1nrQa131b8eGTtvHYQ6u/vRPafu95keOCPx48Cg8RhNnXIcOw5qw4qEbBEC
         j5CKBtDtbw71BJnOuo3h960Wj/iIWNGecw7klLHfMnOsqdSQSA11oiNlRPzbGC1ERC2d
         vJeQ==
X-Gm-Message-State: AB4q+uFVnJxOShhTIycLXajj4f+ZuwVJwAntHfRroPKG1klK0srPt5FR
	bi0de4pLsO23UFHxZmt7yp+QLB8NZv6RyPI6jDqCPG1WIpfdNDw2KJ2HR+H9Lpi5QyRekwmUagz
	Hs+JSgiY=
X-Gm-Gg: AZFdTZd0o6pMJ4sLTm0fZwPs7cjPzTEK2Z6x4/t7DRNA3kdNFGNs631MEYu2gQKTkn0
	2F/8RgonJ3w+S+ANbtYIqTB6jLRf+HScKljFuluFDDhvQGOwTDTms/gEGyYwTkpZM4wslbriOGC
	NLcCsl89n4xgVUkBIkBi4HF4ojJ/DPJw/V5R/RwsFH6TWK8QHjKpI6EcRLE979bbcmMxlzdVcZ5
	hWkRtVGpq7S8eGScMfuH2ZtZogQl7ifjgKX+DW6Jc1Icy44xeI1fXUmZ6/Pmx0CVE0TChCs3tFc
	BhW3bSrxEHP97/ka7k68wNnh0TvOeCQagf44HK28sBLcb3tV3k1edH7CEYdMVYwkqNPn2Msc2dH
	IjOQ9shdFKccTWOOI6UDZGCwApLStBWNO1JrGHmy1ulojDsPXeHMe5fLDR2KYVIOqzg24sokYxF
	AYUEhKxwUTRZ3Ivs3JfLw0Wis3aKllUMZJtLTkP18jVp2joepMg7+CXpXliRztjCXhI/d0PtGCZ
	ovr9/6lB0PMGGnGZcR7EH095OGVVHgGqdOhjhxBgSg5cG+2JX7R/JPymiAayB+ORsP1E2Vi466e
	TyX7bPPErAiIZf+Sn/dg0zeHnib2uDG/9J4ntTxpdki6s1ydRMRmd1Ume4vuIzpp0dKfBVZpWQv
	x1e7n756PZs2o3bN+slhYcE9QHL4VKuTKwoAif6WLBfJrpAVtbA==
X-Received: by 2002:a05:6000:4618:b0:4a5:33ad:8721 with SMTP id ffacd0b85a97d-4ea77e3eb1bmr854263f8f.0.1797378000779;
        Tue, 15 Dec 2026 15:40:00 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.00
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:00 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 47/78] u-boot: Fix CVE-2026-15390
Date: Wed, 16 Dec 2026 00:38:42 +0100
Message-ID: <594adba2bc7c58d145c9d300a55903149c6ba500.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253004
Content-Type: text/plain; charset="utf-8"

From: Mandar Kamble <MandarMahesh.Kamble@windriver.com>

Das U-Boot with CONFIG_IP_DEFRAG=y parameter fails to clear IP
reassembly state after delivering a complete datagram. An attacker who
can deliver fragmented IP traffic can execute arbitrary code by sending
duplicated last-fragment IP packets. This issue was fixed in commit
b1aec609bb5e0d08c25c888c91935287ab4ee5fa in version 2026.07.

Upstream Patch:
[https://git.u-boot-project.org//u-boot/u-boot/-/commit/b1aec609bb5e0d08c25c888c91935287ab4ee5fa]

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2026-15390]

Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../u-boot/files/CVE-2026-15390.patch         | 63 +++++++++++++++++++
 meta/recipes-bsp/u-boot/u-boot_2026.01.bb     |  1 +
 2 files changed, 64 insertions(+)
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2026-15390.patch

diff --git a/meta/recipes-bsp/u-boot/files/CVE-2026-15390.patch b/meta/recipes-bsp/u-boot/files/CVE-2026-15390.patch
new file mode 100644
index 00000000000..e3cc208aa4d
--- /dev/null
+++ b/meta/recipes-bsp/u-boot/files/CVE-2026-15390.patch
@@ -0,0 +1,63 @@
+From b1aec609bb5e0d08c25c888c91935287ab4ee5fa Mon Sep 17 00:00:00 2001
+From: Mateusz Furdyna <mateusz.furdyna@nokia.com>
+Date: Wed, 10 Jun 2026 16:25:33 +0200
+Subject: [PATCH] net: clear IP defragmentation state after returning a
+ complete packet
+
+During the IP defragmentation process, after the reassembly is finished
+with the last packet arriving with MF=0, the reassembly state wrt.
+static counters is not cleared. In case this last arriving packet with
+MF=0 gets duplicated, payload bytes are mistakenly treated as hole data.
+
+A malicious actor who can deliver fragmented IP traffic to a U-Boot
+instance with CONFIG_IP_DEFRAG=y can corrupt memory via out-of-bound
+writes and redirect control flow into attacker-supplied payload bytes
+that already sit in `pkt_buff[]`.
+
+Publicly available AI models are able to generate a reproducer based
+on the provided information.
+
+Fix: once the assembled packet has been handed back to the caller, mark
+the reassembly state empty so that any further fragment (duplicate,
+replay, or a brand-new datagram that happens to reuse the `ip_id`) goes
+through the normal re-init path and rebuilds a clean hole list instead
+of dereferencing payload bytes as struct hole.
+
+Fixes: 5cfaa4e54d0e ("net: defragment IP packets")
+Reported-by: Mariusz Madej <mariusz.madej@nokia.com>
+Reviewed-by: Simon Glass <sjg@chromium.org>
+Acked-by: Alessandro Rubini <rubini@gnudd.com>
+Signed-off-by: Mateusz Furdyna <mateusz.furdyna@nokia.com>
+
+CVE: CVE-2026-15390
+
+Upstream-Status: Backport [https://git.u-boot-project.org//u-boot/u-boot/-/commit/b1aec609bb5e0d08c25c888c91935287ab4ee5fa]
+
+Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
+---
+ net/net.c | 9 +++++++++
+ 1 file changed, 9 insertions(+)
+
+diff --git a/net/net.c b/net/net.c
+index ae3b977781f..61c5a6ef6c4 100644
+--- a/net/net.c
++++ b/net/net.c
+@@ -1103,6 +1103,15 @@ static struct ip_udp_hdr *__net_defragment(struct ip_udp_hdr *ip, int *lenp)
+ 
+ 	*lenp = total_len + IP_HDR_SIZE;
+ 	localip->ip_len = htons(*lenp);
++
++	/*
++	 * Mark the reassembly state empty so that any further
++	 * fragment goes through the normal re-init path and
++	 * rebuilds a clean hole list
++	 */
++	total_len = 0;
++	first_hole = 0;
++
+ 	return localip;
+ }
+ 
+-- 
+GitLab
+
diff --git a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb b/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
index ca7126b4854..381fcb8e7ee 100644
--- a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
+++ b/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
@@ -7,6 +7,7 @@ SRC_URI += "file://CVE-2026-46728.patch \
             file://CVE-2026-29009.patch \
             file://CVE-2025-70290.patch \
             file://CVE-2025-70293.patch \
+            file://CVE-2026-15390.patch \
 "
 
 CVE_STATUS[CVE-2026-33243] = "cpe-incorrect: NVD currently maps this CVE to denx:u-boot, but that mapping is incorrect for U-Boot; the U-Boot-side FIT issue is tracked separately as CVE-2026-46728 and is fixed by the included U-Boot backport."
