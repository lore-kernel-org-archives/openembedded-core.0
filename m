Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63129.1797898959036124853
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=NtgiPIai;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so2318615e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898957; x=1798503757; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z026bLD8tlxci3fsZg3CRoU5UZ/WoXdp6LkYPsEeVVE=;
        b=NtgiPIaiLVoUYuXUfGS9KXoB1RSn5OjamHseyQbDw1nSwRtfd8/Xzt1LgCRscEjOIj
         LJeCikUVfqN5sCSI6h3gq2UJP9RmTig5rg90CqnhiK3bv67ZFA0DNINezWWmT9bgsZWL
         a2k7ToPVKgfffMDKIAXR3f2/KyhJJEkPMwR4jhiSYqwQxRYSKMB9RBQsoe9FkGVyNoS7
         W46Eu0PLrEBAVHgzqfry9MtGFMZGZYUsaHeKqIXXvOqCpU8IBKhF/AIdhUgYtPVRbXnT
         hLykK1l6OLsYfHdZE7Uef2m1T9EpFaxK0qH/834BSYbzf1IMxTkazimw3q7owsrc0HPa
         wLEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898957; x=1798503757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z026bLD8tlxci3fsZg3CRoU5UZ/WoXdp6LkYPsEeVVE=;
        b=cBfh/gczXK/2OZr3ZHEoN0KV2GIwTi1gy5aW4iaMXPjxxcZnAxkGNNHjL9PAhOT+RP
         MJfkKWkQ4q+2WlgI35aUny0f6dmbROKgoyjLPJMNfZ+H/hyTAI4gqq1x86Vol9OAGI9D
         JqW8m8HncOpIn9krfGv/qOlMDex2ja4Akl4QHSE+IVPDqk7QQm6mnYAuvxWmqnJCwAyM
         n+KKjS1crDph/MmzssjYyttIEoRcWruqV/pzWbqGUQ02vg/0Hv4AMlhGlZyQTnMX+gKP
         AyarnPshEGvvWJz5B6YbKUOVIpDjIQHdZnRsv3yFqhq2MfDEWSQz/i+s8yRtfrpbaqL+
         GrPw==
X-Gm-Message-State: AB4q+uEt1Sf3W4ybm9CE00lQvHjWMA/dBctGQGA2eI387Vmax70tSzsF
	zV5fEYzl6Wo3U/68U7jw8Khid19qA58GfarkS48hKZBbp+F3yHs8YlZPWHV6CHzYR45giTRZMo3
	VNqvHKcI=
X-Gm-Gg: AZFdTZdcQ4WnDJHaQP8E5Kl8gwlzroLvc8u4uKkBGu3itHuj6vbOCY5IYUoc3CbSWFX
	2f1ZLnUTkV9hUQLcAc8sgF96wM38zhZduz4nhygDUAAJ9Y7Qw0aMY6VVx/jV8ZGZinQjNH0Bngx
	Jlq/eTJcX5/kUaf6sX7eABRtx1f+hutXvFQskHlVWYcyJ3bX61F1IBp3H8f28FyxjHLWyNYa0aE
	KuchL8oMmcoVSyyoKct/rdrIzHqV5PBbdCgi4o3VFeHswHrQhb+Ifo075pRoox1UCy6pqLHLCU+
	B73Sno65tSobwLpCUwfLh5o8gD9XqZng6iAl3Upit8+mwiePb2DWmiI+37lcc0Sv1nVcfNMOsx4
	O2tav5lPEsBY48Yya0D88KMZCcY6P4dFGhKe3Q5DJB5QvMks7LWW0/VWhcU7lNinh7g7mvvIi6c
	xt7+FxX6EsDM19css7q7fllMcaieXEFhQyVlSGZVM/JpUCqMCtlpZfl9vmG1sGFxb1vwPi2jg6I
	5urVYFQipYN6Q0B1nCZhcbOcatVR6DOPWzPcx1EORkka1lhYg5Z0bH1ffzxv4RDSvBkBX0bya7p
	XYP98VTktI8VYm8vKN98cEiaN8AxhLuX3cHoD5bBxwagUwdYWizAQVIH9jWRrwwRkzjgNW3V5AE
	RlIQ1XL0LpOn4xfDSFhpuMWta8W1ThLo5ShOmO4Bh7tysm9b46w==
X-Received: by 2002:a05:600c:37c8:b0:4bd:a1d9:f159 with SMTP id 5b1f17b1804b1-4bdcf895613mr5794255e9.6.1797898957590;
        Mon, 21 Dec 2026 16:22:37 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.37
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:37 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 22/34] tar: add coreutils and xz to ptest RDEPENDS
Date: Tue, 22 Dec 2026 01:21:54 +0100
Message-ID: <004309da6675542e9f3bc368ce789a3b3f53e500.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253527
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

The tests added by the CVE-2026-5704 patches decode their test archives
with base64 and xz. The tests are skipped if either is missing.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 690215d234fb1c159129718aa7e9f3a5d0e5de31)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/tar/tar_1.35.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-extended/tar/tar_1.35.bb b/meta/recipes-extended/tar/tar_1.35.bb
index d229d4ef80b..6735151ef36 100644
--- a/meta/recipes-extended/tar/tar_1.35.bb
+++ b/meta/recipes-extended/tar/tar_1.35.bb
@@ -105,4 +105,4 @@ CVE_STATUS[CVE-2025-45582] = "disputed"
 
 # A test uses cmp to compare two 8GB files. Busybox's cmp does the job usually, but it is much slower than
 # diffutils' cmp, and the test times out when there is a high load on the host machine.
-RDEPENDS:${PN}-ptest += "diffutils"
+RDEPENDS:${PN}-ptest += "coreutils diffutils xz"
