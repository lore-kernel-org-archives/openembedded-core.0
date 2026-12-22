Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62592.1797898964434619807
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ZOUlcVqt;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd81927addso1771065e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898963; x=1798503763; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FevC47D5yMT1GCLEhAcNgjDbhiJo/jTLjCc4YexLYP8=;
        b=ZOUlcVqtUT5ZvPpOXKMgDKruqu4IxR6SiFSXD6DHjbZFlySwxBLF7NMqlziW6qzMWY
         0p2hsV9U3t0/vLF9WCY7molyTn1liYLE17GkHWGgE6r+S90cdn++fNH2xKkKydjvXiQq
         JDha44YP1+vfxvVHbbIno+7NSdkbxKIDsRaoSzDE3T257mb6owflVLanW/eBoRpo046U
         tGZ72zywMXdEighJwNZTVP56g0xZCi3vs79pPsaa7Vox0mc3q/7tqQAD5wlX7pXT/F03
         Ynv+xb9EOPTE9ncLwqYFd+/6ufTQAKphIT/0W8BX91yUJtL+Sc1ihCz0329JKtowCeC2
         eV1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898963; x=1798503763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FevC47D5yMT1GCLEhAcNgjDbhiJo/jTLjCc4YexLYP8=;
        b=hXkyEPPdhI4TmLhhtdzFy1wAZTbKdtkHHnPTA6Tm5+U60LHWlJo5Gfjk4Kixx36x6h
         bi4D5keVyNbOI8sAsRSArqeRUWUfpmDtwYDmupQK1oqrb36A/KoHcGCzvlukLHQcGDHb
         qPshEOZQN4QOCvE6k3S7Zv9TUVurZgiYVzCV5O/yObErCROtAKX56AY/2fNjYoz9BuCE
         iwFouMI4eDAzuwwjnxNNse+CiRwNMOKytkwxz0F4C1XJkPXG6iuW2vikaurBRzurySF0
         i2nrVivuTDvtwT48NnXOwrbICC7cRNBaT1IoZxMaezHPTKbRXgno9UEv4vEhg6AUK7Xi
         AJEw==
X-Gm-Message-State: AB4q+uEEBZ9IwWNdhPBfMywPPN5yvzAOZeDYHCUKnaMsPplwhnmLw3kU
	X+6mAq6+oQf/XF2F/956LJJU9dnBZ7VpEOiSaq01u9tgD1FIMETZixFPpsXer5l68GHcR3K5nj/
	U9f2HqjQ=
X-Gm-Gg: AZFdTZdNhJktHDPpqZsDeIPY8SpGqmIRnXfl9Op/brQjNh1whGAOI4bnAhrhybWvTqJ
	kVuqR+qA2myrt/brsyPLM06VyTpbbmosyP7/mvAX7x4qBolQkNs8hAxBecVIa/FWBu+e2c5drKC
	S3fTwDETQAsuKfHQAtLkSBK3V4+9jE3JeR2+tUOglgzJ6wE+g/kAS0bMPOeJFfnPOc2I7STuzRV
	NTWa00sRwiKpTrHr7ODd+0FUJnGHeirQnw/EAEZLlPxfK5Jftf+3tPRnTQo8GokzFhs8lPWIju7
	4geGwtj46fjQe5S4TV/w/IhMyExmygKAIABYhuppedmW/2c1oepFpIYdUharHh5WuiX2tzzTW+t
	we4ZsPCCTujVlB1JJq3YRLqc+1zLegVeHX+Cc/f64/7w5NEL8BUi//PPPwr+YFv+s83qGGEIVmN
	25TB0kzjEv+PDhoxsyFDJbMkCbWLHT5RxzgRSFb6HbwE+l5nufuWhUFuy33f0FVNX0JBSsEiqDw
	R3izgloc70doIbFjlog1bInH2y7+1VGJr3eXPNG8F76FR4pRuoMrKUmNsWXx9DQBBjR61xyjKhI
	yYsRTMPk7TcewvICJDIOAqpjbcz5HdWGfFeV8Pa6H9AbyjHZZcLj3PmbYia6qjeGTpC6qVgvpVt
	Om6eU8poqmS/8P22+NC0MYnZAVtlfRXwHD6+mlETrEwPgRUzskw==
X-Received: by 2002:a05:600c:3b8a:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bdcf8e4b06mr5674735e9.32.1797898962990;
        Mon, 21 Dec 2026 16:22:42 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.42
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:42 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 31/34] libssh2: fix commit hash in CVE-2026-66034.patch Upstream-Status
Date: Tue, 22 Dec 2026 01:22:03 +0100
Message-ID: <dfaea495a0854cd796c27ab65469f22bf8ba9668.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253536
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

Fix typo in commit sha

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 6e1475cdd1c358a820b8f1d61f29df5bda76814f)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch b/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch
index 906356baf28..fc218e9296a 100644
--- a/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch
+++ b/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch
@@ -14,7 +14,7 @@ Backport adaptations:
   1.11.1. Replace with the equivalent _libssh2_error() call.
 
 CVE: CVE-2026-66034
-Upstream-Status: Backport [https://github.com/libssh2/libssh2/commit/a13bb6c773f0d55ad1628cede57e99804cd898d9]
+Upstream-Status: Backport [https://github.com/libssh2/libssh2/commit/a13bb6c773f0d55ad1628cede57e99803cd898d9]
 Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
 ---
  src/publickey.c | 7 +++++++
