Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9153.1798027352817696215
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 04:02:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=i2iXgnoE;
 spf=pass (domain: mvista.com, ip: 74.125.82.178, mailfrom: hprajapati@mvista.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso898118eec.0
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 04:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1798027352; x=1798632152; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0k5uFpv5/32Ld7SGoixDfeEVdr5iNNZaVn0yk40ludk=;
        b=i2iXgnoEdLeZhtHHyJMfqjCovua1Cpou20ZHe/nw6BIF35yilTBomggpZToaqKftJP
         JCwIa8Hjc7+UY92wkhFKxbQ/GZW1AKffMvsCLAR2HlUAbjsBmOrFEQlKAsdhIPEGNsr3
         /bpULreYYp3SQFyZ6g5sEWaB+MtXjLJaZM6VY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027352; x=1798632152;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0k5uFpv5/32Ld7SGoixDfeEVdr5iNNZaVn0yk40ludk=;
        b=uFl+y3TAyAhNUkOvI/Dkne/qhdYW0bvBH1Fo0VVuHAfsSsfCCedv3OcWbf8C+cLaGK
         t1NJzfEbzCegG0Vos+lU89pJPxOfFtn638/YmSwC9EbxQOOSUZU1ehnfBCMifzW4HyQC
         SdRabQICDzqv8tq/toCzw5fG40humTzNEoC23QG/YeUphDeg6gaYpXtBL+bTdj6sAjig
         mPQ6UaKdt5ERZzbGb6SpElMd0u29D1OJam27gKq5J1ichGziVUkuN6ej6yz/wNFDb75b
         +pf7cVwnWMyXTvTItTll+7VpuHeY5uBUTYZKarqM4GpYWbg0x9SwqmjUiVqwhxl7NVtF
         5GGg==
X-Gm-Message-State: AB4q+uEJgGcNc6peoWsgiLy2mHS5Tba9RZJmIHfhDViobEONgCDFeSDH
	QjcDhUFxFFfM7+GRcLobzADWrZIqhBtnFZZJd9U5MJNHY99VYfZoBBmN6VfcVIZa7IwhIhPHvRG
	4yBwbj50=
X-Gm-Gg: AZFdTZd2neMTjpDMrydlZonuVuG1PZSmq0Bvf17ixBviSbChr3KJ0uDnRAKou03LkuW
	DnoYJxBr0RqMD+ZhMn7oLKjlcwjXvq3DWoXFBye7JW8wwLFGjD2K7kQpZIQ6yrNwhkuohG6PD53
	I1GQhYhHB9Y6vhYlyubmplF03fKxprqh9JQFLlZg972G7yq4TGAQwiPxuzxiFdfaxyp118B82JR
	LFclDfABj4lF+lC3yC3xgqTUaZOr+Ve/fKpWMktRcJDW/YFhPX+xvGT55hjCRnOT1zj8uvhRbPz
	Gfc8MFuV998NV5FSRMOeBtQtf5CHLo59UTzM8M0bdflXiJ3rAJvqNRhpk2eG0zPXGbh375JymbH
	qKg88uThSsb7650Nwm6dJ4RHgPADFGT+cVLjV/RW2RCBvPwZqeKfHphnYJhsgQNNo2Ewpb109RG
	qmf3IQA18GU25fq3W0k1QLYAnmBehJwD+ecJqG0dyAQUV7lNlX5OSGP8lpF8FlU64F+iRbDCwT7
	VYUznhAnB+WLRaRT78M4GkyCANI5txDp7uY/8zRyU6geKK1i5LA2EaCIEVY9aZYWWu2JQ9EZlf+
	BaT2j8zWfhRytMeR7yYK5BEc9wRgB9nMPXFcrT5egJICH6DQ+WAyJZY2bRq0G4g=
X-Received: by 2002:a05:7300:6145:b0:38a:cb7a:8a88 with SMTP id 5a478bee46e88-38b27897f0emr7522661eec.18.1798027352077;
        Wed, 23 Dec 2026 04:02:32 -0800 (PST)
Return-Path: <hprajapati@mvista.com>
Received: from MVIN00013.mvista.com ([103.250.136.194])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm16961909eec.15.2026.12.23.04.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:02:31 -0800 (PST)
From: Hitendra Prajapati <hprajapati@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Hitendra Prajapati <hprajapati@mvista.com>
Subject: [scarthgap][PATCHv3] curl: fix for CVE-2026-8458
Date: Wed, 23 Dec 2026 17:32:23 +0530
Message-ID: <20261223120223.24724-1-hprajapati@mvista.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 12:02:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253593
Content-Type: text/plain; charset="utf-8"

Pick the patch from [1], also referenced in the Redhat report [3] and
Redhat fix for curl-7.76.1-44.el9_9.1.src.rpm shown in [4] & [5].

[1] https://github.com/curl/curl/commit/5e99b73cf441d9c369768b9cd48b5389b9a2503d
[2] https://security-tracker.debian.org/tracker/CVE-2026-8458
[3] https://access.redhat.com/security/cve/cve-2026-8458
[4] https://access.redhat.com/errata/RHSA-2026:100686
[5] https://dl.rockylinux.org/pub/rocky/9.9/BaseOS/source/tree/Packages/c/

Remove CVE_STATUS for this CVE.

Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
---
 .../curl/curl/CVE-2026-8458.patch             | 131 ++++++++++++++++++
 meta/recipes-support/curl/curl_8.7.1.bb       |   2 +-
 2 files changed, 132 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8458.patch

diff --git a/meta/recipes-support/curl/curl/CVE-2026-8458.patch b/meta/recipes-support/curl/curl/CVE-2026-8458.patch
new file mode 100644
index 0000000000..89ff759865
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-8458.patch
@@ -0,0 +1,131 @@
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
+
+Backport chnages:
+Upstream commit 5e99b73 targets curl 8.21.0 and relies on
+`struct Curl_creds`, which does not exist in curl 8.7.1. This patch is
+adapted from the RHEL 9 backport in `curl-7.76.1-44.el9_9.1.src.rpm`
+(publicly mirrored at https://dl.rockylinux.org/pub/rocky/9.9/BaseOS/source/tree/Packages/c/).
+
+Specifically, instead of storing `sasl_service` in `struct Curl_creds`:
+- Stores the Negotiate/GSSAPI service name directly on `struct connectdata`.
+- Compares the service name during connection reuse checks in `ConnectionExists()`
+  (`lib/url.c`) so connections authenticated with different services are not reused.
+- Frees the stored service name string on connection teardown in `conn_free()`.
+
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
index 4f6ffbbed5..c99dde2fd5 100644
--- a/meta/recipes-support/curl/curl_8.7.1.bb
+++ b/meta/recipes-support/curl/curl_8.7.1.bb
@@ -50,6 +50,7 @@ SRC_URI = "https://curl.se/download/${BP}.tar.xz \
            file://CVE-2026-92388-2.patch \
            file://CVE-2026-87864.patch \
            file://CVE-2026-7168.patch \
+           file://CVE-2026-8458.patch \
            "
 
 SRC_URI:append:class-nativesdk = " \
@@ -67,7 +68,6 @@ CVE_STATUS[CVE-2025-5025] = "${@bb.utils.contains('PACKAGECONFIG', 'openssl', 'n
 CVE_STATUS[CVE-2025-10966] = "${@bb.utils.contains('PACKAGECONFIG', 'openssl', 'not-applicable-config: applicable only with wolfssl','unpatched',d)}"
 CVE_STATUS[CVE-2026-8924] = "not-applicable-config: public suffix list support is disabled by the recipe with --without-libpsl"
 CVE_STATUS[CVE-2026-10536] = "${@bb.utils.contains('PACKAGECONFIG', 'nghttp2', 'unpatched', 'not-applicable-config: applicable only with HTTP/2', d)}"
-CVE_STATUS[CVE-2026-8458] = "${@bb.utils.contains('PACKAGECONFIG', 'krb5 negotiate-auth', 'unpatched', 'not-applicable-config: applicable only with GSS-API-backed Negotiate authentication', d)}"
 CVE_STATUS[CVE-2026-9547] = "not-applicable-config: vulnerable libssh backend is not enabled by the recipe"
 CVE_STATUS[CVE-2026-82209] = "not-applicable-config: public suffix list support is disabled by the recipe with --without-libpsl"
 CVE_STATUS[CVE-2026-12064] = "${@bb.utils.contains('PACKAGECONFIG', 'libssh2', 'unpatched', 'not-applicable-config: SCP/SFTP support is not enabled in PACKAGECONFIG', d)}"
-- 
2.50.1

