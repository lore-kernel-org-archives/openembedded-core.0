Received: from naesa03.arrow.com (naesa03.arrow.com [216.150.161.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47703.1797849839654758424
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:43:59 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@einfochips.com header.s=NAESA-Selector1 header.b=IXtBXYCJ;
 spf=pass (domain: einfochips.com, ip: 216.150.161.23, mailfrom: parth.kansara@einfochips.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=4563; q=dns/txt;
  s=NAESA-Selector1; t=1797849839; x=1829385839;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=sdjsoP9RVKxgaF0MQWNRRyIyu8+0o4gW1DZVPjlb/fI=;
  b=IXtBXYCJe/cRFRrx96Cxn7aLCLxL6pNm2c2zNzJ1/eteMnbWgzktg9p5
   8Z/wi21OQAgDaeM3eckjZNG+FChovb8Ox5ORsUzwGIm5PHVFHZBdlDnEc
   P+bTdm2JuTetCXYOH/0oxacwozP27BZ6ozFrBU8ko5qQFYQegxrkV/0Yv
   S6GyhlKbGP9Md8x1NXzz4RPraq7dCWm9OOmN6UmlNkW0YQlw7Ekzw8tmR
   Ro/QxuqOlBHFOVOfC44ocSr1zNcdimhXF2yEwDU2iOX18ApT61bVd600s
   DvTG4v1KRKxcWxb3CJGqI/Q1vul7izh+usAUhu3rEGj7atWQOAdJHuMmU
   Q==;
X-CSE-ConnectionGUID: SEAJW/R3S9OWGnkuHLhkOw==
X-CSE-MsgGUID: LmqTvGtvRdOJGAtw7DgvVA==
X-IronPort-AV: E=Sophos;i="6.29,118,1794898800"; 
   d="scan'208";a="131021515"
Received: from unknown (HELO AHMCPU2478.ap.corp.arrow.com) ([10.126.18.101])
  by naesa03out.arrow.com with ESMTP; 21 Dec 2026 03:43:58 -0700
From: Parth Kansara <parth.kansara@einfochips.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH] epiphany: Fix for CVE-2026-18487
Date: Mon, 21 Dec 2026 16:13:56 +0530
Message-ID: <20261221104357.1356881-1-parth.kansara@einfochips.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:44:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253455
Content-Type: text/plain; charset="utf-8"

Pick the patch from [1], also referenced in the NVD report [2].

[1] https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-18487

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
 meta/recipes-gnome/epiphany/epiphany_50.6.bb  |  1 +
 .../epiphany/files/CVE-2026-18487.patch       | 88 +++++++++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-18487.patch

diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
index 67fa7aca1a..bdbc28b235 100644
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
@@ -34,6 +34,7 @@ SRC_URI += "\
            file://CVE-2026-115683_p2.patch \
            file://CVE-2026-118598.patch \
            file://CVE-2026-118599.patch \
+           file://CVE-2026-18487.patch \
            "
 SRC_URI[archive.sha256sum] = "458222a8694cfc914e7a2d6de9879067001a8d65e00a907d96112059c67ad446"
 
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-18487.patch b/meta/recipes-gnome/epiphany/files/CVE-2026-18487.patch
new file mode 100644
index 0000000000..1e546973d2
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-18487.patch
@@ -0,0 +1,88 @@
+From ec0b0069efcc7084e2bacff86d0d4acf5e39e117 Mon Sep 17 00:00:00 2001
+From: Michael Catanzaro <mcatanzaro@gnome.org>
+Date: Wed, 8 Jul 2026 16:27:11 -0500
+Subject: [PATCH] Fix address bar spoofing when userinfo contains : character
+
+Our algorithm for finding the host component of the URL without using a
+URL parser is easily defeated by a colon in the userinfo section.
+Tighten this up.
+
+It's a real shame that we cannot use a normal URL parser here. But the
+goal is to return a pointer into the original string, without mutating
+it, so that's not an option.
+
+Fixes #2897
+
+CVE: CVE-2026-18487
+Upstream-Status: Backport [https://github.com/GNOME/epiphany/commit/6c7b62ac0715666268866460d757b97c9e51cfb3]
+
+Part-of: <https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2120>
+(cherry picked from commit 6c7b62ac0715666268866460d757b97c9e51cfb3)
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ lib/ephy-uri-helpers.c        |  7 ++++---
+ tests/ephy-uri-helpers-test.c | 16 +++++++++++++++-
+ 2 files changed, 19 insertions(+), 4 deletions(-)
+
+diff --git a/lib/ephy-uri-helpers.c b/lib/ephy-uri-helpers.c
+index aa11edb43..a67005741 100644
+--- a/lib/ephy-uri-helpers.c
++++ b/lib/ephy-uri-helpers.c
+@@ -96,11 +96,12 @@ ephy_uri_get_base_domain (const char *hostname)
+ static const char *
+ get_first_colon_after_host (const char *authority_start)
+ {
+-  const char *search_start = authority_start;
++  const char *userinfo_end = strchr (authority_start, '@');
++  const char *search_start = userinfo_end ? userinfo_end + 1 : authority_start;
+ 
+   /* Skip colons in IPv6 addresses */
+-  if (authority_start[0] == '[') {
+-    const char *bracket_close = strchr (authority_start, ']');
++  if (search_start[0] == '[') {
++    const char *bracket_close = strchr (search_start, ']');
+     if (bracket_close)
+       search_start = bracket_close;
+   }
+diff --git a/tests/ephy-uri-helpers-test.c b/tests/ephy-uri-helpers-test.c
+index daf5b7180..b800419db 100644
+--- a/tests/ephy-uri-helpers-test.c
++++ b/tests/ephy-uri-helpers-test.c
+@@ -30,12 +30,25 @@ test_ephy_uri_decode (void)
+ 
+   result = ephy_uri_decode ("https://ja.wikipedia.org/wiki/%E3%83%A1%E3%82%A4%E3%83%B3%E3%83%9A%E3%83%BC%E3%82%B8");
+   g_assert_cmpstr (result, ==, "https://ja.wikipedia.org/wiki/メインページ");
+-
+   g_clear_pointer (&result, g_free);
++
+   result = ephy_uri_decode ("https://xn--9dbaqfu.xn--4dbrk0ce/");
+   g_assert_cmpstr (result, ==, "https://כולנו.ישראל/");
+ }
+ 
++static void
++test_ephy_uri_get_decoded_host (void)
++{
++  g_autofree char *result = NULL;
++
++  result = ephy_uri_get_decoded_host ("https://example.com:80@www.gnome.org/");
++  g_assert_cmpstr (result, ==, "www.gnome.org");
++  g_clear_pointer (&result, g_free);
++
++  result = ephy_uri_get_decoded_host ("https://[::1]:8080/");
++  g_assert_cmpstr (result, ==, "[::1]");
++}
++
+ int
+ main (int   argc,
+       char *argv[])
+@@ -45,6 +58,7 @@ main (int   argc,
+   g_test_init (&argc, &argv, NULL);
+ 
+   g_test_add_func ("/lib/ephy-uri-helpers/decode", test_ephy_uri_decode);
++  g_test_add_func ("/lib/ephy-uri-helpers/get-decoded-host", test_ephy_uri_get_decoded_host);
+ 
+   ret = g_test_run ();
+ 
+-- 
+2.43.0
+
-- 
2.43.0

