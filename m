Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.710.1796836941185436794
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 09:22:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=Fd8J7X4e;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-256628-2026120917221710c068eac400020787-irz7mw@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 2026120917221710c068eac400020787
        for <openembedded-core@lists.openembedded.org>;
        Wed, 09 Dec 2026 18:22:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=D5N/IH+KTSXpA02E32ZSemW4mnqZ5/QX6zcSeGhtE58=;
 b=Fd8J7X4eVOFvpTMHFxlwmntejWTEnaULTXDGlT4UdsdFI3b98Q+I7SbYbe95O3qjgPk+d0
 l9LpR1gsM/niXvQp62iDo+94Rdu2aX+BXkQ9/u2czUBTYcO1y/7WXq5r8wNVh1dclzLzhi5t
 vEB9YuJT+6RD0OXx9khTawCHqdK8AFBMufZeVnABb50Kv/CfWp2J5rMwnkWH4DVcYj+az89s
 UQitKNBIpPpDLi3xsY7yQAQLVPPAPvKKNsTZvNL6wGUsyVmZmvIzgvAIdvpZlkgGICH/JnS7
 Npj2C9LIBm1h/lqUZ6zB1k4so/sjGObPQ07nfDzSHTzTO75v48go4EeQ==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] curl: upgrade 8.23.0 -> 8.24.0
Date: Wed,  9 Dec 2026 18:22:13 +0100
Message-ID: <20261209172213.1386359-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 17:22:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252397
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Changes:
* NTLM: drop support
* openssl: remove the common name fallback
* removed local crypto implementations

Security fixes:
* CVE-2026-125700: borrowed header list duphandle
* CVE-2026-125701: HTTP/2 proxy CONNECT leaks auth to HTTP/3 origin
* CVE-2026-124335: schannel refcount UAF
* CVE-2026-124334: SCP upload failure ignored
* CVE-2026-124333: pinning bypass with TLS early data
* CVE-2026-124332: Schannel user-specified TLS 1.3 is ignored in old Windows
* CVE-2026-115529: Schannel TLS auto client session resumption
* CVE-2026-115528: wolfSSL TLS connect without cert
* CVE-2026-111951: curl -OJ truncate without filename
* CVE-2026-111954: upload reader failed redirect UAF
* CVE-2026-111953: GnuTLS SecTrust OCSP staple bypass
* CVE-2026-111952: OpenSSL provider use-after-free again
* CVE-2026-111484: OpenSSL with SecTrust accepts bad OCSP staples
* CVE-2026-111950: TLS session cache diff scheme reuse
* CVE-2026-111878: OpenSSL provider UAF on TLS shutdown
* CVE-2026-111483: GnuTLS accepts non-successful OCSP staple
* CVE-2026-111482: libssh2 known hosts prefix match
* CVE-2026-111481: server-set cookie still aborts cookie jar load
* CVE-2026-111480: pause UAF from within callback

Release links: [1]
Release blog: [2]

[1] https://github.com/curl/curl/releases/tag/curl-8_24_0
[2] https://daniel.haxx.se/blog/2026/12/09/curl-8-24-0/

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-support/curl/{curl_8.23.0.bb => curl_8.24.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/curl/{curl_8.23.0.bb => curl_8.24.0.bb} (98%)

diff --git a/meta/recipes-support/curl/curl_8.23.0.bb b/meta/recipes-support/curl/curl_8.24.0.bb
similarity index 98%
rename from meta/recipes-support/curl/curl_8.23.0.bb
rename to meta/recipes-support/curl/curl_8.24.0.bb
index ad0ad408a16..d83de7f8de5 100644
--- a/meta/recipes-support/curl/curl_8.23.0.bb
+++ b/meta/recipes-support/curl/curl_8.24.0.bb
@@ -20,7 +20,7 @@ SRC_URI:append:class-nativesdk = " \
     file://environment.d-curl.sh \
 "
 
-SRC_URI[sha256sum] = "8dadd7d2536a314f982ad05a651b713f426bf7d02cc2c76cffb9796f2218e6c5"
+SRC_URI[sha256sum] = "fc2186817a3966cc99567da5d7284bcd5ed0538d654a634f666ebeeeebe4b174"
 
 # Curl has used many names over the years...
 CVE_PRODUCT = "haxx:curl haxx:libcurl curl:curl curl:libcurl libcurl:libcurl daniel_stenberg:curl"
