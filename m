Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18997.1796902945977060302
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=HqPVgxZN;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=LeaoaRJO;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.151, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id F2102EC0463
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 06:42:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm2; t=1796902944; x=1796989344; bh=+F
	kM0W+KIxwsmgWKOkyS8kVUs3MeHY+IWP0fSg95PaI=; b=HqPVgxZNZuahYfGwNL
	H3z70FL+6ebQup1vHqnaWM7GgsQQYlHyZVrESaLKRQd3hVHfk2pxyqeXDiT7tvSP
	Mbnc8RhUWfc0Md9EfjlKw0LokPwUNgXwBofGZ4foB6TUwx0CtOMzrF8iIOwweDJR
	WUdeZadN4lqXINxwcjO6PrEbBqgNN9Dd+Np7mnVjDzxzYd/OsRowjj+EMOidDl7Z
	Xy0YAphcPkrtEbile6rzvEv+Pehh/C+HjKzT7sxP1zqLzP38tx9N/FnRC4IxLF89
	UkjMDoQg1UH23UJ/Uh1DoKyZYZfBbSBnhZ9rgA6nV3NeTotUkjrNq7AKwP2edwXb
	lFcw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796902944; x=1796989344; bh=+FkM0W+KIxwsmgWKOkyS8kVUs3Me
	HY+IWP0fSg95PaI=; b=LeaoaRJO9vRBCtcP2izGUULFQn7f4HSdHKnvDyfxJPYE
	N658rtzgX+sB6E8a6C3ymTC8UHoL+R+jSdY08uMzXiDCsLRPOLYbH7rijwR9VXSa
	vfUncad/MO9tN+1KfIF6cZ4z8HVLGsCkdj907eplxN7lmX7nRZ61RjbJfO3o79rE
	U56B36W8G/b7LLBuN/1n/k0QSYHL14lw3O/U2zprYlCdyniDkoSB6ozYNkxVcDTn
	h1zwpNFQ5jIBXgLUTPhys8ePHEUubzjTjhlS4a+sbLjfKGkr2mRAisvcGo0MqqJn
	bVeyG1OP6eufN5tsVvKxnLg5/kyFsAW6FaPRHDXV2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902944; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:ksaQ6cwlxi4FwEdOb+UpWByvT3O9l2fvL2RMotUrSb4pyHR
	HARJu2LLASxsNqc7C3puqrTOGShrQxbm6CqgdfB+V48ICdBnH3qovoLMX/5s8HgN
	zTdy7/HzyEkhcvHq0Y+f4M4AhwoCSDV9TITsxhT7ydKmMUZFYdjQqs0XLIFKTh3z
	+v9N9CO4cwKrR7qx9umqpYo/4SXG4EBwidPQRzMoZwbABjQEWSWQkf4ZrU02zVTj
	/I3lTrdUAubF3WdzFVretaXrTHxSzzNSht3MmE3XcW9jcNk08rbdPiUelecSqzeH
	hyR9Jav8F8O/9FD8Rvigikxr/ylwkThLoulKgEw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:j3aOYOaP85TW1nK+oz15OwD+zgAU9+n7OM+I7Zce8E0=:G8x4s+AOoVFbf8n5vo0WYQPUdifRNy1kI7mDyJ2aE08=;
X-ME-Sender: <xms:IJAaaxNT_an1ThmQBlep4SGcTPjt3vjVPhfgiA5dAnYChdvlEK14XQ>
    <xme:IJAaa58Ql-G26hSm6m2cdM9jAsXYkE_GdD5UacKxE9fcosRd6RquhJ_0fX0EuUTqt
    UGN2MESeD2sB5ZwUAMCoqQgEt3Cuja-EHVbMxJyMXoute37ye-G4YeY>
X-ME-Received: <xmr:IJAaa97jHS-DtA-X_KnV9S7sJhCyXGJpInjya_8lrrZvIm1Klqwwy9obhzTXKuNxRQYLyfsnTchz14ehtfWxTFk6D4VOi1GgKOPCZtjc>
X-ME-Proxy-Cause: dmFkZTGAvUENchF9Fwa+3mqENeu+epVRB1wZGDS9qk+jv0W5gG5ravW3M4I2Rp1UtkDxDt
    hPXNJh8/vOW0wg+8/AZsdAA7Vktwtr1PA5u85RBfrdkt4LYdl0fRyhBruWpDualM96Q4gM
    O5nV5E1qu9CGD4ZiDMSeGOJp/w5lBT7c73N3uttLW4IF1GE9Aa/q+MVwbkq1woBORfXPU0
    PJiOwCIKHOJe8/GsxqvVvqmr30RJClsAM4k4ESg44WpzQtPdV4cs0hLyy8Yj5o0ZxvBimH
    rXAqgerlkgCXw7BXrnppGpY+WwzSLpARRJYIrHQOo8NzGniJsMqDxNOB03AhBu/NAQItWk
    XcgIYK1W9SyTFk5kBUlv6hzMHoxeETpH04ghp3GxrmeHu97KCDKKYEfZywVioahbNyMeC5
    mPERoYJYesOk5+5FCbjdQauTnvjWGNTHaiEFIL965EQJW//KB6Ioi61dlCSGHgr4oG9H/z
    bsVRbf+vGtGcAmKYwv3/cRAde3FuaU5S4YzkFyBuGYzfFkVuoE8UTcGBquewbGKuFY2v5V
    NZLpPhJcR+5NPX0ShI4DrlTX4pphS9snoae7IUxT5Yn3T43zJ8AAIiPsyz4CANpoisN1ty
    w5uwPkXidxIWKFbXRJBj2B4u8VP0yl5a6etH/VdRu5c4akwhjC+YeGFff/vw
X-ME-Proxy: <xmx:IJAaa43C9aZj5nVKNo-gj_mneD1WFQm7TqeavEZrmN1T--gj8-lmZA>
    <xmx:IJAaa8ABMW2GL-7j5pe9lrN7RPn9o0QcBcgYxb4ffjPc_nP2fcaNrA>
    <xmx:IJAaay0qCEATWqMV3R7QMu1dSC3hYFWOqsygNNALLqEQ-Vbdk_4TKw>
    <xmx:IJAaa-sVb1xEuViKYBi0H4sBbxHmGv3SRxFBj4TK3TuUy-E_gY_iZA>
    <xmx:IJAaawwqqxlpLvnCAJ1qN8AWhRxNNG1qeYUVVoOij2OrxglW0iNqvgke>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:24 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Subject: [PATCH 00/10] Fixes and selftests for yocto-check-layer
Date: Thu, 10 Dec 2026 11:42:04 +0000
Message-Id: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAyQGmsC/yXMQQ5AMBBA0avIrDVpSxBXEYsag0GQFiHi7orlW
 /x/gSPL5CAPLrC0s+N58lBhANiZqSXBtTdoqROllRTYEQ6jOckKTBMdxbWsoiYDHyyWGj6+WVH
 +dlvVE67vAe77AV48MUVuAAAA
X-Change-ID: 20261210-checklayer-c76234d0b3f8
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902941; l=2654;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=G8x4s+AOoVFbf8n5vo0WYQPUdifRNy1kI7mDyJ2aE08=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGUAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEoAAAAhALWR6RN+Pj8hD9gz3TkQMniLwUi66btJJI1qqc/g/8NmAAAAIQDoiTswT8Z3U2
 2Q6Ud8xaljrfJOg8JVTqX4TycLG+Z4NQ==
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252505

This is "phase 1" of improvements to yocto-check-layer. Before making
any major changes, we can fix several bugs and add selftests.

I believe the bug fixes are all suitable for backporting to the stable
branch. The selftests rely on the new layer format so should not be
backported.

Tested on the autobuilder:
- check-layer: https://autobuilder.yoctoproject.org/valkyrie/#/builders/27/builds/5246
- oe-selftest: https://autobuilder.yoctoproject.org/valkyrie/#/builders/69/builds/221

New selftest cases:
    checklayer.CheckLayerTests.test_bad_software_layer: PASSED (187.87s)
    checklayer.CheckLayerTests.test_bsp_and_distro_layer: PASSED (80.46s)
    checklayer.CheckLayerTests.test_duplicate_directory_name: PASSED (2.11s)
    checklayer.CheckLayerTests.test_duplicate_layername: PASSED (0.28s)
    checklayer.CheckLayerTests.test_empty_directory: PASSED (0.29s)
    checklayer.CheckLayerTests.test_empty_layer: PASSED (27.70s)
    checklayer.CheckLayerTests.test_layer_conf_parse_error: PASSED (0.17s)
    checklayer.CheckLayerTests.test_layervars_parse_error: PASSED (63.08s)
    checklayer.CheckLayerTests.test_missing_layer_conf: PASSED (0.22s)
    checklayer.CheckLayerTests.test_recipe_parse_error: PASSED (77.20s)

Total time for new selftest cases: approx 7 min 20 sec.

Signed-off-by: Paul Barker <paul@pbarker.dev>
---
Paul Barker (10):
      checklayer: common: Fix readme file selection
      checklayer: common: Do not dump whole readme file if info is missing
      yocto-check-layer: Track results by layer path
      checklayer: Drop test_bsp_defines_machines and test_distro_defines_distros
      yocto-check-layer: Only exit zero if all layers passed
      checklayer: Always test signatures for software layers
      checklayer: Improve initial layer validation
      oeqa/selftest: checklayer: Add initial tests for yocto-check-layer
      oeqa/selftest: checklayer: Test common checks with bad layers
      oeqa/selftest: checklayer: Test a layer which is both BSP and distro

 meta/lib/oeqa/selftest/cases/checklayer.py | 342 +++++++++++++++++++++++++++++
 scripts/lib/checklayer/__init__.py         |  37 +---
 scripts/lib/checklayer/cases/bsp.py        |   8 +-
 scripts/lib/checklayer/cases/common.py     |  27 ++-
 scripts/lib/checklayer/cases/distro.py     |   7 +-
 scripts/lib/checklayer/context.py          |   3 +-
 scripts/yocto-check-layer                  |  91 +++-----
 7 files changed, 403 insertions(+), 112 deletions(-)
---
base-commit: da52530003a2467399bf7e15951692d2cf2c1206
change-id: 20261210-checklayer-c76234d0b3f8

Best regards,
--  
Paul Barker

