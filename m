Received: from aer-iport-3.cisco.com (aer-iport-3.cisco.com [173.38.203.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.992.1796583665711041587
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 11:01:06 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=ETYa0TiR;
 spf=pass (domain: cisco.com, ip: 173.38.203.53, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5230; q=dns/txt;
  s=iport01; t=1796583665; x=1797793265;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ZNz37Y/WAnz7WeWZ7RnmNUrg4dzuMHHN+1Jawez9Jn8=;
  b=ETYa0TiRdj1kItHCXmM826btLeU2sSWmXTq7FnxZnDNa1h4S2yg5UVQp
   um9Qflge8S55NoDrQMQivAJC+1/UnDBNvvA+wa/FNRnDLCxl6GtNKZXiq
   VPgo9vTwbLLTwIDHrkQELUaqHSgRwmDzw8N+iChErxkqlvPnppq4QDCMx
   qeLonb9foHeGRMMDDZCp/hZ2mseJSuCM9elaF2Ov8ZBiBLr6YVO2v2dQG
   zgHKs8PwFYm+fammU5gV9L18IqdO4v5xKxKTv9MzGPXAUaE7MeaIVuN54
   EwfnZH7jYv6ctgTmwutKLyXjzYJGzgkFIE6ranY+N29DZKq6GJhFPnojJ
   g==;
X-CSE-ConnectionGUID: mXpxbf4ESfuiothsXjXp0A==
X-CSE-MsgGUID: K4KbT/HoQ8KNCiDHKxxPPA==
X-IPAS-Result: =?us-ascii?q?A0AEAwB6sBVr/85K/pBaglmCV3VgQ0kEhFWRd4ETnReBf?=
 =?us-ascii?q?g8BAQEPSgcEAQGEP0YCjiQCJjYHDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBA?=
 =?us-ascii?q?QECAQcFgQ4Thk8NkBIBAgEDIw8BGAEtEBwDAQIDAiYCAisjCBmDAgGCdAMRu?=
 =?us-ascii?q?XAbN3qBMoEBgykBgVTbMwELFAGBCi6FQoMgAYUGXRgBhH4nGxuBcoEVgnR2g?=
 =?us-ascii?q?QUBCYFSAgKFOoJqBIIigQyBVB5tjAYCgUiJckiBAhwDWSwBVRMNCgsHBYFoA?=
 =?us-ascii?q?zUSKhVuMh2BIzsXL1gbBgWBHIEegRKBA1uBKyZdASGBBoF2AoJRggACAUZBD?=
 =?us-ascii?q?gdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVhCAINDHI5EDAcJC8FF?=
 =?us-ascii?q?yY8GweBDCcdGxcOAigGFSELgQsaBQdmGA1IESw3FRkEPQFuB5Uagx8BgQ0BK?=
 =?us-ascii?q?5VkGpIjoREKKIN7jCWVOxozqnMLmH2OC5ZUhGuBbgE1gVlwFYJuATMJCkAZD?=
 =?us-ascii?q?44uCwuDYIUTyUgnMgIBAQcyAQEHAgcBDAEDC4FokgABAQ?=
IronPort-Data: A9a23:MDbrDKB7c/GleRVW/33iw5YqxClBgxIJ4kV8jS/XYbTApGghgj0Gm
 GYdW2uPOancNmege49zaNjloxtTvZLcydRqOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX9hWYuWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TExsV2HEs4YaAj9Pt2Bn1O7
 swaGChVR0XW7w626OrTpuhEj8k5ac2uN4QFtzQ4kHfSDO0tRtbIRKCiCd1whWtswJoTQbCBO
 4xDMWQHgBfoO3WjPn8bC586lea5j1H0ciZTrxSeoq9fD237klYsjuCyaYW9ltqiZpl2lHrfh
 mX/r0ffKRA2FP+P2QK92yf57gPItWahMG4IL5W/7vNsjViZy2AfBRFTXlyhrNG9i1WiQJRYM
 0ES9y8koKQ++UDtScPyNyBUu1aNswRZX59bFPc3rVnQjKHV+A2eQGMDS1atdeAbiSP/fhRyv
 nfhoj8jLWUHXGG9IZ5FyoqpkA==
IronPort-HdrOrdr: A9a23:GZSBEqtsg+VMFbOOU8kx7SBG7skDrtV00zEX/kB9WHVpmwKj+P
 xG+85rsyMc6QxhP03I9urgBEDtex7hHNtOkOss1NSZLW3bURWTTL2KhLGKq1aLJ8S9zJ856U
 4KScZD4bPLYWSS9fyKgzWQIpIH3MSN9ryuiKP1yndgShwvVoRbhj0Jczpy1iZNNXJ77V1TLu
 vl2vZ6
X-Talos-CUID: 9a23:GY9XZW2PwKlkYg3KrgZQVbxfH/A9YnfTkFrrLVK5DnppU42XeUfI0fYx
X-Talos-MUID: =?us-ascii?q?9a23=3ASWmO2Q/oqDy7liKq8JzXBvuQf+Q0wK6ST2AKqMU?=
 =?us-ascii?q?lneKFGQxTKyeltB3iFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,82,1794873600"; 
   d="scan'208";a="62560717"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 06 Dec 2026 19:01:02 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id AF49E180003B8;
	Sun,  6 Dec 2026 19:01:01 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 63A90CBF201; Sun,  6 Dec 2026 11:01:00 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][blacksail][PATCH 1/1] expat: add regression test for CVE-2026-117610
Date: Sun,  6 Dec 2026 11:00:57 -0800
Message-Id: <20261206190057.584912-2-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261206190057.584912-1-dkelaiya@cisco.com>
References: <20261206190057.584912-1-dkelaiya@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-05.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 19:01:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252131
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

João's Blacksail backport [1] contains the parser fix but omits the
upstream regression test [2]. Backport that test to Expat 2.8.5 using
the XML_Char helpers available in this release.

The test checks an initial empty, non-final parse of an external
subparser followed by a processing instruction. It verifies that the
handler runs exactly once and receives the expected data.

Apply this commit after João's CVE-2026-117610 fix [1]. All recipe
patches applied without fuzz and the host runtests suite passed.

[1] https://patchwork.yoctoproject.org/project/oe-core/patch/20261118103042.1825679-3-joaomarcos.costa%40bootlin.com/
[2] https://github.com/libexpat/libexpat/commit/cedb704d2cad9d6ef77f8f172104d3e751eccfd2

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
 .../expat/CVE-2026-117610-regression.patch    | 100 ++++++++++++++++++
 meta/recipes-core/expat/expat_2.8.5.bb        |   1 +
 2 files changed, 101 insertions(+)

diff --git a/meta/recipes-core/expat/expat/CVE-2026-117610-regression.patch b/meta/recipes-core/expat/expat/CVE-2026-117610-regression.patch
new file mode 100644
index 0000000000..e9a13f58d0
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-117610-regression.patch
@@ -0,0 +1,100 @@
+From cedb704d2cad9d6ef77f8f172104d3e751eccfd2 Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Mon, 26 Oct 2026 17:17:57 +0100
+Subject: [PATCH] tests: Add a test for a initial non-final empty subparser
+ parse
+
+.. with a handler call
+
+CVE: CVE-2026-117610
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/cedb704d2cad9d6ef77f8f172104d3e751eccfd2]
+
+Backport Changes:
+- Compare handler data with the existing XCS macro and xcstrcmp test
+  helper in Expat 2.8.5. This replaces xcsdup_str allocations,
+  allocation assertions and frees, avoiding the newer xcs helpers.
+- Count processing instruction callbacks and check after parsing that
+  the handler ran exactly once.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ tests/misc_tests.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++
+ 1 file changed, 59 insertions(+)
+
+diff --git a/tests/misc_tests.c b/tests/misc_tests.c
+index 717cc2d..7fd17de 100644
+--- a/tests/misc_tests.c
++++ b/tests/misc_tests.c
+@@ -958,6 +958,64 @@ START_TEST(test_misc_input_2gb) {
+ }
+ END_TEST
+ 
++static void
++comparingPiHandler(void *userData, const XML_Char *target,
++                   const XML_Char *data) {
++  int *const piCalls = (int *)userData;
++
++  assert_true(xcstrcmp(target, XCS("target")) == 0);
++  assert_true(xcstrcmp(data, XCS("data")) == 0);
++  ++(*piCalls);
++}
++
++static int XMLCALL
++piParsingExternalEntityHandler(XML_Parser parent, const XML_Char *context,
++                               const XML_Char *base, const XML_Char *systemId,
++                               const XML_Char *publicId) {
++  UNUSED_P(base);
++  UNUSED_P(systemId);
++  UNUSED_P(publicId);
++
++  const char *const doc = "<?target data?>";
++
++  XML_Parser subParser = XML_ExternalEntityParserCreate(parent, context, NULL);
++  assert_true(subParser != NULL);
++
++  // NOTE: Related test "test_empty_ext_param_entity_in_value" could be of
++  // interest
++  assert_true(_XML_Parse_SINGLE_BYTES(subParser, "", 0, /*isFinal=*/XML_FALSE)
++              == XML_STATUS_OK);
++  assert_true(_XML_Parse_SINGLE_BYTES(subParser, doc, (int)strlen(doc),
++                                      /*isFinal=*/XML_TRUE)
++              == XML_STATUS_OK);
++
++  XML_ParserFree(subParser);
++
++  return XML_STATUS_OK;
++}
++
++START_TEST(test_misc_empty_nonfinal_subparser_parse) {
++  const char *const doc = "<!DOCTYPE root [\n"
++                          "  <!ENTITY ext SYSTEM 'external.dtd'>\n"
++                          "]>\n"
++                          "<root>&ext;</root>\n";
++
++  XML_Parser parser = XML_ParserCreate(NULL);
++  assert_true(parser != NULL);
++
++  int piCalls = 0;
++  XML_SetUserData(parser, &piCalls);
++  XML_SetProcessingInstructionHandler(parser, comparingPiHandler);
++  XML_SetExternalEntityRefHandler(parser, piParsingExternalEntityHandler);
++
++  assert_true(_XML_Parse_SINGLE_BYTES(parser, doc, (int)strlen(doc),
++                                      /*isFinal=*/XML_TRUE));
++  assert_true(piCalls == 1);
++
++  XML_ParserFree(parser);
++}
++END_TEST
++
+ void
+ make_miscellaneous_test_case(Suite *s) {
+   TCase *tc_misc = tcase_create("miscellaneous tests");
+@@ -994,4 +1052,5 @@ make_miscellaneous_test_case(Suite *s) {
+   tcase_add_test(tc_misc, test_misc_unknown_encoding_callbacks_protected);
+   tcase_add_test(tc_misc, test_misc_input_2gb);
+   tcase_add_test(tc_misc, test_misc_low_surrogate_mozilla_bug_2053153);
++  tcase_add_test(tc_misc, test_misc_empty_nonfinal_subparser_parse);
+ }
+-- 
+2.35.6
diff --git a/meta/recipes-core/expat/expat_2.8.5.bb b/meta/recipes-core/expat/expat_2.8.5.bb
index 2ee4a78afc..c76e723c04 100644
--- a/meta/recipes-core/expat/expat_2.8.5.bb
+++ b/meta/recipes-core/expat/expat_2.8.5.bb
@@ -15,6 +15,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/R_${VERSION_TAG}/expat-${PV}.tar.bz2  \
            file://CVE-2026-118370-01.patch \
            file://CVE-2026-118370-02.patch \
            file://CVE-2026-117610.patch \
+           file://CVE-2026-117610-regression.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/libexpat/libexpat/releases/"
-- 
2.35.6
