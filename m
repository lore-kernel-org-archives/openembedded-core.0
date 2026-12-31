Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2483.1798747731413055209
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 12:08:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qAwycHl0;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so17133491eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747731; x=1799352531; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUAY4NXeg89hm6louCfR/Ic57adl5hOb52n6cT9SPJs=;
        b=qAwycHl0MI3ivh2yOf7xABM0Sey/9fdaZ3Ux4hfY/sgk548OsEya0GFPwdr8tXzgEd
         lyc+GuKFXSrcwHNGtY+XAsOY9+GbNSXIGbbouPqcDGetf3VPR2/wfqXETJHu1OJ8Swyt
         pTDxaMacT5C7BWkatkKya/kZxUlJW58QB0+MLJFR+ulmW3ZewVZn5sePQcoHQic9nrtC
         I8SE17n+FzqRNutJZwPpfh1ffrKXq8vfsD2xJwV3wrcA8BR7bqRh7iJk+3wyrpbfcSBl
         aR8LkVnmoKakor+7f+m0ZCdNbMZyakDDq3Pi0eMI1ygtNnXuMF3II3KgizL3uS8UlK6R
         WJNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747731; x=1799352531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UUAY4NXeg89hm6louCfR/Ic57adl5hOb52n6cT9SPJs=;
        b=n5nnnZNaez7h7xtJ4TIWEZWx5W/V02mw6V9DhEpf9XU0D3g7tprqbifbaRHbSmyQZO
         5dHz67qHn6dZkX+tQg8mQvscdIbWCv0FBpTPmGMM0kUigcVg2Lg1moxfnXoI8DHUofC4
         sbNmYQKkj3iFZkgrlacvTmewqPD+UBHVBkrnHjDArsjltyeFnu10rd5P7jkcM+k7yoIR
         xDq+GbeXqNnimo/TgbmfV2AHJrIKWpRhMvl1cnP5/n+e/hf7JdUs6Vx+h6s/nbH2J7RJ
         vzwlpav+YW0NEqicwnLCepXvKcrFWcTRFqCECICVr9gdDA5QCQQGBJoxtfmlhGagtQLW
         G4NQ==
X-Gm-Message-State: AB4q+uGZ/DDw7p6ThMSWaREX5gKcoQSuWqN3Rna9Q4fymabizQYOsXEo
	p/0wsz/a1YlCAYH0FyzqvJqoB8k1VuG/HsxuXRMllhyjmfg/s5D5Kw+DiUYDUbzC
X-Gm-Gg: AZFdTZcBXpyofuzE1h/7VU8GjLNNNefn9mkh5Gp1mMBDF3A2aQ+2Qqh9KlQ9GKb4rYk
	AjcUKZ82E0p/JW1uIsx4jwsPSwKRp1Lt5RvJDV3w4wsMqzvYg/+d0lerDP2X881v09Cpcr45QYV
	rnAxVU0oUVUnjuwF3Ljv5GlpE/s5seFd6o12ZhvFIIKdCaPrwrkVz+qXQvBbISvVK/iHbxD8H2d
	MUeCk/R9WFVnhue3sdz1UbypilZl6D0GXrqr53OdKcJ7ToR0lcu5PNyPAyjrjrEz2RyBdvJb32s
	MtwxtikHpVjI8aw79vzsQkRdayLurXkryVFZjOpZ4rELenv1S5tAH4R3TAulw8HNhpgsyeXq97Z
	z6kj5AD1tNRfKC9Ey0XGenS5ZU+27hyBDiCETykPVQfSZOVlxTQl123fGxAecPKgdE8kZU0ZdSR
	CJpdltcH2FuoG8G/S8kFcqj2aF8Trouqn8y9795xAPdlyDrT02ifV11y/ISf3HI393jxjS7Cwbt
	+M0MEJ16waFUn1wbKb7tRYqNY0B2mdDCdeXykIrNGjDgM445Y+4nQ6Sy7/IGpzrpsrpAm5wB5Oj
	n4EFmyyU1Iu8JIpU6Mn6hMmuraFyIiMyJwlAQFcf6sB9tZMtFaYvMG7r83fElHE8Woh7M6gxTAd
	y6gubfuKlI1vTaEzuyY5+SKDyosBLTykh64lEw27JQskZBld4IZSvSQgL+JVOegx7TYLze++Yoq
	V7/b5LHNk0VPVgDlffzMS2GPmjhnc2v+tTIgo+gob17Zmab7MrWAfvjg4hmemmt6Lj8NHTnP0xL
	Ekv/9dQLjgO6ro4yWhP
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr45462685eec.27.1798747730698;
        Thu, 31 Dec 2026 12:08:50 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm79725814eec.25.2026.12.31.12.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:08:50 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Otavio Salvador <otavio@ossystems.tech>
Subject: [wrynose][PATCH 2/4] python3-dbusmock: Recommend python3-pygobject only with GI data
Date: Thu, 31 Dec 2026 17:08:39 -0300
Message-ID: <20261231200841.2851840-3-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231200841.2851840-1-otavio@ossystems.tech>
References: <20261231200841.2851840-1-otavio@ossystems.tech>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 20:09:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253886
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

