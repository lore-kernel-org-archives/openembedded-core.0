Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1070.1796837746780217410
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 09:35:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=BpLe+QgU;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::5c])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CB9F6201B5A;
	Wed, 09 Dec 2026 18:35:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796837740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=1CGfsnakbaySx8yWRcS2NoNbI8YNnpECx2ahJSQjIKQ=;
	b=BpLe+QgUCZT9KL0gEx4240SpihwCsg+Yem6FxqBi8hhmsEIojHuKmVrx2ucQKxc0z32TNv
	ynID3hmBVxj1YbkI503bF7/zOtathXrf3r0mKHTUxC8qj3IgiAeGJNaO6uRmgw3cx+WjMR
	FGUEbMjAB1WcYn+7lZCkSSlPv88puk70012AJnx+qOuN9xm2Wsm44gSC0zq6VZ6HpQgd2t
	uOUwZxczqT3ah02Np1q7DruvzLzHbol1PosfpU3GYbCBvzCwhz5NdZ16tEv9lkErTNsT2f
	BM4m0Pl8smX986NNCzOsIAwKWPFJC5+x+zURVXe44G7ZkPwlpgjQqYL0n4ZXSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796837740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=1CGfsnakbaySx8yWRcS2NoNbI8YNnpECx2ahJSQjIKQ=;
	b=ZGxDdsl2RwOcTg59P/ipbDFgYFjTUK8wJ+WJkfHKCxIS1Sr/fqL/MHNUc+5HvAXiFJmqkS
	Z50dLi9W20fXJJrfJLTj3yEzng/U7Qihx5Ay8ItYwqeeGPJidGNi9ti7HsqH4AVoM/Kv48
	gsXU3P1leAAtWFPqtTLX6ewaWyr+Qo7pTXV/VwNNkCh5+8LrBcTfonBgYZcj5lstUjjxq3
	d06AUxRyV5YEAHzqO1ADkGWfTvN5RsBD8Ovz+RulBZQtA7p4YimjqJmhKZ5qHuzu6/v3qT
	wL4I3joil1Ph6+55YJ+np/BQs03mMVZYdiE9CQxmp9duK/LI6DKX8mTnEn8Pbw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796837740; a=rsa-sha256;
	cv=none;
	b=QJhddJVMP4eioiQfa0RuC+u6/K4hrLgWH//71PwNwYufCJ6lyaRROQhQgOFkvVHUUbFxWX
	yktPnAGkGJGXm0Ksst1ynFSo9mU9Sb6G6emSbMwlQJ+xo2s8Gkqp/Av3Mw2I0kCPOQ6Ts0
	jTFFf8E7SKwiKuV+bDhtCog7TJSbNstpc77S0H+Kt+FMMfCHq2m4lVoZHsifEWeFT0cWHz
	bUHw0zxP376yoN9U+UQaMhFqfqbdRAigtAYgdbpSUv5tTt/HlbwUkvwLY/HvYvcQBCaStS
	VH4t+t+zhhwP6q+lCxuRtxZ2sluEz+tqWe/btzgootNZh3y3udZgg30E0pkcOw==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id C157E640779;
	Wed, 09 Dec 2026 18:35:40 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Subject: [PATCH v2 0/3] Add support for static linked glibc rust binaries
Date: Wed, 09 Dec 2026 18:35:36 +0100
Message-Id: <20261209-mfe-rust-static-glibc-v2-0-d5883b78d52b@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGiRGWsC/4WNTQ6CMBBGr0Jm7RimAv6svIdhge0UJtGWtIVgC
 He3cgGX7yXf+1aIHIQj3IoVAs8SxbsM6lCAHjrXM4rJDKpUDdGpxLdlDFNMGFOXRGP/kqfG0uq
 uIqsMNwR5Owa2suzdR5t5kJh8+Ow3M/3sv+JMSFhrVZnr+WJqtveRXT+l4J0sR8PQbtv2BdK80
 Za/AAAA
X-Change-ID: 20261130-mfe-rust-static-glibc-0fca41f2de61
To: openembedded-core@lists.openembedded.org
Cc: yocto@pengutronix.de, Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 17:35:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252398

Add the moment only musl supports static builds albeit everything is in
place to static link against glibc as well. Of course the static linked
binary is not as small as musl builds, but a BSP can avoid multiconfig
setups.

I've tested this with rsinit, a Rust based initrd application which
requires only a dm-verity params file in addition to the static linked
Rust binary bundled as CPIO.

Regards,
Marco

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
Changes in v2:
- Link to v1: https://lore.kernel.org/r/20261130-mfe-rust-static-glibc-v1-1-5c24d978d5ef@pengutronix.de
- New Patch-1: improve static link test
- New Patch-2: Address build issue
  https://autobuilder.yoctoproject.org/valkyrie/#/builders/23/builds/5420

---
Marco Felsch (3):
      oeqa/selftest/rust: check static linking via ELF headers
      rust-target-config.bbclass: enable outline-atomics on aarch64
      rust: enable fully static linking with TCLIBC=glibc

 .../rust/rust-static-musl-test/src/main.rs         |  3 --
 .../Cargo.lock                                     |  2 +-
 .../Cargo.toml                                     |  2 +-
 .../rust/rust-static-test/src/main.rs              |  3 ++
 ...ic-musl-test_0.1.bb => rust-static-test_0.1.bb} |  6 ++--
 meta/classes-recipe/rust-target-config.bbclass     |  8 ++++-
 meta/lib/oeqa/selftest/cases/rust.py               | 36 +++++++++++++---------
 7 files changed, 36 insertions(+), 24 deletions(-)
---
base-commit: da52530003a2467399bf7e15951692d2cf2c1206
change-id: 20261130-mfe-rust-static-glibc-0fca41f2de61

Best regards,
-- 
Marco Felsch <m.felsch@pengutronix.de>

