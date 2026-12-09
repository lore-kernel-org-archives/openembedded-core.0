Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8325.1796855580970260745
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=VOzlO/Dg;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so7433935e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855579; x=1797460379; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bHSF1WDWOi2UtSGZSKr5ywVU4bkhR4AduiHEwQPYP5c=;
        b=VOzlO/Dgv8lPpYeWE3xrMQh6exuYU44j+bX1zta6t7y3CrqGauuw7STNeIEomc9+h4
         wl2T1gu7PvOnJ06woyniKWH4yyhPZNDfFkGhEKTlEK7apGnz2R8XTfcwQBq5hcJ0y1+Q
         fGlvD0ave/HSc+DXNZcszZ4fi7ebLjOBhdGURaVhRvmRCrJlDbzeJ75t8mYBA24ioPxI
         gHABQSq8iJNLRqkmW35C6gthUbAgzidKgHC9zt/PpwmB1JAEe9sfVDkJCzPUE8f7xZo8
         tCy4VckS5dFORpDRM8ZeCzsFaD20rENNqmjXEK9MU3XxGatCXQYqfcdRNMbLke/6oBKg
         eeww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855579; x=1797460379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bHSF1WDWOi2UtSGZSKr5ywVU4bkhR4AduiHEwQPYP5c=;
        b=h/jL9FAeZZbCvATNhFCNTlv6kOVagLx6Xns09VN4mIcCAIhhwABBV3QROYYMOOAu6m
         wkMrn8SSPUPJFqv70NRkcDoz29Lz+/XO/SDB0fcV9FGu0o52ABaZzRLEpN8OfQj+RATR
         Gs6Y/u7tGbuoDus6Yf69JaghMnA8L9bnJ4ECfYQX/A84qY3WZzXMHrn4+YKJ0lpZQ3Od
         bU18s3RVCsflzQJMNP0gGh9YWxcvILsgZM1cjerltgBcpQ4ZoTt6fKRbxm51lY3XnLXh
         hTT9bAqAX2rbSBGOul1yX/52OWvGRsU5ysJnSTn+NiyCjJ9CVDwHQ8dmpxn6ZYblopQI
         MLMw==
X-Gm-Message-State: APuU4Z96WIakUoOXWrvh7RDGeAnjG2wdeXb6uDjxJynjDQd7q6G1eSI/
	yWF8RM7M4MdtrAuyClKlX7TJVPMzPbISm0DaI6apdfUBD4FK9JrVveHg49JBJzOSWcalLOZwmZQ
	tdCgGPpk=
X-Gm-Gg: AZFdTZcSpIFJ4It/+5P7UxN8Rplb0ttwpvjFvYzxI1WY3Bx3MjDwT8pYbQ8/UEWf0yS
	7yP+SVnSsBe/smALKmYDIeGfnFqGGu5QvR5V5fhd0w00HwowvqmUTuhR7pPD0Txmn1poPQSuA2E
	RRyrZqwGGNGUIju0n/AF69LDF8PxCdeT9Q+3DNsQWng7+ar2FjIuXwBBK7KgAolTH9nU4azcZ72
	OGQGsZNewKj64X9mFgaTvpE56C01WNk2JuxHJAaL8gy8rxyipO2u8LQiRmm5QI5qYKMnnWQuVZy
	wkgQkZ+m7UJsUY12QfpMvXOa+aIuXtLuAUShwru1X3TyMFpogz/gEvicZgp/DHFX+b18T4gAxyC
	qYr0VszsvTW3mIS1+xPnu8aNwLbCMSmhjtzZjeK4y/rORWch8QJTc88G9FoLrENVTQn3Woo26jS
	51p1P/vQ6mU3cXeR169hckiTK5ZZqWQSel1NOQELlWR1nYcKeptbXAvYnGCxfiTioHTpckGU9ZA
	XEwMSKdZx+FxwF8Rx9nbOTffkSxLPpwtoEfcwX43GCi3xTRFhM9B/3PLWhlt20muWEdqoRctJVx
	YV8V7gedEMBRlrLduMGUfj8teKmzbaXvJH64S0AVWioUbsg96RWx6F3DXS8y2xmkcl84i8zQkQ9
	rGZJAsvHsZ0ua7hkzTGvV/V9gvVVu
X-Received: by 2002:a05:600c:8b6b:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0ecc4d49mr81069315e9.3.1796855579429;
        Wed, 09 Dec 2026 14:32:59 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.59
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:59 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 40/76] expat: fix CVE-2026-124317
Date: Wed,  9 Dec 2026 23:31:41 +0100
Message-ID: <f73f58921816f93813b7cde8538d780fff0d98db.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252445
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Backport the unknown-encoding decoder fix [1] identified by [2] to
Expat 2.8.5. Applications registering multibyte unknown encodings can
pass truncated input to the conversion callback, causing an
out-of-bounds read.

Include the upstream regression test [3], adapted to the existing
XML_GetBuffer and xcstrcmp interfaces. Its custom encoding handler
asserts that conversion callbacks receive a complete sequence.

Refreshed for Blacksail 5b458838c126051c884c8cb5225c7265d1483ea6.
Source patches apply without fuzz. Builds and runtime tests were
not rerun.

[1] https://github.com/libexpat/libexpat/commit/3d77567612994172f9d09b46f31bb604e16fb08d
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-124317
[3] https://github.com/libexpat/libexpat/commit/05075975dc246f5f6c0757d532f22f518850e7af

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../expat/expat/CVE-2026-124317_p1.patch      |  56 +++++++++
 .../expat/expat/CVE-2026-124317_p2.patch      | 108 ++++++++++++++++++
 meta/recipes-core/expat/expat_2.8.5.bb        |   2 +
 3 files changed, 166 insertions(+)
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-124317_p1.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-124317_p2.patch

diff --git a/meta/recipes-core/expat/expat/CVE-2026-124317_p1.patch b/meta/recipes-core/expat/expat/CVE-2026-124317_p1.patch
new file mode 100644
index 00000000000..d37356d3090
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-124317_p1.patch
@@ -0,0 +1,56 @@
+From 3d77567612994172f9d09b46f31bb604e16fb08d Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Fri, 6 Nov 2026 18:35:50 +0100
+Subject: [PATCH] lib: Reject overread in `unknown_toUtf8` and
+ `unknown_toUtf16`
+
+CVE: CVE-2026-124317
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/3d77567612994172f9d09b46f31bb604e16fb08d]
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/xmltok.c | 16 ++++++++++++----
+ 1 file changed, 12 insertions(+), 4 deletions(-)
+
+diff --git a/lib/xmltok.c b/lib/xmltok.c
+index a3bf5e0e95b0..72758d734a44 100644
+--- a/lib/xmltok.c
++++ b/lib/xmltok.c
+@@ -1447,13 +1447,17 @@ unknown_toUtf8(const ENCODING *enc, const char **fromP, const char *fromLim,
+     utf8 = uenc->utf8[(unsigned char)**fromP];
+     n = *utf8++;
+     if (n == 0) {
++      const size_t readLen
++          = (AS_NORMAL_ENCODING(enc)->type[(unsigned char)**fromP]
++             - (BT_LEAD2 - 2));
++      if (readLen > (size_t)(fromLim - *fromP))
++        return XML_CONVERT_INPUT_INCOMPLETE;
+       int c = uenc->convert(uenc->userData, *fromP);
+       n = XmlUtf8Encode(c, buf);
+       if (n > toLim - *toP)
+         return XML_CONVERT_OUTPUT_EXHAUSTED;
+       utf8 = buf;
+-      *fromP += (AS_NORMAL_ENCODING(enc)->type[(unsigned char)**fromP]
+-                 - (BT_LEAD2 - 2));
++      *fromP += readLen;
+     } else {
+       if (n > toLim - *toP)
+         return XML_CONVERT_OUTPUT_EXHAUSTED;
+@@ -1471,9 +1475,13 @@ unknown_toUtf16(const ENCODING *enc, const char **fromP, const char *fromLim,
+   while (*fromP < fromLim && *toP < toLim) {
+     unsigned short c = uenc->utf16[(unsigned char)**fromP];
+     if (c == 0) {
++      const size_t readLen
++          = (AS_NORMAL_ENCODING(enc)->type[(unsigned char)**fromP]
++             - (BT_LEAD2 - 2));
++      if (readLen > (size_t)(fromLim - *fromP))
++        return XML_CONVERT_INPUT_INCOMPLETE;
+       c = (unsigned short)uenc->convert(uenc->userData, *fromP);
+-      *fromP += (AS_NORMAL_ENCODING(enc)->type[(unsigned char)**fromP]
+-                 - (BT_LEAD2 - 2));
++      *fromP += readLen;
+     } else
+       (*fromP)++;
+     *(*toP)++ = c;
+-- 
+2.35.6
diff --git a/meta/recipes-core/expat/expat/CVE-2026-124317_p2.patch b/meta/recipes-core/expat/expat/CVE-2026-124317_p2.patch
new file mode 100644
index 00000000000..3d592808d6b
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-124317_p2.patch
@@ -0,0 +1,108 @@
+From 05075975dc246f5f6c0757d532f22f518850e7af Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Fri, 6 Nov 2026 18:22:39 +0100
+Subject: [PATCH] tests: Cover overread in `unknown_toUtf8`
+
+CVE: CVE-2026-124317
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/05075975dc246f5f6c0757d532f22f518850e7af]
+
+Backport Changes:
+- Use XML_GetBuffer instead of XML_GetBuffer64. Expat 2.8.5 lacks the
+  64-bit API; the fixed test document fits in int, so cast its length
+  for the existing XML_GetBuffer interface.
+- Use the existing xcstrcmp test helper from common.h for the
+  XML_Char encoding-name comparison.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ tests/misc_tests.c | 68 ++++++++++++++++++++++++++++++++++++++++++++++
+ 1 file changed, 68 insertions(+)
+
+diff --git a/tests/misc_tests.c b/tests/misc_tests.c
+index 717cc2dd31aa..814fb84aa6d8 100644
+--- a/tests/misc_tests.c
++++ b/tests/misc_tests.c
+@@ -894,6 +894,73 @@ START_TEST(test_misc_unknown_encoding_callbacks_protected) {
+ }
+ END_TEST
+ 
++struct DecoderInfo {
++  size_t docLen;
++  const char *buffer;
++};
++
++static int
++decodeUnknownEncoding(void *data, const char *s) {
++  struct DecoderInfo *const info = data;
++  assert_true(info != NULL);
++
++  // Determine the sequence length in accordence with encoding map
++  const unsigned char lead = (unsigned char)s[0];
++  const int length = (lead == 0xC3) ? 2 : ((lead == 0xA9) ? 4 : 1);
++
++  const size_t offset = s - info->buffer;
++  assert_true(offset + length <= info->docLen); // or we would overread
++
++  if (lead == 0xC3 && (unsigned char)s[1] == 0xA9)
++    return 0x49;
++
++  return -1;
++}
++
++static int
++unknown_encoding_handler(void *data, const XML_Char *name, XML_Encoding *info) {
++  XML_Char *const expectedEncodingName = xcsdup_str("x-q5");
++  assert_true(expectedEncodingName != NULL);
++  assert_true(xcstrcmp(name, expectedEncodingName) == 0);
++  free(expectedEncodingName);
++
++  for (int i = 0; i < 256; i++)
++    info->map[i] = (i < 128) ? i : -1;
++
++  info->map[0xC3] = -2;
++  info->map[0xA9] = -4;
++
++  info->convert = decodeUnknownEncoding;
++  info->data = data;
++  info->release = NULL;
++
++  return XML_STATUS_OK;
++}
++
++START_TEST(test_misc_unknown_encoding_no_source_overread) {
++  const char *const doc = "<?xml \xC3\xA9?>";
++  const size_t docLen = strlen(doc);
++
++  XML_Char *const encodingName = xcsdup_str("x-q5");
++  assert_true(encodingName != NULL);
++
++  XML_Parser parser = XML_ParserCreate(encodingName);
++
++  char *const buffer = XML_GetBuffer(parser, (int)docLen);
++  assert_true(buffer != NULL);
++  memcpy(buffer, doc, docLen);
++
++  struct DecoderInfo info = {docLen, buffer};
++  XML_SetUnknownEncodingHandler(parser, unknown_encoding_handler, &info);
++
++  assert_true(XML_ParseBuffer(parser, docLen, /*isFinal=*/XML_TRUE)
++              == XML_STATUS_ERROR);
++
++  XML_ParserFree(parser);
++  free(encodingName);
++}
++END_TEST
++
+ // General attack payload idea by Jason Kratzer of Mozilla
+ START_TEST(test_misc_low_surrogate_mozilla_bug_2053153) {
+   const char doc_before[] = "<\0!\0D\0O\0C\0T\0Y\0P\0E\0 \0d\0 \0[\0\n\0"
+@@ -992,6 +1059,7 @@ make_miscellaneous_test_case(Suite *s) {
+   tcase_add_test(tc_misc, test_misc_calls_forbidden_from_handlers);
+   tcase_add_test(tc_misc, test_misc_resume_parser_forbidden_from_handler);
+   tcase_add_test(tc_misc, test_misc_unknown_encoding_callbacks_protected);
++  tcase_add_test(tc_misc, test_misc_unknown_encoding_no_source_overread);
+   tcase_add_test(tc_misc, test_misc_input_2gb);
+   tcase_add_test(tc_misc, test_misc_low_surrogate_mozilla_bug_2053153);
+ }
+-- 
+2.35.6
diff --git a/meta/recipes-core/expat/expat_2.8.5.bb b/meta/recipes-core/expat/expat_2.8.5.bb
index 37463f20e12..07ef150e946 100644
--- a/meta/recipes-core/expat/expat_2.8.5.bb
+++ b/meta/recipes-core/expat/expat_2.8.5.bb
@@ -26,6 +26,8 @@ SRC_URI = "${GITHUB_BASE_URI}/download/R_${VERSION_TAG}/expat-${PV}.tar.bz2  \
            file://CVE-2026-115506_p1.patch \
            file://CVE-2026-115506_p2.patch \
            file://CVE-2026-115506_p3.patch \
+           file://CVE-2026-124317_p1.patch \
+           file://CVE-2026-124317_p2.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/libexpat/libexpat/releases/"
