Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1550.1797378019149641684
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=G7XkFshP;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1109864f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378018; x=1797982818; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0thoTU0TK3DccPK4uvdfY0x7R6htXSda9A+f9dAN3J4=;
        b=G7XkFshPyl3YlDLB4pjmXVGa2MRAcZ5m4a4LtEyD4hnSSyc8jd+sK6Zbh68T59Wczq
         ndLMN6hh2oCc1tOK/iZUhSzWITw/B/e7QFRza3R2/cdIisLWhzmApAsqNth6mX8H5Etz
         Kmn29r6Vdy5TYx12u5KrNe/rHAhjacIoi3Ho87l0d+Bk3bt1pWVxK+LXA2HOCljrnorN
         ERJ+RVkSnbkUgLX8YJ56AQVjKo8C/GXyQu7NIUCGCIkFr72LIZdCjQ58Fi5fl4q3IRr5
         BFoArbWFLG1zH34fksyeqWVt0MbpvtskzSGDcHCbmACOA6pwcwtE/WVARrgu8incTl9J
         L+Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378018; x=1797982818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0thoTU0TK3DccPK4uvdfY0x7R6htXSda9A+f9dAN3J4=;
        b=cRC+hcDYIHzlHpD6QhPiefmNoFy441UEjulF4auTvAtet+s+LVvGE7tsMraAL8Nj6Z
         dbka9SefZ2aSKm2KDqcyTw3+favg8WFWQU2yPV8YgHigimmfxU08HCDLjIiKU1FzAXwi
         Tdg6tmNKseDRXgvGh7qR8VHrKx8CArGh62DzJPrVbG8cLrBB0eoBkaQ3IvOR0l+c5hsj
         dAD7lPSswDlpq28eNMUhlnRQXm67r/T0mhOPMS2N2Pfl1EwidEqlUWwO+DhsrYpcOydM
         yjTdQRUZdmklfZ6O62KZ4k876iqtm8JAf/jjCOZTgppZMDnHK5GleadlQoFqFr3mi/Yy
         RoYQ==
X-Gm-Message-State: AB4q+uFuHZflP1dkRTVoouvM8fOqOghYOOuoSyunlwFtV5TIBf4VLq7A
	NkrD+OI5j5m0jB0So+vhSuTdTaZ9SSThZJOqALs8YDl4CbT7e6Rt4fk9HcD30cteC/QrIHuP7uO
	76r9cDPE=
X-Gm-Gg: AZFdTZfuCQ2Mcv6Ot1XuYs8T2vRKnrPwxXirYuy5QeQG9VYrAiV5Oc+6+mCuh86BqhG
	Kv/xnq11ezhr5+fEPv8S96iarcQxZ//Z19KVi8HbU09/RN54w0h6uTSvvwOk4Wx9H6bE5cEu5R0
	y9u+l5yebmgmFtXatqpx5rds/SFswM+YM+aPISrr+9MFRN04Q0XSiTTngglDbKINP8FuSZIoRW+
	nBBMU5qDohc0grCHkCoTTB5nWVR17I99Eo0MdQWqCHkP04AfUA6Hjj7PnTQXKw9uHQAIOfj69Wm
	M7hh8NmVOKLWRV63sXfTblOicNfTCH7mTZxEVP0v67p3Ee5z5KsC/txrdoro8swunVEpK/bipCE
	eERy2h2hstjuv1JR9QPNlf51JzbT6Hpq5JVzsCFbTCOBmLvWCk5gF1OZTG2dwDorpIDznaZi4id
	U9cWENfG9jI+CR/vtOFnOcdmzPNErEe/U0c7vJiKQAJvMApykvTie67zK8x4fc14w6/2ciiNpfL
	gOB+2sAuMeMDZNOf1GIn1mKfgt1UZi3b1Bc10p5JJCWUubKVB1aT/oxRXauuKfe6sJ/LtRmr9A1
	sUX+K/mYolNxtX2/wLaYe+6RjORukQk1y81LFz6QliGRvY8WWwaATVyFl6MZkgRGzg33ZX0t0sV
	NY7ZbaIA5bPPGSa4DwF3BtXYzzL8m+IQxCHY0d2CyyUJCY/iMlA==
X-Received: by 2002:a05:6000:4518:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4ea82574df8mr524476f8f.6.1797378017724;
        Tue, 15 Dec 2026 15:40:17 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.17
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:17 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 78/78] libXi: upgrade 1.8.3 -> 1.8.4
Date: Wed, 16 Dec 2026 00:39:13 +0100
Message-ID: <18c8b341296f41c349a0595f14173fc970ff0f84.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253035
Content-Type: text/plain; charset="utf-8"

From: Omkar Patil <OmkarAbaji.Patil@windriver.com>

Security and bug-fix point release;

Fixes the following CVEs:
*CVE-2026-93541: Out-of-bounds read in libXi's XQueryDeviceState().
*CVE-2026-93542: Out-of-bounds read in libXi's XI2 class parsing via size_classes()
                 and copy_classes().
*CVE-2026-93543: Out-of-bounds read in libXi's XI2 class parser.
*CVE-2026-93544: Out-of-bounds read in libXi's XI2 XIQueryDevice reply parsing.
*CVE-2026-93545: Out-of-bounds read in libXi's XListInputDevices().
*CVE-2026-94281: Out-of-bounds read in libXi's XListInputDevices() class parsing.
*CVE-2026-94282: Out-of-bounds read in libXi's XI2 enter/leave/focus cookie conversion.
*CVE-2026-109089: libXi XGetDeviceControl Control Type Mismatch Heap Buffer Overflow
*CVE-2026-109090: libXi XGetDeviceControl DEVICE_ENABLE Heap Buffer Overflow

Reference:
https://lists.x.org/archives/xorg-announce/2026-October/003752.html
https://lists.x.org/archives/xorg-announce/2026-October/003754.html

Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit b6c5754865ea76ccb565c7209989352deaea2f3a)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../xorg-lib/{libxi_1.8.3.bb => libxi_1.8.4.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/xorg-lib/{libxi_1.8.3.bb => libxi_1.8.4.bb} (88%)

diff --git a/meta/recipes-graphics/xorg-lib/libxi_1.8.3.bb b/meta/recipes-graphics/xorg-lib/libxi_1.8.4.bb
similarity index 88%
rename from meta/recipes-graphics/xorg-lib/libxi_1.8.3.bb
rename to meta/recipes-graphics/xorg-lib/libxi_1.8.4.bb
index d7e778610ec..23b3cf4bd11 100644
--- a/meta/recipes-graphics/xorg-lib/libxi_1.8.3.bb
+++ b/meta/recipes-graphics/xorg-lib/libxi_1.8.4.bb
@@ -18,6 +18,6 @@ PE = "1"
 XORG_PN = "libXi"
 XORG_EXT = "tar.xz"
 
-SRC_URI[sha256sum] = "7ad60056f01af4f786cfe93b3a7707447711626fc8da2637bec71a90409babe5"
+SRC_URI[sha256sum] = "ddd6057b89a91903bc2f884d55c8467440906945e482c36547260dff28661afc"
 
 BBCLASSEXTEND = "native nativesdk"
