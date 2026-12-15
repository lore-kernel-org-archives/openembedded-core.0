Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1523.1797377991493931895
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=kPyjkeK/;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso972850f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377990; x=1797982790; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9tcpN0wt1nUBH9dDs/R97p1yO06Nvqo94btGU0yYgFU=;
        b=kPyjkeK/7pD6LCRVlYwQhKTav39fn3s9IKGybKxIRmKiyaEN8+FquwMjYi28dbODPQ
         jjvbLKmWuABx1oOA2uAHoGsjNw8whJYOh9850q3H1eFEZEJOyVQIWw21CdyFkZ5foMZg
         vl4gvMLwhVWkhDnZ3TIlv0kJEzEt8cgGUooTfXod6b6T1eJM95lBQbHMaU4LP9iUvQkR
         vpaShGT/OWYwaJZpK6Q/arUlzyabIRlUozYVlESoFRVwDsmpsTMawamIlsgxsMsToDzC
         v17C56WSJaEDpApGrQSQ0mwVuckvFkVTL6y+ToDTpBb9Y6DC5mEDQZwLgwoDWldXlINZ
         XWqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377990; x=1797982790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9tcpN0wt1nUBH9dDs/R97p1yO06Nvqo94btGU0yYgFU=;
        b=kk3Lhjh+1sop8U3pCcmifApOKC3RIu8P679QtftxEwU+ixtXo8LK6UFtv5rZlbKRtW
         yGdO0Lbj9FStaFbXxNacvlYO5JSKMiolw+cU1AHDdYQ2cl4GTkYXuTB5CQFV4m4mxwkr
         3DIZwGbI72cJznBemEbCE+U+aU62rWyLT3Hbm8p64x266v/2z59SYkujdSHTHoSY7B1G
         Ou2naB06ICDjHm614vhRVpFvxKsTEAG6gyOXbloGcsCBbIk0I19VlN9GGe8gt5VyQ/o3
         PN5W9DgNhk6X6bSG/vJLW7X8Pq3ua2RU/1EoNADlBbhlfOuAVK9OcVx4AZJGwP8Jkflc
         ocYQ==
X-Gm-Message-State: AB4q+uH3lLgKXIaxYsYxvXkwvEWZ3iGMt9zjtrGBtdBmq0+8K8CXCdVb
	06bvtmf0CZUnlcLoEcTTtg3c1QqwYQuTcd86j0qYr7SiEa8gvYoYilVzOoffyNCqZkqcFWVHEgF
	yF263pU8=
X-Gm-Gg: AZFdTZdiQKjOwOIGmcl+TodymRI7jgcbTGVi8RYa1wtzFdO0yuL5F7jHvaxY8uG8p0+
	gH7JUcdSUzbyWbxGRkO27A9IkCircelTCm227fXoPHZbfe0CBsxaAR9a2PRzZDm5BoyMODDBaXW
	X1nYDM6Q06JcRWSu+cVgFA6e/tkZvDT+1u0eHjL7Z627eLI8lcDIAM6hmbDm6W5Y/ys0BZew42z
	ivIMzJLh3yFi6UUIshL7bqraerzSsVYA2ebaeKXKygISubWb7YXYtOWhEJqag56MsV7D/NQEWaS
	IvKRw6tD6i8W5TWEYvLR9S085teiINTkp8zZkL95wb0IJevhy+xWE/RBhQfc291WP65vGwwrX7K
	IOw1UPU3fVY26Z8VRfKEGf3ATKV8oGlJS0gjSs5dWYj0ipKCd0jtiaECW1TZcHcthzdQK2mUJ9v
	jZiSrcSkAD8DQFFoHS5hMCbxEYhwjAlkobplrWaxUX8JrASTd6En5NlpvQXlYgIYnKRnOYQ8cNm
	l76mNT5mkSQLZ1HiDqAr3rJXtL+ZgNAsmcyvH3c+jplRPZzGQTMSha5ao2UEGP6dWKS/jIrLxDY
	bWeQ9Qr6oMq3654J9utAUtyf+9WGHQ5YU1PofwZEq83fwrVCXjVrAHNsmZKqPvUo/9qbiu6YzX7
	5SXd/GNOeJtoYbMIcSTnw1bVg4VXEejL6G2xJwz8OLgM9SMqFzA==
X-Received: by 2002:a05:6000:26d2:b0:492:5ef7:5d98 with SMTP id ffacd0b85a97d-4ea7d7a9798mr717934f8f.38.1797377990057;
        Tue, 15 Dec 2026 15:39:50 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.49
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:49 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 27/78] yocto-check-layer: Skip initial signatures unless test_signatures runs
Date: Wed, 16 Dec 2026 00:38:22 +0100
Message-ID: <65aed33b4f6ab6292cdf6ca3de76884ed3d80f01.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252984
Content-Type: text/plain; charset="utf-8"

From: Otavio Salvador <otavio@ossystems.com.br>

Only test_signatures compares against the world signatures dumped before
the layer is added, so a run without it, such as "--run-tests bsp", spent
a world parse on a dump it never used. Dump them only when --run-tests
selects common tests, as it does by default.

Tested on meta-freescale with "--run-tests bsp": no initial dump, same
results.

Suggested-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 34c0e63b2d14ca1eeb30cf6cd087d5cb5327e19f)
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 scripts/yocto-check-layer | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index 4634672162d..4017b3a2516 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -221,7 +221,9 @@ def main():
         logger.info('Getting initial signatures ...')
         td['builddir'] = builddir
         try:
-            td['sigs'], td['tunetasks'] = get_signatures(td['builddir'])
+            # Only test_signatures, a common test, compares against them
+            if not args.run_tests or 'common' in [t.split('.')[0] for t in args.run_tests]:
+                td['sigs'], td['tunetasks'] = get_signatures(td['builddir'])
         except RuntimeError as e:
             logger.info(str(e))
             results[layer['name']] = None
