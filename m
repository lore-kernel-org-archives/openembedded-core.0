Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10316.1798032589870264899
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:29:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gp//CY6v;
 spf=pass (domain: gmail.com, ip: 209.85.221.45, mailfrom: stondo@gmail.com)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f14c448f17so109248f8f.1
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 05:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032588; x=1798637388; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lUB7edOAvhQvcBHj+KCjFOcAyFY//d0fwi+CTGamkdY=;
        b=gp//CY6vyHAS6CPdcibPnaw0EQiXzVwy6ut3Gw9Ysi97veTQtj8Jfaor5gj0LgxzPl
         81L4+aInB1TB7IgaIv/yGTF/El7UB8w1XIZdbRNCGT0JOawEko315jinIlCXX7itCazy
         ckdSMBYomOGZ+Hbkaj75ZsTwpMe5gSg9nvEXdJ6TtDKL6orIPcSfzJYOqW//OG+oBo8T
         gBLLed6p6+6Gm5vQrmPAgDRqFjfef4kqeQEZw6CC2ruJhvjL3cVFFanxeoGZk+RlxeLG
         rCURSkpddG1pNL744DNc06eQzJwHXeDBghcUPOHbz1SI6qZNLfA4CKtzo5kg/CVeQETZ
         oHOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032588; x=1798637388;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lUB7edOAvhQvcBHj+KCjFOcAyFY//d0fwi+CTGamkdY=;
        b=DpKAiXAqjfvvz13fsfTNYzQ7o/Oj2H6DvjTJV4ESP+QVCD4D4ER/EmnhI2zDZpoua6
         97SpFVbC1ReUEQgvaG+bO45KN8D793YQDOrVNxJxFvOf8Kd6YInyo8fzrzPHvxuoEfp2
         7ZroP5DAkvjgZogienzgeq3EgyRiZhPjrkHo9E/T5d8aUfUA3njrrCljDjlypSh06/s9
         xMDucVLsOxUzZiIbUFCFwdrwxjtAXnZhuw/G5HcfzHrMDrqn1MpTpp4xWyZV7qKSCAnj
         o3LNrDPO4ukXA7wuDCSFDiuGLYSZnRVjWCF/HRVB/fuaELhoA77xZOB7Nmr28MgmWnCw
         qqgA==
X-Gm-Message-State: AB4q+uF5cwyLLBeCzQUifUI9lKndlbilCxWDerxJaIucWL1q3RYaQ5y6
	i7v7dczIN6KKCESekPPSa5rXzcOoAqWRfTnIzTWMamCclTNzv91r0M5euKdDcw==
X-Gm-Gg: AZFdTZd3r3IhiE+v3zO8CniJk4XnmGb9YcDEoonmz8S8uOLn2XdHrYzSJFFrUSQmwz8
	Ta48Hb8Ibp03HAvXlOKOKtfCRrKexPFjf89jqkwxUHEfZhWbTj6T+EIGwodS8EeFrGckq0an8xx
	IvEeVxVDK78vm/MNZeNMuybQslyima0Tg/QSYU4fUbHB3m6qi6JjPl9WnRhcnPGnCZu2s7QIYL2
	H0RWAQK/bbm3txeu+CwbBvPS5+pbDkwvsxDsE23GLr+ZdsylXd+81iu5pxdfRGlL1mBl4Qq6h3R
	ooXs0ut3PRemK1eM61jrTKvfB/p3iuCpyioHr0jYm/jiQ2yHk207PrJ7RafpiV1MLw41kyAFEuu
	J7vekbyrUeLoetzHJID57tDV2JH0qQQ6vrKFiwQqO/hpwPeoluwzYFIJvYWI4NsBRD23bKFFesX
	JiqZVyzkd/+OCzJqNZtmoIaEwW6zrm0Ds16Wu7KtWB7EMEIFUWlg0VogGwI+ge4wbKOAtun/ZEg
	jpe5WFkR+yl1tB/Al5uT88uoit/PdRjJxGBWVKpzB5SMFcgXPL56n6/ImcGtnx2pUPqc4WASblR
	5mRq/hCcprRUqOXWNHENJjhqAtlzykBGBCxemXNuWH8cooOrKYpV5FavUktJ5fhCVyY=
X-Received: by 2002:a05:6000:2911:b0:4f0:d6d7:ef9a with SMTP id ffacd0b85a97d-4f0d6d7f2a6mr10645756f8f.12.1798032587937;
        Wed, 23 Dec 2026 05:29:47 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora ([165.225.94.221])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd150dasm24808058f8f.2.2026.12.23.05.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:29:47 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Thomas Perrot <thomas.perrot@bootlin.com>,
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>,
	Peter Marko <peter.marko@siemens.com>,
	stefano.tondo.ext@siemens.com
Subject: [PATCH 0/2] base.bbclass: drop nodejs-native from npm:// do_fetch
Date: Wed, 23 Dec 2026 14:29:44 +0100
Message-ID: <20261223132946.1179778-1-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:29:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253599
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

Companion OE-Core series for BitBake [PATCH v2] "fetch/npm: Build the
tarball URL without the npm executable" [1].

Once BitBake builds npm tarball URLs directly from SRC_URI parameters,
do_fetch for npm:// URLs no longer needs nodejs-native:

1. Drop nodejs-native:do_populate_sysroot from do_fetch[depends] in
   meta/classes-global/base.bbclass.
2. Add plain-OE-Core selftests in meta/lib/oeqa/selftest/cases/fetch.py
   verifying both do_fetch[depends] and a real do_fetch/do_unpack of an
   npm:// recipe without meta-oe.

test_recipetool_create_npm and test_devtool_add_npm keep their meta-oe
guard because scripts/lib/recipetool/create_npm.py still calls
_ensure_npm() to run "npm install" and "npm shrinkwrap".

Verified with:
  oe-selftest -j 1 -r fetch.Dependencies.test_dependencies fetch.Fetch.test_npm_fetch
(2/2 passed in plain OE-Core without meta-oe, using BitBake [1]).

[1] https://patchwork.yoctoproject.org/project/bitbake/list/?series=55230

Stefano Tondo (2):
  base.bbclass: drop nodejs-native from do_fetch depends for npm://
  oeqa/selftest: fetch: test npm:// fetch without nodejs-native

 .../npm-fetch-test/npm-fetch-test_1.0.0.bb    |  8 ++++++
 meta/classes-global/base.bbclass              |  3 --
 meta/lib/oeqa/selftest/cases/fetch.py         | 28 ++++++++++++++++++-
 3 files changed, 35 insertions(+), 4 deletions(-)
 create mode 100644 meta-selftest/recipes-test/npm-fetch-test/npm-fetch-test_1.0.0.bb

