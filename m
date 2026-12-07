Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14693.1796644805622321268
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 04:00:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm1 header.b=e+fHbksE;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.228, mailfrom: fm-1329275-20261207120001764124d530000207b5-sfzuzw@rts-flowmailer.siemens.com)
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 20261207120001764124d530000207b5
        for <openembedded-core@lists.openembedded.org>;
        Mon, 07 Dec 2026 13:00:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=+rTFRMMbyNGH+teBWpN6nhudIkEUZnPSsi28NkXkmjk=;
 b=e+fHbksE6+2YZXnvK0DVo+CAh7WR4jT+KPVadeKOGSoEUg4So1CdPuaEn/OKdQKPmlYPUy
 +rNSXBYCiQoFYT+3RPDWzFdhcQhDC5jGhJVvtkjrIyvExiv4VfUgQFRhOVeb0vZmuMSo2xKc
 goAOaHnOSqUOTmNvNBu5xCQa6SXTafSseGFhIMapLPaFp2kFPe17c4+U+tI7SDn900YQdBiZ
 Sg1arDLRa7K4SwDcX4lAmK41fTnz1dni6ps0UrQxVaK576Jw/qYWlnGughC7H10VGqP63nrL
 qVeFRjUmraMXQfNqaq8my6NTmE0yuKmanihbksaKrlf/Vm8wAm99RZog==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 0/3] devtool: oe-local-files-cleanup
Date: Mon,  7 Dec 2026 12:59:23 +0100
Message-ID: <20261207115946.386987-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 12:00:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252193
Content-Type: text/plain; charset="utf-8"

Remove some dead code related to the long gone oe-local-files directories.

Adrian Freihofer (3):
  oe-selftest: devtool: add test for cml1 config fragment
  devtool: menuconfig: stop using oe-local-files
  devtool: modify, upgrade: drop the leftover oe-local-files handling

 meta/lib/oeqa/selftest/cases/devtool.py | 42 +++++++++++++++++++++++++
 scripts/lib/devtool/menuconfig.py       | 32 +++++--------------
 scripts/lib/devtool/standard.py         | 41 ++----------------------
 scripts/lib/devtool/upgrade.py          |  6 +---
 4 files changed, 53 insertions(+), 68 deletions(-)

-- 
2.56.1

