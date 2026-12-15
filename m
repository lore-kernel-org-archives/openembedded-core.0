Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1521.1797377997482952785
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=C9u5Bwmx;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so9948975e9.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377996; x=1797982796; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=teojOfBIfbhO8HSu41JW30SodndUE5oaN1K2Uc5AiFM=;
        b=C9u5Bwmxy/2f/iAbAawohnZeMjn986mZz90roq9QacrEqM8GFlH3ydM10ojfzLxfL0
         3mpan9M2mMMDZOH3sD3gWOOiF2Hi+gQVD9HHNSeC6ZjR+g6baQjuVpsLNU1Eo+4S2rET
         hC8QmZ3PI3nSdwnCABvS7Bqr8tcz9qa83RqwLkXgglDkiuOfvoItQTUWwNwFKfhAV1h4
         YDu1lNd7vFfvZB0M2y7LklmqFYHB5O2+M8P7KGD8Uv4rmmmuqg0/1vvcg3wTLz/YFrmP
         zSMevo/csVVNAZsjgzid5Nz8gI9fwSxLvdAv79xlDuBSw0yRF0uTG/fSB+qtmdwxITby
         FX/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377996; x=1797982796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=teojOfBIfbhO8HSu41JW30SodndUE5oaN1K2Uc5AiFM=;
        b=YoMp84d0wRDCnVFkjQxC9luPDRRwQg3dbYjF/Kw5moYvKIKo2nNKG2Rt6AeV37p1FH
         wAmX8pRSHRpK1Yx8a0FsVI6Gb8DBv0rH1XAlRpkK1ZDYYNvPkSr0+mk4W7z3RSxOy78p
         mN+hPr4ajEgPD57YNR78w/IsfZ/d4iCuxiJoVnjApK3bq/9r4oDvQqc47LSMcjG6OvXf
         yqGxkXGI7i4cbE5CxVhkOshTshkUgg3Mx0vO16mE2QGR0IIeZVhA6rD+70bak8ifAEq0
         My7q/0mPLELBjCWZwk7eGIeI/4rx870fZhuLOkKaNbRBYNeYjZ8XKUV6nFmuVW8cGGxG
         Xk+A==
X-Gm-Message-State: AB4q+uFAhpwibffnXBAlxwBlw7hbi66Pan4ADRzpa86oPlDXjGxw9tSY
	T3t12QFFl60dRKrkQWQ7DQbzGrLtCjAIR8nCgUPguHDc55rF4A2PO216GljH5YjmEnhSAG0NMmv
	qBEjIyrA=
X-Gm-Gg: AZFdTZfzTm0bZwdmDY3uRNXtWTpKojvN1uVS5XYYHFFb2ZXgi6O8S14YG8vBPTap5zV
	LezYVVjuUEU+Xb/klQuMwMYW2rY2Hlw3mhDYOcIn7SR298J8TofiQQNTcbDkJYgj+R3HS68mCNj
	FMc8PLMmB33AYg19GzhrZTbx6q/17oWF12fHSSoELaVe+evGd5kgMjIVxpsQ+zw5CAyRiXFGF+C
	Wlv0tcnqokOfoqL4jvF5CYOhWM4MA2R7ipfPbr9PowVJmrLG57d5F0qe9vwbwRr+eT/bqAnvC7/
	dhLTJRwW8dbisljFR9+diaJEH8QKSc7BnvqV5gfJgREpgO2agHfnLF5rB4feYC9TMZMVyL2ecAj
	2Fcg0PkGuI0DooE9njJb+ePjx1uM+eKgJ5JJhkD54dDPsdoCbV01S2NibYTEkUbKIwSHmIfGsOG
	m3vuIIHr30kGX8wlQrarFGTMnhgSQScApqR4eQuYuNSVz4SZzSLlbLYja3w0Mj6cvpBm4XSgf3C
	BMrgiTQhUxSmjV+CAwTofg1zRy+EIpftMPjfZ0SRwuRe7rZzUQu1KsB5liPc/IuyGt/cY4wMVFx
	ctaS2QctrXrc3GlwDI012GsZ8TaBnHg6KwOTfYgAOfxh9qa84vSSd/sZi66mJNh4qRIrGxsZr4E
	DN/FLJd+526VmPAdT0se/GQQdWYBjuG2PLuYOmm4MTKp15I58CQ==
X-Received: by 2002:a05:600c:630a:b0:4bb:ac7a:23f7 with SMTP id 5b1f17b1804b1-4bd936b9591mr9563935e9.26.1797377996028;
        Tue, 15 Dec 2026 15:39:56 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.55
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:55 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 37/78] vim-tiny: add CVE_PRODUCT mapping
Date: Wed, 16 Dec 2026 00:38:32 +0100
Message-ID: <b508d4dcb6eb818f805f309203427ef01e881b03.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252994
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

The inherited "vim-tiny" identity has no vulnerability records even
though this recipe builds the official Vim source with the tiny feature
set, so source-aligned CVEs are missed.

Use "vim_development_group:vim" for the historical NVD configuration
identity and "vim:vim" for the current NVD dictionary CPE, configuration,
and CNA affected-data identity.

Signed-off-by: Devansh Patel <devanshp@cisco.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 89ffb1fec8e7372b6e91ffb0b912f7a69270cf04)
Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-support/vim/vim-tiny_9.2.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-support/vim/vim-tiny_9.2.bb b/meta/recipes-support/vim/vim-tiny_9.2.bb
index e4c26d23f69..426a45ead1c 100644
--- a/meta/recipes-support/vim/vim-tiny_9.2.bb
+++ b/meta/recipes-support/vim/vim-tiny_9.2.bb
@@ -2,6 +2,8 @@ require vim.inc
 
 SUMMARY += " (with tiny features)"
 
+CVE_PRODUCT = "vim_development_group:vim vim:vim"
+
 PACKAGECONFIG += "tiny"
 
 do_install() {
