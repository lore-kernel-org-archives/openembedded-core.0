Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15051.1796308258669786160
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 06:30:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm1 header.b=F3b4iT6H;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-1329275-2026120314305688cd9be15e0002075a-vqdhha@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 2026120314305688cd9be15e0002075a
        for <openembedded-core@lists.openembedded.org>;
        Thu, 03 Dec 2026 15:30:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=eppzsc07tf2jPLiLHcOkN9AG0xZejG1vhSQWk70LXzs=;
 b=F3b4iT6H3cPc18427xSTc5UcU3tCu0sfETuGBLAQ8ofFjp6YTrlOOIRSpPv1Nhc3qTVo3h
 dpPrr+wyoyr2nkY4FukYMlAszwtbO+vR0PHV5IOfrwGwyvEkrsc2MA9N3Ef4SM0gmU8tJqdI
 vJwlgRawPGXjl8WVzBAntCiY7FSV6NmRmIY8o0dMaQyVWfm8wnCZVTJu6SDB+GuE1GiClFCy
 ljbDhUgJEwLqYYHY0I0LUxWNtah8vahg0djHRl2EXmL7Q3FV434C5JFhg651E7KGXMNPl7KT
 9rrsVpMybFCz0BAd5jbNgKLeMfD4SaT6WDGn1BgdJwxRuOH6UydtXz6w==;
From: AdrianF <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: marex@nabladev.com,
	Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 6/8] u-boot-tools: install fdt_add_pubkey
Date: Thu,  3 Dec 2026 15:30:09 +0100
Message-ID: <20261203143044.592073-7-adrian.freihofer@siemens.com>
In-Reply-To: <20261203143044.592073-1-adrian.freihofer@siemens.com>
References: <20261203143044.592073-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 14:31:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251897
Content-Type: text/plain; charset="utf-8"

From: Adrian Freihofer <adrian.freihofer@siemens.com>

fdt_add_pubkey adds a public key from <keydir>/<keyname>.crt to a DTB
without signing anything. It is built by cross_tools since U-Boot
2023.04 but was not installed. uboot-sign will use it to add the kernel
FIT verification keys to the U-Boot DTB.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/recipes-bsp/u-boot/u-boot-tools.inc | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-bsp/u-boot/u-boot-tools.inc b/meta/recipes-bsp/u-boot/u-boot-tools.inc
index 738d843591..b94a360784 100644
--- a/meta/recipes-bsp/u-boot/u-boot-tools.inc
+++ b/meta/recipes-bsp/u-boot/u-boot-tools.inc
@@ -56,6 +56,10 @@ do_install () {
 	install -m 0755 tools/fit_check_sign ${D}${bindir}/uboot-fit_check_sign
 	ln -sf uboot-fit_check_sign ${D}${bindir}/fit_check_sign
 
+	# fdt_add_pubkey
+	install -m 0755 tools/fdt_add_pubkey ${D}${bindir}/uboot-fdt_add_pubkey
+	ln -sf uboot-fdt_add_pubkey ${D}${bindir}/fdt_add_pubkey
+
 	# mkeficapsule
 	install -m 0755 tools/mkeficapsule ${D}${bindir}/uboot-mkeficapsule
 	ln -sf uboot-mkeficapsule ${D}${bindir}/mkeficapsule
@@ -63,7 +67,7 @@ do_install () {
 
 ALLOW_EMPTY:${PN} = "1"
 FILES:${PN} = ""
-FILES:${PN}-mkimage = "${bindir}/uboot-mkimage ${bindir}/mkimage ${bindir}/uboot-dumpimage ${bindir}/dumpimage ${bindir}/uboot-fit_check_sign ${bindir}/fit_check_sign"
+FILES:${PN}-mkimage = "${bindir}/uboot-mkimage ${bindir}/mkimage ${bindir}/uboot-dumpimage ${bindir}/dumpimage ${bindir}/uboot-fit_check_sign ${bindir}/fit_check_sign ${bindir}/uboot-fdt_add_pubkey ${bindir}/fdt_add_pubkey"
 FILES:${PN}-mkenvimage = "${bindir}/uboot-mkenvimage ${bindir}/mkenvimage"
 FILES:${PN}-mkeficapsule = "${bindir}/uboot-mkeficapsule ${bindir}/mkeficapsule"
 
-- 
2.56.1

