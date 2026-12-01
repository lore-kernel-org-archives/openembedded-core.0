Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14700.1796142089397611533
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:21:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=CK/z0qEU;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B055C2058FB;
	Tue, 01 Dec 2026 17:21:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796142082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bmwrFt3+2ZcEhyDiDSwEditFN9OS2xDDQzvI6wV6Wns=;
	b=CK/z0qEUC8XekmBmyqEVOZh4DSjUOoo+25TwLIjm0wYH0F+L/Q9FUv8n6ZDh91Un/xO7hC
	xzRZfca7zyQMcyOL3yRqAkpEMQSu0PYJTyTDxUSaNiIFjPi+w+jUMUrZCQJepPxOOQjTgo
	c4oNxjDLxVqh/CLbKkNN3RxMgKn2d+x/n7VSEz/cP3DCRIpwp4RQ0+DGt37+bFmWHb2VMc
	A8XnSas+ppUnftmmMCLUukT1D+p4sq/++lO75c9IcsizrxM2ck7FBXLQpi+s9Vi/LbKXlt
	imIJd4vwYlg0gLxOYCuyLUS5xF045rvFmDTe+4XBj2rh0H1bewabe/uiAwqZiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796142082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bmwrFt3+2ZcEhyDiDSwEditFN9OS2xDDQzvI6wV6Wns=;
	b=E6eIHJSm+JB5prBeMySg/S6y+MD3XwRERGSYR1J+RUu4uNa6KxxgbNmiUTl6g6zAiKNWWH
	rDR0YUxqyLki0IxfwTSN7sQ0RyZxzXCiAEnIkKpHOY2B0eZMxQA77O4HjsB6Duip7oYqd6
	oOS2qdEgoSb0zsUkqbIrf9KE+OGe14+6HzLBDqwHGPW8i4Iy76ZOgZjNDl7MJ+nd0nWUi2
	+YtCbOQ9HWsF0ChVUU+o3U+Ha4Trd2e/NFJT9vwXw2RPVUhJNZySgTN5zYG9TnYVFUpIjx
	QPuyQgFXVZ38DIbImGWYeojZM/9XLAMB/pWAud7hcgdV+o7OQkdZOnr5i8mATg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796142082; a=rsa-sha256;
	cv=none;
	b=TJsEaYt5yfmodYOrWw7b5QEz+Oa+qQzIlG0b8mt2NEsRP6ctrQUnMZG+FITUEnp9TEkEpw
	Z57T7/dfstlXklqWGHRsq1R1nMu8tJpgUBf87gHX+Hvt1OL+a4Zq9FlcBgBHfKp6H5UBev
	wAgyulr3pZ/i/tG6nxsRhM6P34lbucKD28OHPrkMSrMISxlfWJbdKLYiTsHH9KZZJ7aL3M
	lhj5fq3L8Hg3tzkGrgQqa9yo9lB/CPHKNg9pznx0RpiRSv3Oi1Ir1GD7PSPijWH3ojWxYD
	QtnpYvJkLG49OgHHoCCJCdQcOpDANdaaTohoV/PScr2KnEJOxaR/rnIyuv15xg==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 98BD1640A81;
	Tue, 01 Dec 2026 17:21:22 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Tue, 01 Dec 2026 17:21:16 +0100
Subject: [PATCH v5 1/4] classes/cargo-update-recipe-crates: use bb.warn()
 instead of print()
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-mfe-multi-cargo-lock-files-v5-1-6c4eae24ec27@pengutronix.de>
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
In-Reply-To: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
To: openembedded-core@lists.openembedded.org
Cc: peter.kjellerstedt@axis.com, paul@pbarker.dev, 
 antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:21:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251756

The do_update_crates task is a regular python task since commit
d56fb40b32c1 ("classes/cargo-update-recipe-crates: use tomllib
directly"), so the print() output only ends up in the task log and is
neither shown on the console nor counted in the warning summary. Make
use of bb.warn() to fix this.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 meta/classes-recipe/cargo-update-recipe-crates.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-recipe/cargo-update-recipe-crates.bbclass b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
index 0767b566ee287d11dc2e1e6d0aeea0a0d3b225b8..d4318bc9f5749503cb7995927e2e54b9771a6b75 100644
--- a/meta/classes-recipe/cargo-update-recipe-crates.bbclass
+++ b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
@@ -40,7 +40,7 @@ python do_update_crates() {
         crates_candidates = list(filter(lambda c: 'crates.io' in c.get('source', ''), crates['package']))
 
         if not crates_candidates:
-            print("WARNING: Unable to find any candidate crates that use crates.io")
+            bb.warn("Unable to find any candidate crates that use crates.io")
             return None
 
         # Update crates uri and their checksum, to avoid name clashing on the checksum

-- 
2.47.3

