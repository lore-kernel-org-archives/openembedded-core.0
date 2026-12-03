Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9046.1796283012466255412
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:30:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=GRyp30px;
 spf=pass (domain: mvista.com, ip: 74.125.82.42, mailfrom: hprajapati@mvista.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so21657871c88.0
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 23:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1796283012; x=1796887812; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AMin9Aehnop8r1sF/ilz/7pyjU5ERReELZ5rwtWA5L8=;
        b=GRyp30pxfhHsfnkKpepdi1yHyq2ND5H2i2x+vHLkOb1bcHHNSw8NGohZYVt0CWlGJH
         vZJe8Cw/PUjd6ciYbd9T2KkLtjJsC1PRgJm0OnnO/H15aiTvx/L6L16izQ8nUNU9UrqC
         HMAjw2fjw9l9/hUuDwm+whXMOYIIV/92/hTJ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283012; x=1796887812;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMin9Aehnop8r1sF/ilz/7pyjU5ERReELZ5rwtWA5L8=;
        b=tu54fzIrPlPvFvIWFI4bhWaRjgnwJwpVL7AwxLeovJJ4079IsWTXLzYYTDJdf7ceCv
         BhILu+U+NeaAAb60EafGEM6G2rKZGt+mE3vT22U9J8jySbp6KPpxD/ZNlLuKHXkiMH6O
         MxGtb0j/bDBpnJKUvY8PSaUzeFUn0mkcelgXylxpUFiuUjL35sHgcqTCLOoo7wHjXie0
         m7qx2LZhmdo0pImQ7R8r+dUz9oboOxik0/BdBwT17ocYwOpdcSaGC3XJ9rFPYE5Be4Hz
         vg/ypRThZN9d31SI72VC8zM4HYFa4AKjjgIswFS1+nMNnXb5noZZrrsbBfyh+W6A+qs/
         kjMA==
X-Gm-Message-State: APuU4Z9kmEaXwcLK6K+cGwNe7jj4OUcU2NSqdxoeJjY5knzCx0PtHRqh
	fMQTFqZn4Wq4ADe2dQoECxDCMv4WdvclveiM9xjrnxHuhoBPxzx8bg+XMNag5XNjK6kAwBqeYkh
	RMZ+B
X-Gm-Gg: AZFdTZffNlEOnidwW8zoMFiGdQoZ4IMTDNeP3Nbhgom+OaehB+Oxy0roY8uDUnEn1ua
	luQYMoh3hJdfmQ1Dsg3okJRyBSjXFx4/Mm1VBZ1cqxMf2KFM7Yle8BWtTnM8IPJxi8VW0zYLjFO
	/2bzKPSSnho3+Hcvfbc5nubg5BcZGI34MTS7zvifEJLhCVjEEadjOGE33GvldpEsX3Ir+o5LqZ8
	O/OK8Py2b5aNjzz4BEXa0estQPcpwZ2LcvMzos8hHiwlBJVCoqBWTkvTzzOgsTCC9OfKlo2072D
	KnWCZGkOqf4Kgk60dVRJdCrGq2wnxS3ILfYhxMrAV+MaiHF+NB/WgheretrpCQmuC6A59ojVV7q
	/xLFqa03duhXVAjtWbXVI/2B64sy+dfMVGh5gDmZn8h2nbjx4dxnm1keOXNfMyRCUEffw6vpSh2
	F2OR7f3mBjGntQNUrIs0tY1jSzXuTEyUOx4gz6HpKHNwLPD91L8fSDy8GeQa+jPn8d9ilYhL7dC
	/jkfpqdQjwrw54FOR/0zihk3ORuuzB35rlrnCk7C8d6er3yvcLEGysVqOjKUhFkHjchfiococPc
	oQe8hHBSlQvtr+5D96RMiGJgS1iv0hpkMFwyLpMP5Q==
X-Received: by 2002:a05:7301:fc18:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38570f27031mr41226903eec.28.1796283011415;
        Wed, 02 Dec 2026 23:30:11 -0800 (PST)
Return-Path: <hprajapati@mvista.com>
Received: from MVIN00013.mvista.com ([103.250.136.170])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm72650127eec.4.2026.12.02.23.30.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:30:10 -0800 (PST)
From: Hitendra Prajapati <hprajapati@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Hitendra Prajapati <hprajapati@mvista.com>
Subject: [scarthgap][PATCH] curl: fix for CVE-2026-8458
Date: Thu,  3 Dec 2026 13:00:02 +0530
Message-ID: <20261203073002.22963-1-hprajapati@mvista.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 07:30:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251876
Content-Type: text/plain; charset="utf-8"

Pick the patch from [1], also referenced in the Debian report [2] and
Redhat fix [3].

[1] https://github.com/curl/curl/commit/5e99b73cf441d9c369768b9cd48b5389b9a2503d
[2] https://security-tracker.debian.org/tracker/CVE-2026-8458
[3] https://access.redhat.com/errata/RHSA-2026:100686

Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
---
 .../curl/curl/CVE-2026-8458.patch             | 118 ++++++++++++++++++
 meta/recipes-support/curl/curl_8.7.1.bb       |   1 +
 2 files changed, 119 insertions(+)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8458.patch

diff --git a/meta/recipes-support/curl/curl/CVE-2026-8458.patch b/meta/recipes-support/curl/curl/CVE-2026-8458.patch
new file mode 100644
index 0000000000..97e07431bf
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-8458.patch
@@ -0,0 +1,118 @@
+From ebefa482235931dd30fb27ee1398572b2a2caf0e Mon Sep 17 00:00:00 2001
+From: RHEL Packaging Agent <redhat-ymir-agent@redhat.com>
+Date: Wed, 29 Jul 2026 11:59:24 +0000
+Subject: [PATCH] creds: add sasl service name
+
+The SASL service name, used in authentication, is part of curl's credentials
+when authenticating to a server/proxy. Store it on the connection and compare
+it during connection reuse to prevent connections authenticated with one
+service name from being reused when a different service name is requested.
+
+Adapted from upstream commit 5e99b73cf441d9c369768b9cd48b5389b9a2503d for
+curl 7.76.1.
+
+Closes #21585
+
+CVE: CVE-2026-8458
+Upstream-Status: Backport [https://github.com/curl/curl/commit/5e99b73cf441d9c369768b9cd48b5389b9a2503d]
+Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
+---
+ lib/url.c     | 31 ++++++++++++++++++++++++++++---
+ lib/urldata.h |  4 ++++
+ 2 files changed, 32 insertions(+), 3 deletions(-)
+
+diff --git a/lib/url.c b/lib/url.c
+index 9e1ca03..acc508c 100644
+--- a/lib/url.c
++++ b/lib/url.c
+@@ -589,6 +589,10 @@ static void conn_free(struct Curl_easy *data, struct connectdata *conn)
+   Curl_safefree(conn->sasl_authzid);
+   Curl_safefree(conn->options);
+   Curl_safefree(conn->oauth_bearer);
++  Curl_safefree(conn->sasl_service);
++#ifndef CURL_DISABLE_PROXY
++  Curl_safefree(conn->proxy_sasl_service);
++#endif
+   Curl_safefree(conn->host.rawalloc); /* host name buffer */
+   Curl_safefree(conn->conn_to_host.rawalloc); /* host name buffer */
+   Curl_safefree(conn->hostname_resolve);
+@@ -1139,7 +1143,8 @@ ConnectionExists(struct Curl_easy *data,
+       if(Curl_timestrcmp(needle->user, check->user) ||
+          Curl_timestrcmp(needle->passwd, check->passwd) ||
+          Curl_timestrcmp(needle->sasl_authzid, check->sasl_authzid) ||
+-         Curl_timestrcmp(needle->oauth_bearer, check->oauth_bearer)) {
++         Curl_timestrcmp(needle->oauth_bearer, check->oauth_bearer) ||
++         Curl_timestrcmp(needle->sasl_service, check->sasl_service)) {
+         /* one of them was different */
+         continue;
+       }
+@@ -1222,7 +1227,8 @@ ConnectionExists(struct Curl_easy *data,
+        partway through a handshake!) */
+     if(wantNTLMhttp) {
+       if(Curl_timestrcmp(needle->user, check->user) ||
+-         Curl_timestrcmp(needle->passwd, check->passwd)) {
++         Curl_timestrcmp(needle->passwd, check->passwd) ||
++         Curl_timestrcmp(needle->sasl_service, check->sasl_service)) {
+ 
+         /* we prefer a credential match, but this is at least a connection
+            that can be reused and "upgraded" to NTLM if it does
+@@ -1253,7 +1259,9 @@ ConnectionExists(struct Curl_easy *data,
+       if(Curl_timestrcmp(needle->http_proxy.user,
+                          check->http_proxy.user) ||
+          Curl_timestrcmp(needle->http_proxy.passwd,
+-                         check->http_proxy.passwd))
++                         check->http_proxy.passwd) ||
++         Curl_timestrcmp(needle->proxy_sasl_service,
++                         check->proxy_sasl_service))
+         continue;
+     }
+     else if(check->proxy_ntlm_state != NTLMSTATE_NONE) {
+@@ -2455,6 +2463,15 @@ static CURLcode create_conn_helper_init_proxy(struct Curl_easy *data,
+       goto out;
+   }
+ 
++  if(data->set.str[STRING_PROXY_SERVICE_NAME]) {
++    conn->proxy_sasl_service =
++      strdup(data->set.str[STRING_PROXY_SERVICE_NAME]);
++    if(!conn->proxy_sasl_service) {
++      result = CURLE_OUT_OF_MEMORY;
++      goto out;
++    }
++  }
++
+   /*************************************************************
+    * Detect what (if any) proxy to use
+    *************************************************************/
+@@ -3533,6 +3550,14 @@ static CURLcode create_conn(struct Curl_easy *data,
+     }
+   }
+ 
++  if(data->set.str[STRING_SERVICE_NAME]) {
++    conn->sasl_service = strdup(data->set.str[STRING_SERVICE_NAME]);
++    if(!conn->sasl_service) {
++      result = CURLE_OUT_OF_MEMORY;
++      goto out;
++    }
++  }
++
+ #ifdef USE_UNIX_SOCKETS
+   if(data->set.str[STRING_UNIX_SOCKET_PATH]) {
+     conn->unix_domain_socket = strdup(data->set.str[STRING_UNIX_SOCKET_PATH]);
+diff --git a/lib/urldata.h b/lib/urldata.h
+index 4fc595a..e4293a2 100644
+--- a/lib/urldata.h
++++ b/lib/urldata.h
+@@ -840,6 +840,10 @@ struct connectdata {
+   char *options; /* options string, allocated */
+   char *sasl_authzid;     /* authorization identity string, allocated */
+   char *oauth_bearer; /* OAUTH2 bearer, allocated */
++  char *sasl_service; /* SASL service name, allocated */
++#ifndef CURL_DISABLE_PROXY
++  char *proxy_sasl_service; /* proxy SASL service name, allocated */
++#endif
+   struct curltime now;     /* "current" time */
+   struct curltime created; /* creation time */
+   struct curltime lastused; /* when returned to the connection cache */
+-- 
+2.50.1
+
diff --git a/meta/recipes-support/curl/curl_8.7.1.bb b/meta/recipes-support/curl/curl_8.7.1.bb
index 4f6ffbbed5..db5a7ddeb6 100644
--- a/meta/recipes-support/curl/curl_8.7.1.bb
+++ b/meta/recipes-support/curl/curl_8.7.1.bb
@@ -50,6 +50,7 @@ SRC_URI = "https://curl.se/download/${BP}.tar.xz \
            file://CVE-2026-92388-2.patch \
            file://CVE-2026-87864.patch \
            file://CVE-2026-7168.patch \
+           file://CVE-2026-8458.patch \
            "
 
 SRC_URI:append:class-nativesdk = " \
-- 
2.50.1

