Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49584.1797858606760183644
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:10:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=MuxHj4M8;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DAD6E444E0;
	Mon, 21 Dec 2026 13:10:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797858605;
	b=LzS1R0MiOheU4sxOtCzctx7xWd4i1K996GNPholDmpuh1L3/Y6Y9WdZbo6w5SmieyXoE
	 0GsM2s4MCv+4hAXXfgtKbxTGgd1GWzMhFoWE8UDc/SuJ6eiIplMHUePjKVhpxCdnIgEQ4
	 hD644UGMbRauxybRtWTHoiR+5sKF+a6Wxz+Rf7bY8IdOYQTmeCRWJNyPS5SoDC11oZ1Pd
	 CPtnYiU+hDVD+57R74HGIAyXFa1wwlUmFZG9cGBNZC8Dv1JgLX08pf2c6YVtK9IaHbjpW
	 tk+ZemaognVfJzTEQCvW7/tRpBcccDp3KlWvix8+hg04LvyuU5tD5NrSF3/qTrsqAoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797858605;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kduxjbDIk1GV8BpGo5VS2PNRn6gikCJCBD/dClmSHYk=;
	b=w9UY9j4TIqOGF8jr7gAYAQqVMPM65U6u9v8dlLPXeS70MyiHjcSMyEYtt188HzIr/O5Y
	 M1teDAC9nvwM+lADhUtKaZbV63hi0dkPT1HuMFW4AYn0XvTMiD3o8YWlbElZQeNE1V3gm
	 Go9F8Mu8mMTESECz/7dAaG3uF1LaiGHm+TjeOWYpQMmqUygWG0QPfg5eaAdY04KjdoeDy
	 teSab2IgI5crWkOkEzfyqctOelxmgZE3/0iFMsCku4Rtos36TtWpvQHGT9idaSZeFWWyi
	 YrEXCxR0pz0T1FziGD5WEvTMIor0xswjkaTo37ke651iPUytJKvxr+1VE+d/dyJCjKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32FF61F000D9;
	Mon, 21 Dec 2026 13:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858605;
	bh=kduxjbDIk1GV8BpGo5VS2PNRn6gikCJCBD/dClmSHYk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MuxHj4M8/0G+0Mi34KRSjg2A/6fLTdY55YsQCfSQty+sUVVIdALUAskQcUTzUkanu
	 w77YtQk27DKTm+LAHGyyDzEgw9aivaPr7L12wQJ5+Hf20zzj3ZWwxDMO7t3X2qLwIH
	 1HmriF+tVZQjYupAuHS5Fk+E5TmtInObDp2NOwMiFPDSvIoGRrlVoG4Ngh8TsEgvvR
	 w2I3iQIWdwDf4ddRiHXljmU4aZDW7cELFjtd7l6l6AeiFwH2R7lbMBsRWKF1fZB1+J
	 nI2CzTpC28UxWOoCjndrVQcY2MveB+eZyLPnTOuj3YNl4HyjLUzdONyLYfJMlaW8rK
	 oR8Z1r2cyCs1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8904E5624D;
	Mon, 21 Dec 2026 13:10:04 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Subject: [PATCH 0/8] busybox: fix 8 CVEs
Date: Mon, 21 Dec 2026 13:09:54 +0000
Message-Id: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACIlKWsC/yXMQQ5AMBBA0avIrDXRSTSNq4hFW4OxQDoIEXdXL
 N/i/wuEIpNAlV0QaWfheUrQeQZhcFNPittkwAKNRtTKb3L6+VBhJ1FdadG1zhhrLaRkidTx8e3
 q5rdsfqSwvg+47wfpy1FTcAAAAA==
X-Change-ID: 20261221-busybox-cves-f582ada66888
To: openembedded-core@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>, 
 Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797858603; l=2429;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=Om4In/1e+adG5ST+VEcju5YDmcTmynjqSTbAqZNEIP0=;
 b=3KEXB44oeIpq3p/REVgFPZbxafuPsDo6N3E7ygaD8nxb5mpJF5vqiaK5yCLcNpgSSOML2IDAf
 1InlYSWMVlLAyYL00Rq1Tap1ld/wCw0Z1lmioBwOWUubEoYgMHaNu3u
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 13:10:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253461

Backport the upstream fixes for 8 busybox CVEs:

  busybox: fix CVE-2026-88830
  busybox: fix CVE-2026-88832
  busybox: fix CVE-2026-88839
  busybox: fix CVE-2026-108119
  busybox: fix CVE-2026-88831
  busybox: fix CVE-2026-88840
  busybox: fix CVE-2026-124742
  busybox: fix CVE-2026-88834

All fixes are on busybox master after the 1_38_0 tag, so 1.38.0 is
affected. Each commit links the upstream fix and public references
mapping the CVE to it (CVE record, Red Hat, Debian, NixOS).

Only CVE-2026-124742's CVE record lists its fix commit. For the
others, Red Hat (the CNA) only links its Bugzilla reports, which
name the faulty code, e.g. the xzalloc(2*pa+1) call in
pstm_montgomery_reduce() or the stale *end pointer in tokenize().
Each CVE was mapped by checking that the upstream commit changes
exactly that code and that 1.38.0 contains it. Debian (bug #1151048
and others) and the NixOS security tracker publish the same
mappings.

I have send an email to secalert@redhat.com and nvd@nist.gov to add
the missing patch entries in CVE information.

Best regards,
Daniel

AI-Generated: Uses Kiro (commit message only)
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
Daniel Turull (8):
      busybox: fix CVE-2026-88830
      busybox: fix CVE-2026-88832
      busybox: fix CVE-2026-88839
      busybox: fix CVE-2026-108119
      busybox: fix CVE-2026-88831
      busybox: fix CVE-2026-88840
      busybox: fix CVE-2026-124742
      busybox: fix CVE-2026-88834

 .../busybox/busybox/CVE-2026-108119-01.patch       |  32 ++++
 .../busybox/busybox/CVE-2026-108119-02.patch       | 171 ++++++++++++++++++++
 .../busybox/busybox/CVE-2026-124742.patch          | 172 +++++++++++++++++++++
 .../busybox/busybox/CVE-2026-88830.patch           |  59 +++++++
 .../busybox/busybox/CVE-2026-88831.patch           | 138 +++++++++++++++++
 .../busybox/busybox/CVE-2026-88832.patch           |  52 +++++++
 .../busybox/busybox/CVE-2026-88834.patch           |  56 +++++++
 .../busybox/busybox/CVE-2026-88839.patch           |  34 ++++
 .../busybox/busybox/CVE-2026-88840.patch           |  39 +++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |   9 ++
 10 files changed, 762 insertions(+)
---
base-commit: a4c1f0e6f2a7db99eed89de01cf3cdd27ab48722
change-id: 20261221-busybox-cves-f582ada66888

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


