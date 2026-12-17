Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20448.1797513535416220587
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:18:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@einfochips.com header.s=NAESA-Selector1 header.b=NfBdh2Cb;
 spf=pass (domain: einfochips.com, ip: 216.150.161.27, mailfrom: parth.kansara@einfochips.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=1923; q=dns/txt;
  s=NAESA-Selector1; t=1797513534; x=1829049534;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=hmq5nJ1Sl3bLMj975SHWwdS20zwVGNdRjwbXwS9M74Y=;
  b=NfBdh2Cb4U/P5eZp7yVxa6W9Z23LCH32JpHYsL0NYFUP4QIl7vLUjCsu
   K1JqKRmftqFBhDs6BtAP+uxGHUS7mqK3Q92K0hkCJXCc3oARkRujOsiyv
   xLJgLJR9fNhl7irekOEWZqX7nOZNSi/+378j9koiGP0FptAVMwE0nOKg0
   GJ1OVBmv/kDGCzw9F32tkvju/3oGiMsUW2sQYzGvsr5oBBDRsbNoTvY7C
   mVmKAnixSiz4Oh9duocct9R4wCmsS+AldLRp4k0DNGkGHx8noKv4HCpwQ
   kn2in7kKXcCXwwU/g/3F4eW4JVagwrz2syHxi4m1qpHxTgDvB/ZMymsL0
   w==;
X-CSE-ConnectionGUID: +t6JIRINRPGoujt3hPCwqg==
X-CSE-MsgGUID: vfSFQgJuQ8+njKC8Jzt0TA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="71789591"
Received: from unknown (HELO AHMCPU2478.ap.corp.arrow.com) ([10.126.18.101])
  by naesa06out.arrow.com with ESMTP; 17 Dec 2026 06:18:53 -0700
From: Parth Kansara <parth.kansara@einfochips.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose][PATCH v3] screen: upgrade 5.0.1 -> 5.0.2
Date: Thu, 17 Dec 2026 18:48:52 +0530
Message-ID: <20261217131853.2700077-1-parth.kansara@einfochips.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:19:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253197
Content-Type: text/plain; charset="utf-8"

From: Siddharth Doshi <sdoshi@mvista.com>

For detailed information, see the link below:
https://cgit.git.savannah.gnu.org/cgit/screen.git/commit/?h=v.5.0.2&id=e9206eff9c9c97bdae4809c97c801e221fcf641c

Change log:
Version 5.0.2 (12/07/26):
  * Add %* escape to output caret character literal ("^")
  * Add portable PAM conversation callback prototype (for Solaris)

  * Fixes:
	- type in screen on big-endian systems
	- UTF-8 combining sequences
	- typos
	- buffer overflow in SendCmdMessage()
	- detaching fail with empty terminfo and leave the session
	  attached
	- eliminates the TOCTOU race
	- manpage fixes

Signed-off-by: Siddharth Doshi <sdoshi@mvista.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 698e72cfeae30950e38c023bcd5a913c1f6c1f93)
Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
 .../screen/{screen_5.0.1.bb => screen_5.0.2.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/screen/{screen_5.0.1.bb => screen_5.0.2.bb} (95%)

diff --git a/meta/recipes-extended/screen/screen_5.0.1.bb b/meta/recipes-extended/screen/screen_5.0.2.bb
similarity index 95%
rename from meta/recipes-extended/screen/screen_5.0.1.bb
rename to meta/recipes-extended/screen/screen_5.0.2.bb
index 0155ece374..b88d3e7346 100644
--- a/meta/recipes-extended/screen/screen_5.0.1.bb
+++ b/meta/recipes-extended/screen/screen_5.0.2.bb
@@ -20,7 +20,7 @@ SRC_URI = "${GNU_MIRROR}/screen/screen-${PV}.tar.gz \
            ${@bb.utils.contains('DISTRO_FEATURES', 'pam', 'file://screen.pam', '', d)} \
            "
 
-SRC_URI[sha256sum] = "2dae36f4db379ffcd14b691596ba6ec18ac3a9e22bc47ac239789ab58409869d"
+SRC_URI[sha256sum] = "ca9a2c7e240919bc7ac12124593ae4529bb4eb5f7349d8857829b7e3f0b3b332"
 
 inherit autotools-brokensep texinfo
 
-- 
2.43.0

