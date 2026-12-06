Received: from aer-iport-2.cisco.com (aer-iport-2.cisco.com [173.38.203.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.176.1796580981324405413
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:16:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=Acz6qkrx;
 spf=pass (domain: cisco.com, ip: 173.38.203.52, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2732; q=dns/txt;
  s=iport01; t=1796580981; x=1797790581;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=LUNKZW2YiavyHO76App5C6ly6KRHVD0RQpTV6bY7D/c=;
  b=Acz6qkrx5bikdKS68FmKmnKmTZcFVVFKdQFrobcfPZejBFS4DM82eBAt
   hh2UiFFK5CEtvmV53gadsLADTXSE4LUGI6JVBuPh2AzwC/vzGMVucYNI0
   pRUzMam2z1bPR+aX2nOfkTBnFfVb3aXpWA78cVCu6JBWab1r9CfuU44Fc
   HfvtMLq7fQ4viwV165uSisvFjZhlv+s2/iUEm/CYQXqOxaeKZ1tgFadNe
   N6uSeV8/X+eCuYu3saakXhe9DsjgeLTsimKcW3G73y5SD37lO+OIdhUYt
   UOhx2/Q5Oi5ILaF0X+ewUzarae1xCaKaHsVNVdA/PPOqFI+jlCtjbubnD
   w==;
X-CSE-ConnectionGUID: f01R2COAQpSRp6gb0/u43Q==
X-CSE-MsgGUID: kZPzTSOjSPOPYPUPVFTdQA==
X-IPAS-Result: =?us-ascii?q?A0BDAgBkpBVr/9JK/pA+HIJZgld1YENJk1wBgnCeLYF+D?=
 =?us-ascii?q?wEBAQ89FAQBAYUFjiYCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4Thk8NkBU2ARgBLTBcRIMCAYJ0AxFJuXiCLIEBgykB3QcBCxQBgTiFQ?=
 =?us-ascii?q?ognhXQnGxuBcoQJdoJhBIFGZYV5BIIigQyBcmSMD4s8SIEeA1ksAVUTDQoLB?=
 =?us-ascii?q?wWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXQEhgQaBdgKCUYIAA?=
 =?us-ascii?q?gFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwH?=
 =?us-ascii?q?CQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELGgUHZhgNSBEsNxUZBD5uB5UagxgHU?=
 =?us-ascii?q?zwrgSBdDjILkxKQJoIhgTWfXAoog3uMJZU7GjOEBIFXpRiZCIJZigSBLpZUh?=
 =?us-ascii?q?GuBaDyBWXAVO4JnCQlBGQ+QPIUSgWmBXccoJzICOwIHAgcOAwuTaAEB?=
IronPort-Data: A9a23:8AOXLqy8cdv2fb00Ts56t+cexyrEfRIJ4+MujC+fZmUNrF6WrkVUz
 WZNWz2DO/bZa2CmeI0jO4iy/UlVsMDUy9M3QVNq/1hgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4KaT/H3Ygf/hWcuajxMscpvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJE9uZLdC0cFeOHl1z
 +RGJzpVKQ3f3NvjldpXSsE07igiBMDmJsYb/3pn1zycVadgSpHYSKKM7thdtNsyrpkSQbCEO
 pZfNmYpNk2YC/FMEg9/5JYWkOSlgnD+YjRwo1OOrq1x6G/WpOB0+OaxYYKMIYbRLSlTtkWqn
 nD6xEP7OSk9DO2n9AK73E6gv8aayEsXX6pXTtVU7MVChVSPxm0eFVsaSFG8oOL8gFS/UtRTA
 0YT/TYqrK50/0uuJvH0WxCoiHqFuAMAQd1WEv185Azl4rDV6AaQHGRCViNbZN0rnMs3QyE62
 FiUmd/gGT1otvuSU3313rCMoDW/PCIYIWMPaWoPShEIy93iu50oyBXXQ9BuFaS4gtH4FXf32
 T/ikcQlr7wel4sPkq68512C22PqrZnSRQlz7QLSNo640j5EiEeeT9TAwTDmATxode51knHpU
 KA4pvWj
IronPort-HdrOrdr: A9a23:GcsiiKhHHQ85ZaoRG7+S6QbBn3BQXuwji2hC6mlwRA09TyVXra
 +TdZMgpHrJYVkqOU3I9ersBEDiewK/yXcK2+ks1N6ZNWGM0ldAR7sN0WKN+VHd8lXFh41g/J
 YlVbRiA9vtClU/p8P77A6kV+sE+rC8gcSVbSO09QYKcemsAJsQiDtENg==
X-Talos-CUID: 9a23:RiVWIG3HwRsR+YimSnJnGrxfFJh8SCf2617pO3SCEThmQuXSVAPLwfYx
X-Talos-MUID: =?us-ascii?q?9a23=3AMoyGQwz3ogalp7GDIyZocziO7M2aqKecMFIxqrI?=
 =?us-ascii?q?EgPGjDR1IBg+jogi7e6Zyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,82,1794873600"; 
   d="scan'208";a="64901323"
Received: from aer-l-core-09.cisco.com ([144.254.74.210])
  by aer-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 06 Dec 2026 18:16:17 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-09.cisco.com (Postfix) with ESMTPS id 53D8A1800010B;
	Sun,  6 Dec 2026 18:16:17 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id ED036CC1611; Sun,  6 Dec 2026 10:16:15 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][blacksail][PATCH] acl: restore ptest
Date: Sun,  6 Dec 2026 10:16:13 -0800
Message-Id: <20261206181613.3316218-1-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-09.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 18:16:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252126
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

There was a regression in 2.4.0 version update where no tests were run anymore
and that wasn't detected, as acl test harness (./run) returns a success code
when passed in a bogus testcase name, and run-ptest then prints PASS: for it.

Upstream has renamed tests from .test to .run, adjust accordingly.

Obtain a list of tests from final Makefile, as getting them from automake
originals also silently returns nothing.

Add misc.run to the list of problematic tests as it now fails
similarly to the other excluded tests.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit ac4adf69751680b1f1d33c61631c76e2cc446e42)
Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
 meta/recipes-support/attr/acl/run-ptest | 2 +-
 meta/recipes-support/attr/acl_2.4.0.bb  | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta/recipes-support/attr/acl/run-ptest b/meta/recipes-support/attr/acl/run-ptest
index f28d8c1212..88dae09fbd 100644
--- a/meta/recipes-support/attr/acl/run-ptest
+++ b/meta/recipes-support/attr/acl/run-ptest
@@ -4,7 +4,7 @@ failed=0
 all=0
 
 
-for f in *.test; do
+for f in *.run; do
     LD_PRELOAD=$(pwd)/libtestlookup.so ./run $f
     case "$?" in
         0)
diff --git a/meta/recipes-support/attr/acl_2.4.0.bb b/meta/recipes-support/attr/acl_2.4.0.bb
index d470989acc..a257542185 100644
--- a/meta/recipes-support/attr/acl_2.4.0.bb
+++ b/meta/recipes-support/attr/acl_2.4.0.bb
@@ -37,16 +37,16 @@ do_install_ptest() {
         install -m644 ${S}/test/*.acl ${D}${PTEST_PATH}/
 
         # Install the tests
-        for t in $(makefile-getvar ${S}/test/Makemodule.am TESTS); do
+        for t in $(makefile-getvar ${B}/Makefile TESTS); do
                 install -m644 ${S}/$t ${D}${PTEST_PATH}/
         done
         # Remove the tests that are expected to fail (they need a NFS server configured)
-        for t in $(makefile-getvar ${S}/test/Makemodule.am XFAIL_TESTS); do
+        for t in $(makefile-getvar ${B}/Makefile XFAIL_TESTS); do
                 rm ${D}${PTEST_PATH}/$(basename $t)
         done
         # These tests need a very specific user/group setup
         # (https://savannah.nongnu.org/bugs/index.php?66927)
-        rm -f ${D}${PTEST_PATH}/getfacl.test ${D}${PTEST_PATH}/permissions.test ${D}${PTEST_PATH}/restore.test ${D}${PTEST_PATH}/setfacl.test
+        rm -f ${D}${PTEST_PATH}/getfacl.run ${D}${PTEST_PATH}/misc.run ${D}${PTEST_PATH}/permissions.run ${D}${PTEST_PATH}/restore.run ${D}${PTEST_PATH}/setfacl.run
 
         ${B}/libtool --mode=install install ${B}/libtestlookup.la ${D}${PTEST_PATH}/
         rm -f ${D}${PTEST_PATH}/*.la
-- 
2.35.6
