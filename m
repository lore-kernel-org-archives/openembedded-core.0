Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15125.1796142089393700935
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:21:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=YzbY6JoU;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A259820285E;
	Tue, 01 Dec 2026 17:21:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796142082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=biuTlvVNfyJxM/eQE/EmlMgEBO1HsZPRvOaLEBgiNSA=;
	b=YzbY6JoUr/KQFPBJdu5jLd7u6qxV25Lk+mCx17kS4hcn5n1c0ohv2SrFS47V9Dt5lvLiVV
	AqdHS+m1ZrUT5FL4N0tK+UL6RXjjIGMKX9JW29wtQnAQKAnlJ3LEN0Dvy5sny2xTL9fRm5
	cMytypTPfdOSKwaOvAYtSM2xo240joFSW1Y9CJTMdK1l0pQ4R/HhuKR5r5DIrRfnnmW3ek
	OXQnHT4ZiYxgvVSst0z/oZzaJIpEpO18lwaiq8iEhyAJr6pOylBbDyzGn1R3zX9W5bBzRj
	B2JqXMGrStjV0UxhaDTu23qpk/WaVLT0Qt744njV/xlWLFL1+K9Dsp3i3KlJmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796142082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=biuTlvVNfyJxM/eQE/EmlMgEBO1HsZPRvOaLEBgiNSA=;
	b=fUs+tZaLReJ8DNLTZMpkSRj1YvcgW1csmIzW+5maPT6ilLOarJwicYwUH4mUNl6WMSrPSB
	Fg9ygFn+ggUT1kRgUO13ky7NTR5ihcIpMq50W2UATQC0OUlYvs97Ljv1wGuRbAubwTaPrI
	dD66Mxk88SC91tvTS0cSo0MwmbFvQ86k6ns4uFnpv4b0q/NQWXPkhp5h9dZuhudWumkkKZ
	LQlveV+XPbi8gNKwsoDngj3nJ/P4wFhKywOZwfLKWhJlL9/OuJOgdncTIOaKBMATL/JXfD
	SrktsXV+di+OxpzzddgsBHKcfS/LPwsgFAFr1OafoO6+DYSDd94ReXE2aYBshA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796142082; a=rsa-sha256;
	cv=none;
	b=DTyR2Gldk3VEbYm/HNAVB4S9vYK0FCk+FZ3l/aGSrjI3LAPSJZsxtNr+rVe99zLU5u2ETN
	oVBpQ8Bo8XMltUb84ZNHAJY6ldALeb7lGWcihwlnuHIFPCJUwPK7B40nnUikHHNeVUJ1xo
	5ghG6WvWLA5tF5HSwNPw7OBNPib9UsE9UrXLP0beReCoFBo/g79orn4LAICVQC57W23rRQ
	x6rFaOHE5GDAEaLFLp8MVUrvITfOLXSAOaCAZ/1xs4EASqPeLG1Lz42R/dc1ho3+7109s7
	+zO6N5ESrPRbt7FDNKOPz/fbWFK+BUNjWe7LAkCuBcgMm/GsdaYk64XqsbNr7g==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 97F056406FE;
	Tue, 01 Dec 2026 17:21:22 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Subject: [PATCH v5 0/4] Add support for multi Cargo.lock files
Date: Tue, 01 Dec 2026 17:21:15 +0100
Message-Id: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPvzDmsC/43PwWrDMBAE0F8JOneLdiW5dk79j9KDIq0ctY4VJ
 NukBP977fTQQIPpcWB4w1xF4Ry5iP3uKjJPscTUL8E87YQ72r5liH7JgiRVKAnhFBhOYzdEcDa
 3CbrkPiHEjgtoDI1lS2gaIxbgnDnEyw1/e//JZTx8sBtWcW0cYxlS/rqtT7j2/jU0IUjwyqD02
 vqmUq9n7ttxyKmPl2fPYl2b6NdD0pseAUIdPBoXFFbWPvTUvVdtemrxXpjr2hBqkvqhp+88JTc
 9vfy1ig+OjXNU//07z/M3eJ2bw8sBAAA=
X-Change-ID: 20261021-mfe-multi-cargo-lock-files-41f9aea21595
To: openembedded-core@lists.openembedded.org
Cc: peter.kjellerstedt@axis.com, paul@pbarker.dev, 
 antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:21:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251753

Hi,

the main purpose of this series is to add support to reference multiple
Cargo.lock files which is handy once a recipe want to rebuild the
std-crate for minimized special purpose builds.

In addition to this, the series improves the warning printing, adds
support to parse the Cargo.lock v1 file format and makes Cargo.lock
search order deterministic.

Regards,
Marco

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
Changes in v5:
- Link to v4: https://lore.kernel.org/r/20261130-mfe-multi-cargo-lock-files-v4-0-a3ebce5cc283@pengutronix.de
- Add new patch-3 to make Cargo.lock search order deterministic
- Fix empty CARGO_LOCK_SRC_DIR handling
- Add do_prepare_recipe_sysroot to addtask list
- Add check to ensure each listed CARGO_LOCK_SRC_DIR directory exists
- Fail if CARGO_LOCK_SRC_DIR listed dirs which don't have a Cargo.lock
  file

Changes in v4:
- Link to v3: https://lore.kernel.org/r/20261126-mfe-multi-cargo-lock-files-v3-1-7ee885214204@pengutronix.de
- Add new patch-1 to convert printf to bb.warn()
- make use of bb.warn() to print warnings
- split patches into patch-2 and patch-3
- add the checksum to seen list only if the checksum exists

Changes in v3:
- Link to v2: https://lore.kernel.org/r/20261124-mfe-multi-cargo-lock-files-v2-1-8fd15cf316aa@pengutronix.de
- Convert to space-separated list to simplify :remove handling and align
  with standard bitbake behavior

Changes in v2:
- Link to v1: https://lore.kernel.org/r/20261021-mfe-multi-cargo-lock-files-v1-0-d3510d4ad963@pengutronix.de
- Drop mainlined fixes patch
- Re-use CARGO_LOCK_SRC_DIR to make it backportable
- Add support for v1 Cargo.lock file format

---
Marco Felsch (4):
      classes/cargo-update-recipe-crates: use bb.warn() instead of print()
      classes/cargo-update-recipe-crates: support v1 Cargo.lock format
      classes/cargo-update-recipe-crates: make Cargo.lock search order deterministic
      classes/cargo-update-recipe-crates: support multiple Cargo.lock search directories

 .../cargo-update-recipe-crates.bbclass             | 109 +++++++++++++++------
 1 file changed, 81 insertions(+), 28 deletions(-)
---
base-commit: 7412d08ab2ee94354a93f3765b94479d84c6b034
change-id: 20261021-mfe-multi-cargo-lock-files-41f9aea21595

Best regards,
-- 
Marco Felsch <m.felsch@pengutronix.de>

