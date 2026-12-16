Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6505.1797410600377255641
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 00:43:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0h7QRnW6;
 spf=pass (domain: gmail.com, ip: 209.85.218.46, mailfrom: michalwsieron@gmail.com)
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso312892766b.3
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 00:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410599; x=1798015399; darn=lists.openembedded.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EyyEgik8mtqGrMfb3AeIovBp6Ey9x6m5KFBZnBEF26M=;
        b=0h7QRnW6wQziuiBm84FnifIOjf7m6Q0BPEWGWHRF83/WfTYh058qxI7r0M7RWNWbEI
         xYGExlkL26o2RgqBl1lyvQWqFncsvwDdAobHrwM7qWB3F/twIIrEgvhieKXlniKMAu99
         hlbwG80q5Onj8l7n2/CmKfe1JRnyERF1/l7ySVxMHFa17q6NrL86ufU1856fYpFdPbBT
         graY4NwJHtmu9ih5JCqDc3gDBKBTaZMuIL/B1OuuBr6GwzHT8unQrK02PGj7au8ucV/y
         +hGD9iuU63jKO5UG6iKeDCyjbAFl+C1Xmt245RwSrCjpckUuU0xOZLa5u73v8Z1zynF/
         9J7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410599; x=1798015399;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EyyEgik8mtqGrMfb3AeIovBp6Ey9x6m5KFBZnBEF26M=;
        b=TWH7Qpj8LuqGfcKW5q8fnD+rw2ahobLNGY58hwNWgdyCD0+t1hJwNV8By/DR4+0zf0
         rK2uf+1HV2rQ80dxPm33vc2ONj9jUQrz/iVkHtKVdZzuoG4hzDMvTh81x/ecjg0PBLRr
         UyBasXCXAaDAlnLaHS8kxayMFZE0r8vOdEcmmKTWsDCEbQz8DbQWo+abR4LMrvUo1TVI
         wEct3vGrKI8ahOTQZrGrcM37VAQ6vuexqbeUxybs/vX2sdiPNMab9M5HpcirGlTa9HhX
         gP5aGzKDEN951EvY/XGC54Ne5rFJ/hH0oyTnh0BWxURjeSbYggM1TpLtJ7uvpe7QwY7h
         sQ8w==
X-Gm-Message-State: AB4q+uGq+G/NXV+D/xaKarJWBcYklBrdU5G364pHkG1Tc6QnPKW/eK5B
	hbWaM0w2h71ndqETOhugRt5GqF2R5SPsNRltm6ihjDZ/JV75tkO3Uujt
X-Gm-Gg: AZFdTZdWisbnuFVwhBOkXkvXesqbvAnfIYWb3s02IUekjcr4M1y0XUPRQiMH/9d9q0T
	rIBjWXv3vx3g9csxAlY1lgbRdr6Ypvn6mvhBlNGzzvYNqD1sK16IeiP4I18DwwLPcB8UGniUDCQ
	IN77MIB/Jis6k2OOphY6MCV3yatinzZAxuv0Q7FCkY/5lnj82NHIf+t9VVeOnGfCtKaFeUmtiWv
	XJR9PqduPr0yY+7aAnPH+P9Xqt0lfeP/tZyWpL3vAn5L5JYglMpdKgHVj8PimHPjN5A+itLddsb
	mV2PaGd/g/0AUlFT8z/pg6f2pRoRTHInHM4AFWK1BiEyURKA+b3pe4SVmN2IosrbjjhQI9IhGPq
	91FDDXKbutSabjvK8qy64JJ4PvBRItglUzCOzxXKxNgxWsez4+v3impju9MbGekZYf1xTR+nKWM
	UIXPkb9uLtr2SRg62A6r8ZL8CLt6vAfBsSMwvirDbZkG6J+uHZTSbgX9TgpurFnt9IhPg7cwfay
	y4DmMczC30GtAkQrQAE9uqR6Z9k0ENYCbyNbSjC8rbDzHu/JPgaNBkV4K2GWqu3w0pNwXDToAGx
	ezLo1PQD9mR8N9sRq6G6pGqcYY4DTB0lUq54fuYk5VnxrjBNDOiD+A==
X-Received: by 2002:a17:907:3e10:b0:c50:f0fe:438a with SMTP id a640c23a62f3a-c5675032604mr106173566b.8.1797410598503;
        Wed, 16 Dec 2026 00:43:18 -0800 (PST)
Return-Path: <michalwsieron@gmail.com>
Received: from [127.0.1.1] ([193.28.84.166])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb121bsm58877866b.35.2026.12.16.00.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:43:18 -0800 (PST)
From: Michal Sieron <michalwsieron@gmail.com>
X-Google-Original-From: Michal Sieron <michal.sieron@nokia.com>
Subject: [PATCH v2 0/3] Test and fix for [YOCTO #16556]
Date: Wed, 16 Dec 2026 09:42:14 +0100
Message-Id: <20261216-allarch-case-v2-0-3f66fbbf79d9@nokia.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOZOImsC/1WNwQ6CMBBEf4Xs2Zq2MYV48j8Mh2VdZBUpaZFoC
 P9ui/Hg8WVm3iwQOQhHOBYLBJ4lih8S2F0B1OFwZSWXxGC1dcYao7DvMVCnCCMrXVUpQLaNY0i
 TMXArr013rr8cn82NacqO3OgkTj68t7/Z5N5PffhXz0ZpRdohEbelKcvT4O+Ce/IPqNd1/QDnz
 /3AugAAAA==
X-Change-ID: 20261211-allarch-case-088202ae2b6e
To: openembedded-core@lists.openembedded.org
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michal Sieron <michal.sieron@nokia.com>
X-Mailer: b4 0.15.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 08:43:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253067

We encountered this issue when building for two machines while jumping
between git revisions for recipes being built.
I used AI to generate Yocto test code. Description and fix are mine.

While generating the test, AI also found that this issue is not specific
to allarch and will hit all machines with the same PACKAGE_ARCH, but
different TARGET_VENDOR. I tried tackling the general case, but too many
issues started to appear and so I want to start with allarch specific
fix and maybe discuss how/if general case can be handled.

---
Changes in v2:
- fixed CLANG_EXTRA_OE_VENDORS value by recording ORIG_TARGET_VENDOR in
  llvm-project-source.inc
- Link to v1: https://patch.msgid.link/20261214-allarch-case-v1-0-c06accef7177@nokia.com

To: openembedded-core@lists.openembedded.org

---
Michal Sieron (3):
      oeqa: New test for bug 16556
      oe/utils: Clear TARGET_VENDOR in make_arch_independent
      llvm-project-source.inc: Record ORIG_TARGET_VENDOR

 meta-selftest/conf/machine/qemux86vendor.conf      |  5 ++
 .../sysroot-components-test-allarch_1.0.bb         | 21 ++++++++
 meta/lib/oe/utils.py                               |  1 +
 meta/lib/oeqa/selftest/cases/sysroot.py            | 57 +++++++++++++++++++++-
 .../recipes-devtools/clang/llvm-project-source.inc |  4 +-
 5 files changed, 86 insertions(+), 2 deletions(-)
---
base-commit: bf210b019c507112a26cff9358486f35169d8112
change-id: 20261211-allarch-case-088202ae2b6e

Best regards,
--  
Michal Sieron <michal.sieron@nokia.com>

