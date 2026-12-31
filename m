Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2492.1798747751278715915
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 12:09:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C9TbLyu0;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so11116575eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747751; x=1799352551; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUAY4NXeg89hm6louCfR/Ic57adl5hOb52n6cT9SPJs=;
        b=C9TbLyu0CkWbYYaIGe7WntwsUfdDgQLlRKmTW+/rax8KIdyu2jCBSOAUiyGr9vWN0R
         x/X09czSzGKNA7YjIFYKvcDkM9lCOM7N0dE6hrg1Ah1uABG67kuZi7FKJylq38sT2Rsj
         AIjgsfK6AJY62s7t1QA4jqPm6XU34O8BuJRURBkkdCldXwAyOdAzZopXDP4QAKYC5srD
         X3CJBESL2t2ijHpcImETpdLms4k7LfB7tI771/Y/aI/9nNhSb2btSAGP0BMfqjYI7Gxb
         p9vfEaYrYzA8l1upv5xgVy5ptLKRofRsADhSprRWO2oXvWTzTQY1GLqVXe8nf/pzo0DC
         39Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747751; x=1799352551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UUAY4NXeg89hm6louCfR/Ic57adl5hOb52n6cT9SPJs=;
        b=rEiqX3ZZhmPBv0Jm8nr7+5+S7PLYIjUVVziF8ZTA/PIsOi0k8lS04VUks2C9sSDPdg
         9zCqDw50hnMilZ3s8rKFxb/EQKb2bj3lN3z1a8Rn9Pt9Ij/RSyfr8SOq51uA9hLv1UXF
         TPujwFSoblBMCIHxPA3d2ZU/w69nnztdcnpE+duWtI6EpmsnDufvoyo8X+E5qELaSSqW
         rcF1gKztBnNrYRYaQAuqku1hM6uoAiUJkZNDi2HLwWDJ/RRGCIdTPE6kt0AAT+UlQnGs
         D64kFObO+1ad56bJb/1ogsXV5IhSGKc3pkIe5/HxyCymcg0alkHVLL6wIiZUB193eep4
         gQ8g==
X-Gm-Message-State: AB4q+uFmX9oZV9DRzRcWbPdc2xDEpR0eYl5Pi0I0nb458nDijVSkDpsX
	58cqptWdfT2quDzqHVj4dR0ALBDtv1hb7qsN7YrscMH/4uolfGryiefDE0SbplRT
X-Gm-Gg: AZFdTZf3NPreu/DsNDk812RljInelrgYSPLl0SgVCKlQf3zGRC67GI5A0L3E+vi+SYb
	90qOKBvkwqOc9YlM00Ti/jY8ly0zrVuIZqJsejYGzz/U9k+y8vkEjcNX351FOZAD4WOH7HNWFrg
	o4rhk+6CyL8gifDKpSLGlw7pAQoCMZ08D/WhjWzB5PcuzZ4fT9uxBOC50hw9SAxuMgoPb/XVe7i
	EsD4/J7Wa4UhHPige/CjYrqW8kLrCQYe5ayqaW5d8b5mOIvg3xPM9nOI8sPAlKTwyg6g/XJ8sYG
	gp4dljQURAzxLzTclvGFvjGVvFGFj3jnL+mUegV/qls2bES2M2y17zRnkYzvmOgRQxBxN0AnAow
	jV5mEmyNswfiDVEJ7q+kzhCsJPiJqmwiXTGY2yAWGm3jPp9KR6lqqjzjE3PlgGpRVK1EzWV8AOU
	PM8kpE/DCktrD/X+FfGGlIVA2LLP4IzOGWrYv01D3vHZ/BnWdk/wq949cW/mniDJKmi/lUJEpc0
	OxkxTHHgVu/T5CcMdirIrnUS6xCwMOUAxZrYrqZ218qYaViFRTUyenNNlCTbXnZn6poKrpYvwxL
	CD4c8SuxYzbuJet/SCfQPFOoLEWS+EPjMdhl/xGY1A/8Y0X9+nE9BEau773p9Z7jAMY9eEFfOnL
	SMEB2Q2kT3e51sdjOKnzXV1DleVGbGkisZZTv/P6sAsObuRp1vKLt8wWpYJoSZkjJems2C1AdUC
	fROijB1bHyd3HST87jw6C6jJVf80aCWbU4/8dfkVa/PvTi8HOMQcBbE2bPwFas3s7I+eRsFmrr1
	UmMR3B/izbuJAV9SRVK689Z4kXUk2OvCgxnUvxj
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr45566053eec.7.1798747750531;
        Thu, 31 Dec 2026 12:09:10 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm95587704eec.0.2026.12.31.12.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:09:10 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Otavio Salvador <otavio@ossystems.tech>
Subject: [blacksail][PATCH 3/4] python3-dbusmock: Recommend python3-pygobject only with GI data
Date: Thu, 31 Dec 2026 17:08:57 -0300
Message-ID: <20261231200858.2854040-4-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231200858.2854040-1-otavio@ossystems.tech>
References: <20261231200858.2854040-1-otavio@ossystems.tech>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 20:09:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253892
Content-Type: text/plain; charset="utf-8"

From: Luciano Dittgen <luciano.dittgen@ossystems.com.br>

python3-pygobject is skipped on target unless GI_DATA_ENABLED, which also
needs qemu-usermode in MACHINE_FEATURES, so the DISTRO_FEATURES check left
world without a provider on e5500/e6500 machines. Use GI_DATA_ENABLED, as
glib's ptest does. Checked with bitbake -S none world for p5040ds,
t4240rdb and t2080rdb-64b.

Signed-off-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 618051fcc3b6a384bc76ce7c647fc3813d0ceb3d)
Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
---
 meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb b/meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb
index ecec075f6f..85936a20eb 100644
--- a/meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb
+++ b/meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb
@@ -8,7 +8,7 @@ SRC_URI[sha256sum] = "221b65e1c2e48de9fd11bf7e8c165adaf91648f49a11f390d086a49838
 
 PYPI_PACKAGE = "python_dbusmock"
 
-inherit pypi python_setuptools_build_meta
+inherit pypi python_setuptools_build_meta gobject-introspection-data
 DEPENDS += "python3-setuptools-scm-native"
 
 CVE_PRODUCT = "python-dbusmock_project:python-dbusmock"
@@ -19,6 +19,6 @@ RDEPENDS:${PN} += "\
     python3-xml \
     "
 
-RRECOMMENDS:${PN} = "${@bb.utils.contains('DISTRO_FEATURES', 'gobject-introspection-data', '${MLPREFIX}python3-pygobject', '', d)}"
+RRECOMMENDS:${PN} = "${@bb.utils.contains('GI_DATA_ENABLED', 'True', '${MLPREFIX}python3-pygobject', '', d)}"
 
 BBCLASSEXTEND = "native"
-- 
2.54.0

