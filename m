Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10795.1798034224087142824
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:57:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IoabqmCY;
 spf=pass (domain: gmail.com, ip: 209.85.128.49, mailfrom: stondo@gmail.com)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso16997155e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 05:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798034223; x=1798639023; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ovrwURK1JU97fhyBeBgDeOut0XJa3FILJsdiUj/CtQ=;
        b=IoabqmCY8p1BKWd9BiELoYPmcfrNBDJJkiQxH3gZgFak3y5k9H5LSdnrhQiiC0pi0T
         bvVk/GiyChycpRToJjQdb07n+pw4E0F0e1R0IPjFrlpCQRVdemXRlNG40dTt7EJHDjun
         tbtkqBmi4EFYwicHJhOHPcMs7mGgB+e7mDG+1PVFsr9Iz9m16/n2C/i0XC0oLvJSZXNS
         UA/CM36M2Oq8jWToTEWxsK4b7ulBLbariS9b9SPgOyg060Q2A/bv5WJbQZK3sga6eSPE
         QuT+NZWx++FIVjWDubjcGS2xWag4Cm1DNEpDwj1weDJYYVnI2o08n550Z26K+zqVoruO
         1kUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034223; x=1798639023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ovrwURK1JU97fhyBeBgDeOut0XJa3FILJsdiUj/CtQ=;
        b=mHdk8za6xkYZCyTBInvONduq2G7CYI+P+hywOnIBBMs+N+8wYxV9YEYuLfQTjdEnH8
         e8xyfjpeRYH2+h2XXOUyVBEQIjNeUSRwUA0Qf6asSo3WZMxupwf73eSFryQ4mVfsRlsw
         xGoA5DKraNREMKizzkViJcg5b5N4BEtL/xIXKRHVGVOapv6+XshhUpOfgkxx1WLb3v0W
         yNYs9RfnGWJY2fJwSgjgOrlyl01XZ4zO1gLKjcHv8jVaV4TIwJlleu8IIJDWHIP7zRvC
         i35/HALFCx5/KmzCo9wfb2I4lRvHxzDVZRa6Cc8f3mvZiGE585/iufe3/fUSjhAqwpvS
         FpLg==
X-Gm-Message-State: AB4q+uGrbmIcRZcKppI85TxZ6ChFf27SqV+hToWsgF8AJrMnThCrpjMl
	5kTXzSDmQQ4DfRwMgIOPoG8+ni2UIkTjV6hmK02xi9ui8SLxPHsdHwB4MpHmvw==
X-Gm-Gg: AZFdTZe1sJFzrP6gINkKEaBc38s4m4b0YzWHU1pspIH/q7Kc5ylQYssqntnnWqouHsx
	ykXbML3ON0161VjEfVBRtzFg1enxbnCk1NZ4j46bTI5PECe2HWJV04rmjJaVhDm6VS93wjxtAlV
	UyYQH2UghZIqPzfXOU3zttMGK6m74ScETh0vPNcspKjxofB/EPxEz17UuyDMGU8VhPs77rZU+IZ
	6hBktaxFhrJFeqLua4MgUCWkBqrBSMvDyf4RevjGDNnL2bq5RAI9N2ftCGjD76CrTVr9Ddq6zIQ
	KSzVZSAakEazFslWJ4vphD4P3lH4hgNvmOud/wunjJbrmwUWyn8ubLgN/BVMm7OGnYoWi8Iise2
	Dlgb7Vxe8ejOpaCFxJRsl7De6yFM/5mogaxRDUKub6zb0elWeKhBRLDrz/TWHV9K3rP8970dWDJ
	IHNzuR7ZiwsYirjC9uewQToK4AXc3MggiJOhnLEJdAHiAcC71RdkvZEIj9X74knS3lDO9U86OZo
	Fd2CG3voVqwwYz7m2xKkcwjfI2calOemm1aM2ezzGqaDc68GGyNKNnQO+xZUnIAIpNid3vaSvnV
	5Y/YT8nRKfBjo399+FsUlVNTxxlGX9CV
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr101075745e9.0.1798034222617;
        Wed, 23 Dec 2026 05:57:02 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora ([165.225.94.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm374219275e9.12.2026.12.23.05.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:57:02 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Thomas Perrot <thomas.perrot@bootlin.com>,
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>,
	Peter Marko <peter.marko@siemens.com>,
	stefano.tondo.ext@siemens.com
Subject: [PATCH v2 0/2] base.bbclass: drop nodejs-native from npm:// do_fetch
Date: Wed, 23 Dec 2026 14:56:59 +0100
Message-ID: <20261223135701.1282937-1-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223132946.1179778-1-stondo@gmail.com>
References: <20261223132946.1179778-1-stondo@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:57:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253606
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

Changes in v2:
 - 2/2: wrap the two SRC_URI lines that carry a 128 character sha512sum,
   so no line exceeds the 200 character limit patchtest enforces. No
   functional change; the selftests still pass.
 - 1/2: unchanged.

[1] https://patchwork.yoctoproject.org/project/bitbake/list/?series=55230

Stefano Tondo (2):
  base.bbclass: drop nodejs-native from do_fetch depends for npm://
  oeqa/selftest: fetch: test npm:// fetch without nodejs-native

 .../npm-fetch-test/npm-fetch-test_1.0.0.bb    | 12 ++++++++
 meta/classes-global/base.bbclass              |  3 --
 meta/lib/oeqa/selftest/cases/fetch.py         | 28 ++++++++++++++++++-
 3 files changed, 39 insertions(+), 4 deletions(-)
 create mode 100644 meta-selftest/recipes-test/npm-fetch-test/npm-fetch-test_1.0.0.bb

