Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.42147.1796071233000823326
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 12:40:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=gR9Hrbhn;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::5c])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3CD482020B9;
	Mon, 30 Nov 2026 21:40:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796071226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=YADq6YAp/4oVveJa0jTqcxpz6RFzIqlM70AeyX3jf9Q=;
	b=gR9HrbhnU+zyEJaXqAjH9c5rYps3u852LFuG+MK7OpYErdxG9W94i3lStfGM/1ffGUAKOu
	e6tIG7AFE9onJaVzBOb5XxghG4QtI8KGRnEyFsIE60ftatJyexmWB0rEnaiaxbZRNSNfHa
	YvX2YLJjDvz9dCWwAr9aNka55Flg83Yblly/ReF+O7lw/eDGRukQRXwlLIgnDPTDFhEkc3
	XW/cET7aPVPt3KTkGhelK2cSd4mdfUA/ASS6JT68Mo+jWF3KYMDtVNRzkxh23hQdW7hDFJ
	2zAjAz2MkukaYquwGfEs07iIOnbvKgYWJcx1/SzwZTO6kNe5zLh0mokap16DYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796071226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=YADq6YAp/4oVveJa0jTqcxpz6RFzIqlM70AeyX3jf9Q=;
	b=YTccpY5lVqWN8yfQjxJ/sdDht6PpvdTcIJaN5+m5JV4usE0YzJUiTPPj/7/ayOOTppaFOp
	7nKCaxsmWDcMZQyFG6SRRBjDrg8BsWxBDzrHRLh8JET0btKlf3usMR9qjEOVw9+Mv/1wrS
	QTQHViClnjGUTS9DneU4/P75hPxeiw4Ek6OWG9Eo293RXROho/7hcVVhPoujfosusezK0f
	GXc7gbfArG8TO8nMIaIaZ4/tR8JXrBrCKuCsI3bfLrBOgGYhsm2Ei3IbHxAtShMD2GjqP3
	52SjqfoJuNjazabjW1SEUd2vEmTlHfg2i59eBjdk+AI99XeCsdtSomj4Vg/M3w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796071226; a=rsa-sha256;
	cv=none;
	b=MbMYj1QaMDwIhDAhENQpN2pY6VJblbWtNhA0M17Ql1+8xknVyjtOx4KxEzhEjjheHTo67y
	BJ8qFetf/W1Kwgs3MwclTaDtqKorZzAkerK0ejnfx1I9oGQ2MDNoXPT0ehes0iqfjEXF07
	p9hDiaclj9pzK6bFcORZXeb7tLjTbopW13CZNy4DnWfGIQaiNjQVh0TXBxQp5uaI/vVMEo
	SaYlhEbvFh39lGGNZQguXwmv5SMK5bvFhAowcKEIg4SF+tfnHTUeZNe5ih/fLUoChmcMSB
	v9PJyOQIwp5lyCmreuvoYJdi7BxzZTxzS+eT4EWm8kSEmyyB3pvPQ0ksTJN9XA==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 327BB64003C;
	Mon, 30 Nov 2026 21:40:26 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Subject: [PATCH v4 0/3] Add support for multi Cargo.lock files
Date: Mon, 30 Nov 2026 21:40:24 +0100
Message-Id: <20261130-mfe-multi-cargo-lock-files-v4-0-a3ebce5cc283@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADjfDWsC/43NQWrDMBCF4asErTtBM5Jcu6veo3ShSCNHrWMFy
 TYJwXePnSxSaAld/vD43kUUzpGLeNtcROYplpj6JfTLRri97VuG6JcWJKlCSQiHwHAYuyGCs7l
 N0CX3DSF2XEBjaCxbQtMYsQDHzCGebvjH573LuPtiN6ziutjHMqR8vr1PuO7+dTQhSPDKoPTa+
 qZS70fu23HIqY+nrWexvk308JD0U48AoQ4ejQsKK2v/9NRPr3rqqcV7Za5rQ6hJ6l/ePM9XpKi
 DHXsBAAA=
X-Change-ID: 20261021-mfe-multi-cargo-lock-files-41f9aea21595
To: openembedded-core@lists.openembedded.org
Cc: peter.kjellerstedt@axis.com, paul@pbarker.dev, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 20:40:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251647

Hi,

the main purpose of this series is to add support to reference multiple
Cargo.lock files which is handy once a recipe want to rebuild the
std-crate for minimized special purpose builds.

In addition to this, the series improves the warning printing and adds
support to parse the Cargo.lock v1 file format.

Regards,
Marco

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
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
Marco Felsch (3):
      classes/cargo-update-recipe-crates: use bb.warn() instead of print()
      classes/cargo-update-recipe-crates: support v1 Cargo.lock format
      classes/cargo-update-recipe-crates: support multiple Cargo.lock search directories

 .../cargo-update-recipe-crates.bbclass             | 85 ++++++++++++++++------
 1 file changed, 63 insertions(+), 22 deletions(-)
---
base-commit: 7412d08ab2ee94354a93f3765b94479d84c6b034
change-id: 20261021-mfe-multi-cargo-lock-files-41f9aea21595

Best regards,
-- 
Marco Felsch <m.felsch@pengutronix.de>

