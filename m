Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8302.1796855560087490422
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=A/7JFWJH;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so388795e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855558; x=1797460358; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SACH0a56l4pjVl/02Z9aA54Sn5paG53WO4xBRQQKwwk=;
        b=A/7JFWJHVJqRLs1F/1UfvKR5TSVGIeOkeQiO1bEY0GAQTDFj+Hlxa9plJUKSvytHxR
         ygY0GhwdpP4ZkOd07rJcbrsdIzLliTG8szE5wrT3h+Y3Sk5UsG4pyATlQKwrguJ9EDFW
         Uy4nomiSguQ4x5ajEViUKDTsuYPPhU96L6MqIA2GjeVkPn8MpB6I7pYxkzYksJ4/F/xP
         JklChjViicP7+195C5pLpikQY/cV7MZ4y6MF1u07LEz0iTN6raz7kmQvBUPtSO7WKj0d
         XINd0MdHzyWdUtqDiVseh1OAtMs29zNACFv+6n8A2I/z/oKjAgLXJX8XanV0DI7NnYyu
         5Plg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855558; x=1797460358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SACH0a56l4pjVl/02Z9aA54Sn5paG53WO4xBRQQKwwk=;
        b=Vs4XHYSA3ax8h343PNGav5PwrCdN5MrtZM6kQQY6zdfksNX+oTArC4be9UMcSdwiEZ
         94TH6J7QLz+ZkLoRrjdKVZx1zxSVyC4RNtM1JBK1/mCz7aI/iuDicEvTrw6Y7kC/c7qA
         3DRdDeM8OwtlmL+Gb2Z9keqqJXfIL7H/ZR63IG3hgFeEAXlDROpR5qZCZ+s+TXwsJSdb
         NJISH2iyYXE1rx1ldau+Ge6mC+YWEWOSmVhDFouSrHTApcoLEsV+lRAq6GPETTfqvZhl
         J3pkcZbYe7oVEwRuIotq5XwPoS6Mj/WP0Ncv3eF1RH/NQPRPPJ0InjeyCTqWkZTvGr3l
         pqPw==
X-Gm-Message-State: APuU4Z9A02uSzlKn+QF0eb6PcpIsOVe+XkvhMDmG0J1SD2osH8laPGrv
	BrrgaD2ERvXj0lqpEGGjBW9hbF/fhqPdkDS8lRuilsZL4/bznNl64qE5zO6rl5sB2CRlqDGO7uH
	0061+Tt4=
X-Gm-Gg: AZFdTZfDtrJaRK3D+qeceTpP9TFVA9qtY17CvZKBV4w6SHCESEXAZEWAPY4e2aMG/fX
	aBzsyCpMGL0ac/qyXUKJPJQVz7KZt+rwRi2DLi0o5kXp7puCdZMu6fitMAfAd55vP/E2jlLP99J
	L9+JLLh75CM2Y7Zo4ymlQ2DnQrN2VunAHCgBIxHidr37OwsQWmySNjOLEFAqYAjCKpZomfxuYaY
	ri8fHJNZbizh35++BHcejX8AhJP0k+7avcd7r52wKcPKBquusDrHnHmwovucrpydJ0KzOxSYaH2
	VAc1/9T6aZkh6v69lT26js3yRNeDSDM5IjLBjppyXwmaKUKet022b4Cs8Oc3BPrf3E1wa/CZMGB
	ycUonqHewtHimJqLqi0SqbXvLFZpc2la7b5VKgsCgsIdZpEsieBNRK0LJXPM7NYNJRwvpMJ57Wf
	LkCGgO5TpP4VrxC/VGIfninbygVwkOykOoinpeAyFRZx51HSZsFWfZm9+l7pdwQOMsiXlJRp9Dz
	N0E2BtWr0EXwO6sPxZZCFmhrKvCifIBu76/3dZ4OqqOYLVv353MZP7ZXLhGnNJ6pI80fOBVSEfU
	UaEdkglY6waS0OZrd425Tmr/tdhr0DzDgWkvW/BuScnXbjbNFfRnW4odg56o9A33CRGuKPiZDJz
	YMd1fgTzeQHUr2/aYlaIQ7gOidYSK
X-Received: by 2002:a05:600c:4709:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc0ed44cdfmr77922425e9.31.1796855558506;
        Wed, 09 Dec 2026 14:32:38 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.38
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:38 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 02/76] python3-pytz: upgrade 2026.4 -> 2026.6
Date: Wed,  9 Dec 2026 23:31:03 +0100
Message-ID: <8fc672a3341209ef2c51b39be23c88dd4077ab7c.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252408
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../python/{python3-pytz_2026.4.bb => python3-pytz_2026.6.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pytz_2026.4.bb => python3-pytz_2026.6.bb} (86%)

diff --git a/meta/recipes-devtools/python/python3-pytz_2026.4.bb b/meta/recipes-devtools/python/python3-pytz_2026.6.bb
similarity index 86%
rename from meta/recipes-devtools/python/python3-pytz_2026.4.bb
rename to meta/recipes-devtools/python/python3-pytz_2026.6.bb
index 4a2eda07a60..69cfa530ca5 100644
--- a/meta/recipes-devtools/python/python3-pytz_2026.4.bb
+++ b/meta/recipes-devtools/python/python3-pytz_2026.6.bb
@@ -7,7 +7,7 @@ inherit pypi setuptools3 ptest-python-pytest
 
 PTEST_PYTEST_DIR = "pytz/tests"
 
-SRC_URI[sha256sum] = "464303645bafafd72418898368b2429458f709cf1eb6a15372fbcc396b64da63"
+SRC_URI[sha256sum] = "3b0fc2727707663d6e517936f444fd8a8b240f1fc32f4bf7ee03274245945284"
 
 RDEPENDS:${PN}:class-target += "\
     python3-datetime \
