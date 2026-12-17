Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17672.1797502384356123009
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:13:04 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@einfochips.com header.s=NAESA-Selector1 header.b=qQEGwUmg;
 spf=pass (domain: einfochips.com, ip: 216.150.161.27, mailfrom: parth.kansara@einfochips.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=1587; q=dns/txt;
  s=NAESA-Selector1; t=1797502384; x=1829038384;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ZpTTHOEeVfNY/18EtyhCf45JH9NtXj2E5aXGHki0hDs=;
  b=qQEGwUmgr2ZpMS+y6Br53tMySqZoeCk4qWv7jvF1fmOiObRQcVaceSIZ
   lW0y+PS7RlFsfvBfj1/YDHKk2jeGZGPDADqj7lx3JWXV8Z2chr8Tm0mru
   lc3OtM7/BZtEbdCnrw4EqYGdcxmiqPhag88fUTl29exJa2w9Ug7wsYdVq
   j1W0SvYpgus+TR8fzDJ1NBb+skQNUtNTZ4gjEf1GJ+yIIpsWN7xKm91tI
   O/imOMeUsUB8ZEBnrQVMphZFLR2IIe7nLAv3CvUVjZ9pbbH3pX8qk1Pan
   baF4KtKnzRhkQLorfm3U+n4Cd0AmwvHvWozHG18NLyfq9DWgaGT1fTQ9x
   g==;
X-CSE-ConnectionGUID: /FxqneAPRl61NrUNJ6txaA==
X-CSE-MsgGUID: b4Psw3sGQwWIdcXfsH/pzA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="71775571"
Received: from unknown (HELO AHMCPU2478.ap.corp.arrow.com) ([10.126.18.101])
  by naesa06out.arrow.com with ESMTP; 17 Dec 2026 03:13:02 -0700
From: Parth Kansara <parth.kansara@einfochips.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose][PATCH v2] screen: upgrade 5.0.1 -> 5.0.2
Date: Thu, 17 Dec 2026 15:43:01 +0530
Message-ID: <20261217101301.2570938-1-parth.kansara@einfochips.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 10:13:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253177
Content-Type: text/plain; charset="utf-8"

From: Siddharth Doshi <sdoshi@mvista.com>

For detailed information, see the link below:
https://cgit.git.savannah.gnu.org/cgit/screen.git/commit/?h=v.5.0.2&id=e9206eff9c9c97bdae4809c97c801e221fcf641c

Signed-off-by: Siddharth Doshi <sdoshi@mvista.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 698e72cfeae30950e38c023bcd5a913c1f6c1f93)
Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
changes in v2:
- instead of fixing the cve's upgraded version from 5.0.1 to 5.0.2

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

