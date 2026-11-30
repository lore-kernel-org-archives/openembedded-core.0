Received: from aer-iport-7.cisco.com (aer-iport-7.cisco.com [173.38.203.69])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24864.1796006645307069062
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 18:44:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=huHgzlis;
 spf=pass (domain: cisco.com, ip: 173.38.203.69, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5602; q=dns/txt;
  s=iport01; t=1796006645; x=1797216245;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=aG8kBeoyrTG6B12897x7NyUvtYOf7C8/e6s0qRE4IY8=;
  b=huHgzlisVC7xk1X21s8UEpGl8VDvmlB2jo0+0iBbU7p2H/zVc1XCsHiD
   q8O1XFda1/nOPAzaDr35gc1xi/Wa2ykapWCKDov86E6/oKXnilGbH5nHp
   rWlH62WGmLDDDkIBMA2F68NI9gESOfhULzwjaOiOPYvnws0RoDcPTuGWf
   GUPGqYn/Uycc4aj+1cXFhTbe54zHKaug+wm1hxnHy3a24DNKbi2EEOaPM
   JwcfuzIeCg5YnfV81yiQTSKTdZWIa4uf4DQ7/3ptcSHop2YLyjbtumLCD
   51dI7FGkENVYH42dhz1kntGooDjQkWC8gFzV3vG+RAJVQ1pz0GNG2/S7z
   A==;
X-CSE-ConnectionGUID: NW1tZo4YSoGzYoNahiooJA==
X-CSE-MsgGUID: qYgCsDYVR/aDzozGHWedEA==
X-IPAS-Result: =?us-ascii?q?A0BxAgCK4Qxr/9BK/pBaglmCV3VgQ0mUKoIhi2mSQ4F+D?=
 =?us-ascii?q?wEBAQ9EDQQBAYQ/jmsCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4Thk8NkBIBOAEYAVkDAQJPCyMhgwIBgjoDNwMRt3sbN4IsgQGDKQE/A?=
 =?us-ascii?q?kNQ2EwNgloBCxQBgTiFQoMAhSVdGAGEficbG4FygRWDaoEFgRpCAQGIJgSCI?=
 =?us-ascii?q?noSgVQejHMCgUiIV0iBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGB?=
 =?us-ascii?q?YEcgR6BEoEDW4ErJl4hgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaL?=
 =?us-ascii?q?AqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC?=
 =?us-ascii?q?0MYDUgRLDcVGQQ+bgeUEoMcMV0BExcBgX1ApWSgIHEKKIN5jCSPPoV8GjOEB?=
 =?us-ascii?q?JQaklULmH2OCoQKkkiEaoFoPIFHCwdwFYMiCUoZD44uCwuDYIF/zCMmMgIJM?=
 =?us-ascii?q?gEBBwIHDgMLgWiRfgEB?=
IronPort-Data: A9a23:HvnbH629yIp3jxPkHfbD5YZwkn2cJEfYwER7XKvMYLTBsI5bpzMDy
 2ZMD2CEO6mLZDH1fI1+aIrn9kJT7JXWy4BmGwA63Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX5
 rsen+WFYAX7gmcuYzpOg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGKn5vIb8fptdMBk5cx
 Ps+ITAMaRehrrfjqF67YrEEasULJcTxeYdasXZ6wHSBUrAtQIvIROPB4towMDUY35wSW6yDO
 4xGNXw1NESojx5nYj/7DLo+gOehhXDlWzZZs1mS46Ew5gA/ySQvjOK8aYCOI7RmQ+1Mr0mzv
 U73wV6+Cz0IM86w6QWI/l+F07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR6wpuO0okq/QM5Eb
 UsM9ywjqKI/+ECmQp/6RRLQnZKflhcRQZ9UVuY98gzIkvWS6AeCDW9CRTlEADA7iPILqfUR/
 gfht7vU6fZH6dV5lVr1Gm+okA6P
IronPort-HdrOrdr: A9a23:6zVhIazr+/u88UtSy6hxKrPwHL1zdoMgy1knxilNoHtuA66lfq
 +V8sjzuSWYtN9zYgBCpTn/Asi9qBrnnPYfi7X5Vo3MYOCJggeVxflZjbfK8nnHBzD08PJb2O
 NLdqhzD8C1MH1B5PyKhTVR170bsb66GGfCv5a780tQ
X-Talos-CUID: 9a23:x9ihVmDckdWvDYT6Ew9YrVImHZwUSXry3kbXBUa4CGFuapTAHA==
X-Talos-MUID: 9a23:BZhQyQr2BOt/v6+F6oEezyhTO+xzz5WQMgcEvYcBqeakCiF8Fh7I2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="64291231"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 02:44:03 +0000
Received: from sjc-ads-5245.cisco.com (sjc-ads-5245.cisco.com [10.28.23.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id B3C4F18000467
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 02:44:02 +0000 (GMT)
Received: by sjc-ads-5245.cisco.com (Postfix, from userid 1887505)
	id 1C426CC1611; Sun, 29 Nov 2026 18:44:00 -0800 (PST)
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <hthakar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose][PATCH] libical: fix CVE-2026-111269
Date: Sun, 29 Nov 2026 18:44:00 -0800
Message-Id: <20261130024400.3969769-1-hthakar@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5245.cisco.com [10.28.23.9];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.23.9, sjc-ads-5245.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 02:44:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251569
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

This patch applies the upstream fix as referenced in [2],
using the commit shown in [1].

[1] https://github.com/libical/libical/commit/d753885ce2de7c105d6b8c405aa7aee1d98ad8de
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-111269

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
---
 .../libical/libical/CVE-2026-111269.patch     | 107 ++++++++++++++++++
 .../recipes-support/libical/libical_3.0.20.bb |   1 +
 2 files changed, 108 insertions(+)
 create mode 100644 meta/recipes-support/libical/libical/CVE-2026-111269.patch

diff --git a/meta/recipes-support/libical/libical/CVE-2026-111269.patch b/meta/recipes-support/libical/libical/CVE-2026-111269.patch
new file mode 100644
index 00000000000..fbfc0f54453
--- /dev/null
+++ b/meta/recipes-support/libical/libical/CVE-2026-111269.patch
@@ -0,0 +1,107 @@
+From 5300b50982f6dea8dbb744f8783fcc4955ba7168 Mon Sep 17 00:00:00 2001
+From: Alejandro <alepacheco99@gmail.com>
+Date: Thu, 15 Oct 2026 01:13:44 +0700
+Subject: [PATCH] icalvalue.c, icallangbind_p.c - fix reads past the end of a
+ string (#1455)
+
+icalvalue_decode_ical_string(): when the input ended in a backslash,
+the loop appended the terminating NUL as the escaped character, stepped
+onto it with p++, and the loop's own p++ then moved past it, so the next
+*p read beyond the string. Stop at a trailing backslash, as
+icalmemory_strdup_and_dequote() and vcardvalue_strdup_and_dequote_text()
+already do: it escapes nothing and is dropped.
+
+icallangbind_property_eval_string_r(): the newline-removal loop skipped
+a newline with i++ and copied the next character; for a value ending in
+a newline that copied the NUL and the loop's i++ then stepped past it.
+Copy every character that is not a newline instead, which also drops
+consecutive newlines as the comment says.
+
+The regression tests decode a heap copy of "a\" and evaluate a URL
+property ending in a newline, so that a read past the terminator is
+caught by AddressSanitizer.
+
+CVE: CVE-2026-111269
+Upstream-Status: Backport [https://github.com/libical/libical/commit/d753885ce2de7c105d6b8c405aa7aee1d98ad8de]
+
+Backport Changes:
+- Apply the binding loop fix to src/libical/icallangbind.c with the
+  indentation used in 3.0.20.
+- Omit CHANGELOG.md: it describes the 4.0 release and is absent from
+  3.0.20. Both source fixes and regression tests are retained.
+
+Co-authored-by: Allen Winter <winter@kde.org>
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ src/libical/icallangbind.c |  7 +++----
+ src/libical/icalvalue.c    |  4 ++++
+ src/test/regression.c      | 15 +++++++++++++++
+ 3 files changed, 22 insertions(+), 4 deletions(-)
+
+diff --git a/src/libical/icallangbind.c b/src/libical/icallangbind.c
+index 859d6c8..71c24f9 100644
+--- a/src/libical/icallangbind.c
++++ b/src/libical/icallangbind.c
+@@ -206,11 +206,10 @@ char *icallangbind_property_eval_string_r(icalproperty *prop, const char *sep)
+                 }
+                 /* Remove any newlines */
+ 
+-                for (j = copy, i = str; *i != 0; j++, i++) {
+-                    if (*i == '\n') {
+-                        i++;
++                for (j = copy, i = str; *i != 0; i++) {
++                    if (*i != '\n') {
++                        *j++ = *i;
+                     }
+-                    *j = *i;
+                 }
+ 
+                 *j = 0;
+diff --git a/src/libical/icalvalue.c b/src/libical/icalvalue.c
+index 99c7498..236090f 100644
+--- a/src/libical/icalvalue.c
++++ b/src/libical/icalvalue.c
+@@ -1554,6 +1554,10 @@ int icalvalue_decode_ical_string(const char *szText, char *szDecText, int nMaxBu
+ 
+     for (p = szText; *p != 0; p++) {
+         if (*p == '\\') {
++            if (*(p + 1) == 0) {
++                /* a trailing escape character escapes nothing; stop before the terminator */
++                break;
++            }
+             icalmemory_append_char(&str, &str_p, &buf_sz, *(p + 1));
+             p++;
+         } else {
+diff --git a/src/test/regression.c b/src/test/regression.c
+index 1db4922..dca256b 100644
+--- a/src/test/regression.c
++++ b/src/test/regression.c
+@@ -3814,6 +3814,12 @@ void test_langbind(void)
+            " mary@foo.org\r\n");
+ 
+     icalcomponent_free(c);
++
++    /* newlines are dropped from the value, including a trailing one */
++    p = icalproperty_new_url("http://a\n\nb\n");
++    ok("eval_string drops newlines",
++       strstr(icallangbind_property_eval_string(p, ":"), ", 'value':'http://ab'") != NULL);
++    icalproperty_free(p);
+ }
+ 
+ void test_property_parse(void)
+@@ -4621,6 +4627,15 @@ void test_icalvalue_decode_ical_string(void)
+     ok("Buffer not changed", (strcmp(buff, defvalue) == 0));
+     ok("Decodes into large-enough buffer", (icalvalue_decode_ical_string(value, buff, 3) != 0));
+     ok("Properly decoded", (strcmp(buff, "a\\") == 0));
++
++    /* Ending escape character at the very end of an allocation must not read past it */
++    {
++        char *heap = strdup("a\\");
++
++        ok("Decodes string ending in escape character", (icalvalue_decode_ical_string(heap, buff, (int)sizeof(buff)) != 0));
++        ok("Ending escape character ignored", (strcmp(buff, "a") == 0));
++        free(heap);
++    }
+ }
+ 
+ void test_icalcomponent_normalize(void)
diff --git a/meta/recipes-support/libical/libical_3.0.20.bb b/meta/recipes-support/libical/libical_3.0.20.bb
index 7f85522e91c..b63463b5a5f 100644
--- a/meta/recipes-support/libical/libical_3.0.20.bb
+++ b/meta/recipes-support/libical/libical_3.0.20.bb
@@ -15,6 +15,7 @@ SECTION = "libs"
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/${BP}.tar.gz \
            file://0001-cmake-Do-not-export-CC-into-gir-compiler.patch \
            file://flags.patch \
+           file://CVE-2026-111269.patch \
           "
 SRC_URI[sha256sum] = "e73de92f5a6ce84c1b00306446b290a2b08cdf0a80988eca0a2c9d5c3510b4c2"
 
-- 
2.35.6

