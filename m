Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21596.1796912152611658384
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:15:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=dnMGBOb6;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 24B9141188;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912152;
	b=PypvwehMu33Zahs5jLj1tCx/vYtOK25FRp04HA0mdMcr6SZF25ZD1X/tpSR8Ggya5FJ0
	 bPgP2fDJxtfbgAra01TLfqlByovfk1nR0Uq1cbp6viknYI5OmGVg1xznIMPIjfVfNo53y
	 +i9V5DZT4d7G6RVg2dzsaoPAWko1XvhYSBM2GFKKTijxjLVyWZnW88fZSqjw7R8GxJFvY
	 Ul3AYPOeNuuuxH3lbNPIofEBrICfpei2eYR0LiqD2/6DWHzgmAqaP1YLDrJXzLGKVhjRi
	 BCPKxkoMjdUduIfMAlSs9I+HmzNAf/q0Y65CrKh5Ev97CcSttB7kJHnbBNnZu6fauBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912152;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JQuRYH8BuJbg8po6ByTxaiq4nfhHk1glik9g7pUc+Pg=;
	b=czfrgpfX1WfwHUU5qwPi/kdNQYWscL/AYoHmqT4/ep23cKeMcWdgbVxWie0eRIhhuBwp
	 Y7tl8wtjK4DuouQNTqGi8nn62rR+hMyXrkFLchqhxSNoaAyq1T1KXWb+wdlUxQg11wjIl
	 mb/UjseIo9w78+B77q53S9usAQdZ/9MNZPdklDb2m/JGSegdWDT1RZKxXX8l6PNlCU6Nn
	 EFhJEytCJjgqKDAvzsUSb2rV0G3th0eezPXsu7P9VnnanU0yEkvBJznMW9O9dyRSsdbkE
	 mVcEZXiSpXvth40Xe3hDLfbIpvJ/I1TUqOGJRuuwo+3ytRwmJPQoFSCUY5XegKKrh1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 924D31F00A06;
	Thu, 10 Dec 2026 14:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912152;
	bh=JQuRYH8BuJbg8po6ByTxaiq4nfhHk1glik9g7pUc+Pg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dnMGBOb6AxMaN8msSXpAcSzpi1tX7ErxSJMqZ77OaKSjewx201+EMNgURBLBB6ehv
	 ruL+tYlH7RALa4AseY4HHYouwfFKefuY3g2h6KcJyWoyKVOsm3hJyV8jsYxliA9acD
	 UexR+cv3KdCjc8XpurqkTgq29kn930EFRP8HLu0xNrAj7ZWzoCgLQ8QnHvJIbB0TKH
	 Bq66vYCAxUBnRERTWDg9N7t6tb8mw1RNbfkBxXQ7xbMIU5PRs7U1JcS3ZefFycAtn4
	 YuCazudSygZYUaLe8F4QOizoiIQZWgqvBbIThM/Ib6b2gOHOx94mij0kccpGlrsByt
	 WJyXOKeWefXEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 23C0E520A4;
	Thu, 10 Dec 2026 14:15:51 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Subject: [wrynose][PATCH 0/7] busybox: fix 7 CVEs
Date: Thu, 10 Dec 2026 14:15:36 +0000
Message-Id: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAm0GmsC/yXMTQ6DIBBA4auYWZdEMBL1KsaFwFTHBTRM/Yvh7
 mK7/BbvXcAYCRm64oKIGzEFnyFfBdh59BMKctmgSqWlKhthVj5NOITdkIWWbVNrMzpbtZCTT8Q
 3Hb9dP/zNq1nQfp9Hv8fTB8YBUroB0tyqa3kAAAA=
X-Change-ID: 20261208-busybox-cves-619856badc39
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912150; l=1316;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=GKVCwNUP/Z3dIjb2chrM846OTVRn2OpFsFmp/T6aVJA=;
 b=Ovly2OQViHhnauAiZWY751XPIOY2tt1CYwe/E8fq+W0pslBQwRUfrTJZ6tF1Su/J5uylRY5Bh
 8zvewIhrCAcBAv8tdOmbcxytydphNPwQtOJhz05DGnZSeYptwPm+PS5
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:15:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252528

Backport CVE fixes for busybox to wrynose:

  busybox: fix CVE-2026-88830
  busybox: fix CVE-2026-88832
  busybox: fix CVE-2026-88839
  busybox: fix CVE-2026-88831
  busybox: fix CVE-2026-108119
  busybox: fix CVE-2026-124742
  busybox: fix CVE-2026-88834

---
Daniel Turull (7):
      busybox: fix CVE-2026-88830
      busybox: fix CVE-2026-88832
      busybox: fix CVE-2026-88839
      busybox: fix CVE-2026-88831
      busybox: fix CVE-2026-108119
      busybox: fix CVE-2026-124742
      busybox: fix CVE-2026-88834

 .../busybox/busybox/CVE-2026-108119.patch          | 171 ++++++++++++++++++++
 .../busybox/busybox/CVE-2026-124742.patch          | 172 +++++++++++++++++++++
 .../busybox/busybox/CVE-2026-88830.patch           |  59 +++++++
 .../busybox/busybox/CVE-2026-88831.patch           | 138 +++++++++++++++++
 .../busybox/busybox/CVE-2026-88832.patch           |  52 +++++++
 .../busybox/busybox/CVE-2026-88834.patch           |  56 +++++++
 .../busybox/busybox/CVE-2026-88839.patch           |  34 ++++
 meta/recipes-core/busybox/busybox_1.37.0.bb        |   7 +
 8 files changed, 689 insertions(+)
---
base-commit: 1dc4b90903b014a610c753ce0cc65b343a17796b
change-id: 20261208-busybox-cves-619856badc39

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


