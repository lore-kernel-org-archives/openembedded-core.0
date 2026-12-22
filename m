Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63136.1797898963056378929
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=k+ZDmfjZ;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so2354885e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898961; x=1798503761; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LHPy0x6f5JAO5ICCXVaW3m7LRPI5MxaeYiyZjRzrX98=;
        b=k+ZDmfjZnf+KHpNQbL5VA8PNTmEOzBd+vqqZjWB6QVDb7+ROVcnVRTufgXRsr6cZxp
         PiskUp2LIzxv4wlElQhfa7se/UHiksXEn9qYfAhvLOsDSvMzXaZaq6uSD9XIzM1xrtHm
         0h8hu/UQuPkukp7nhAyKzMvhaf2SQRaAQzEsD3q9pn2OkZdJskADB5K2wOoKRr0ADgEO
         OE9h6n2kRh5LcUjTxcKNOu677d4deMr0vXdG1ktoUfxl9yeJobhMOgKi4dBc/vMmUc1F
         sNMhtnBBZmD6N5VA+Q1JRloG0jPJwSGM4tHnV/HXnasq5lLqBSRS5wpBwMSiCHfnGMeo
         IPLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898961; x=1798503761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LHPy0x6f5JAO5ICCXVaW3m7LRPI5MxaeYiyZjRzrX98=;
        b=r9MT5zgM+UYoDHKLuypYKmhMKEW6UYUqmPcPFnwq6KgDwgzdC+dF211oghK3H35Cdf
         nxErO9bkIgp0Fwl5Ta0qQPrshO9yiEkRNYC9xszTGjI6yk/SBA2VfA5ZBNt9xnR1knS9
         bVWNbZ3H9FH4RBq7iIb1m+ZY4NNjwwTgeYem9+y4zrVELQ7mVVUEoheqOcCKdNx8uDi3
         zTB/2/+ktgn8AxL26DSTNqdPW/d/b6y5nYEmxGggsOkm007e8b+37lLdlH6lJzcVTsA5
         xT/khN6ngIokbcyoG8DsVeSaXhLjbgYpSXt01AUa0ucSR4ZKGfqwqk76XF2AZ20LOccc
         s2mA==
X-Gm-Message-State: AB4q+uFhKjKov5lfvLzxlplsHu5iG5HB36dCR2qy1FtcddXE71bX4kV+
	b62GGICiO1tgrJ5Kjx7llVtxffgg1SfK3GRGnzeKEv8T1no5lLFL5+RS0dNPTxxnQ9eAK6l/Lmy
	fZO5JKDE=
X-Gm-Gg: AZFdTZe/+QiDpOw7jEIGqbAFJir7/c8C+JHpETEq89Gl6GgK3FDA6UcDi6+gBdjsQTA
	daQTRIAS8dKbPgb+ZbOK9UqKJW4g+Dzr3QfCygZ6eBcK0trRoKHFBxiHYUCdrWAl1DyAAnM0LFQ
	3cybt5u1bQoA5yWnMc/5EsTYbUWZUWXGKWLV9mPFU87SbY/GlPjFITL0bGYazELfJ22DXI1LJ9k
	hY48ZpF8fioSNV2VZVDAiX7HL1B2jpeXguFhDpmAdzXJZpTBaIh8MBjpWYobuVyKFhYhfzX6I81
	XJ5PQGxYSYP4Azy5iJO+ZYxwQiLcaRwDVvV5j5+YSjIDkg2AKdCK26QVejht8nxKrRDPv3LDAL7
	lrchBpYDUI4lsMqWHPxNjkA+MiPuUgZdSfz/fraAM6gldjpatjnruQcdP0QVJCy3rQaHBLDI+FE
	BEFafQmnVfJ1JwvRDoiNH+V2fUT1qsW2e4Y//AnW1u6VBHFRfCb7XeVtq88aOPv1zQWHAUHDpEb
	nZoqTOJQUpMU5r3f5wf1eVZdTv72dpwl5nO4Yh+FZFplEtTybDn+1Dk9RqwhsTPPm00Li8NIXgD
	Yh+XrJL8WYY7KBq955lfssjUqgFov9N+51RCAKHk8sD6tb6uD+Qr2Gl5lO46wPJ8wMGlyDh7/44
	Zl9rPVPxfzDj9YQvljlf5WMbvUlzqzqv2MiFSqbd+9bde3gPlWIc=
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bdcf8976abmr5006705e9.13.1797898961641;
        Mon, 21 Dec 2026 16:22:41 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.41
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:41 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 29/34] xdg-utils: mark CVE-2020-27748 as fixed by CVE-2022-4055.patch
Date: Tue, 22 Dec 2026 01:22:01 +0100
Message-ID: <2f1c6a4b2eadf5f58571d18d96cd5d62c7798811.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253534
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

Commit 18ee098dcd8f ("xdg-utils: clean up email/attachment patches")
dropped the patch for CVE-2020-27748. However, CVE-2022-4055.patch
removes the run_thunderbird() function that contained the code
vulnerable to CVE-2020-27748, so it also fixes that CVE.

Upstream have since gone in a different direction - we could backport 6
patches to address both CVEs in the way upstream does, but that's just
churn for little benefit at this point. xdg-utils 1.3.0-rc1 is already
out, so hopefully we'll have a 1.3.0 release we can upgrade to soon
anyway.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 32aecef2d84dcd487628efed3fa4376b02f76092)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../recipes-extended/xdg-utils/xdg-utils/CVE-2022-4055.patch | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-extended/xdg-utils/xdg-utils/CVE-2022-4055.patch b/meta/recipes-extended/xdg-utils/xdg-utils/CVE-2022-4055.patch
index 6adce1fa40b..104a86c1e35 100644
--- a/meta/recipes-extended/xdg-utils/xdg-utils/CVE-2022-4055.patch
+++ b/meta/recipes-extended/xdg-utils/xdg-utils/CVE-2022-4055.patch
@@ -10,11 +10,14 @@ thunderbird -compose to='test@example.com,',subject=Test,attachment=~/.thunderbi
 
 with working attachment and message. (And, yes, ~ expands to the home directory.)
 
+This also fixes CVE-2020-27748, as the removed run_thunderbird() is what
+turned attach= in a mailto URI into a Thunderbird attachment.
+
 Upstream-Status: Submitted [https://gitlab.freedesktop.org/xdg/xdg-utils/-/issues/205]
 
 Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
 
-CVE: CVE-2022-4055
+CVE: CVE-2022-4055 CVE-2020-27748
 ---
  scripts/xdg-email.in | 89 --------------------------------------------
  1 file changed, 89 deletions(-)
