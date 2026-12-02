Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30618.1796193825990666725
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:43:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=EO9m4x+3;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2736; q=dns/txt;
  s=iport01; t=1796193826; x=1797403426;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RNwtE97mY0RBij0caH28nEWw9qtm1n7jqF5VOgvmvgc=;
  b=EO9m4x+3EM9rH8TudJ14M71un2RfEG8fo2UDklYCigQv8Hzz2HhU+Elr
   fGMI74+XDk8Wg9OYWGSfKx1sjuxPyaXIaCSDhyYxz9P92mCO2quEFE21b
   mN46TN12dxdkNCAmHRZ7YA9MlG5jIBE+x8gDSGRo5GbfBBfJ+ts4+Yv/r
   pUI00Y3H1pBpWpDOOF6/VyBzIYocU222XlFOMAvls9W/DV6bS/+eqtREF
   TvRtYozoDL6wLs9kXu4q0F1fsN12rK8MGXoisXPm2ZXrcqovKZeIMtpVi
   XtKu+1IOSxHFfRcriabOAkCzZs/GtgB64pbrmmsGA21NgTRMDPbaCiPDU
   A==;
X-CSE-ConnectionGUID: 4T8rusZCT4O5do+DIEuFDA==
X-CSE-MsgGUID: fxGRTAVNQUCQKFDL5ImdMA==
X-IPAS-Result: =?us-ascii?q?A0BFAgD2vA9r/9NK/pA+HIJZgld1YENJlk0DniqBfg8BA?=
 =?us-ascii?q?QEPPRQEAQGFBQKOIwImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGTw2QEwIBAzIBGAEtECAxKysZgwIBgnQDEUm3BoIsgQGDKQHdBwELF?=
 =?us-ascii?q?AGBOIVCiCV2hH4nGxuBcoQJdoJhBIFGZYV5BIIigQyBcmSMD4pYSIEeA1ksA?=
 =?us-ascii?q?VUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXQEhgQaBd?=
 =?us-ascii?q?gKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCD?=
 =?us-ascii?q?QxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4EKGA1IESw3FRkEPm4HlEiDF?=
 =?us-ascii?q?wdTPCuBIF0OMguTEpAmgiGBNZ9cCiiDeowllTsaM4QEgVelGJkIglmKBIEul?=
 =?us-ascii?q?lSEa4FoPIFZcBU7gmcJCUEZD5A8hRKBaYFdx2snMgI7AQEHAgcOAwuBaJIAA?=
 =?us-ascii?q?QE?=
IronPort-Data: A9a23:hd2ik6pn4wPzqjq6nK0pzDIfH2xeBmIxZBIvgKrLsJaIsI4StFCzt
 garIBmOPvjfY2ege4wlOoi39RgOvp+ExoM1TQttqXw0HioS8ePIVI+TRqvS04x+DSFioGZPt
 Zh2hgzodZhsJpPkjk7zdOWn9T8sj/zgqoPUUIbsIjp2SRJvVBAvgBdin/9RqoNziLBVOSvV0
 T/Ji5OZYgDNNwJcaDpOtfvZ8Ek35ZwehRtB1rAATaET1LPhvyF94KI3fcmZM3b+S49IKe+2L
 86r5K255G7Q4yA2AdqjlLvhGmVSKlIFFVHT4pb+c/HKbilq/kTe4I5iXBYvQRs/ZwGyojxE4
 I4lWapc5useFvakdOw1C3G0GszlVEFM0OevzXOX6aR/w6BaGpfh660GMa04AWEX0rpLUXtT7
 s4zFGwqMxyExM6X7a+VZsA506zPLOGzVG8eknht13TdSP0hW52GGv2M7t5D1zB2jcdLdRrcT
 5NFNXw1MUiGPEEJYA5OYH49tL/Aan3Xfz5VrFuUtKMf6GnIxws327/oWDbQUoLTGZQNxxfGz
 o7A12rpLSsmHeK58Aeuy1GCqsuSvCb3fatHQdVU8dYv2jV/3Fc7DRQKVVq2vL+1l0S5WskaI
 VYV8ywihaI181CvT9+7VBq9yFaNuhMMc95RFfAm8gaLy7qS7wvxLnIFRT5IctBgrNIsST0n/
 luImc75CztytrGcVXOa8PGTtzzaES8NIGkPYCUJQQcI75zop5s+phbOVcp4Vqmtg9v4HDv9z
 zyHoG45nbp7sCIQ/6y25xXDxjmrvJWMF1Zz7QTMVWXj5QR8DGK4W7GVBZHgxa4oBO6kopOp5
 RDoR+D2ADgyMKyw
IronPort-HdrOrdr: A9a23:dqlOUaEyOuuvTuq/pLqEyseALOsnbusQ8zAXPo5KJiC9Ffbo8P
 xG88576faZslsssTQb6LK90cq7MBfhHOBOgbX5VI3KNGKNhILrFvAG0WKI+VPd8kPFmtK1rZ
 0QEJRWOZnXEUVwi9r87U2TFtYtx8TCzYWT7N2uqUuEiWpRGtldB8ATMHfjLnFL
X-Talos-CUID: 9a23:3bEzpGNa37cdYu5DBBU37lMPKOsZLlqAwHCTD26VFEhFYejA
X-Talos-MUID: =?us-ascii?q?9a23=3AgfZSUQy03YJOj2YORW5qo4S3GRSaqKq+J3oxuKs?=
 =?us-ascii?q?ggvSvDA9eFxPArTG7Z6Zyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61490196"
Received: from aer-l-core-10.cisco.com ([144.254.74.211])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 06:43:43 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-10.cisco.com (Postfix) with ESMTPS id 70171180001D1;
	Wed,  2 Dec 2026 06:43:43 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 24C5DCBF202; Tue,  1 Dec 2026 22:43:42 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][wrynose][PATCH 2/2] acl: restore ptest
Date: Tue,  1 Dec 2026 22:43:31 -0800
Message-Id: <20261202064331.184073-3-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261202064331.184073-1-dkelaiya@cisco.com>
References: <20261202064331.184073-1-dkelaiya@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-10.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 06:44:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251781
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
index f28d8c12122..88dae09fbd1 100644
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
index ef9ee492a08..8a4ed77dedb 100644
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
