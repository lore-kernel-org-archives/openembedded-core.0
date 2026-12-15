Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1532.1797378003461057068
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=PtiY7tZY;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so2341095e9.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378002; x=1797982802; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1G7wjNQt7KvqJbiyKK7hOShqzCohdlaPILQxvoD+2zk=;
        b=PtiY7tZYatOBBp++GaRk/TBjYRHzSGEcxQUmIbt4mlpo9A1x8akR+yQIJ7T4AOSuCa
         gezewISpYymGQ7mQNh5FyqRFgWLM6sDs6gPOg+ZlAF8pdiaJDIksVaH8Q9+P+a6oYBSf
         uLOAsvjW81GNirMmTuUaVV4wxjmfKl/MW4S43Yp/j+3qNSurFBmJpE35iGR9MtheSTpV
         j16U4KIlR5hJaEC8Dsk9OclaaRSy72f/lLhfymv/hPEOzTIQFgrieHrQoTwAN1RNDDrG
         BignbgnxI0wSqjIndVewNIo8pXlU3mZXNageiEp7NO8BxdYE6F2D/7T26PjqAnjwG8S6
         +pBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378002; x=1797982802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1G7wjNQt7KvqJbiyKK7hOShqzCohdlaPILQxvoD+2zk=;
        b=yp9YxLCRcqv2UhGsQkJk1KWVuBxWsA553mEEUOPjilyogr+bRNofzW64fQnD00R3ZE
         NYvqDAHy1jSvOwnlikL/aJGY6+OwjjeB4UMDMALdK+wFDq/fGX5IMZfyjksvgOIPqe62
         ZeB/bA9UQnQhZXVWI//9i0Jgrxypx2Yqu1CVPqFn3WETL8hGUmx2lj5znAW5U1+Cnnx4
         kRU92a30NgTiGPb2ZRhEy4TaKtx2DExib0t4MEDVVlErZmwTP+hMSzVY4tmEzC91wqhL
         +EChwiNiQOO8a5FznIzSdLCfV2SHEBVeVQwf7YAKb8Iwfu0Usm+Zk0XfNhkO4n8LdiQY
         fiEA==
X-Gm-Message-State: AB4q+uEYacfg3CKbnB0DDV63H8ZZDEeky5z7tUmk1W/rFDaDLNxrpi2u
	A9WRf7ndy/jTDQ9Fen4xFxrNUyFwQEpcJYMDBao9jCmbMVypMJ0J5GxSsUhevNR8k9GHhn4PQPj
	wZPREoO8=
X-Gm-Gg: AZFdTZft5K4NZiFa/7ZfutURyhuDcaGIgt7b2+k0/6a4eV3tYz1LsbcHhjcjsIEsU3V
	K3wkl3108n7dv9N6u/UCFucLgaWO7Ymwxf6R56rEz5D1tEY2veBMzSgGHSqSzngJa+lDO4w0bEP
	Dyf92M6RiRIxehwMf+JzAEB3bXhnGl9O7KDprItetTiMj99LR4O6/3RfqWC5dRawnWs/sAhHvpQ
	/TWRHW0eHoGFfwFbS5pIJ4P3DWIoXAhga3VRdxTClELUmgQLs2o0Fb81H2iNdEuOJsoOMF4NF66
	Jbco5gZzQ4KxLQQP9Aaq7X5eoIXH3/7IiR2gIlRqbvwW7FtPHK8C7g0X2pRQPsOyBw/OP3AqMS3
	PlIdH/BuiJhaz9KwCC1MYpqHhf9QHCpwh/QvWrkKBQ683TZ9Y25Qk82IrfG4alWLND9eNA7a/ic
	1joc8BKntY8XXbK+hJuLB3yUdenfXvu4z/F44V0ULh7oJvIFjrmFy/SR1Cguq2TPaKQ1J13/Wz5
	U6UoUzQtfxTLCVacwxgAtny1oPIZgayBLVZHukaIwMyzoN60CAjqYSR3kIiNpRJ1Q4gKYIiJUij
	So1BEpPB1y206DGerGTdaUPtjByNMlelWlbESNCtyasm+kY4smcTAmLB/gmOXG1wBvXuQmvZ5Qy
	7lPt2QoP27WYIvHbG0/cnb8le4x+SrbFAAgDBOog6oOP0WoLl8w==
X-Received: by 2002:a05:600c:5251:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bd92e4832fmr14771335e9.30.1797378001946;
        Tue, 15 Dec 2026 15:40:01 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.01
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:01 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 49/78] oeqa/selftest/sstatetests: Work around the removal of i686 uninative
Date: Wed, 16 Dec 2026 00:38:44 +0100
Message-ID: <b8e2f1e42676f9bad626f1f2ee37498fe9049b07.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253006
Content-Type: text/plain; charset="utf-8"

From: Richard Purdie <richard.purdie@linuxfoundation.org>

Uninative 5.2 is the first version with no i686 support. The tests comparing different
kinds of sstate are still useful and we really want uninative in those tests too, so
work around the issue by having i686 refer to the last release for the test.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 3ff9dac5f8f001e33cfb1bdf0037882a2a20e4a8)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oeqa/selftest/cases/sstatetests.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/sstatetests.py b/meta/lib/oeqa/selftest/cases/sstatetests.py
index 02fd45fe0d9..5da8caf1c39 100644
--- a/meta/lib/oeqa/selftest/cases/sstatetests.py
+++ b/meta/lib/oeqa/selftest/cases/sstatetests.py
@@ -375,6 +375,9 @@ TMPDIR = "${TOPDIR}/tmp-sstatesamehash2"
 BUILD_ARCH = "i686"
 BUILD_OS = "linux"
 SDKMACHINE = "%s"
+# We dropped i686 build host support but the test is still useful, work around it
+UNINATIVE_VERSION:forcevariable = "5.1"
+UNINATIVE_CHECKSUM[i686] = "761502cc9aef4d54d0c6fe9418beb9fdd2c6220da6f2b04128c89f47902ab9ae"
 PACKAGE_CLASSES = "package_rpm package_ipk package_deb"
 BB_SIGNATURE_HANDLER = "OEBasicHash"
 """ % sdkmachine)
