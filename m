Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5931.1798011132567317296
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:32:12 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@einfochips.com header.s=NAESA-Selector1 header.b=TcrGY/xI;
 spf=pass (domain: einfochips.com, ip: 216.150.161.27, mailfrom: parth.kansara@einfochips.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=1003; q=dns/txt;
  s=NAESA-Selector1; t=1798011132; x=1829547132;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=8lvR/SW8a9HRLRLM729byVMrTyPh1N9ucSDjbMjLWT8=;
  b=TcrGY/xIkS1gycjwe5AkcrFhWLd966Imvkm60uG5AMzV9ByhQRf8VJaj
   KrQjSR4oA3zCrd5Bb+Kt9uqgFNP+j19eaJg2YuLeLoskON5r6HOc/vHXU
   6WOnpd61fH3URDIlCJ6AVrujRJxdNc3B5pLGvM/orLsL9jGBbyXNwUH+Q
   QHBhrr84WiiWvJgalDqECQXDKmC4nHNsCxnv3zZD8G+XW3P6pMPB1sD+2
   4VLB6OSAVwBEA2MGUadKuB5ZIbJNoIYxjPxrJNImvzjXpDZALVLjz3H80
   mTh6GvbNDB/5iBZUV6cs52mo7fyZaaCKs4JQs6cvFszwUAhXxLnxtgQrs
   Q==;
X-CSE-ConnectionGUID: Sh9Z24MUTaGjOalZuAp+Uw==
X-CSE-MsgGUID: UgAzXRndSheVVLaWNb8Z+g==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="72280960"
Received: from unknown (HELO AHMCPU2478.ap.corp.arrow.com) ([10.126.18.101])
  by naesa06out.arrow.com with ESMTP; 23 Dec 2026 00:32:11 -0700
From: Parth Kansara <parth.kansara@einfochips.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][PATCH] epiphany: set status for CVE-2026-18487
Date: Wed, 23 Dec 2026 13:02:10 +0530
Message-ID: <20261223073210.1411577-1-parth.kansara@einfochips.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 07:32:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253583
Content-Type: text/plain; charset="utf-8"

Fixing commits are mentioned in [1].
These were backported to 51.0 as [2].

Thes CVEs have following metadata problems in CVE DBs:
* CVE-2026-18487: "lessThan": "*"

[1] https://nvd.nist.gov/vuln/detail/cve-2026-18487
[2] https://gitlab.gnome.org/GNOME/epiphany/-/commit/6c7b62ac0715666268866460d757b97c9e51cfb3

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
 meta/recipes-gnome/epiphany/epiphany_51.3.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-gnome/epiphany/epiphany_51.3.bb b/meta/recipes-gnome/epiphany/epiphany_51.3.bb
index 8b53054568..2ef93e16c9 100644
--- a/meta/recipes-gnome/epiphany/epiphany_51.3.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_51.3.bb
@@ -47,3 +47,4 @@ COMPATIBLE_HOST:x86 = "null"
 
 CVE_STATUS[CVE-2026-118598] = "fixed-version: Fixed from version 51.2"
 CVE_STATUS[CVE-2026-118599] = "fixed-version: Fixed from version 51.2"
+CVE_STATUS[CVE-2026-18487] = "fixed-version: Fixed from version 51.0"
-- 
2.43.0

