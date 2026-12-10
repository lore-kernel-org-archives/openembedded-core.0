Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4406.1796933733569984155
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zHq6MWiU;
 spf=pass (domain: gmail.com, ip: 209.85.128.45, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso36845e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933732; x=1797538532; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=De0MdGQlMp5RQZMOGutYXDxMZYbyWxZCO38VTVRpNvk=;
        b=zHq6MWiUqvdc2kdPkKVLITSGr/DsUlhnSx83VLyvH0qM04UvmpqLohl3VYWGD/tVQa
         5QxsaQcdMxwzi1DTTP6GoFC9t+J41ecJi6i+6OBZ9vpcbmZKoyoFvq/PDSsRf/GJ6wQp
         VSydGc2SUg6bLFuMnDvGXFYBC5sDHX0y1sdEWWNMXJliyuLqcUAcCodhujib+k9K3prY
         lQt2F7cd4NIJczm/tokZht+u4/764g+HeNBdggmH7MfvvLhr3jDBumNf9EI0M3CN4lzT
         hk8H4uQSguI3enJdy0uG5EgOJuBY7a8kj2LtOBFjGzb/WJlwjj8/9lIQyat2oaa+mixu
         ODHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933732; x=1797538532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=De0MdGQlMp5RQZMOGutYXDxMZYbyWxZCO38VTVRpNvk=;
        b=vTNCdgTyXcWr1p1vtrc33H6o9+p0IBo+EHa5F3v6VQolS6Gw5glxKTUH6fMV0fujsA
         qJdbCreYKHbCM041awqGBYhnAMH3Q4gu5JtQHLDafmLkgzY1QcLLNMp7/5EK1gXF9lOx
         HclPL8bD0IbLDTPjQHH9xrR2teZZWooFeV1yeroAXW9PHjyYQldC74jZ0hL5jz34hUjk
         /0CQ25NSH8DfNaaIzh8p73B51oz11TBjyVyLwczE3NMtlaJEPxLRJjwnU1LXG+qUyTJy
         rxhm1CXiHkW1OJBY3oz7Zb/cYi5BspW05QLpwzDakE1t9yp8KuUvGN6SWuGbEUG7tu+a
         RxDg==
X-Gm-Message-State: APuU4Z8Ar3lJKKVrtvOUJLrdpNhxzs6C7n7V4nYH+tZ3ug3TCnFk/+aU
	J1aT6BXeRdPyIWUPJPad/X6o9H/3T8eO0dw+mYXZ0t84qA1NItgyYFR0719SAA==
X-Gm-Gg: AZFdTZfcOC+WScguAPAdMQIzAlJpBeXs6SJakODCQst4RNyCZoAbqIlBz5Bv/2ng5gj
	5nztJ891mr6FYgg1+lvWuThGRYnDw5t+Ig5lksMz2yc5zdSc6zn6Z+hEV3WDF8il7zQ3DnUvfUS
	Q0Sk6fG8oQX/M6CiZrqFQAsu5oue27bkVll1Sy+Y5IYxWK0sPD+iKd+l0TW+FaQfiVCqGDhxLaH
	eja2CTR2QFerEQl/WnfQEaQ3rkPBIWRoMetyfwOQ1Y9hpzNk2wGMcSMkBeDWiZlvfv8QaqjMOle
	Mm+hddsFljv+zXYkEOmW51RiNwZH//Xtg2E7E/NtjkRVuuz7wX5oC7zblx0WIWMtWOgf0FffcVR
	nmlWBWqL1KABfdkx4K0wWEbzqaOOiQx1o5J6AwgkO3+wb3d2IlH1ZqIlWXBWkoMAQ5XuXwS1y1j
	DHQ5Zn41rUxvsj+fdFeiD7iQ3QaaiaKYOJpHO5rUn4XI3x2wPvXKaTCTtdmSfY6Zjw15f7uakOP
	wHJQvg0dHpw1/W84/sb1giVR2ASNOJ9ptVAEJ47JWgEpUto36t5IFytgB7U04MDbCT3WrbrymPB
	XvjkJY6TMjNPupXXMul6ZpU9gG5aWpcUErc6ZnK7jexwNWvh4FUWdtKQx5WPl8KIPBs51oqf3eg
	2bEkWKG7nOn8=
X-Received: by 2002:a05:600c:8288:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc286d0dd1mr4508715e9.14.1796933732142;
        Thu, 10 Dec 2026 12:15:32 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:31 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 16/25] python3-pycairo: upgrade 1.29.1 -> 1.29.2
Date: Thu, 10 Dec 2026 21:15:06 +0100
Message-ID: <20261210201515.809939-16-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252574
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 .../{python3-pycairo_1.29.1.bb => python3-pycairo_1.29.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pycairo_1.29.1.bb => python3-pycairo_1.29.2.bb} (90%)

diff --git a/meta/recipes-devtools/python/python3-pycairo_1.29.1.bb b/meta/recipes-devtools/python/python3-pycairo_1.29.2.bb
similarity index 90%
rename from meta/recipes-devtools/python/python3-pycairo_1.29.1.bb
rename to meta/recipes-devtools/python/python3-pycairo_1.29.2.bb
index b70d1f177d0..28c0ab0d7ac 100644
--- a/meta/recipes-devtools/python/python3-pycairo_1.29.1.bb
+++ b/meta/recipes-devtools/python/python3-pycairo_1.29.2.bb
@@ -13,7 +13,7 @@ DEPENDS = "cairo python3"
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/pycairo-${PV}.tar.gz"
 GITHUB_BASE_URI = "https://github.com/pygobject/pycairo/releases/"
 
-SRC_URI[sha256sum] = "4fbd26b4af24c9787d84cf5448e34eb8dca064b732479aaecd03109520eebd5f"
+SRC_URI[sha256sum] = "3e69fff74fe64f5ba2dfa31f67c6bdf26413342574047437d2ac520d35e9a489"
 
 S = "${UNPACKDIR}/pycairo-${PV}"
 
-- 
2.47.3

