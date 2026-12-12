Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34053.1797077513992433889
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:11:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QU0SrY3+;
 spf=pass (domain: gmail.com, ip: 209.85.216.43, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso776322a91.1
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 04:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077513; x=1797682313; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5sfLQ/vGEQipfCKDW9dy3lvIdzdBY6P5Y4sjacL8po=;
        b=QU0SrY3++rxewwCHKxiNjVLlsD63BLqYpugqn7fdzl/uyDgZvsJNrZ2c/BPv0UUXGc
         IuKuO0Y7w2p0n4YYAZuIiQPudTLsUN1Alu9r0ZL8/mMTfriMMtYw0T8acPsIzh8HSx0b
         KEriZz4gqkqdaKUVCLYlI7pu4ljZ1wDb8qw7KoN07FOv/5ztv5G6ao3LIqlpigvfqysT
         yRY6FFOOiYrC864lv39PI7+JPk+64vb0mL5QLs13moobm8T+fWbaArCg8cPTnyXhNrLZ
         wGOk9OzkVEK6hNKb2R1RsZGNOrrLet5pKvKOYwLR8PKOikjrz1f6rV9yvSCaePnN8bHc
         dELw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077513; x=1797682313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/5sfLQ/vGEQipfCKDW9dy3lvIdzdBY6P5Y4sjacL8po=;
        b=iSNd79BCkiqDebcn1phCspR/WZ2ToBwl06Zm9PF12OLumBqabMBV2LA8OEEsg8AI3s
         EpWthdGmD/7gnLUIlvCjn32rM/q6bghiKD2peN8NXQKXskzbZWac8zPMaqiFPxYLgmz9
         O9aKBhH+bAGPJzGGlKWKn+Zh2yd1jHBnn1dJwBLk+PiTCJ7EE4+H/N7/zgmvqKHcrSk1
         kGCTCPfMGn8GkrcwiTHc53aibqLYGeDeO+yh88oxrqyE3xZcr7vuEtPwu5Jd3olQ0P+f
         CSxMEtqJNUWjUnx1YV82QxqeMjwQY7wSwsSkCOT0bahkurf7zG1gyp9P68OcpBh1LW7A
         vt2Q==
X-Gm-Message-State: AB4q+uHvXHiblNgfF4wsvFmDbWMeqO+EtrlG+/Ci29RqoOitgBSnS11h
	U6J8bzi8D5YBd4knD9rJtrL/ZXQBbsn+fe7DbdRtCMRJ2rFJug9IESlUKU1C0w==
X-Gm-Gg: AZFdTZebzOc2Uxx9dQSxacxRrPuMZ+eH8nAuN3mJUq0DhGmkxILgn0MSi0UMBupglpU
	XeitXXwsOVauQxPjrVu3+4Gt7CCQ3HBhgyUkpRq6PkPinKBBge03kVtd2Ji+6BbvGHTexE8wB26
	cDtv8M5Hq3HkjzJwGAICLWKyvtyxmxG4Kd9mzEzJHsE+PSx77ZAYJEr7qhyvSPgSFPCMFyBt6Ti
	0yp9OZKRhwAAThD+6U5FrCtEyZv1t+TMjdWjSiUTbB8YL3wyzToRoqdayUy2ARxmJ26FX0IGXJy
	bKJ7aVw4p7Y1NEF06K9Jctvg15QgojpJaOnpV9V/2tBz7JN2F5vrTtxiNr3n0dopU9Bnhx4sadP
	Vq2KCzJX+anuvSAu/76IIkROGPucmIhhgefh5iy4BMCUjbFhULUew+55G/y36oMAhBk5oRctLMC
	9L0WqQkWnBPs3ER9RwncMgRwsJtP/n9fmYEl4gSzQT6SEz5Iu/3M9DEK/Qe72ELAJzSOQ0yNW7K
	ZYSlOJjs6Y4fAwAnaHgW6ErV+Tx+y/DUpC8BSuKJ6PBuKACz/PHImHLIDlA2CCwEGGcGRCQNqPI
	4kZO2XMkdpNYiAcy+WAD0seKF7XTHQozEb1aWOUhpKdMJ7xPZeNFdi4anIEylq2mM+8Q7gD1gBl
	Y8rWbMyljQckmSQcFsA0RS5oSDQ==
X-Received: by 2002:a17:90b:2fc3:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b8e9fdcadamr467804a91.37.1797077513329;
        Sat, 12 Dec 2026 04:11:53 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448adc28sm139774b3a.10.2026.12.12.04.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:11:52 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 4/6] stress-ng: upgrade 0.22.02 -> 0.22.03
Date: Sun, 13 Dec 2026 01:11:33 +1300
Message-ID: <20261212121135.416772-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
References: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 12:12:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252698
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/ColinIanKing/stress-ng/releases/tag/V0.22.03

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../stress-ng/{stress-ng_0.22.02.bb => stress-ng_0.22.03.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/stress-ng/{stress-ng_0.22.02.bb => stress-ng_0.22.03.bb} (94%)

diff --git a/meta/recipes-extended/stress-ng/stress-ng_0.22.02.bb b/meta/recipes-extended/stress-ng/stress-ng_0.22.03.bb
similarity index 94%
rename from meta/recipes-extended/stress-ng/stress-ng_0.22.02.bb
rename to meta/recipes-extended/stress-ng/stress-ng_0.22.03.bb
index bed03325bc..bbbd4ff009 100644
--- a/meta/recipes-extended/stress-ng/stress-ng_0.22.02.bb
+++ b/meta/recipes-extended/stress-ng/stress-ng_0.22.03.bb
@@ -6,7 +6,7 @@ LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 
 SRC_URI = "git://github.com/ColinIanKing/stress-ng.git;protocol=https;branch=master;tag=V${PV}"
-SRCREV = "e1a93515da37db1e1b0d07f6ed932c83b7cefd3d"
+SRCREV = "a1730eb8ba7b64485869684912a95b582f9ff376"
 
 DEPENDS = "coreutils-native libbsd"
 
