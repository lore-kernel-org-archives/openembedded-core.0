Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1522.1797377998082010598
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=gPZMXrqZ;
 spf=pass (domain: smile.fr, ip: 209.85.221.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1044150f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377997; x=1797982797; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QeXwtnS9+3aOoAQexwwDBK+IDHC/faVP54fOzS44MeU=;
        b=gPZMXrqZJQaRzxDsAYqC8TqKTQq95GFeFC/zsmHshEXh8mCyDrlN+iopUlC5rHy8wz
         /Z3hDI90YMx3ORVJ1oKlksY0W53f9dAzc17BqB34DgFlxtm8N/gmq655ak7LdfUyVEz2
         /SQVuX7rYMqzSvMFKtBWuhFB5rOcr1zShTgTONslxReWrMqIIa4VqG+zHdMiujVIvise
         f6M1IJ8BvHNLzQ1YmJQpah8o09kUAgIiVYPxeQr9TkUV9ta+qc9jVKW3+30yOYHN6C42
         TdLd94WUk404zeZ7sSuMPprRjvvDl6m5957AqAaFiCVj+ig/Prv38wTXOsbK5y9JMRJJ
         /FLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377997; x=1797982797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QeXwtnS9+3aOoAQexwwDBK+IDHC/faVP54fOzS44MeU=;
        b=bQpljYkKHR6ZKX+l5+m5XuJp0E5oysbcwFp8sFJBdt4xriC71ODsreBrNX5rUEM++0
         WYCMvcWRghF9e+5TxgwYTmLiPuNPo2TdqjzF5Z6Wbw+rCWajJzp6BJ/bhztts3G6wDOv
         5Wn+WxtpvbgAPNYfud5NQmgufyrm5YOxpOWuu3wykcrwXXyzTHGDOaAAUQW5rzSWWrGy
         25GlYD/pJoHuCJ2DymPL/PeVVzJ82EkFwcPpyCBMdXvA/92A17eupioGtjrLjHxQDC40
         ZpxgQuPj/IDAUyeU/h6qxVTJwrwn//WWIsIP/R/7cAXJTKKCTTegJDW6SigwY3dR0Sa0
         HgWA==
X-Gm-Message-State: AB4q+uFukZ2fOpO7jLLB9eBeEaBB2h3F3AelEGL3yVdz16HenE9j7A3x
	xACwpwk2zJqblQOvWMaAVskaml9l/gXBzoR1U6HxK8oH4WnB/ojXFqlnS/OWdrsaHLJXXONFXVH
	QnYJ2/VA=
X-Gm-Gg: AZFdTZdid2GjUydlQ1euyCeWys6wSAsYKysvfsBYX5+2Gx1hC3axdQmtIjLywS2MY6e
	Mrmd4C6rkZ3mFSNa9ibD83mf6XUuA19huGhs+v0MsOp1ZY6bzGN2SwdUmt/U5SGbrtS+K/jFI1P
	tvAAU94f5u8bthutWfVlRpaeV4VVcKKfelrqPLjXhsRvZvbeibj0P8HEioR5MeDV6ujgMVvCACS
	wbI28cxgEpqFXngwNvQ2Vm+EoV057wYTFSUZBksDnBOluxxQocX2ETMb/gqVHVxbgifbHIiXHkM
	+/XXK05T1Wbh/2DoTMoEXVlewUyqRINSkq70LDd3kdvc0fK2Vc1FtMDCM3BGXcIFRVnkbhHW1qf
	CCth91Br7SpoL712bM9UEerlmLHopaS2XV8MuHK8WQuELEeHVbKAgARhsyPf3yjj+2+0+xMYuPb
	I2fe5bybVAPHFFxQMZgeIevLswRrzg0cAtWmPbkE/LPpYgVOxUh9XW7qqrK1BMw0qCXaK9Bw92U
	e5z0LbF0vAkNZfccPUiRH1e/ozPUNzzVWd6yhrzGZqozASZyiPs5cClV6JmESrQl4+ngOFfaXg1
	Zs8xuh2Y+NOhadCpWhgd9cyMoqveDlofkzDge/EbnQ9FLXPgyGswsM0F5D9habd9WnN8Vy6R5md
	oGFOgSmswhdaKKR+9Uj0SJViVeCyrSeTKPov4A4JyTLOr4nbJ5VT4d7GfpysE44/ilO2bvqw=
X-Received: by 2002:a5d:5848:0:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4ea7ecd26b1mr800728f8f.11.1797377996641;
        Tue, 15 Dec 2026 15:39:56 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.56
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:56 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 38/78] libical: fix CVE-2026-111269
Date: Wed, 16 Dec 2026 00:38:33 +0100
Message-ID: <dd1e327d0dd357aec0d08f935fa5365d1b343197.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252995
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

This patch applies the upstream fix as referenced in [2],
using the commit shown in [1].

[1] https://github.com/libical/libical/commit/d753885ce2de7c105d6b8c405aa7aee1d98ad8de
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-111269

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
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
 
