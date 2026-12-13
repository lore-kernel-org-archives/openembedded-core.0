Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.61911.1797195659729437340
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 13:01:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=dgFOFDgV;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-1329275-20261213210056c96fb9f89700020725-sf5nfw@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261213210056c96fb9f89700020725
        for <openembedded-core@lists.openembedded.org>;
        Sun, 13 Dec 2026 22:00:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=SBeRqtHhmVIwuFlHjKvGvr4vFCQUeLdEaFG9SfAKYCU=;
 b=dgFOFDgVCDfZPVdbku3EyD3n5CJpJeUHKHAfy1ViL8e3RiT1iSVVyiy7d8wJtTO7vjGBoT
 IPDUZv++jofsqM8eFamu9/GONYOjXkD71uF09pi3XT5Ku0RCkhmBYfOGAodcPdArDYoxkMyP
 1suxr+9bJ55UOuBuljyFEn9x5iUMyOppMLJw6k2HOyn9LOOu5rTY/TEMM+LyN/UOHA3uKNlH
 S/xKUHG/Fi9WOqToHdDn3mM9dy58w/ydiqFXLIM4mdeD+jJKFDXSfaqcDeRbTWWCJIeTd8yB
 LQ5u+ZDuzybp9P+3ZbsAhvLSpwauh0iplosMofsbmO9N4Bwp5t+VZGZA==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 0/2] Allow building with a restrictive umask
Date: Sun, 13 Dec 2026 22:00:07 +0100
Message-ID: <20261213210024.1098587-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 21:01:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252723
Content-Type: text/plain; charset="utf-8"

Hosts with a hardened default umask such as 027 or 077 currently have
to change it before running bitbake. This is hard to get right: for
example the terminal of VSCode starts a hardened login shell, and the
check only sees the umask of the bitbake server, inherited from
whichever client started it. With memres or BB_SERVER_TIMEOUT that
server keeps running, so the error appears and disappears at random,
depending on which client happened to start it.

Tasks and shared directories already use fixed umasks, so drop the
check and fix the one place that still depended on the umask.

Adrian Freihofer (2):
  sanity: drop the umask check
  devtool: deploy: use umask 022 when deploying into a local rootfs

 meta/lib/oe/sanity.py                   |  5 -----
 meta/lib/oeqa/selftest/cases/bbtests.py | 12 ++++++++++++
 scripts/lib/devtool/deploy.py           |  3 ++-
 3 files changed, 14 insertions(+), 6 deletions(-)

-- 
2.56.1

