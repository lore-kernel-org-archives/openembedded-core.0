Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.50026.1797861122957183422
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:52:03 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=cjRUEGUB;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1797861117; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=X2DQVceyz0S5K1gzlwINNB2l/RE9XOLHXnhWSFrJjv+hSZepWgurnJ/+/+ijZ+BnOZ2vDInurGmExX+rHrOD9GPygMCvzchwMVV9mjl8zn2CFCIqPR2xczxXGiJI3J3sgd2+lppTw1y+8pcZt6gGh+IANrJ1p6usAGXUTKpMFWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797861117; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Q2n7pcBzT4Sjq5srrh081QriGWfINdhe77xw7EKLWWo=; 
	b=OCyy9y80SgTeLjjcWBhBlmKUri8+yronr1wkvNHnwheAGE/kTwOiKLFgmacsEx9QvI80zwx4nOl6Jt840j3doPsG2QNizakhWRG5+URvBBwsyWwUMuGEe6eqVNo5pnpX9lpVU7IeGH+n9Lc0Xb/LZWvRkBspr+MYOoIiZOcQJmo=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=cjRUEGUBYh9ZsT25+rYuHXoA6LRp8geNd7SjgOq5OGy6dsPLuaqYe40lhaeofv7Nl3dowtKwghGCS4rELOlquN0Qw0BdIciEY+QDIehxr4/2fTy+TSEJtzZTrwVltDdngMhsBZdi3/suGh4/8aEmGyf+mg+wFGT1XS/LjlX0OWE=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=Q2n7pcBzT4Sjq5srrh081QriGWfINdhe77xw7EKLWWo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797861115035277.5898243538329;
	Mon, 21 Dec 2026 19:21:55 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH] vim: update to 9.2.1563 to fix CVEs
Date: Mon, 21 Dec 2026 19:21:37 +0530
Message-ID: <20261221135137.108839-1-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 13:52:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253470
Content-Type: text/plain; charset="utf-8"

CVEs fixed:
CVE-2026-154491
CVE-2026-155333
CVE-2026-155334
CVE-2026-155335
CVE-2026-155336
CVE-2026-155337

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 meta/recipes-support/vim/vim.inc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-support/vim/vim.inc b/meta/recipes-support/vim/vim.inc
index 23473af79d..8862a4c4e6 100644
--- a/meta/recipes-support/vim/vim.inc
+++ b/meta/recipes-support/vim/vim.inc
@@ -18,8 +18,8 @@ SRC_URI = "git://github.com/vim/vim.git;branch=master;protocol=https;tag=v${PV}
            file://no-path-adjust.patch \
            "
 
-PV .= ".1470"
-SRCREV = "816b2a05e6b8235a002fff719ea91e0f532a50f6"
+PV .= ".1563"
+SRCREV = "4828f9294bc654b5c274ec3cfbf1ca5e087910f9"
 
 # Do not consider .z in x.y.z, as that is updated with every commit
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+\.\d+)\.0"
-- 
2.43.0

