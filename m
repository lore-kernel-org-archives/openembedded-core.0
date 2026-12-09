Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8403.1796855590161474202
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=VPyX8eD0;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so9017f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855589; x=1797460389; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xAKVyPK+8YTG5R8SVGRR0ZQexPKtmJmqQajYSKdnVcY=;
        b=VPyX8eD0h7q0uKAKcIrEQgoLbYYFirfh37XT6Xo6ot+PTIyKHWWZLft0DujZtajE+5
         GRHmRmdI8SWgiqK5PHRfxJviOyY7L3/f7xZHgHc1ZBtOSbLXq96kuMi1zptkmGk86hGS
         VGyuvtyE9fVF6nDPPMLNcO8P8CMpFN3h66p8DhrP2/iziHJhCAepMFGb+B7x0GQE6F42
         BwEFtljOe0ZNKYVaSh1y4ZgAy4bxyBNs4gjY8XzOoyzyR/XfOBXOkHqD+/i+xSeKjBKN
         wRJaygljIzj+dNsCIIKvXl+z0LteXPu4JOEjwcdSfpIUSihH/iJmE2l8XOhpEoZ0zfzI
         3Gtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855589; x=1797460389;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xAKVyPK+8YTG5R8SVGRR0ZQexPKtmJmqQajYSKdnVcY=;
        b=YDcbMDNy4+NvM+S6tNwIpttsk10VFKzUNcp4Gvi2jwpZQ4kKsDS6s1Q/NemJ1yFcvO
         TfOPhOdInflpKwolhAWkXHrrYhk9sDFmB2HhRuedBr8W6rVG9AD8WZFcu380WbAprYwZ
         8cfTSzwxw+iBuUHhWC453tmA1WcuH/PViyEoz8c2xpvZP9gzYwOZ1HwLuRCeuPElXfCn
         eCkCrFXVGUipJmBs1sIZDkH34PudTn69XKdJkzdguc75QD2pE+Hro49G9Ewhm7aL4v/Y
         nQrRHlKLUVoWpSBAeo7ymvzAnCtAMJWyDu6ewYB9Gh5Pbvc+mLpE3zjlctBzIx9nheFa
         H3hQ==
X-Gm-Message-State: APuU4Z9kjD01Wso/2ivewx/z5QgJWEQrEqvCzvHuhyWS5cQZoRKOk/xl
	/rzGlKpYsGHQN+6UdE5egXq6ZGKHmmuP4JJImedwecMkGCyldt+PxAZwQt+eAwqW56+SEGI71lL
	w31yZYg0=
X-Gm-Gg: AZFdTZeZxYgL4S+VlRaXsOybbQbS9FsWq3cIk6Sn8zLB1AspNDlaRcJwuLgMY2KrEtR
	+httj9nz1BHvpGgl1PN8uniIwDvsrtHIDDXV708kvD96qaSzUbEFYmasu7Baw/cZWQfqdEOMt9q
	n+197+NWjRqmL8fb6FupVY1F5toGF8Z+oCsDS2EF0CdIskCfGFzh7qM4TVKjjTaWu+0p5Jq0WlO
	5cjKNMK2Hg/jOK/isjnQcm1mQx3Qkyjs6e7zV9Uxg8DM0JqeDOURt/o4LSAQHvJ53YqFrwvmX4w
	Sdssvty0Mt4lXZf6immNEiqxXVEamlkumRqD9h9WnD0ylz+TvqhVOT2PppP+xZoDrKPTfN72lP7
	w5MESX00jdKq7GzV0T8EQI66PzxXRXawT7XVN+Yyt9CMjiJjvLGyyaBpVnchQXtrx6y5UV6jZaW
	l4nDO2FKTiRkmCGpSMWrFFsBVeVo+86pQeAPb0CJsDL4lG8ThNOUL50ee4bgcJqPuD+LAVEeGoI
	jmVaDYMjmIVVGk0G9WJhUuVXErPre3pagLogpX2CpBrLDagnwCe9/QpwM2hW75KqAlnkcj9bKwT
	FXBfAeYt1l7AuMn0Gt8tIUpSAQxgoXbHOlXjT92npa6Zq6JLjAlKfF4eLHdHGU9EY2wxFU4jxKv
	kdXj3T4mwmCSV3yHQ2jAz7RqPtyc2yQ==
X-Received: by 2002:a05:600c:8b85:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bc0ed2ff94mr74776445e9.8.1796855588540;
        Wed, 09 Dec 2026 14:33:08 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.08
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:08 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 57/76] curl: fix CVE-2026-94266
Date: Wed,  9 Dec 2026 23:31:58 +0100
Message-ID: <fcab322622d1a2a950cfebac46ceb75872a2fcbc.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252463
Content-Type: text/plain; charset="utf-8"

From: João Marcos Costa (Schneider Electric) <joaomarcos.costa@bootlin.com>

This vulnerability, marked as High [1], was fixed upstream [2] since
v8.23.0.

Backport the fix to curl v8.22.0.

[1] https://nvd.nist.gov/vuln/detail/cve-2026-94266
[2] https://curl.se/docs/CVE-2026-94266.html

Signed-off-by: João Marcos Costa (Schneider Electric) <joaomarcos.costa@bootlin.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../curl/curl/CVE-2026-94266.patch            | 220 ++++++++++++++++++
 meta/recipes-support/curl/curl_8.22.0.bb      |   1 +
 2 files changed, 221 insertions(+)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-94266.patch

diff --git a/meta/recipes-support/curl/curl/CVE-2026-94266.patch b/meta/recipes-support/curl/curl/CVE-2026-94266.patch
new file mode 100644
index 00000000000..dc4d33c5297
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-94266.patch
@@ -0,0 +1,220 @@
+From 48e89204f431dc7ae52cf4d02ce7a8f38209ff6b Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Mon, 21 Sep 2026 11:13:13 +0200
+Subject: [PATCH] getinfo: make sure CURLINFO_EFFECTIVE_URL does not contain
+ creds
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Reported-by: Joshua Rogers
+
+Verified in test 1876
+
+Closes #23016
+
+CVE: CVE-2026-94266
+Upstream-Status: Backport [https://github.com/curl/curl/commit/7a6bd027d0de2b6857472d35da090ef60cc29f19]
+
+Signed-off-by: João Marcos Costa <joaomarcos.costa@bootlin.com>
+---
+ lib/getinfo.c          | 47 +++++++++++++++++++++++++----
+ lib/transfer.c         |  1 +
+ lib/url.c              |  1 +
+ lib/urldata.h          |  1 +
+ tests/data/Makefile.am |  2 +-
+ tests/data/test1876    | 67 ++++++++++++++++++++++++++++++++++++++++++
+ 6 files changed, 113 insertions(+), 6 deletions(-)
+ create mode 100644 tests/data/test1876
+
+diff --git a/lib/getinfo.c b/lib/getinfo.c
+index 23f1de2..eda62da 100644
+--- a/lib/getinfo.c
++++ b/lib/getinfo.c
+@@ -63,6 +63,7 @@ void Curl_initinfo(struct Curl_easy *data)
+ 
+   curlx_safefree(info->contenttype);
+   curlx_safefree(info->wouldredirect);
++  curlx_safefree(info->effective_url);
+ 
+   memset(&info->primary, 0, sizeof(info->primary));
+   info->retry_after = 0;
+@@ -76,15 +77,51 @@ void Curl_initinfo(struct Curl_easy *data)
+ #endif
+ }
+ 
++static CURLcode effective_url(struct Curl_easy *data,
++                              const char **param_charp)
++{
++  const char *s = Curl_bufref_ptr(&data->state.url);
++  *param_charp = s ? s : "";
++  if(s) {
++    char *url = NULL;
++    /* Make a copy of the URL without credentials */
++    CURLU *u = curl_url();
++    CURLUcode uc;
++    if(!u)
++      return CURLE_OUT_OF_MEMORY;
++
++    uc = curl_url_set(u, CURLUPART_URL, s,
++                      CURLU_NON_SUPPORT_SCHEME |
++                      (data->set.path_as_is ? CURLU_PATH_AS_IS : 0));
++    if(!uc)
++      uc = curl_url_set(u, CURLUPART_USER, NULL, 0);
++    if(!uc)
++      uc = curl_url_set(u, CURLUPART_PASSWORD, NULL, 0);
++    if(!uc)
++      uc = curl_url_get(u, CURLUPART_URL, &url, CURLU_GET_EMPTY);
++
++    curl_url_cleanup(u);
++
++    if(uc || !url)
++      return CURLE_OUT_OF_MEMORY;
++    if(strcmp(url, s)) {
++      /* they are different */
++      curlx_free(data->info.effective_url);
++      data->info.effective_url = url;
++      *param_charp = url;
++    }
++    else
++      curl_free(url);
++  }
++  return CURLE_OK;
++}
++
+ static CURLcode getinfo_char(struct Curl_easy *data, CURLINFO info,
+                              const char **param_charp)
+ {
+   switch(info) {
+-  case CURLINFO_EFFECTIVE_URL: {
+-    const char *s = Curl_bufref_ptr(&data->state.url);
+-    *param_charp = s ? s : "";
+-  }
+-    break;
++  case CURLINFO_EFFECTIVE_URL:
++    return effective_url(data, param_charp);
+   case CURLINFO_EFFECTIVE_METHOD: {
+     const char *m = CURL_EASY_STR(data, STRING_CUSTOMREQUEST);
+     if(!m) {
+diff --git a/lib/transfer.c b/lib/transfer.c
+index 3b6c5c0..d940f8d 100644
+--- a/lib/transfer.c
++++ b/lib/transfer.c
+@@ -503,6 +503,7 @@ CURLcode Curl_pretransfer(struct Curl_easy *data)
+   data->state.authhost.want = data->set.httpauth;
+   data->state.authproxy.want = data->set.proxyauth;
+   curlx_safefree(data->info.wouldredirect);
++  curlx_safefree(data->info.effective_url);
+   Curl_data_priority_clear_state(data);
+   if(data->set.http_auto_referer)
+     Curl_bufref_free(&data->state.referer);
+diff --git a/lib/url.c b/lib/url.c
+index 6eeae43..61126a1 100644
+--- a/lib/url.c
++++ b/lib/url.c
+@@ -267,6 +267,7 @@ CURLcode Curl_close(struct Curl_easy **datap)
+   curlx_safefree(data->state.most_recent_ftp_entrypath);
+   curlx_safefree(data->info.contenttype);
+   curlx_safefree(data->info.wouldredirect);
++  curlx_safefree(data->info.effective_url);
+ 
+   /* No longer a dirty share, if it exists */
+   if(Curl_share_easy_unlink(data))
+diff --git a/lib/urldata.h b/lib/urldata.h
+index 1c01018..fb6df86 100644
+--- a/lib/urldata.h
++++ b/lib/urldata.h
+@@ -409,6 +409,7 @@ struct PureInfo {
+   curl_off_t numconnects; /* how many new connections libcurl created */
+   char *contenttype; /* the content type of the object */
+   char *wouldredirect; /* URL this would have been redirected to if asked to */
++  char *effective_url; /* when needed */
+   curl_off_t retry_after; /* info from Retry-After: header */
+   const char *conn_scheme;
+   int httpcode;  /* Recent HTTP, FTP, RTSP or SMTP response code */
+diff --git a/tests/data/Makefile.am b/tests/data/Makefile.am
+index e0ce23a..8cdeaf7 100644
+--- a/tests/data/Makefile.am
++++ b/tests/data/Makefile.am
+@@ -1740,7 +1740,7 @@ TESTCASES = \
+   test1849 \
+   test1850 \
+   test1851 \
+-  \
++  test1876 \
+   test1900 \
+   test1901 \
+   test1902 \
+diff --git a/tests/data/test1876 b/tests/data/test1876
+new file mode 100644
+index 0000000..4fc3b9f
+--- /dev/null
++++ b/tests/data/test1876
+@@ -0,0 +1,67 @@
++<?xml version="1.0" encoding="US-ASCII"?>
++<testcase>
++<info>
++<keywords>
++netrc
++</keywords>
++</info>
++
++# Server-side
++<reply>
++<data crlf="headers" nocheck="yes">
++HTTP/1.1 301 redir
++Content-Length: 0
++Content-Type: text/html
++Location: %TESTNUMBER0002
++
++</data>
++
++<data2 crlf="headers">
++HTTP/1.1 200 OK
++Content-Length: 0
++Content-Type: text/html
++
++</data2>
++
++</reply>
++
++# Client-side
++<client>
++<server>
++http
++</server>
++<name>
++verify no credentials present in effective URL after redirect
++</name>
++<file name="%LOGDIR/netrc">
++machine %HOSTIP
++login netrcuser
++password netrcSECRET123
++</file>
++
++<command option="no-include">
++http://%HOSTIP:%HTTPPORT/%TESTNUMBER --netrc-optional --netrc-file %LOGDIR/netrc -L -w 'EFFECTIVE_URL=%{url_effective}\n'
++</command>
++</client>
++
++# Verify data after the test has been "shot"
++<verify>
++<protocol crlf="headers">
++GET /%TESTNUMBER HTTP/1.1
++Host: %HOSTIP:%HTTPPORT
++Authorization: Basic %b64[netrcuser:netrcSECRET123]b64%
++User-Agent: curl/%VERSION
++Accept: */*
++
++GET /%TESTNUMBER0002 HTTP/1.1
++Host: %HOSTIP:%HTTPPORT
++Authorization: Basic %b64[netrcuser:netrcSECRET123]b64%
++User-Agent: curl/%VERSION
++Accept: */*
++
++</protocol>
++<stdout>
++EFFECTIVE_URL=http://%HOSTIP:%HTTPPORT/%TESTNUMBER0002
++</stdout>
++</verify>
++</testcase>
diff --git a/meta/recipes-support/curl/curl_8.22.0.bb b/meta/recipes-support/curl/curl_8.22.0.bb
index 6445aae4260..64397f1a778 100644
--- a/meta/recipes-support/curl/curl_8.22.0.bb
+++ b/meta/recipes-support/curl/curl_8.22.0.bb
@@ -20,6 +20,7 @@ SRC_URI = " \
     file://CVE-2026-87865.patch \
     file://CVE-2026-92386.patch \
     file://CVE-2026-92391.patch \
+    file://CVE-2026-94266.patch \
 "
 
 SRC_URI:append:class-nativesdk = " \
