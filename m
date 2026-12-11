Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14817.1797003968402720394
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:46:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=b+oZMEen;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.227, mailfrom: fm-1329275-20261211154605587db922d4000207d3-7z5b3d@rts-flowmailer.siemens.com)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 20261211154605587db922d4000207d3
        for <openembedded-core@lists.openembedded.org>;
        Fri, 11 Dec 2026 16:46:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=c5N5/NGhN8q85QQjmCu5DsV3ru1iWbdCOsRkqxa4riE=;
 b=b+oZMEenCy7U3UDn7f5aULqawjYxs33pnaE9Ovjd18dCXqHM0AnX0Hj2C5OoZt5gU2SMgJ
 j4YW2AdubeBNk1Wsy5oIdROuZc2cZrHnchNXKtkX51mVT1Mvq0RiH5+zcr+L1X6DG2DX+QwW
 OH7aadt8rFqMQaq2mfyGbq0g9/K61/He4c3Q9ctXgotPOADndRuzPGBLOxe6pD/BD71AUVMA
 8/FRboTXMaCdypKBxba2hNjqwMmiVoaVUiL2JhvvW9bVK0p0y7H9S1QEY3S5va2/plDFcP/j
 uhE/T1dnIBKgcVUsMD5qcM5Q7JxAEUwvGKnumwmsZXSTHW919+RHbdIg==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH v5 0/8] kernel-fit-image: Add support for multiple kernels and FIT configurations
Date: Fri, 11 Dec 2026 16:44:31 +0100
Message-ID: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:46:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252649
Content-Type: text/plain; charset="utf-8"

After Vahid reviewed and tested the changes we are probably good to go now.
https://lists.openembedded.org/g/openembedded-core/topic/122116455
