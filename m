Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21570.1796912075025841491
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:14:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=LYzuwQ6H;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0450242ADA;
	Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912073;
	b=xIFImJN6ExuqEc9b2crBEg/Kq+dT1DGD9rzD5F60TyZYVtU0mFvAqb4kRSI8to3fqvwz
	 Mld+h3AHaMb1MapR2jthnPUoe5lETwOX0t9LsM7MBxPivhK5huT/4IY1zsVSR6kZLVHZT
	 IRA1PjQ1M4Q8iOFxFap9g9GIWxTbCVrAPqEKx5Qizm/hwE/wCmEpQmRnhIUeI3DUEtbtr
	 IL/DwF0Mpj55Bbp3lGgz/Mm6GWPSl+18DK09YVbIJCPjMQghD35Ma3sX6TW+cuvG18mhr
	 Rz+wcp6T8kaSfdpCOBXh50Oj2ZQRGYCe1UyaiWPy3S3CoRfkbjABKXbQSP1faWlmSiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912073;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=iV0L5YanqjiP2wEDVkxk03eiF5+QYSPAUfZ50q5kXec=;
	b=j8D+bwYvpqoph1DUM7q1wMKlfvOtA+08+FZKwhTedQcgRcjB0NwaNxDfZFLDo4BwyHfu
	 2y71eHnG/uTem9CvkF0dCqxhiafhSBeazvJ17JbvwPBgUr7Drc3ICmFTcYtIMPKSv43XQ
	 kpAz9rMASZn9zapEKtnLRf7i6cR9Fjv4zQ0iOqirrkOOmML05ZqZRHckKa+FcxxBnxVWg
	 DKje5dvvUnCTj3LPZD4mQo+hs/Yi1SC0wdPK9fhxDu3FGmw2lTNHgu8WtcZD5iQDYgHvP
	 vDbTfIYqk04V90oZuZoCSCakvzF6/tDFOpOJuSOp/kty+nLUGnjvwLiE3Ws8xdWUaDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 665181F00936;
	Thu, 10 Dec 2026 14:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912073;
	bh=iV0L5YanqjiP2wEDVkxk03eiF5+QYSPAUfZ50q5kXec=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LYzuwQ6HOydYUD5TZ4A8pa2cnjDlXfePyTStoGs94E4NX4Ett0dC9mHI4zaW11PlE
	 cEDNEc7hife0Pi5SC5YoiifPjtBuVXkXrSq032HyQZjKOi3Ow2BcU4QAWZJ+kPMNiq
	 rsk53riqFiXIJ3W8rUCG0V2+gD/L7vyozYHDgKisVjVSZIHVsCVYO856LQrnjPWKqc
	 8R3yKO/avaybHK7aWthiXZ3CIUnWSwvS1Npp7oqEUXKbZWK4a7UtB19h5nYcbLwfJY
	 nO4eQXv9zu5fpq5IC0uWzkJjvKes5Prx7fIKNQ/Vkr9Q5ZmUxy1qj5CN3V7j+14p2G
	 dAG5NY+eXF8xQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBFE652094;
	Thu, 10 Dec 2026 14:14:32 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Subject: [blacksail][PATCH 0/8] busybox: fix 8 CVEs
Date: Thu, 10 Dec 2026 14:14:19 +0000
Message-Id: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALyzGmsC/yXMQQqDQAxA0atI1h3QIKK9iriYxNimFS0TFUW8u
 6NdvsX/O5gEFYNnskOQRU3HISJ7JMBvP7zEaRsNmGKRYVo5mm2jcXW8iDnOW6rKskNCDzH5Bel
 0vXd187fN9BGerkdNveevee0bOI4TCTnjZ3sAAAA=
X-Change-ID: 20261209-busybox-cves-c4db988f2b2a
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912071; l=1516;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=//7GRsrdMNabVwXEt9O4Cpj2jFVreSSZ67M1XGIdSeU=;
 b=ypnUUNqxhl0nj+FNCYnNBz/3NO5Cm0HNH9hxZaCdtuWI5uuyeUX54tvdOTYx9RqVcjZ7CECvZ
 SSnpOaBKkzTARVMg0DLLS9LT4k9XXv5st0/gyufcY1FutrdG11i17gW
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:14:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252519

Backport CVE fixes for busybox to blacksail:

  busybox: fix CVE-2026-88830
  busybox: fix CVE-2026-88832
  busybox: fix CVE-2026-88839
  busybox: fix CVE-2026-108119
  busybox: fix CVE-2026-88831
  busybox: fix CVE-2026-88840
  busybox: fix CVE-2026-124742
  busybox: fix CVE-2026-88834

Information on where the fix was done in comming from Blackduck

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

 .../busybox/busybox/CVE-2026-108119.patch          | 171 ++++++++++++++++++++
 .../busybox/busybox/CVE-2026-124742.patch          | 172 +++++++++++++++++++++
 .../busybox/busybox/CVE-2026-88830.patch           |  59 +++++++
 .../busybox/busybox/CVE-2026-88831.patch           | 138 +++++++++++++++++
 .../busybox/busybox/CVE-2026-88832.patch           |  52 +++++++
 .../busybox/busybox/CVE-2026-88834.patch           |  56 +++++++
 .../busybox/busybox/CVE-2026-88839.patch           |  34 ++++
 .../busybox/busybox/CVE-2026-88840.patch           |  39 +++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |   8 +
 9 files changed, 729 insertions(+)
---
base-commit: 0233fe4d405efeef80f8559bafd0c1f2a3b77010
change-id: 20261209-busybox-cves-c4db988f2b2a

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


