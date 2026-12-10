Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4243.1796933738830453430
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G1QhS6Ny;
 spf=pass (domain: gmail.com, ip: 209.85.128.41, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc26abb0b0so2367895e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933737; x=1797538537; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBc6cZfsSg59NLIlMr5K8+OpoiYzXC/OAVNb6vzxkFU=;
        b=G1QhS6Ny352Us6vO9mxWSqfZGtuAEhyAaK+BVk6M0szX4Oze53cyhEgsir8f2a2CN3
         gBZbdCIP7H1vkpbPa5kj1R67Ul6+0Hh9qep0uM65jwhOggw2a8HD4IOmv8eoS4Zz3Xfv
         ibOFJq/ymDxHt/aJfTxXICxaCg24NNgEJcs7IZTr5Qaqw4VePkvGcwKXzBupUcCFBi47
         qM20K4Bxi7HDLMp2RqR5YSe9LFTyQQhCpy0fwKVxcp6wKmvJhcVX7CE8Nojz7ZuxzvRZ
         ndAxWFYK1xst69n2btsLxTqluBpX2xBcFopYc/LGkjdrPPwwQy/7/wE73GRUJVoaKhMo
         EXxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933737; x=1797538537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OBc6cZfsSg59NLIlMr5K8+OpoiYzXC/OAVNb6vzxkFU=;
        b=XBnyDi7G3GP8/3RpqdWrJg8mVG4rJJV9iyOTQpZbgc8cW2nc4XDZJ8GyE4TuYYv4U7
         RfjAj2KhfKGlgHpsqwB+AnmFxbwsj+RJX8dP6yfLdFLpiVcDCUCcz/MoGeoujiKPRbip
         sEcPj0bbQorCtBaX8xQV3JMqo7rdHFkT9/2kBZKoefXpxzd0YmarbNnKE7JLNJvFvC0L
         s1cqVETbd4BtQb8giydVr0pf7S4LRTrX+fBZYgBJjMLitjVmnfrwBPqSmIpkNTJ6Cwf1
         eTgKfSI6/mPU6bgryoQfPlg7POMZUtyRjl9gwi/yt6MV+XFiFlBMZbHX5WhVrtm69+/5
         mv3w==
X-Gm-Message-State: APuU4Z8+63Mj9re9J6BqWUs2S9Bo2ukCWJX7bgA/YildCXNgEYbXNe2B
	ZepRmvfQMTc4ZcFEmCBc7Q9mg6wnoyJ2bxOqRNK4PotORE9KwEEh04TyJaAMgw==
X-Gm-Gg: AZFdTZeZweIKsx9CnOE0h7eSTFg8zDqt5+aUXAyMci+RAtUvn27g/t7pCVX516Eety6
	sxuOUcQwgzNd2XAdXGiSi3HFvtsDpo332lOB5eeU4TzdDOO1HD0BnEoxWIXyrMv/dqGGBkFyRna
	37eDGmC2dHklfbXWZjifzuTpnF4rARKATYAd9ON24qg7F2HpSN2iDjecLvLcCkBL/BnC7m2PJ/t
	PCjJkn7W/q5lpGbeRpOYMQcjdUMoRcXtVtA6NdGqLu4o2MBTDT59xrGMMaVT2ANTgWDqgasPoW2
	4pUk9bb6j1ilxt5Ahr6IuarIc6f3dvKG8xj2thQP+1FKuyDVWKltfpGSHyrXLUM9HP5fYzNEFnD
	M6UAYs++jyhMh/f3THp2X6hO6PqgIMtw7g8TcbX3T9t+vxjZFNCUDVGCPEl9LGlJ9q4lsyBire0
	VIX1Uzl8nwecQUb1kYMBt5DKt3DRWLYb87hnZCGQT+friaiSPxrKF55f548HaGozV0e+KEg74AK
	Heq5twbNFoVg1BSN+A1bx81HN9XhhuX8GM3x1k8HVqZct0vJe1P5XcVkI6viVZZZuRFFn6t1ZOS
	HF00WB7oEfnVv/Y51UIU9hS7sO0/TlK+hhOneTQT39btUg33CsDpKUdLMFKFx4Hp7w==
X-Received: by 2002:a05:600c:4f15:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bc279f9bf9mr8603885e9.8.1796933737405;
        Thu, 10 Dec 2026 12:15:37 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:36 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 20/25] python3-testtools: upgrade 2.9.1 -> 2.9.2
Date: Thu, 10 Dec 2026 21:15:10 +0100
Message-ID: <20261210201515.809939-20-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252578
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 .../{python3-testtools_2.9.1.bb => python3-testtools_2.9.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-testtools_2.9.1.bb => python3-testtools_2.9.2.bb} (83%)

diff --git a/meta/recipes-devtools/python/python3-testtools_2.9.1.bb b/meta/recipes-devtools/python/python3-testtools_2.9.2.bb
similarity index 83%
rename from meta/recipes-devtools/python/python3-testtools_2.9.1.bb
rename to meta/recipes-devtools/python/python3-testtools_2.9.2.bb
index d5dc148756a..68b14c26edd 100644
--- a/meta/recipes-devtools/python/python3-testtools_2.9.1.bb
+++ b/meta/recipes-devtools/python/python3-testtools_2.9.2.bb
@@ -8,7 +8,7 @@ DEPENDS += "python3-hatch-vcs-native"
 
 inherit pypi python_hatchling
 
-SRC_URI[sha256sum] = "39ad9eb9e1b935d6838f4b3aee4d6e72db65df5602f6feda998dbb4fe8de0b19"
+SRC_URI[sha256sum] = "64f35fc503ac0e51310e0be9f4336533d26e375f343fda39da72c62d4b9ddb6e"
 
 RDEPENDS:${PN} += "\
     python3-compression \
-- 
2.47.3

