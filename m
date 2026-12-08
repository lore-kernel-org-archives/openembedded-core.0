Received: from aer-iport-7.cisco.com (aer-iport-7.cisco.com [173.38.203.69])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8703.1796722379922006012
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 01:33:00 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=TBZINkuc;
 spf=pass (domain: cisco.com, ip: 173.38.203.69, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=27725; q=dns/txt;
  s=iport01; t=1796722380; x=1797931980;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=nNFizi6kukqnSPeylrp8WMVPys4gB2uLM39MUDyhd0g=;
  b=TBZINkuckrtg+/+1ihCh4N01lijyHA6G7w3fWaWgGQRCayEQtlsqxL0z
   dYkUIU0oe9ZH5no3V4pebE6upQGlePspcQw3vquSEjuXJyUSbQrH4ymET
   ethWySGGEDeKVf5yEU7fiLLGPGZ4TJtY8dQnoryODkX7fWv6aJrYUF8Xq
   UCZqH1DsoVUawhM0skVnUnzPilOicrTxYFDs0jAkuzk1gsrmnpcjfvKtx
   sUiGScIARGk1zC2wGqj0F1rx3xuzdp6IFhGhW09RNHSdA1j3k3F4gKWrI
   2tX16yxZAy6f1o1TdqYH053RTdWCgS5RMG0zhfLR4lahO4xKqS9BFa6wL
   w==;
X-CSE-ConnectionGUID: UlVJr1jOQh+4pASs8Gcs/Q==
X-CSE-MsgGUID: 8S6g6NAXQbqmxO8NzVUvVA==
X-IPAS-Result: =?us-ascii?q?A0BJAgBBzhdr/8xK/pBaHgEBCxIMggULghg/dWBDSZZNA?=
 =?us-ascii?q?4ETnReBfg8BAQEPRA0EAQGFBQKOJAImNAkOAQIEAwIDAQEBAQEBAQEBAQEBC?=
 =?us-ascii?q?gEBBQEBAQIBBwWBDhOGTw2QEgECAQMaDQsBGAEtEBwDAQIvKxoJCBmDAgGCd?=
 =?us-ascii?q?AMRBrl0GzeBeTOBAYMpAT8CAkABUNZbhFgBCxQBgTiFQognXRgBhH4nGxuBc?=
 =?us-ascii?q?oEVgTuBOXaBBYFcAgGBNxCGXgSCIoEMgVQYBmSMDwKBSIlzSIEeA1ksAVUTD?=
 =?us-ascii?q?QoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXQEhgQaBdgKCU?=
 =?us-ascii?q?YIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyO?=
 =?us-ascii?q?RAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELGgUHaBgNSBEsNxUZBD5uB5Ube?=
 =?us-ascii?q?IIgBQIBFSckIA0BKQEBF4EEOi0BBRcICgkDCwYQCJMFkBWCIaERCiiDe4wll?=
 =?us-ascii?q?TsaM4QEgVeSQ5JVC5h9jguVbBtNhGuBaDyBUwZwFTuCZwkWNBkPjisDCwuBF?=
 =?us-ascii?q?AECBVyBaIZAyBsnMgIJMgEBBwIHDgMLgWiQAQEmB4FRAQE?=
IronPort-Data: A9a23:XTlJjKK8eU81o6VIFE+RrpQlxSXFcZb7ZxGr2PjKsXjdYENShTUEy
 GQdCm/UPKvcYTf9f9BybInkpk4P6JLRztZqSAsd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWYkajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1TCH8UJ9Qa3d93Qj1W3
 McDeB8GdVe60rfeLLKTEoGAh+wqIdOuOMYUvWttiGmCS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A3MHwsYDUXUrsTIJ49keOhh2j2WzZZs1mS46Ew5gA/ySQvjem3YYeEKrRmQ+0FpRiX+
 ETvz13zGxQKE4y52wS47EyF07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR6wpuO0okq/QM5Eb
 UsM9ywjqKI/+ECmQp/6RRLQiGaNoxo0Q9BZCe438keBx7S8yxeeD24CCDVGbtMvsOctQD0u2
 xmHhbvU6SdHubCPDHbY/bCOoHbqYm4eLHQJYmkPSg5tD8TfnbzfRynnFr5LeJNZRPWpcd0s6
 1hmdBQDuog=
IronPort-HdrOrdr: A9a23:EbUnU6lyrUm2gBaj45wNE5XTTnjpDfIO3DAbv31ZSRFFG/FwWf
 rAoB19726StN9/YhAdcLy7VZVoBEmsl6KdgrNhWYtKIjOHhILAFugLhuHfKn/bakjDH4Vmu5
 uIHZITNDSJNykYse/KpC+lDt0n3N6LtIqshevY0jNRaDsCUdAH0++8YTzranGfg2J9dOMEKK
 Y=
X-Talos-CUID: 9a23:mwIuvG8wCJP2jGFWP8GVv3MQJOI/K3/69XeTf1eRMn05Z7aODmbFrQ==
X-Talos-MUID: 9a23:17vOmApNx7z5r40Vd6Yez2FZasg2xY2eMUoUlIUh6++WCxFuBR7I2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="65929598"
Received: from aer-l-core-03.cisco.com ([144.254.74.204])
  by aer-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 08 Dec 2026 09:32:52 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-03.cisco.com (Postfix) with ESMTPS id 6139E180006DC;
	Tue,  8 Dec 2026 09:32:52 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id F2618CBF202; Tue,  8 Dec 2026 01:32:50 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	paul@pbarker.dev,
	Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][wrynose][PATCH v3 3/3] curl: fix CVE-2026-80255
Date: Tue,  8 Dec 2026 01:32:47 -0800
Message-Id: <20261208093247.906636-3-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261208093247.906636-1-dkelaiya@cisco.com>
References: <20261208093247.906636-1-dkelaiya@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-03.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 09:33:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252249
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Backport the TAB-handling fix [1] for [2] to curl 8.19.0, with the
complete parser refactor [3] and preceding TAB-value correction [4].

Keep upstream's extracted parsing helpers and per-attribute validation,
including its combined cookie name/value length limit. Extend test1151
to cover the changed individual-field and combined-length boundaries.

Retain test2885's malformed-attribute and ordinary Secure controls. Run
it over HTTP localhost, which curl treats as a secure cookie context,
so the existing ptest package can execute it without HTTPS helpers.

[1] https://github.com/curl/curl/commit/4f6aa41a0145e930e766775dbe860883d350aa0a
[2] https://curl.se/docs/CVE-2026-80255.html
[3] https://github.com/curl/curl/commit/67300814294ab0aa311b8568b460619ecc522949
[4] https://github.com/curl/curl/commit/8e8bdd36048c146fe843d8948a912fbd398d1c5d

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
Changes in v3:
- Carry the complete upstream parser refactor instead of selected hunks.
- Keep upstream's combined name/value limit and extend test1151 for
  the individual and combined length boundaries.
- Run test2885 over HTTP localhost using curl's secure-context rule,
  so ptest needs no HTTPS helper or certificate fixtures.
- Refresh recipe context after the current Wrynose fixes.
---
 .../curl/CVE-2026-80255-dependent_p1.patch    | 141 +++++
 .../curl/CVE-2026-80255-dependent_p2.patch    | 510 ++++++++++++++++++
 .../curl/curl/CVE-2026-80255.patch            | 116 ++++
 meta/recipes-support/curl/curl_8.19.0.bb      |   3 +
 4 files changed, 770 insertions(+)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-80255-dependent_p1.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-80255-dependent_p2.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-80255.patch

diff --git a/meta/recipes-support/curl/curl/CVE-2026-80255-dependent_p1.patch b/meta/recipes-support/curl/curl/CVE-2026-80255-dependent_p1.patch
new file mode 100644
index 0000000000..317e62bbd7
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-80255-dependent_p1.patch
@@ -0,0 +1,141 @@
+From 8e8bdd36048c146fe843d8948a912fbd398d1c5d Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Wed, 1 Apr 2026 08:09:47 +0200
+Subject: [PATCH] cookie: fix rejection when tabs in value
+
+A previous refactor changed the TAB check so that the octet could be
+accepted in the 'path', which would cause an invalid line in the saved
+cookie file so not possible to read the cookie back. Not terrible
+because the path cannot contain a raw tab anyway so it would never match
+anyway.
+
+Add test 1685 to verify
+
+Reported-by: Izan on hackerone
+
+Closes #21185
+
+CVE: CVE-2026-80255
+Upstream-Status: Backport [https://github.com/curl/curl/commit/8e8bdd36048c146fe843d8948a912fbd398d1c5d]
+
+Backport Changes:
+- Registered test 1685 in the older curl 8.19.0 test-list row.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/cookie.c           | 14 +++++------
+ tests/data/Makefile.am |  2 +-
+ tests/data/test1685    | 57 ++++++++++++++++++++++++++++++++++++++++++
+ 3 files changed, 65 insertions(+), 8 deletions(-)
+ create mode 100644 tests/data/test1685
+
+diff --git a/lib/cookie.c b/lib/cookie.c
+index 4d53cc460cb82b2df44a86a829f454423b3c62b2..cd95130470d0931feae5bd28855d880d067dcf17 100644
+--- a/lib/cookie.c
++++ b/lib/cookie.c
+@@ -461,6 +461,13 @@ parse_cookie_header(struct Curl_easy *data,
+         sep = TRUE; /* a '=' was used */
+         if(!curlx_str_cspn(&ptr, &val, ";\r\n"))
+           curlx_str_trimblanks(&val);
++
++        /* Reject cookies with a TAB inside the value */
++        if(curlx_strlen(&val) &&
++           memchr(curlx_str(&val), '\t', curlx_strlen(&val))) {
++          infof(data, "cookie contains TAB, dropping");
++          return CURLE_OK;
++        }
+       }
+       else
+         curlx_str_init(&val);
+@@ -489,13 +496,6 @@ parse_cookie_header(struct Curl_easy *data,
+           return CURLE_OK;
+         }
+ 
+-        /* Reject cookies with a TAB inside the value */
+-        if(curlx_strlen(&val) &&
+-           memchr(curlx_str(&val), '\t', curlx_strlen(&val))) {
+-          infof(data, "cookie contains TAB, dropping");
+-          return CURLE_OK;
+-        }
+-
+         /* Check if we have a reserved prefix set. */
+         if(!strncmp("__Secure-", curlx_str(&name), 9))
+           co->prefix_secure = TRUE;
+diff --git a/tests/data/Makefile.am b/tests/data/Makefile.am
+index ea700cdcb277960d1adb8b9226c8543b26429298..5bb4f7e70a8e8ab02dd9d57dd917e757b2169444 100644
+--- a/tests/data/Makefile.am
++++ b/tests/data/Makefile.am
+@@ -226,7 +226,7 @@ test1660 test1661 test1662 test1663 test1664 test1665 \
+ \
+ test1670 test1671 \
+ \
+-test1680 test1681 test1682 test1683 \
++test1680 test1681 test1682 test1683 test1685 \
+ \
+ test1700 test1701 test1702 test1703 test1704 test1705 test1706 test1707 \
+ test1708 test1709 test1710 test1711 test1712 \
+diff --git a/tests/data/test1685 b/tests/data/test1685
+new file mode 100644
+index 0000000000000000000000000000000000000000..b98dc20643f9d96b39cf8e998fe3db68410e1aec
+--- /dev/null
++++ b/tests/data/test1685
+@@ -0,0 +1,57 @@
++<?xml version="1.0" encoding="US-ASCII"?>
++<testcase>
++<info>
++<keywords>
++HTTP
++cookies
++</keywords>
++</info>
++
++# Server-side
++<reply>
++<data crlf="headers">
++HTTP/1.0 200 OK swsclose
++Date: Tue, 09 Nov 2010 14:49:00 GMT
++Content-Type: text/html
++Set-Cookie: name=content; path=/we%TABwant
++Set-Cookie: accept=this; path=/only/this
++
++boo
++</data>
++</reply>
++
++# Client-side
++<client>
++<server>
++http
++</server>
++<name>
++HTTP, reject cookie with tab in path
++</name>
++<command>
++http://%HOSTIP:%HTTPPORT/ -c %LOGDIR/jar%TESTNUMBER.txt
++</command>
++
++<features>
++cookies
++</features>
++</client>
++
++# Verify data after the test has been "shot"
++<verify>
++<protocol crlf="headers">
++GET / HTTP/1.1
++Host: %HOSTIP:%HTTPPORT
++User-Agent: curl/%VERSION
++Accept: */*
++
++</protocol>
++<file name="%LOGDIR/jar%TESTNUMBER.txt" mode="text">
++# Netscape HTTP Cookie File
++# https://curl.se/docs/http-cookies.html
++# This file was generated by libcurl! Edit at your own risk.
++
++127.0.0.1%TABFALSE%TAB/only/this%TABFALSE%TAB0%TABaccept%TABthis
++</file>
++</verify>
++</testcase>
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl/CVE-2026-80255-dependent_p2.patch b/meta/recipes-support/curl/curl/CVE-2026-80255-dependent_p2.patch
new file mode 100644
index 0000000000..2bbcfdcc1f
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-80255-dependent_p2.patch
@@ -0,0 +1,510 @@
+From 67300814294ab0aa311b8568b460619ecc522949 Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Wed, 3 Jun 2026 08:10:14 +0200
+Subject: [PATCH] cookie: refactor parse_cookie_header
+
+- introduce a few static helper functions
+- simplify the bad octet checks
+- simplify the too long cookie/value check
+
+Closes #21854
+
+CVE: CVE-2026-80255
+Upstream-Status: Backport [https://github.com/curl/curl/commit/67300814294ab0aa311b8568b460619ecc522949]
+
+Backport Changes:
+- Replaced curl 8.19.0's existing parse_cookie_header() signature,
+  which uses different wrapping and a non-const CookieInfo parameter,
+  with upstream's signature. Five upstream insertions are unchanged
+  target lines; the old signature needs four fewer deletions.
+- Extended test 1151 with 4095/4096-byte fields at the combined
+  4096-byte limit, covering removal of the old individual limits.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/cookie.c        | 371 ++++++++++++++++++++++++--------------------
+ tests/data/test1151 |  13 ++
+ 2 files changed, 212 insertions(+), 172 deletions(-)
+
+diff --git a/lib/cookie.c b/lib/cookie.c
+index cd95130470d0931feae5bd28855d880d067dcf17..10d088d1a2da135ebdadaafc813106b66f66f479 100644
+--- a/lib/cookie.c
++++ b/lib/cookie.c
+@@ -354,9 +354,9 @@ static bool bad_domain(const char *domain, size_t len)
+ static bool invalid_octets(const char *ptr, size_t len)
+ {
+   const unsigned char *p = (const unsigned char *)ptr;
+-  /* Reject all bytes \x01 - \x1f (*except* \x09, TAB) + \x7f */
++  /* Reject all bytes \x01 - \x1f + \x7f */
+   while(len && *p) {
+-    if(((*p != 9) && (*p < 0x20)) || (*p == 0x7f))
++    if((*p < 0x20) || (*p == 0x7f))
+       return TRUE;
+     p++;
+     len--;
+@@ -421,20 +421,189 @@ static CURLcode storecookie(struct Cookie *co, struct Curl_str *cp,
+   return result;
+ }
+ 
+-/* this function return errors on OOM etc, not on plain cookie format
+-   problems */
++/*
++ * Parse the first name/value pair of the cookie header, which is the actual
++ * cookie name and value.
++ */
++static bool parse_first_pair(struct Curl_easy *data, struct Cookie *co,
++                             struct Curl_str *cookie,
++                             struct Curl_str *name,
++                             struct Curl_str *val,
++                             bool sep)
++{
++  /* The first name/value pair is the actual cookie name */
++  if(!sep || !curlx_strlen(name)) {
++    infof(data, "invalid cookie, dropped");
++    return FALSE;
++  }
++
++  /*
++   * Check for too long individual name or contents. Chrome and Firefox
++   * support 4095 or 4096 bytes combo
++   */
++  if((curlx_strlen(name) + curlx_strlen(val)) > MAX_NAME) {
++    infof(data, "oversized cookie dropped, name/val %zu + %zu bytes",
++          curlx_strlen(name), curlx_strlen(val));
++    return FALSE;
++  }
++
++  /* Check if we have a reserved prefix set. */
++  if(!strncmp("__Secure-", curlx_str(name), 9))
++    co->prefix_secure = TRUE;
++  else if(!strncmp("__Host-", curlx_str(name), 7))
++    co->prefix_host = TRUE;
++
++  cookie[COOKIE_NAME] = *name;
++  cookie[COOKIE_VALUE] = *val;
++  return TRUE;
++}
++
++static bool parse_flag(struct Curl_easy *data, struct Cookie *co,
++                       const struct CookieInfo *ci,
++                       struct Curl_str *name, bool secure)
++{
++  /*
++   * secure cookies are only allowed to be set when the connection is
++   * using a secure protocol, or when the cookie is being set by
++   * reading from file
++   */
++  if(curlx_str_casecompare(name, "secure")) {
++    if(secure || !ci->running)
++      co->secure = TRUE;
++    else {
++      infof(data, "skipped cookie because not 'secure'");
++      return FALSE;
++    }
++  }
++  else if(curlx_str_casecompare(name, "httponly"))
++    co->httponly = TRUE;
++
++  return TRUE;
++}
++
++static bool parse_domain(struct Curl_easy *data, struct Cookie *co,
++                         struct Curl_str *cookie_domain,
++                         struct Curl_str *val,
++                         const char **domainp)
++{
++  bool is_ip;
++  const char *domain = *domainp;
++  const char *v = curlx_str(val);
++  /*
++   * Now, we make sure that our host is within the given domain, or
++   * the given domain is not valid and thus cannot be set.
++   */
++
++  if('.' == *v)
++    curlx_str_nudge(val, 1);
++
++#ifndef USE_LIBPSL
++  /*
++   * Without PSL we do not know when the incoming cookie is set on a
++   * TLD or otherwise "protected" suffix. To reduce risk, we require a
++   * dot OR the exact hostname being "localhost".
++   */
++  if(bad_domain(curlx_str(val), curlx_strlen(val))) {
++    *domainp = ":";
++    domain = ":";
++  }
++#endif
++
++  is_ip = Curl_host_is_ipnum(domain ? domain : curlx_str(val));
++
++  if(!domain ||
++     (is_ip &&
++      !strncmp(curlx_str(val), domain, curlx_strlen(val)) &&
++      (curlx_strlen(val) == strlen(domain))) ||
++     (!is_ip && cookie_tailmatch(curlx_str(val),
++                                  curlx_strlen(val), domain))) {
++    *cookie_domain = *val;
++    if(!is_ip)
++      co->tailmatch = TRUE; /* we always do that if the domain name was
++                               given */
++  }
++  else {
++    /*
++     * We did not get a tailmatch and then the attempted set domain is
++     * not a domain to which the current host belongs. Mark as bad.
++     */
++    infof(data, "skipped cookie with bad tailmatch domain: %s",
++          curlx_str(val));
++    return FALSE;
++  }
++  return TRUE;
++}
++
++static void parse_maxage(struct Cookie *co, struct Curl_str *val,
++                         time_t *nowp)
++{
++  int rc;
++  const char *maxage = curlx_str(val);
++  if(*maxage == '\"')
++    maxage++;
++  rc = curlx_str_number(&maxage, &co->expires, CURL_OFF_T_MAX);
++  if(!*nowp)
++    *nowp = time(NULL);
++  switch(rc) {
++  case STRE_OVERFLOW:
++    /* overflow, used max value */
++    co->expires = CURL_OFF_T_MAX;
++    break;
++  default:
++    /* negative or otherwise bad, expire */
++    co->expires = 1;
++    break;
++  case STRE_OK:
++    if(!co->expires)
++      co->expires = 1; /* expire now */
++    else if(CURL_OFF_T_MAX - *nowp < co->expires)
++      /* would overflow */
++      co->expires = CURL_OFF_T_MAX;
++    else
++      co->expires += *nowp;
++    break;
++  }
++  cap_expires(*nowp, co);
++}
++
++static void parse_expires(struct Cookie *co, struct Curl_str *val,
++                          time_t *nowp)
++{
++  /*
++   * Let max-age have priority.
++   *
++   * If the date cannot get parsed for whatever reason, the cookie
++   * will be treated as a session cookie
++   */
++  if(!co->expires && (curlx_strlen(val) < MAX_DATE_LENGTH)) {
++    char dbuf[MAX_DATE_LENGTH + 1];
++    time_t date = 0;
++    memcpy(dbuf, curlx_str(val), curlx_strlen(val));
++    dbuf[curlx_strlen(val)] = 0;
++    if(!Curl_getdate_capped(dbuf, &date)) {
++      if(!date)
++        date++;
++      co->expires = (curl_off_t)date;
++    }
++    else
++      co->expires = 0;
++    if(!*nowp)
++      *nowp = time(NULL);
++    cap_expires(*nowp, co);
++  }
++}
++
++/* this function returns errors on OOM etc, not for cookie format problems */
+ static CURLcode
+ parse_cookie_header(struct Curl_easy *data,
+                     struct Cookie *co,
+-                    struct CookieInfo *ci,
++                    const struct CookieInfo *ci,
+                     bool *okay, /* if the cookie was fine */
+-                    const char *ptr,
++                    const char *ptr, /* the header */
+                     const char *domain, /* default domain */
+-                    const char *path,   /* full path used when this cookie is
+-                                           set, used to get default path for
+-                                           the cookie unless set */
+-                    bool secure)  /* TRUE if connection is over secure
+-                                     origin */
++                    /* full path used when this cookie is set */
++                    const char *path,
++                    bool secure_origin)
+ {
+   /* This line was read off an HTTP-header */
+   time_t now = 0;
+@@ -450,22 +619,25 @@ parse_cookie_header(struct Curl_easy *data,
+   memset(cookie, 0, sizeof(cookie));
+   do {
+     struct Curl_str name;
+-    struct Curl_str val;
+ 
+     /* we have a <name>=<value> pair or a stand-alone word here */
+     if(!curlx_str_cspn(&ptr, &name, ";\t\r\n=")) {
++      struct Curl_str val;
+       bool sep = FALSE;
+       curlx_str_trimblanks(&name);
+ 
++      if(invalid_octets(curlx_str(&name), curlx_strlen(&name))) {
++        infof(data, "invalid octets in name, cookie dropped");
++        return CURLE_OK;
++      }
++
+       if(!curlx_str_single(&ptr, '=')) {
+         sep = TRUE; /* a '=' was used */
+         if(!curlx_str_cspn(&ptr, &val, ";\r\n"))
+           curlx_str_trimblanks(&val);
+ 
+-        /* Reject cookies with a TAB inside the value */
+-        if(curlx_strlen(&val) &&
+-           memchr(curlx_str(&val), '\t', curlx_strlen(&val))) {
+-          infof(data, "cookie contains TAB, dropping");
++        if(invalid_octets(curlx_str(&val), curlx_strlen(&val))) {
++          infof(data, "invalid octets in value, cookie dropped");
+           return CURLE_OK;
+         }
+       }
+@@ -473,167 +645,23 @@ parse_cookie_header(struct Curl_easy *data,
+         curlx_str_init(&val);
+ 
+       if(!curlx_strlen(&cookie[COOKIE_NAME])) {
+-        /* The first name/value pair is the actual cookie name */
+-        if(!sep ||
+-           /* Bad name/value pair. */
+-           invalid_octets(curlx_str(&name), curlx_strlen(&name)) ||
+-           invalid_octets(curlx_str(&val), curlx_strlen(&val)) ||
+-           !curlx_strlen(&name)) {
+-          infof(data, "invalid octets in name/value, cookie dropped");
+-          return CURLE_OK;
+-        }
+-
+-        /*
+-         * Check for too long individual name or contents, or too long
+-         * combination of name + contents. Chrome and Firefox support 4095 or
+-         * 4096 bytes combo
+-         */
+-        if(curlx_strlen(&name) >= (MAX_NAME - 1) ||
+-           curlx_strlen(&val) >= (MAX_NAME - 1) ||
+-           ((curlx_strlen(&name) + curlx_strlen(&val)) > MAX_NAME)) {
+-          infof(data, "oversized cookie dropped, name/val %zu + %zu bytes",
+-                curlx_strlen(&name), curlx_strlen(&val));
++        if(!parse_first_pair(data, co, cookie, &name, &val, sep))
+           return CURLE_OK;
+-        }
+-
+-        /* Check if we have a reserved prefix set. */
+-        if(!strncmp("__Secure-", curlx_str(&name), 9))
+-          co->prefix_secure = TRUE;
+-        else if(!strncmp("__Host-", curlx_str(&name), 7))
+-          co->prefix_host = TRUE;
+-
+-        cookie[COOKIE_NAME] = name;
+-        cookie[COOKIE_VALUE] = val;
+       }
+       else if(!sep) {
+-        /*
+-         * this is a "<name>" with no content
+-         */
+-
+-        /*
+-         * secure cookies are only allowed to be set when the connection is
+-         * using a secure protocol, or when the cookie is being set by
+-         * reading from file
+-         */
+-        if(curlx_str_casecompare(&name, "secure")) {
+-          if(secure || !ci->running)
+-            co->secure = TRUE;
+-          else {
+-            infof(data, "skipped cookie because not 'secure'");
+-            return CURLE_OK;
+-          }
+-        }
+-        else if(curlx_str_casecompare(&name, "httponly"))
+-          co->httponly = TRUE;
++        if(!parse_flag(data, co, ci, &name, secure_origin))
++          return CURLE_OK;
+       }
+-      else if(curlx_str_casecompare(&name, "path")) {
++      else if(curlx_str_casecompare(&name, "path"))
+         cookie[COOKIE_PATH] = val;
+-      }
+       else if(curlx_str_casecompare(&name, "domain") && curlx_strlen(&val)) {
+-        bool is_ip;
+-        const char *v = curlx_str(&val);
+-        /*
+-         * Now, we make sure that our host is within the given domain, or
+-         * the given domain is not valid and thus cannot be set.
+-         */
+-
+-        if('.' == *v)
+-          curlx_str_nudge(&val, 1);
+-
+-#ifndef USE_LIBPSL
+-        /*
+-         * Without PSL we do not know when the incoming cookie is set on a
+-         * TLD or otherwise "protected" suffix. To reduce risk, we require a
+-         * dot OR the exact hostname being "localhost".
+-         */
+-        if(bad_domain(curlx_str(&val), curlx_strlen(&val)))
+-          domain = ":";
+-#endif
+-
+-        is_ip = Curl_host_is_ipnum(domain ? domain : curlx_str(&val));
+-
+-        if(!domain ||
+-           (is_ip &&
+-            !strncmp(curlx_str(&val), domain, curlx_strlen(&val)) &&
+-            (curlx_strlen(&val) == strlen(domain))) ||
+-           (!is_ip && cookie_tailmatch(curlx_str(&val),
+-                                          curlx_strlen(&val), domain))) {
+-          cookie[COOKIE_DOMAIN] = val;
+-          if(!is_ip)
+-            co->tailmatch = TRUE; /* we always do that if the domain name was
+-                                     given */
+-        }
+-        else {
+-          /*
+-           * We did not get a tailmatch and then the attempted set domain is
+-           * not a domain to which the current host belongs. Mark as bad.
+-           */
+-          infof(data, "skipped cookie with bad tailmatch domain: %s",
+-                curlx_str(&val));
++        if(!parse_domain(data, co, &cookie[COOKIE_DOMAIN], &val, &domain))
+           return CURLE_OK;
+-        }
+-      }
+-      else if(curlx_str_casecompare(&name, "max-age") && curlx_strlen(&val)) {
+-        /*
+-         * Defined in RFC2109:
+-         *
+-         * Optional. The Max-Age attribute defines the lifetime of the
+-         * cookie, in seconds. The delta-seconds value is a decimal non-
+-         * negative integer. After delta-seconds seconds elapse, the
+-         * client should discard the cookie. A value of zero means the
+-         * cookie should be discarded immediately.
+-         */
+-        int rc;
+-        const char *maxage = curlx_str(&val);
+-        if(*maxage == '\"')
+-          maxage++;
+-        rc = curlx_str_number(&maxage, &co->expires, CURL_OFF_T_MAX);
+-        if(!now)
+-          now = time(NULL);
+-        switch(rc) {
+-        case STRE_OVERFLOW:
+-          /* overflow, used max value */
+-          co->expires = CURL_OFF_T_MAX;
+-          break;
+-        default:
+-          /* negative or otherwise bad, expire */
+-          co->expires = 1;
+-          break;
+-        case STRE_OK:
+-          if(!co->expires)
+-            co->expires = 1; /* expire now */
+-          else if(CURL_OFF_T_MAX - now < co->expires)
+-            /* would overflow */
+-            co->expires = CURL_OFF_T_MAX;
+-          else
+-            co->expires += now;
+-          break;
+-        }
+-        cap_expires(now, co);
+-      }
+-      else if(curlx_str_casecompare(&name, "expires") && curlx_strlen(&val) &&
+-              !co->expires && (curlx_strlen(&val) < MAX_DATE_LENGTH)) {
+-        /*
+-         * Let max-age have priority.
+-         *
+-         * If the date cannot get parsed for whatever reason, the cookie
+-         * will be treated as a session cookie
+-         */
+-        char dbuf[MAX_DATE_LENGTH + 1];
+-        time_t date = 0;
+-        memcpy(dbuf, curlx_str(&val), curlx_strlen(&val));
+-        dbuf[curlx_strlen(&val)] = 0;
+-        if(!Curl_getdate_capped(dbuf, &date)) {
+-          if(!date)
+-            date++;
+-          co->expires = (curl_off_t)date;
+-        }
+-        else
+-          co->expires = 0;
+-        if(!now)
+-          now = time(NULL);
+-        cap_expires(now, co);
+       }
++      else if(curlx_str_casecompare(&name, "max-age") && curlx_strlen(&val))
++        parse_maxage(co, &val, &now);
++      else if(curlx_str_casecompare(&name, "expires") && curlx_strlen(&val))
++        parse_expires(co, &val, &now);
+     }
+   } while(!curlx_str_single(&ptr, ';'));
+ 
+@@ -650,8 +678,7 @@ static CURLcode parse_netscape(struct Cookie *co,
+                                struct CookieInfo *ci,
+                                bool *okay,
+                                const char *lineptr,
+-                               bool secure) /* TRUE if connection is over
+-                                               secure origin */
++                               bool secure_origin)
+ {
+   /*
+    * This line is NOT an HTTP header style line, we do offer support for
+@@ -724,7 +751,7 @@ static CURLcode parse_netscape(struct Cookie *co,
+     case 3:
+       co->secure = FALSE;
+       if(curl_strnequal(ptr, "TRUE", len)) {
+-        if(secure || ci->running)
++        if(secure_origin || ci->running)
+           co->secure = TRUE;
+         else
+           return CURLE_OK;
+diff --git a/tests/data/test1151 b/tests/data/test1151
+index 3d70d670386478f3627e90a06c4ef40e4045ab95..f54cec3cdc2f1843f6a36490eeecfb1a51f81281 100644
+--- a/tests/data/test1151
++++ b/tests/data/test1151
+@@ -16,6 +16,10 @@ cookies
+ # 3000 bytes name + 1097 bytes content is NOT OK
+ # 4096 bytes name + 1 byte content is NOT OK
+ # 4094 bytes name + 1 byte content is fine
++# 4095 bytes name + 1 byte content is fine
++# 4096 bytes name + empty content is fine
++# 1 byte name + 4094 or 4095 bytes content is fine
++# 1 byte name + 4096 bytes content is NOT OK
+ <data>
+ HTTP/1.1 200 OK
+ Date: Tue, 09 Nov 2010 14:49:00 GMT
+@@ -27,6 +31,11 @@ Set-Cookie: %repeat[3000 x A]%=%repeat[1096 x B]%; domain=127.0.0.1; path=/;
+ Set-Cookie: %repeat[3000 x C]%=%repeat[1097 x B]%; domain=127.0.0.1; path=/;
+ Set-Cookie: %repeat[4096 x D]%=E; domain=127.0.0.1; path=/;
+ Set-Cookie: %repeat[4094 x F]%=E; domain=127.0.0.1; path=/;
++Set-Cookie: %repeat[4095 x G]%=H; domain=127.0.0.1; path=/;
++Set-Cookie: %repeat[4096 x I]%=; domain=127.0.0.1; path=/;
++Set-Cookie: J=%repeat[4094 x K]%; domain=127.0.0.1; path=/;
++Set-Cookie: L=%repeat[4095 x M]%; domain=127.0.0.1; path=/;
++Set-Cookie: N=%repeat[4096 x O]%; domain=127.0.0.1; path=/;
+ 
+ </data>
+ </reply>
+@@ -61,6 +70,10 @@ Accept: */*
+ # https://curl.se/docs/http-cookies.html
+ # This file was generated by libcurl! Edit at your own risk.
+ 
++127.0.0.1	FALSE	/	FALSE	0	L	%repeat[4095 x M]%
++127.0.0.1	FALSE	/	FALSE	0	J	%repeat[4094 x K]%
++127.0.0.1	FALSE	/	FALSE	0	%repeat[4096 x I]%%TAB
++127.0.0.1	FALSE	/	FALSE	0	%repeat[4095 x G]%	H
+ 127.0.0.1	FALSE	/	FALSE	0	%repeat[4094 x F]%	E
+ 127.0.0.1	FALSE	/	FALSE	0	%repeat[3000 x A]%	%repeat[1096 x B]%
+ 127.0.0.1	FALSE	/	FALSE	0	foobar	name
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl/CVE-2026-80255.patch b/meta/recipes-support/curl/curl/CVE-2026-80255.patch
new file mode 100644
index 0000000000..b1f7ed7637
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-80255.patch
@@ -0,0 +1,116 @@
+From 4f6aa41a0145e930e766775dbe860883d350aa0a Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Thu, 27 Aug 2026 08:33:30 +0200
+Subject: [PATCH] cookie: improve TAB handling
+
+For entries with a leading tab. Verified in test 2885.
+
+Reported-by: Stanislav Fort
+Closes #22699
+
+CVE: CVE-2026-80255
+Upstream-Status: Backport [https://github.com/curl/curl/commit/4f6aa41a0145e930e766775dbe860883d350aa0a]
+
+Backport Changes:
+- Extended test 2885 to reject Secure<TAB>HttpOnly, alongside the
+  upstream TAB-before-Secure case and normal Secure control.
+- Registered test 2885 in the older curl 8.19.0 test-list layout.
+- Use HTTP localhost instead of HTTPS so ptest runs without stunnel
+  or uninstalled certificate fixtures. curl treats localhost as a
+  secure cookie context, preserving all Secure-flag assertions.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/cookie.c           |  2 +-
+ tests/data/Makefile.am |  2 +-
+ tests/data/test2885    | 53 ++++++++++++++++++++++++++++++++++++++++++
+ 3 files changed, 55 insertions(+), 2 deletions(-)
+ create mode 100644 tests/data/test2885
+
+diff --git a/lib/cookie.c b/lib/cookie.c
+index 10d088d1a2da135ebdadaafc813106b66f66f479..37172ff4f28283f173b7cddf1367aaf3317a3085 100644
+--- a/lib/cookie.c
++++ b/lib/cookie.c
+@@ -621,7 +621,7 @@ parse_cookie_header(struct Curl_easy *data,
+     struct Curl_str name;
+ 
+     /* we have a <name>=<value> pair or a stand-alone word here */
+-    if(!curlx_str_cspn(&ptr, &name, ";\t\r\n=")) {
++    if(!curlx_str_cspn(&ptr, &name, ";\r\n=")) {
+       struct Curl_str val;
+       bool sep = FALSE;
+       curlx_str_trimblanks(&name);
+diff --git a/tests/data/Makefile.am b/tests/data/Makefile.am
+index 5bb4f7e70a8e8ab02dd9d57dd917e757b2169444..e1575963f1afc24de22938739ee87f49e5b4c87a 100644
+--- a/tests/data/Makefile.am
++++ b/tests/data/Makefile.am
+@@ -272,7 +272,7 @@ test2600 test2601 test2602 test2603 test2604 test2605 \
+ test2700 test2701 test2702 test2703 test2704 test2705 test2706 test2707 \
+ test2708 test2709 test2710 test2711 test2712 test2713 test2714 test2715 \
+ test2716 test2717 test2718 test2719 test2720 test2721 test2722 test2723 \
+-\
++test2885 \
+ test3000 test3001 test3002 test3003 test3004 test3005 test3006 test3007 \
+ test3008 test3009 test3010 test3011 test3012 test3013 test3014 test3015 \
+ test3016 test3017 test3018 test3019 test3020 test3021 test3022 test3023 \
+diff --git a/tests/data/test2885 b/tests/data/test2885
+new file mode 100644
+index 0000000000000000000000000000000000000000..c42a5e8c70d440decfde78841c1af03aff801720
+--- /dev/null
++++ b/tests/data/test2885
+@@ -0,0 +1,53 @@
++<?xml version="1.0" encoding="US-ASCII"?>
++<testcase>
++<info>
++<keywords>
++HTTP
++cookies
++</keywords>
++</info>
++
++<reply>
++<data crlf="headers">
++HTTP/1.1 200 OK
++Content-Length: 0
++Set-Cookie: thisis=SECRET;%TABSecure
++Set-Cookie: malformed=SECRET; Secure%TABHttpOnly
++Set-Cookie: also=notab; Secure
++
++</data>
++</reply>
++
++<client>
++<features>
++cookies
++</features>
++<server>
++http
++</server>
++<name>
++Cookies with TAB before 'secure'
++</name>
++<command>
++http://localhost:%HTTPPORT/%TESTNUMBER -c %LOGDIR/cookies.txt --resolve localhost:%HTTPPORT:%HOSTIP
++</command>
++</client>
++
++<verify>
++<protocol crlf="headers">
++GET /%TESTNUMBER HTTP/1.1
++Host: localhost:%HTTPPORT
++User-Agent: curl/%VERSION
++Accept: */*
++
++</protocol>
++<file name="%LOGDIR/cookies.txt" mode="text">
++# Netscape HTTP Cookie File
++# https://curl.se/docs/http-cookies.html
++# This file was generated by libcurl! Edit at your own risk.
++
++localhost%TABFALSE%TAB/%TABTRUE%TAB0%TABalso%TABnotab
++localhost%TABFALSE%TAB/%TABTRUE%TAB0%TABthisis%TABSECRET
++</file>
++</verify>
++</testcase>
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl_8.19.0.bb b/meta/recipes-support/curl/curl_8.19.0.bb
index 4a2a958bf9..e57e69c8e4 100644
--- a/meta/recipes-support/curl/curl_8.19.0.bb
+++ b/meta/recipes-support/curl/curl_8.19.0.bb
@@ -55,6 +55,9 @@ SRC_URI = "https://curl.se/download/${BP}.tar.xz \
            file://CVE-2026-11564-dependent_p4.patch \
            file://CVE-2026-11564-dependent_p5.patch \
            file://CVE-2026-11564.patch \
+           file://CVE-2026-80255-dependent_p1.patch \
+           file://CVE-2026-80255-dependent_p2.patch \
+           file://CVE-2026-80255.patch \
            "
 
 SRC_URI:append:class-nativesdk = " \
-- 
2.35.6
