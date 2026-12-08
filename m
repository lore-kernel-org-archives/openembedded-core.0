Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8974.1796722384678592290
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 01:33:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=Eq9V7Ase;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=49739; q=dns/txt;
  s=iport01; t=1796722384; x=1797931984;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=gbXT1733+dnohESBMNdb1tLtRFDEwU34IkCT5BazlM0=;
  b=Eq9V7Ase+TqbwnfV44rTqa7GkELMnNWLcHtyXOiM8yItCS7PEuF1gd5P
   oqhHEOMOb832fH3sY5a+V1gti6S/j39WfxC0Gaf2egY2nfvWRikYdzW1i
   FX6QrcBPSOkURTi/HFib/fkAFNeM9k14T55fUU0dT82cOp4W2k1I5qujG
   xnqjFgECyPOsRL7cT8dmNE9xo7XLF7Cc7gCtedcZ9MCDmys2jqxZLusmO
   27Kgz2SaQHlMrYvSjPrPHjaC448wBfYwFuQTR3SMGzvs/Ckrfd/KffOp0
   Lqg8JrCQUrtU7uNVGqPsVwBz3S0O4g3To+j1wYnBxjiL7MDAzDr6wOXUC
   w==;
X-CSE-ConnectionGUID: FuHNpkjkT8auEpsIlVIG/w==
X-CSE-MsgGUID: oxGJJX3/SMyK5IpDDoRS2A==
X-IPAS-Result: =?us-ascii?q?A0DQAgBBzhdr/9BK/pBaglmCV3VgQ0mWTQOBE4FriGiFa?=
 =?us-ascii?q?4xZFIFqDwEBAQ9EDQQBAYUFAo4kAiY1CA4BAgQDAgMBAQEBAQEBAQEBAQEKA?=
 =?us-ascii?q?QEFAQEBAgEHBYEOE4ZPDZASAQIBAxoBDAsBGAEtEBwDAQIZFisZCggQCYMCA?=
 =?us-ascii?q?YI6AzcDEQa5dBs3gXkzgQGDKQE/AgJAAVDbMwELFAGBOIVCiCddGAGCBIJ6J?=
 =?us-ascii?q?xsbgXKBFYJ0doEFgRpCAgGBJiABAmaFdgSCDRWBDIFUGAaGG4Y+GgKBSIMGh?=
 =?us-ascii?q?m1IgR4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBK?=
 =?us-ascii?q?yZdASGBBoF2AoJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VD?=
 =?us-ascii?q?GcLGgVhCAINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQdoGA1IE?=
 =?us-ascii?q?Sw3FRkEPm4HlRt4gWM9BQEBAQ0IGygBBwkaCgEHIgEBIFsEEgcCBkgeBSYMC?=
 =?us-ascii?q?wEBBCmPGQmDSAMakAKCIaAgcQoog3uMJYNei2eFdhozhVulGAuYfY4LhAuRL?=
 =?us-ascii?q?zIYA02Ea4FpATqBWXAVgyIJFjQZD44uCwuDYIRQgXDHeSInMgIJMgEBBwIHD?=
 =?us-ascii?q?gMLgWiQAAElAgKBVgEB?=
IronPort-Data: A9a23:nivNjq84fbMJpgMDHDI5DrUD/3+TJUtcMsCJ2f8bNWPcYEJGY0x3y
 jYbUT/XPvjfZTfxf9x3ad61phhVv8PUz9NhTVNvrHpEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDpEs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kYIK0+4uV1Al0e/
 OE1MCssai6iqKWplefTpulE3qzPLeHiMZlavjRryivUSK55B5vCWK7No9Rf2V/chOgXQaqYP
 ZdFL2UzKk6YM3WjOX9PYH46tOuri332cixRgFmUvqEwpWPUyWSd1ZCzaoSOJ4LUHq25mG6ft
 k3k3VSiRSo/Jf/C6CKp3nWWvbXmyHaTtIU6UefQGuRRqFqLy2oeDRcbWVe2rbyyjVSzc9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHslgYVRt54C+cz8gKA0OzY7hjxLnkDRzhHLtchssA/QRQx0
 16NkpXnH1RSXKa9QH+Hs7PRpjSoNG1NcikJZDQPSk0O5NyLTJwPsy8jh+1LSMad5uAZ0xmpq
 9xWhEDSX4kusPM=
IronPort-HdrOrdr: A9a23:s5mq7KtULoh8vcphUaAng1Gw7skDVNV00zEX/kB9WHVpmwKj+P
 xG+85rsiMc5wxxZJhNo7290ey7MBHhHP1OkO0s1MmZPDUO0VHAROoJ0WKh+UyEJ8SUzIBgPM
 lbH5SWcOeAbmRSvILd/BSyFcomzZ2s9aClgvqb8lJWJDsaDZ2JK2xCe36m+oocfng+OaYE
X-Talos-CUID: 9a23:J6NeGmN5+oWwMO5DdjRH0lYXGMMZInTA4W/LAkuGKEkuV+jA
X-Talos-MUID: 9a23:MDGmbAXFedg2oKvq/Dj8qxNABJwv2IG/Kx0sibkqvPO/bwUlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="62635663"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 08 Dec 2026 09:32:52 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id 52D571800026B;
	Tue,  8 Dec 2026 09:32:52 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id E1CE1CBF201; Tue,  8 Dec 2026 01:32:50 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	paul@pbarker.dev,
	Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][wrynose][PATCH v3 2/3] curl: fix CVE-2026-11564
Date: Tue,  8 Dec 2026 01:32:46 -0800
Message-Id: <20261208093247.906636-2-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261208093247.906636-1-dkelaiya@cisco.com>
References: <20261208093247.906636-1-dkelaiya@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 09:33:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252250
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Reinitialize native CA selection from the saved SSL options for each
transfer, so switching an easy handle to custom CA material stops
retaining the native platform store [1][2].

Include the origin-aware TLS prerequisite [3]. Adapt its initial-origin
tracking to curl 8.19.0 while preserving the client certificate, key,
SRP and pinned-key restrictions. This keeps the upstream automatic
client-certificate origin check without importing the peer refactor.

Include custom proxy CA blob tracking [4] and the corrected successful
CA-option tracking [5]. Keep NULL as an explicit custom choice so it
does not restore a disabled default CA bundle, path or native store.
Omit the earlier prerequisite reverted by [5].

Include case-sensitive IPv6 zone comparison [6] and initial-origin
inheritance for pushed HTTP/2 handles [7]. Deep-copy the owned snapshot
before push setup and discard the new handle if allocation fails.

Extend unit3303 for origin/proxy CA resets, explicit NULL choices,
case-only zone changes, push-origin ownership and fresh-transfer state.

[1] https://github.com/curl/curl/commit/d69bfad3fa3daf5e72331f6870667607828d5891
[2] https://curl.se/docs/CVE-2026-11564.html
[3] https://github.com/curl/curl/commit/d3391229b0a0eb04f1ffe85f1483a890c5e00009
[4] https://github.com/curl/curl/commit/c46a7913e537381313a9a31e609530280379cb0b
[5] https://github.com/curl/curl/commit/9a6d4ffc1b6c184fb2ec7c6e4879c835cb367689
[6] https://github.com/curl/curl/commit/2bdaf35e72e1c0ddd4bf572c7b80123c57074cdd
[7] https://github.com/curl/curl/commit/0f3682e1e30e1b5e04e4b1cfb195eab0e2d85ced

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
Changes in v3:
- Apply the initial-origin checks omitted from v2 using the older
  connection template, without importing the Curl_peer refactor.
- Restrict client certificates, keys, SRP and pinned keys to the initial
  origin, including opt-in automatic client certificate selection.
- Track custom proxy CA blobs and retain explicit NULL CA choices,
  following upstream's correction instead of its reverted prerequisite.
- Compare unresolved IPv6 zone names case-sensitively.
- Copy the parent's initial origin for pushed HTTP/2 handles, with
  independent ownership and allocation-failure cleanup.
- Extend unit3303 for CA reset, NULL choices, origin changes, proxy,
  push-origin ownership and handle reuse.
- Refresh HTTP/2 patch context after the share-reference fix.
---
 .../curl/CVE-2026-11564-dependent_p1.patch    |  42 ++
 .../curl/CVE-2026-11564-dependent_p2.patch    | 150 ++++++
 .../curl/CVE-2026-11564-dependent_p3.patch    | 284 +++++++++++
 .../curl/CVE-2026-11564-dependent_p4.patch    |  45 ++
 .../curl/CVE-2026-11564-dependent_p5.patch    | 122 +++++
 .../curl/curl/CVE-2026-11564.patch            | 478 ++++++++++++++++++
 meta/recipes-support/curl/curl_8.19.0.bb      |   6 +
 7 files changed, 1127 insertions(+)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p1.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p2.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p3.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p4.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p5.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564.patch

diff --git a/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p1.patch b/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p1.patch
new file mode 100644
index 0000000000..fa9f3d4e8f
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p1.patch
@@ -0,0 +1,42 @@
+From c46a7913e537381313a9a31e609530280379cb0b Mon Sep 17 00:00:00 2001
+From: Viktor Szakats <commit@vsz.me>
+Date: Fri, 15 May 2026 14:33:07 +0200
+Subject: [PATCH] setopt: fix to honor `CURLOPT_PROXY_CAINFO_BLOB` over Native
+ CA
+
+In AppleSecTrust or NativeCA-enabled builds, make sure override it when
+setting a custom `CURLOPT_PROXY_CAINFO_BLOB`.
+
+Reported-by: Joshua Rogers (Aisle Research)
+
+Follow-up to 1730407b74f41cfd33f189348be54d0504b7c291 #18279
+Follow-up to eefd03c572996e5de4dec4fe295ad6f103e0eefc #18703
+
+Closes #21631
+
+CVE: CVE-2026-11564
+Upstream-Status: Backport [https://github.com/curl/curl/commit/c46a7913e537381313a9a31e609530280379cb0b]
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/setopt.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/lib/setopt.c b/lib/setopt.c
+index 7e6960cd9c4e88531f13cde5bdb522cfb7f5b112..c9baf15d0b3fedd04f3db2564907502f62b6d1ac 100644
+--- a/lib/setopt.c
++++ b/lib/setopt.c
+@@ -2883,8 +2883,10 @@ static CURLcode setopt_blob(struct Curl_easy *data, CURLoption option,
+      * Specify entire PEM of the CA certificate
+      */
+ #ifdef USE_SSL
+-    if(Curl_ssl_supports(data, SSLSUPP_CAINFO_BLOB))
++    if(Curl_ssl_supports(data, SSLSUPP_CAINFO_BLOB)) {
++      s->proxy_ssl.custom_cablob = TRUE;
+       return Curl_setblobopt(&s->blobs[BLOB_CAINFO_PROXY], blob);
++    }
+ #endif
+     return CURLE_NOT_BUILT_IN;
+   case CURLOPT_PROXY_ISSUERCERT_BLOB:
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p2.patch b/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p2.patch
new file mode 100644
index 0000000000..9575fcfeb0
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p2.patch
@@ -0,0 +1,150 @@
+From 9a6d4ffc1b6c184fb2ec7c6e4879c835cb367689 Mon Sep 17 00:00:00 2001
+From: Jay Satiro <raysatiro@yahoo.com>
+Date: Wed, 30 Sep 2026 18:41:21 -0400
+Subject: [PATCH] Revert "setopt: clear the 'custom' CA booleans when set to
+ NULL"
+
+- Do not clear the bool indicating custom choice when NULL is passed as
+  the option value.
+
+This change affects how libcurl behaves when the NULL value is set for
+SSL CA options CURLOPT_CAINFO, CURLOPT_CAPATH, CURLOPT_CAINFO_BLOB,
+CURLOPT_PROXY_CAINFO, CURLOPT_PROXY_CAPATH, CURLOPT_PROXY_CAINFO_BLOB.
+
+Those options have a variable that tracks when they are set to determine
+whether or not to use a default value.
+
+Prior to this change, and since 5df33ef (precedes 8.22.0), if those
+options were set to NULL then the respective tracking variable would be
+set to false to indicate the user did not make a custom choice.
+
+Prior to 5df33ef, if those options were set to NULL then the respective
+tracking variable would be set to true to indicate the user did make a
+custom choice.
+
+This change effectively restores the behavior prior to 5df33ef because
+users may set the option value to NULL to indicate that they do not
+want the default value used. In other words, NULL is a valid custom
+choice and should not cause the option to revert to its default string.
+
+Bug: https://github.com/curl/curl/discussions/22614
+Reported-by: tawmoto@users.noreply.github.com
+
+Closes https://github.com/curl/curl/pull/23202
+
+CVE: CVE-2026-11564
+Upstream-Status: Backport [https://github.com/curl/curl/commit/9a6d4ffc1b6c184fb2ec7c6e4879c835cb367689]
+
+Backport Changes:
+- Kept curl 8.19.0's TRUE-on-NULL semantics instead of importing the
+  reverted prerequisite [1]. Mark custom choices only after successful
+  string or blob storage, including explicit NULL choices.
+- Used the older Curl_setstropt() string-array API instead of the
+  handle/STRING_* API and CURL_EASY_STR(). Blob storage is unchanged.
+
+[1] https://github.com/curl/curl/commit/5df33efab41c5888ac8d70c4546ba5f9b2d479aa
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ docs/libcurl/opts/CURLOPT_PROXY_CAINFO.md |  3 +-
+ lib/setopt.c                              | 36 +++++++++++++++--------
+ 2 files changed, 25 insertions(+), 14 deletions(-)
+
+diff --git a/docs/libcurl/opts/CURLOPT_PROXY_CAINFO.md b/docs/libcurl/opts/CURLOPT_PROXY_CAINFO.md
+index 3eb5af912ac2803c60c2cdd2a751d0d4090cf16d..b9c8247e6a5da04d6df30c73d13b7db920ecf655 100644
+--- a/docs/libcurl/opts/CURLOPT_PROXY_CAINFO.md
++++ b/docs/libcurl/opts/CURLOPT_PROXY_CAINFO.md
+@@ -51,8 +51,7 @@ The application does not have to keep the string around after setting this
+ option.
+ 
+ Using this option multiple times makes the last set string override the
+-previous ones. Set it to NULL to disable its use again and switches back to
+-internal default.
++previous ones. Set it to NULL to disable its use again.
+ 
+ The default value for this can be figured out with CURLINFO_CAINFO(3).
+ 
+diff --git a/lib/setopt.c b/lib/setopt.c
+index c9baf15d0b3fedd04f3db2564907502f62b6d1ac..1f699b5c4e09df4ef698f95a0c496e68857a2609 100644
+--- a/lib/setopt.c
++++ b/lib/setopt.c
+@@ -1814,8 +1814,10 @@ static CURLcode setopt_cptr_proxy(struct Curl_easy *data, CURLoption option,
+      * Set CA info SSL connection for proxy. Specify filename of the
+      * CA certificate
+      */
+-    s->proxy_ssl.custom_cafile = TRUE;
+-    return Curl_setstropt(&s->str[STRING_SSL_CAFILE_PROXY], ptr);
++    result = Curl_setstropt(&s->str[STRING_SSL_CAFILE_PROXY], ptr);
++    if(!result)
++      s->proxy_ssl.custom_cafile = TRUE;
++    return result;
+   case CURLOPT_PROXY_CRLFILE:
+     /*
+      * Set CRL file info for SSL connection for proxy. Specify filename of the
+@@ -1836,8 +1838,10 @@ static CURLcode setopt_cptr_proxy(struct Curl_easy *data, CURLoption option,
+ #ifdef USE_SSL
+     if(Curl_ssl_supports(data, SSLSUPP_CA_PATH)) {
+       /* This does not work on Windows. */
+-      s->proxy_ssl.custom_capath = TRUE;
+-      return Curl_setstropt(&s->str[STRING_SSL_CAPATH_PROXY], ptr);
++      result = Curl_setstropt(&s->str[STRING_SSL_CAPATH_PROXY], ptr);
++      if(!result)
++        s->proxy_ssl.custom_capath = TRUE;
++      return result;
+     }
+ #endif
+     return CURLE_NOT_BUILT_IN;
+@@ -1905,8 +1909,10 @@ static CURLcode setopt_cptr(struct Curl_easy *data, CURLoption option,
+     /*
+      * Set CA info for SSL connection. Specify filename of the CA certificate
+      */
+-    s->ssl.custom_cafile = TRUE;
+-    return Curl_setstropt(&s->str[STRING_SSL_CAFILE], ptr);
++    result = Curl_setstropt(&s->str[STRING_SSL_CAFILE], ptr);
++    if(!result)
++      s->ssl.custom_cafile = TRUE;
++    return result;
+   case CURLOPT_CAPATH:
+     /*
+      * Set CA path info for SSL connection. Specify directory name of the CA
+@@ -1915,8 +1921,10 @@ static CURLcode setopt_cptr(struct Curl_easy *data, CURLoption option,
+ #ifdef USE_SSL
+     if(Curl_ssl_supports(data, SSLSUPP_CA_PATH)) {
+       /* This does not work on Windows. */
+-      s->ssl.custom_capath = TRUE;
+-      return Curl_setstropt(&s->str[STRING_SSL_CAPATH], ptr);
++      result = Curl_setstropt(&s->str[STRING_SSL_CAPATH], ptr);
++      if(!result)
++        s->ssl.custom_capath = TRUE;
++      return result;
+     }
+ #endif
+     return CURLE_NOT_BUILT_IN;
+@@ -2884,8 +2892,10 @@ static CURLcode setopt_blob(struct Curl_easy *data, CURLoption option,
+      */
+ #ifdef USE_SSL
+     if(Curl_ssl_supports(data, SSLSUPP_CAINFO_BLOB)) {
+-      s->proxy_ssl.custom_cablob = TRUE;
+-      return Curl_setblobopt(&s->blobs[BLOB_CAINFO_PROXY], blob);
++      CURLcode result = Curl_setblobopt(&s->blobs[BLOB_CAINFO_PROXY], blob);
++      if(!result)
++        s->proxy_ssl.custom_cablob = TRUE;
++      return result;
+     }
+ #endif
+     return CURLE_NOT_BUILT_IN;
+@@ -2907,8 +2917,10 @@ static CURLcode setopt_blob(struct Curl_easy *data, CURLoption option,
+      */
+ #ifdef USE_SSL
+     if(Curl_ssl_supports(data, SSLSUPP_CAINFO_BLOB)) {
+-      s->ssl.custom_cablob = TRUE;
+-      return Curl_setblobopt(&s->blobs[BLOB_CAINFO], blob);
++      CURLcode result = Curl_setblobopt(&s->blobs[BLOB_CAINFO], blob);
++      if(!result)
++        s->ssl.custom_cablob = TRUE;
++      return result;
+     }
+ #endif
+     return CURLE_NOT_BUILT_IN;
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p3.patch b/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p3.patch
new file mode 100644
index 0000000000..464b9c6226
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p3.patch
@@ -0,0 +1,284 @@
+From d3391229b0a0eb04f1ffe85f1483a890c5e00009 Mon Sep 17 00:00:00 2001
+From: Stefan Eissing <stefan@eissing.org>
+Date: Wed, 20 May 2026 13:25:49 +0200
+Subject: [PATCH] vtls_config: adjust to origin
+
+When a transfer goes against another origin than the initial one, do not
+add the following to the ssl configuration: client cert, client key, srp
+user/pass, pinned key.
+
+Closes #21695
+
+CVE: CVE-2026-11564
+Upstream-Status: Backport [https://github.com/curl/curl/commit/d3391229b0a0eb04f1ffe85f1483a890c5e00009]
+
+Backport Changes:
+- Retained the SSL configuration structs and helpers in urldata.h and
+  vtls.c instead of moving them to vtls_config.h/vtls_config.c; no build
+  registry changes are needed.
+- Retained the older UserDefined ownership and connection-clone cleanup.
+  Omitted deep_copy bookkeeping and the per-primary init/cleanup API;
+  Curl_freeset() and free_primary_ssl_config() keep their existing
+  roles.
+- Replaced Curl_peer references with an owned initial-origin snapshot of
+  the parsed URL scheme, normalized hostname, effective port, IPv6 flag,
+  scope and unresolved zone. The older connection template supplies
+  these before cache matching and connection attachment.
+- Compared the original URL scheme, not the proxy-selected protocol or
+  connect-to destination. UNIX socket transport does not change the URL
+  origin, matching upstream Curl_peer_from_url().
+- Created the snapshot once per perform; cleared it in
+  Curl_pretransfer() and Curl_close(). Existing first_host is
+  initialized too late and the unrestricted-auth predicate has different
+  semantics.
+- Kept the existing unit3303 setup using two absent origins instead of
+  Curl_peer allocation and reference counting. Added parsed-origin and
+  reset regressions with the following CVE patch.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/transfer.c        |   2 +
+ lib/url.c             |   3 +-
+ lib/urldata.h         |   3 ++
+ lib/vtls/vtls.c       | 121 +++++++++++++++++++++++++++++++++++++-----
+ lib/vtls/vtls.h       |   6 ++-
+ tests/unit/unit3303.c |   2 +-
+ 6 files changed, 122 insertions(+), 15 deletions(-)
+
+diff --git a/lib/transfer.c b/lib/transfer.c
+index 9b5591326533414886aa7c962ce240d328d22418..9db3469c342790dc622514ecd70cc152c6261efa 100644
+--- a/lib/transfer.c
++++ b/lib/transfer.c
+@@ -72,6 +72,7 @@
+ #include "setopt.h"
+ #include "headers.h"
+ #include "bufref.h"
++#include "vtls/vtls.h"
+ 
+ #if !defined(CURL_DISABLE_HTTP) || !defined(CURL_DISABLE_SMTP) || \
+   !defined(CURL_DISABLE_IMAP)
+@@ -523,6 +524,7 @@ CURLcode Curl_pretransfer(struct Curl_easy *data)
+ #endif
+   data->state.httpreq = data->set.method;
+ 
++  Curl_ssl_easy_config_reset(data);
+   data->state.requests = 0;
+   data->state.followlocation = 0; /* reset the location-follow counter */
+   data->state.this_is_a_follow = FALSE; /* reset this */
+diff --git a/lib/url.c b/lib/url.c
+index 4a01bafae14ac1585571f10ab241fcc9c830db2b..11ba30587d8e27a117bc95f034871081725b6ef0 100644
+--- a/lib/url.c
++++ b/lib/url.c
+@@ -260,6 +260,7 @@ CURLcode Curl_close(struct Curl_easy **datap)
+ 
+   /* Close down all open SSL info and sessions */
+   Curl_ssl_close_all(data);
++  Curl_ssl_easy_config_reset(data);
+   Curl_safefree(data->state.first_host);
+   Curl_ssl_free_certinfo(data);
+ 
+@@ -3502,7 +3503,7 @@ static CURLcode url_find_or_create_conn(struct Curl_easy *data)
+ #endif
+ 
+   /* Complete the easy's SSL configuration for connection cache matching */
+-  result = Curl_ssl_easy_config_complete(data);
++  result = Curl_ssl_easy_config_complete(data, needle);
+   if(result)
+     goto out;
+ 
+diff --git a/lib/urldata.h b/lib/urldata.h
+index dce181d99d0d079466f38d8547863cf1768dd16d..78ef08af7198d246213cb1b080480e954b6994c2 100644
+--- a/lib/urldata.h
++++ b/lib/urldata.h
+@@ -932,7 +932,10 @@ struct urlpieces {
+ #define CREDS_OPTION 2 /* set with a CURLOPT_ */
+ #define CREDS_NETRC  3 /* found in netrc */
+ 
++struct ssl_origin;
++
+ struct UrlState {
++  struct ssl_origin *initial_ssl_origin;
+   /* buffers to store authentication data in, as parsed from input options */
+   struct curltime keeps_speed; /* for the progress meter really */
+ 
+diff --git a/lib/vtls/vtls.c b/lib/vtls/vtls.c
+index 6dcc67dccd4e1087d0c6722ab83b04f8d7ed64f9..f91b94d206092018a675e7c4b1a296970292162a 100644
+--- a/lib/vtls/vtls.c
++++ b/lib/vtls/vtls.c
+@@ -306,14 +306,95 @@ static void free_primary_ssl_config(struct ssl_primary_config *sslc)
+ #endif
+ }
+ 
+-CURLcode Curl_ssl_easy_config_complete(struct Curl_easy *data)
++struct ssl_origin {
++  const struct Curl_scheme *scheme;
++  char *hostname;
++  char *zoneid;
++  uint32_t scopeid;
++  int port;
++  bool ipv6;
++};
++
++void Curl_ssl_easy_config_reset(struct Curl_easy *data)
++{
++  struct ssl_origin *origin = data->state.initial_ssl_origin;
++  if(origin) {
++    curlx_free(origin->hostname);
++    curlx_free(origin->zoneid);
++    curlx_free(origin);
++    data->state.initial_ssl_origin = NULL;
++  }
++}
++
++static CURLcode ssl_same_origin(struct Curl_easy *data,
++                                const struct connectdata *origin,
++                                bool *same_origin)
++{
++  struct ssl_origin *initial = data->state.initial_ssl_origin;
++  char *zoneid = NULL;
++  uint32_t scopeid = 0;
++  CURLUcode uc;
++
++  /* Unit callers may have no origin. Like Curl_peer_equal(NULL, NULL),
++   * two absent origins compare equal. */
++  *same_origin = !origin && !initial;
++  if(!origin)
++    return CURLE_OK;
++
++#ifdef USE_IPV6
++  scopeid = origin->scope_id;
++#endif
++  if(origin->bits.ipv6_ip && !scopeid) {
++    uc = curl_url_get(data->state.uh, CURLUPART_ZONEID, &zoneid, 0);
++    if(uc == CURLUE_OUT_OF_MEMORY)
++      return CURLE_OUT_OF_MEMORY;
++  }
++
++  if(!initial) {
++    initial = curlx_calloc(1, sizeof(*initial));
++    if(!initial) {
++      curlx_free(zoneid);
++      return CURLE_OUT_OF_MEMORY;
++    }
++    initial->hostname = curlx_strdup(origin->host.name);
++    if(!initial->hostname) {
++      curlx_free(initial);
++      curlx_free(zoneid);
++      return CURLE_OUT_OF_MEMORY;
++    }
++    initial->scheme = origin->given;
++    initial->port = origin->remote_port;
++    initial->scopeid = scopeid;
++    initial->ipv6 = origin->bits.ipv6_ip;
++    initial->zoneid = zoneid;
++    data->state.initial_ssl_origin = initial;
++    *same_origin = TRUE;
++  }
++  else {
++    *same_origin = (initial->scheme == origin->given) &&
++      (initial->port == origin->remote_port) &&
++      (initial->ipv6 == origin->bits.ipv6_ip) &&
++      curl_strequal(initial->hostname, origin->host.name) &&
++      (initial->scopeid == scopeid) &&
++      (scopeid || curl_strequal(initial->zoneid, zoneid));
++    curlx_free(zoneid);
++  }
++  return CURLE_OK;
++}
++
++CURLcode Curl_ssl_easy_config_complete(struct Curl_easy *data,
++                                       const struct connectdata *origin)
+ {
+   struct ssl_config_data *sslc = &data->set.ssl;
++  bool same_origin;
++  CURLcode result = ssl_same_origin(data, origin, &same_origin);
+ #if defined(CURL_CA_PATH) || defined(CURL_CA_BUNDLE)
+   struct UserDefined *set = &data->set;
+-  CURLcode result;
+ #endif
+ 
++  if(result)
++    return result;
++
+   if(Curl_ssl_backend() != CURLSSLBACKEND_SCHANNEL) {
+ #if defined(USE_APPLE_SECTRUST) || defined(CURL_CA_NATIVE)
+     if(!sslc->custom_capath && !sslc->custom_cafile && !sslc->custom_cablob)
+@@ -343,20 +424,36 @@ CURLcode Curl_ssl_easy_config_complete(struct Curl_easy *data)
+   sslc->primary.cipher_list13 = data->set.str[STRING_SSL_CIPHER13_LIST];
+   sslc->primary.signature_algorithms =
+     data->set.str[STRING_SSL_SIGNATURE_ALGORITHMS];
+-  sslc->primary.pinned_key = data->set.str[STRING_SSL_PINNEDPUBLICKEY];
+-  sslc->primary.cert_blob = data->set.blobs[BLOB_CERT];
+   sslc->primary.ca_info_blob = data->set.blobs[BLOB_CAINFO];
+   sslc->primary.curves = data->set.str[STRING_SSL_EC_CURVES];
++  if(same_origin) {
++    sslc->primary.pinned_key = data->set.str[STRING_SSL_PINNEDPUBLICKEY];
++    sslc->primary.cert_blob = data->set.blobs[BLOB_CERT];
++    sslc->primary.cert_type = data->set.str[STRING_CERT_TYPE];
++    sslc->primary.key = data->set.str[STRING_KEY];
++    sslc->primary.key_type = data->set.str[STRING_KEY_TYPE];
++    sslc->primary.key_passwd = data->set.str[STRING_KEY_PASSWD];
++    sslc->primary.clientcert = data->set.str[STRING_CERT];
++    sslc->primary.key_blob = data->set.blobs[BLOB_KEY];
++#ifdef USE_TLS_SRP
++    sslc->primary.username = data->set.str[STRING_TLSAUTH_USERNAME];
++    sslc->primary.password = data->set.str[STRING_TLSAUTH_PASSWORD];
++#endif
++  }
++  else {
++    sslc->primary.pinned_key = NULL;
++    sslc->primary.cert_blob = NULL;
++    sslc->primary.cert_type = NULL;
++    sslc->primary.key = NULL;
++    sslc->primary.key_type = NULL;
++    sslc->primary.key_passwd = NULL;
++    sslc->primary.clientcert = NULL;
++    sslc->primary.key_blob = NULL;
+ #ifdef USE_TLS_SRP
+-  sslc->primary.username = data->set.str[STRING_TLSAUTH_USERNAME];
+-  sslc->primary.password = data->set.str[STRING_TLSAUTH_PASSWORD];
++    sslc->primary.username = NULL;
++    sslc->primary.password = NULL;
+ #endif
+-  sslc->primary.cert_type = data->set.str[STRING_CERT_TYPE];
+-  sslc->primary.key = data->set.str[STRING_KEY];
+-  sslc->primary.key_type = data->set.str[STRING_KEY_TYPE];
+-  sslc->primary.key_passwd = data->set.str[STRING_KEY_PASSWD];
+-  sslc->primary.clientcert = data->set.str[STRING_CERT];
+-  sslc->primary.key_blob = data->set.blobs[BLOB_KEY];
++  }
+ 
+ #ifndef CURL_DISABLE_PROXY
+   sslc = &data->set.proxy_ssl;
+diff --git a/lib/vtls/vtls.h b/lib/vtls/vtls.h
+index b9335bbf18598bb2af2ed387734e11381a2132ff..89657ebf5241eb2469048daae1069ac4e3546e4a 100644
+--- a/lib/vtls/vtls.h
++++ b/lib/vtls/vtls.h
+@@ -110,7 +110,11 @@ void Curl_ssl_easy_config_init(struct Curl_easy *data);
+  * Init the `data->set.ssl` and `data->set.proxy_ssl` for
+  * connection matching use.
+  */
+-CURLcode Curl_ssl_easy_config_complete(struct Curl_easy *data);
++CURLcode Curl_ssl_easy_config_complete(struct Curl_easy *data,
++                                       const struct connectdata *origin);
++
++/* Forget the initial TLS origin before another perform() or cleanup. */
++void Curl_ssl_easy_config_reset(struct Curl_easy *data);
+ 
+ /**
+  * Init SSL configs (main + proxy) for a new connection from the easy handle.
+diff --git a/tests/unit/unit3303.c b/tests/unit/unit3303.c
+index 41bced542d629be7fad308ad5ba94731ae01fc02..9cfc631fa803ea360305377b23f89e008b212fb7 100644
+--- a/tests/unit/unit3303.c
++++ b/tests/unit/unit3303.c
+@@ -56,7 +56,7 @@ static CURLcode test_unit3303(const char *arg)
+     curl_easy_setopt(curl, CURLOPT_SSLCERTTYPE, "PEM");
+     curl_easy_setopt(curl, CURLOPT_SSLKEYTYPE, "PEM");
+ 
+-    if(Curl_ssl_easy_config_complete((struct Curl_easy *)curl)) {
++    if(Curl_ssl_easy_config_complete((struct Curl_easy *)curl, NULL)) {
+       curl_easy_cleanup(curl);
+       curl_global_cleanup();
+       goto unit_test_abort;
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p4.patch b/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p4.patch
new file mode 100644
index 0000000000..6c2cc85410
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p4.patch
@@ -0,0 +1,45 @@
+From 2bdaf35e72e1c0ddd4bf572c7b80123c57074cdd Mon Sep 17 00:00:00 2001
+From: Stefan Eissing <stefan@eissing.org>
+Date: Tue, 29 Sep 2026 12:31:54 +0200
+Subject: [PATCH] peer: compare zoneid case sensitive
+
+As interface lookups are case-sensitive, peer compare must also treat
+those strings as such.
+
+Add tests.
+
+reported-by: Joshua Rogers
+
+Closes https://github.com/curl/curl/pull/23164
+
+CVE: CVE-2026-11564
+Upstream-Status: Backport [https://github.com/curl/curl/commit/2bdaf35e72e1c0ddd4bf572c7b80123c57074cdd]
+
+Backport Changes:
+- Applied the comparison to the owned origin snapshot in vtls.c;
+  curl 8.19.0 has no Curl_peer or peer.c.
+- Used the existing NULL-safe, case-sensitive Curl_safecmp() helper
+  instead of adding peer_same_zoneid(). DNS comparison is unchanged.
+- Adapted upstream unit2413 coverage to unit3303 with the final CVE
+  patch, including a case-only unresolved-zone change.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/vtls/vtls.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/vtls/vtls.c b/lib/vtls/vtls.c
+index f91b94d206092018a675e7c4b1a296970292162a..460c1bb2c44911c6691daf2e45d93bfde1057857 100644
+--- a/lib/vtls/vtls.c
++++ b/lib/vtls/vtls.c
+@@ -376,7 +376,7 @@ static CURLcode ssl_same_origin(struct Curl_easy *data,
+       (initial->ipv6 == origin->bits.ipv6_ip) &&
+       curl_strequal(initial->hostname, origin->host.name) &&
+       (initial->scopeid == scopeid) &&
+-      (scopeid || curl_strequal(initial->zoneid, zoneid));
++      (scopeid || Curl_safecmp(initial->zoneid, zoneid));
+     curlx_free(zoneid);
+   }
+   return CURLE_OK;
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p5.patch b/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p5.patch
new file mode 100644
index 0000000000..d6ce7edf37
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-11564-dependent_p5.patch
@@ -0,0 +1,122 @@
+From 0f3682e1e30e1b5e04e4b1cfb195eab0e2d85ced Mon Sep 17 00:00:00 2001
+From: Stefan Eissing <stefan@eissing.org>
+Date: Mon, 9 Nov 2026 13:33:30 +0100
+Subject: [PATCH] http2: set initial origin for pushed streams
+
+Set the intial origin of a PUSHed easy handle to the initial origin of
+its "parent" request.
+
+Anthropic's OSS Scanner issue ANT-2026-GWWR5BEW
+
+Fixes #23818
+Closes #23843
+
+CVE: CVE-2026-11564
+Upstream-Status: Backport [https://github.com/curl/curl/commit/0f3682e1e30e1b5e04e4b1cfb195eab0e2d85ced]
+
+Backport Changes:
+- Replaced Curl_peer_link() with an owned copy of the older origin
+  snapshot. Duplicated the hostname and optional unresolved zone while
+  retaining the scheme, port, IPv6 flag and scope.
+- Added the copy helper to vtls.c/vtls.h and included vtls.h in http2.c.
+  The helper is available for HTTP/2 builds without SSL as well.
+- Copied before HTTP/2 setup and closed the new handle on allocation
+  failure. Replace destination state only after the complete copy;
+  self-copy is a no-op; a source with no origin clears the destination.
+- Exercised the actual helper, replacement, independent ownership,
+  parent cleanup and redirected credentials in unit3303 with the final
+  CVE patch. Ordinary public handle duplication remains unchanged.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/http2.c     |  5 +++++
+ lib/vtls/vtls.c | 35 +++++++++++++++++++++++++++++++++++
+ lib/vtls/vtls.h |  4 ++++
+ 3 files changed, 44 insertions(+)
+
+diff --git a/lib/http2.c b/lib/http2.c
+index 5e276e271818d9918d06a273536de6e429c15546..290ef2f39a0b0342f0c782567d70cb2e18aa2b20 100644
+--- a/lib/http2.c
++++ b/lib/http2.c
+@@ -46,6 +46,7 @@
+ #include "bufref.h"
+ #include "curlx/dynbuf.h"
+ #include "headers.h"
++#include "vtls/vtls.h"
+ #include "curl_share.h"
+ 
+ #if (NGHTTP2_VERSION_NUM < 0x010c00)
+@@ -708,6 +709,10 @@
+   struct Curl_easy *second = curl_easy_duphandle(data);
+   if(second) {
+     struct h2_stream_ctx *second_stream;
++    if(Curl_ssl_easy_config_clone_origin(second, data)) {
++      (void)Curl_close(&second);
++      return NULL;
++    }
+     http2_data_setup(cf, second, &second_stream);
+     second->state.priority.weight = data->state.priority.weight;
+     if(data->share)
+diff --git a/lib/vtls/vtls.c b/lib/vtls/vtls.c
+index 460c1bb2c44911c6691daf2e45d93bfde1057857..620cc261dcf48128ecf63b49bebecc4f4c24bb40 100644
+--- a/lib/vtls/vtls.c
++++ b/lib/vtls/vtls.c
+@@ -326,6 +326,41 @@ void Curl_ssl_easy_config_reset(struct Curl_easy *data)
+   }
+ }
+ 
++CURLcode Curl_ssl_easy_config_clone_origin(struct Curl_easy *dst,
++                                           const struct Curl_easy *src)
++{
++  const struct ssl_origin *origin = src->state.initial_ssl_origin;
++  struct ssl_origin *copy = NULL;
++
++  if(dst == src)
++    return CURLE_OK;
++  if(origin) {
++    copy = curlx_malloc(sizeof(*copy));
++    if(!copy)
++      return CURLE_OUT_OF_MEMORY;
++    *copy = *origin;
++    copy->hostname = NULL;
++    copy->zoneid = NULL;
++    copy->hostname = curlx_strdup(origin->hostname);
++    if(!copy->hostname)
++      goto out;
++    if(origin->zoneid) {
++      copy->zoneid = curlx_strdup(origin->zoneid);
++      if(!copy->zoneid)
++        goto out;
++    }
++  }
++  Curl_ssl_easy_config_reset(dst);
++  dst->state.initial_ssl_origin = copy;
++  return CURLE_OK;
++
++out:
++  curlx_free(copy->hostname);
++  curlx_free(copy->zoneid);
++  curlx_free(copy);
++  return CURLE_OUT_OF_MEMORY;
++}
++
+ static CURLcode ssl_same_origin(struct Curl_easy *data,
+                                 const struct connectdata *origin,
+                                 bool *same_origin)
+diff --git a/lib/vtls/vtls.h b/lib/vtls/vtls.h
+index 89657ebf5241eb2469048daae1069ac4e3546e4a..84a370896aab6c06abfb82c5e904881b9b96cf89 100644
+--- a/lib/vtls/vtls.h
++++ b/lib/vtls/vtls.h
+@@ -116,6 +116,10 @@ CURLcode Curl_ssl_easy_config_complete(struct Curl_easy *data,
+ /* Forget the initial TLS origin before another perform() or cleanup. */
+ void Curl_ssl_easy_config_reset(struct Curl_easy *data);
+ 
++/* Inherit the original TLS origin when creating a pushed handle. */
++CURLcode Curl_ssl_easy_config_clone_origin(struct Curl_easy *dst,
++                                           const struct Curl_easy *src);
++
+ /**
+  * Init SSL configs (main + proxy) for a new connection from the easy handle.
+  */
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl/CVE-2026-11564.patch b/meta/recipes-support/curl/curl/CVE-2026-11564.patch
new file mode 100644
index 0000000000..bd219e69a0
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-11564.patch
@@ -0,0 +1,478 @@
+From d69bfad3fa3daf5e72331f6870667607828d5891 Mon Sep 17 00:00:00 2001
+From: Stefan Eissing <stefan@eissing.org>
+Date: Mon, 8 Jun 2026 10:11:30 +0200
+Subject: [PATCH] ssl native_ca_store: always reinit
+
+Add bit `native_ca_store_opt` to keep the setting of
+CURLOPT_(PROXY_)SSL_OPTIONS and use that to calculate every easy
+transfer if a native CA store shall be used or not.
+
+This avoids `native_ca_store` getting stuck on TRUE after being set
+once.
+
+Closes #21902
+
+CVE: CVE-2026-11564
+Upstream-Status: Backport [https://github.com/curl/curl/commit/d69bfad3fa3daf5e72331f6870667607828d5891]
+
+Backport Changes:
+- Applied the option-completion helper in lib/vtls/vtls.c because curl
+  8.19.0 has no vtls_config.c.
+- Passed the prerequisite's equivalent URL-origin comparison result
+  instead of Curl_peer pointers. Retained the initial-origin and
+  explicit-opt-in conditions for automatic client certificates; the
+  unchanged proxy origin uses TRUE, equivalent to two NULL peers.
+- Extended unit3303 for origin/proxy CA file, path and blob resets,
+  native-CA opt-in and explicit NULL choices. NULL keeps the custom
+  flag and does not restore the disabled default or native trust.
+- Added checks for redirected credentials, DNS case, ports, schemes,
+  IPv6 scopes and case-sensitive unresolved zones, proxy opt-in,
+  unrestricted-auth isolation and a new perform's origin reset.
+- Exercised the actual pushed-origin copy helper with existing and
+  absent destination/source snapshots, self-copy, independent ownership
+  and parent cleanup. Checked hostname and unresolved-zone copies and
+  suppression of credentials after a pushed-handle redirect.
+- These target-version regressions test configuration state without
+  requiring platform handshakes or an HTTP/2 push server.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/doh.c             |   3 +-
+ lib/setopt.c          |  20 +--
+ lib/vtls/vtls.c       |  23 ++++
+ tests/unit/unit3303.c | 310 ++++++++++++++++++++++++++++++++++++++++++
+ 4 files changed, 337 insertions(+), 19 deletions(-)
+
+diff --git a/lib/doh.c b/lib/doh.c
+index 4488d422b12cd93b8824cc689ef7ab75be8f80f9..80da94b1bf2cd6f51a6c644f5d0a15e2127e45e6 100644
+--- a/lib/doh.c
++++ b/lib/doh.c
+@@ -397,7 +397,8 @@ static CURLcode doh_probe_run(struct Curl_easy *data,
+   }
+ 
+   (void)curl_easy_setopt(doh, CURLOPT_SSL_OPTIONS,
+-                         (long)data->set.ssl.primary.ssl_options);
++                         ((long)data->set.ssl.primary.ssl_options &
++                           ~CURLSSLOPT_AUTO_CLIENT_CERT));
+ 
+   doh->state.internal = TRUE;
+   doh->master_mid = data->mid; /* master transfer of this one */
+diff --git a/lib/setopt.c b/lib/setopt.c
+index 1f699b5c4e09df4ef698f95a0c496e68857a2609..e82eb29b07ef98af90048f9813fa964a8df65510 100644
+--- a/lib/setopt.c
++++ b/lib/setopt.c
+@@ -407,22 +407,6 @@ static CURLcode setopt_RTSP_REQUEST(struct Curl_easy *data, long arg)
+ }
+ #endif /* !CURL_DISABLE_RTSP */
+ 
+-#ifdef USE_SSL
+-static void set_ssl_options(struct ssl_config_data *ssl,
+-                            struct ssl_primary_config *config,
+-                            long arg)
+-{
+-  config->ssl_options = (unsigned char)(arg & 0xff);
+-  ssl->enable_beast = !!(arg & CURLSSLOPT_ALLOW_BEAST);
+-  ssl->no_revoke = !!(arg & CURLSSLOPT_NO_REVOKE);
+-  ssl->no_partialchain = !!(arg & CURLSSLOPT_NO_PARTIALCHAIN);
+-  ssl->revoke_best_effort = !!(arg & CURLSSLOPT_REVOKE_BEST_EFFORT);
+-  ssl->native_ca_store = !!(arg & CURLSSLOPT_NATIVE_CA);
+-  ssl->auto_client_cert = !!(arg & CURLSSLOPT_AUTO_CLIENT_CERT);
+-  ssl->earlydata = !!(arg & CURLSSLOPT_EARLYDATA);
+-}
+-#endif
+-
+ static CURLcode setopt_long_bool(struct Curl_easy *data, CURLoption option,
+                                  long arg)
+ {
+@@ -1002,11 +986,11 @@ static CURLcode setopt_long_ssl(struct Curl_easy *data, CURLoption option,
+       s->use_ssl = (unsigned char)arg;
+     break;
+   case CURLOPT_SSL_OPTIONS:
+-    set_ssl_options(&s->ssl, &s->ssl.primary, arg);
++    s->ssl.primary.ssl_options = (unsigned char)(arg & 0xff);
+     break;
+ #ifndef CURL_DISABLE_PROXY
+   case CURLOPT_PROXY_SSL_OPTIONS:
+-    set_ssl_options(&s->proxy_ssl, &s->proxy_ssl.primary, arg);
++    s->proxy_ssl.primary.ssl_options = (unsigned char)(arg & 0xff);
+     break;
+ #endif
+   case CURLOPT_SSL_ENABLE_NPN:
+diff --git a/lib/vtls/vtls.c b/lib/vtls/vtls.c
+index 620cc261dcf48128ecf63b49bebecc4f4c24bb40..7a7f3864c84e5ddcda9701fbcbf857321cd758e2 100644
+--- a/lib/vtls/vtls.c
++++ b/lib/vtls/vtls.c
+@@ -417,6 +417,24 @@ static CURLcode ssl_same_origin(struct Curl_easy *data,
+   return CURLE_OK;
+ }
+ 
++static void ssl_easy_config_compl_options(bool same_origin,
++                                          struct ssl_config_data *sslc)
++{
++  uint8_t options = sslc->primary.ssl_options;
++  /* If set via CURLOPT_(PROXY_)SSL_OPTIONS, we definitely use it.
++   * If not, we switch it on for supported backends if no custom
++   * ca settings exist. */
++  sslc->native_ca_store = !!(options & CURLSSLOPT_NATIVE_CA);
++  sslc->enable_beast = !!(options & CURLSSLOPT_ALLOW_BEAST);
++  sslc->no_partialchain = !!(options & CURLSSLOPT_NO_PARTIALCHAIN);
++  sslc->no_revoke = !!(options & CURLSSLOPT_NO_REVOKE);
++  sslc->revoke_best_effort = !!(options & CURLSSLOPT_REVOKE_BEST_EFFORT);
++  sslc->earlydata = !!(options & CURLSSLOPT_EARLYDATA);
++
++  sslc->auto_client_cert = same_origin &&
++                           !!(options & CURLSSLOPT_AUTO_CLIENT_CERT);
++}
++
+ CURLcode Curl_ssl_easy_config_complete(struct Curl_easy *data,
+                                        const struct connectdata *origin)
+ {
+@@ -430,6 +448,8 @@ CURLcode Curl_ssl_easy_config_complete(struct Curl_easy *data,
+   if(result)
+     return result;
+ 
++  ssl_easy_config_compl_options(same_origin, sslc);
++
+   if(Curl_ssl_backend() != CURLSSLBACKEND_SCHANNEL) {
+ #if defined(USE_APPLE_SECTRUST) || defined(CURL_CA_NATIVE)
+     if(!sslc->custom_capath && !sslc->custom_cafile && !sslc->custom_cablob)
+@@ -492,6 +512,9 @@ CURLcode Curl_ssl_easy_config_complete(struct Curl_easy *data,
+ 
+ #ifndef CURL_DISABLE_PROXY
+   sslc = &data->set.proxy_ssl;
++  /* no initial origin for proxy, it is not changed for redirects */
++  ssl_easy_config_compl_options(TRUE, sslc);
++
+   if(Curl_ssl_backend() != CURLSSLBACKEND_SCHANNEL) {
+ #if defined(USE_APPLE_SECTRUST) || defined(CURL_CA_NATIVE)
+     if(!sslc->custom_capath && !sslc->custom_cafile && !sslc->custom_cablob)
+diff --git a/tests/unit/unit3303.c b/tests/unit/unit3303.c
+index 9cfc631fa803ea360305377b23f89e008b212fb7..8a50973e036883e9a90b28f8082d6a1927eb0b79 100644
+--- a/tests/unit/unit3303.c
++++ b/tests/unit/unit3303.c
+@@ -26,6 +26,301 @@
+ 
+ #ifdef USE_SSL
+ #include "vtls/vtls.h"
++#include "url.h"
++#include "transfer.h"
++
++static void check_native_ca(CURLoption caoption, bool blobopt, bool proxy)
++{
++  CURL *curl = curl_easy_init();
++  struct Curl_easy *data;
++  struct ssl_config_data *sslc;
++  CURLoption options = proxy ? CURLOPT_PROXY_SSL_OPTIONS : CURLOPT_SSL_OPTIONS;
++  CURLcode result;
++  static char cert[] = "test CA data";
++  struct curl_blob blob = { cert, sizeof(cert), CURL_BLOB_COPY };
++
++  if(!curl) {
++    fail("easy handle allocation");
++    return;
++  }
++  data = (struct Curl_easy *)curl;
++  sslc = &data->set.ssl;
++#ifndef CURL_DISABLE_PROXY
++  if(proxy)
++    sslc = &data->set.proxy_ssl;
++#else
++  (void)proxy;
++#endif
++  if(blobopt)
++    result = curl_easy_setopt(curl, caoption, &blob);
++  else
++    result = curl_easy_setopt(curl, caoption, "custom-ca");
++  if(result == CURLE_NOT_BUILT_IN)
++    goto out;
++  fail_unless(result == CURLE_OK, "setting custom CA option");
++  if(result)
++    goto out;
++  if(blobopt)
++    fail_unless(sslc->custom_cablob, "CA blob marks a custom trust store");
++  else if(caoption == CURLOPT_CAINFO || caoption == CURLOPT_PROXY_CAINFO)
++    fail_unless(sslc->custom_cafile, "CA file marks a custom trust store");
++  else
++    fail_unless(sslc->custom_capath, "CA path marks a custom trust store");
++
++  /* Model a native store implicitly selected by a previous transfer. */
++  sslc->native_ca_store = TRUE;
++  fail_unless(!Curl_ssl_easy_config_complete(data, NULL),
++              "complete custom CA configuration");
++  fail_unless(!sslc->native_ca_store,
++              "custom CA must clear a previously selected native store");
++  fail_unless(!sslc->auto_client_cert,
++              "automatic client certificate selection defaults to off");
++
++  fail_unless(!curl_easy_setopt(curl, options,
++                                (long)(CURLSSLOPT_NATIVE_CA |
++                                       CURLSSLOPT_AUTO_CLIENT_CERT)),
++              "enable explicit native CA and client certificate selection");
++  fail_unless(!Curl_ssl_easy_config_complete(data, NULL),
++              "complete explicit native CA configuration");
++  fail_unless(sslc->native_ca_store, "explicit native CA must remain enabled");
++  fail_unless(sslc->auto_client_cert,
++              "same-origin explicit client cert opt-in");
++
++  fail_unless(!curl_easy_setopt(curl, options, 0L), "clear SSL options");
++  fail_unless(!Curl_ssl_easy_config_complete(data, NULL),
++              "complete cleared SSL options");
++  fail_unless(!sslc->native_ca_store, "native CA option must not stay set");
++  fail_unless(!sslc->auto_client_cert, "client cert opt-in must not stay set");
++
++  if(blobopt)
++    result = curl_easy_setopt(curl, caoption, (struct curl_blob *)NULL);
++  else
++    result = curl_easy_setopt(curl, caoption, (char *)NULL);
++  fail_unless(!result, "clear custom CA option");
++  fail_unless(!Curl_ssl_easy_config_complete(data, NULL),
++              "complete configuration after explicit NULL CA choice");
++  if(blobopt)
++    fail_unless(sslc->custom_cablob && !sslc->primary.ca_info_blob,
++                "NULL CA blob remains a custom choice");
++  else if(caoption == CURLOPT_CAINFO || caoption == CURLOPT_PROXY_CAINFO)
++    fail_unless(sslc->custom_cafile && !sslc->primary.CAfile,
++                "NULL CA file must not restore the default bundle");
++  else
++    fail_unless(sslc->custom_capath && !sslc->primary.CApath,
++                "NULL CA path must not restore the default directory");
++  fail_unless(!sslc->native_ca_store,
++              "explicit NULL CA choice must not restore native trust");
++out:
++  curl_easy_cleanup(curl);
++}
++
++static void check_origin(void)
++{
++  CURL *curl = curl_easy_init();
++  struct Curl_easy *data;
++  struct connectdata origin;
++  struct ssl_primary_config *primary;
++
++  if(!curl) {
++    fail("easy handle allocation");
++    return;
++  }
++  data = (struct Curl_easy *)curl;
++  memset(&origin, 0, sizeof(origin));
++  origin.scheme = origin.given = Curl_get_scheme("https");
++  origin.host.name = (char *)"first.example";
++  origin.remote_port = 443;
++  primary = &data->set.ssl.primary;
++  curl_easy_setopt(curl, CURLOPT_URL, "https://first.example/");
++  curl_easy_setopt(curl, CURLOPT_SSLCERT, "client.pem");
++  curl_easy_setopt(curl, CURLOPT_SSLKEY, "client.key");
++  curl_easy_setopt(curl, CURLOPT_SSLKEYTYPE, "PEM");
++  curl_easy_setopt(curl, CURLOPT_KEYPASSWD, "secret");
++  curl_easy_setopt(curl, CURLOPT_PINNEDPUBLICKEY, "sha256//test");
++  curl_easy_setopt(curl, CURLOPT_SSL_OPTIONS,
++                    (long)CURLSSLOPT_AUTO_CLIENT_CERT);
++#ifndef CURL_DISABLE_PROXY
++  curl_easy_setopt(curl, CURLOPT_PROXY_SSLCERT, "proxy.pem");
++  curl_easy_setopt(curl, CURLOPT_PROXY_SSL_OPTIONS,
++                    (long)CURLSSLOPT_AUTO_CLIENT_CERT);
++#endif
++
++  fail_unless(!Curl_ssl_easy_config_complete(data, &origin),
++              "capture initial origin before connection attachment");
++  fail_unless(primary->clientcert && primary->key && primary->key_passwd &&
++              primary->pinned_key && data->set.ssl.auto_client_cert,
++              "initial-origin TLS credentials must be retained");
++  origin.host.name = (char *)"FIRST.EXAMPLE";
++  fail_unless(!Curl_ssl_easy_config_complete(data, &origin) &&
++              primary->clientcert, "DNS host comparison is case insensitive");
++
++  origin.host.name = (char *)"other.example";
++  curl_easy_setopt(curl, CURLOPT_UNRESTRICTED_AUTH, 1L);
++  fail_unless(!Curl_ssl_easy_config_complete(data, &origin),
++              "complete foreign origin");
++  fail_unless(!primary->clientcert && !primary->key && !primary->key_type &&
++              !primary->key_passwd && !primary->cert_type &&
++              !primary->pinned_key && !data->set.ssl.auto_client_cert,
++              "foreign origin must not receive TLS credentials");
++#ifndef CURL_DISABLE_PROXY
++  fail_unless(data->set.proxy_ssl.primary.clientcert &&
++              data->set.proxy_ssl.auto_client_cert,
++              "origin redirects must preserve proxy TLS credentials");
++#endif
++  origin.host.name = (char *)"first.example";
++  fail_unless(!Curl_ssl_easy_config_complete(data, &origin) &&
++              primary->clientcert && data->set.ssl.auto_client_cert,
++              "returning to initial origin restores credentials");
++  origin.remote_port = 8443;
++  fail_unless(!Curl_ssl_easy_config_complete(data, &origin) &&
++              !primary->clientcert && !data->set.ssl.auto_client_cert,
++              "different origin port must not receive credentials");
++  origin.remote_port = 443;
++  origin.given = Curl_get_scheme("http");
++  fail_unless(!Curl_ssl_easy_config_complete(data, &origin) &&
++              !primary->clientcert, "different scheme is a foreign origin");
++  origin.given = Curl_get_scheme("https");
++
++  /* A new perform() must not inherit the previous request's origin. */
++  fail_unless(!Curl_pretransfer(data), "reset origin for another perform");
++  origin.host.name = (char *)"other.example";
++  fail_unless(!Curl_ssl_easy_config_complete(data, &origin) &&
++              primary->clientcert && data->set.ssl.auto_client_cert,
++              "new perform captures its own initial origin");
++
++#ifdef USE_IPV6
++  Curl_ssl_easy_config_reset(data);
++  origin.host.name = (char *)"fe80::1";
++  origin.bits.ipv6_ip = TRUE;
++  origin.scope_id = 1;
++  fail_unless(!Curl_ssl_easy_config_complete(data, &origin) &&
++              primary->clientcert, "capture IPv6 origin");
++  origin.scope_id = 2;
++  fail_unless(!Curl_ssl_easy_config_complete(data, &origin) &&
++              !primary->clientcert, "different IPv6 scope is foreign");
++  Curl_ssl_easy_config_reset(data);
++  origin.scope_id = 0;
++  data->state.uh = curl_url();
++  if(data->state.uh) {
++    curl_url_set(data->state.uh, CURLUPART_URL,
++                    "https://[fe80::1%25zone-one]/", 0);
++    fail_unless(!Curl_ssl_easy_config_complete(data, &origin) &&
++                primary->clientcert, "capture unresolved IPv6 zone");
++    curl_url_set(data->state.uh, CURLUPART_URL,
++                    "https://[fe80::1%25ZONE-ONE]/", 0);
++    fail_unless(!Curl_ssl_easy_config_complete(data, &origin) &&
++                !primary->clientcert && !data->set.ssl.auto_client_cert,
++                "unresolved IPv6 zones are case sensitive");
++    curl_url_set(data->state.uh, CURLUPART_URL,
++                    "https://[fe80::1%25zone-two]/", 0);
++    fail_unless(!Curl_ssl_easy_config_complete(data, &origin) &&
++                !primary->clientcert, "different unresolved zone is foreign");
++  }
++  else
++    fail("allocate URL for IPv6 zone test");
++#endif
++  curl_easy_cleanup(curl);
++}
++
++static void check_origin_copy(bool ipv6)
++{
++  CURL *parent = curl_easy_init();
++  CURL *child = NULL;
++  CURL *empty = NULL;
++  struct Curl_easy *p = (struct Curl_easy *)parent;
++  struct Curl_easy *c;
++  struct connectdata origin;
++  struct ssl_origin *saved;
++  const char *initial_host = ipv6 ? "fe80::1" : "first.example";
++  const char *other_host = ipv6 ? "fe80::2" : "other.example";
++
++  if(!parent) {
++    fail("allocate parent for origin copy");
++    return;
++  }
++  memset(&origin, 0, sizeof(origin));
++  origin.given = origin.scheme = Curl_get_scheme("https");
++  origin.host.name = (char *)initial_host;
++  origin.remote_port = 443;
++  origin.bits.ipv6_ip = ipv6;
++  curl_easy_setopt(parent, CURLOPT_SSLCERT, "client.pem");
++  curl_easy_setopt(parent, CURLOPT_SSLKEY, "client.key");
++  curl_easy_setopt(parent, CURLOPT_SSL_OPTIONS,
++                   (long)CURLSSLOPT_AUTO_CLIENT_CERT);
++  if(ipv6) {
++    p->state.uh = curl_url();
++    if(!p->state.uh) {
++      fail("allocate parent URL for origin copy");
++      goto out;
++    }
++    fail_unless(!curl_url_set(p->state.uh, CURLUPART_URL,
++                              "https://[fe80::1%25zone-one]/", 0),
++                "set parent unresolved zone");
++  }
++  fail_unless(!Curl_ssl_easy_config_complete(p, &origin),
++              "capture parent's initial origin");
++  saved = p->state.initial_ssl_origin;
++  fail_unless(!Curl_ssl_easy_config_clone_origin(p, p) &&
++              saved == p->state.initial_ssl_origin,
++              "copying origin to itself preserves ownership");
++  origin.host.name = (char *)other_host;
++  fail_unless(!Curl_ssl_easy_config_complete(p, &origin) &&
++              !p->set.ssl.primary.clientcert,
++              "parent redirect must not receive original credentials");
++  child = curl_easy_duphandle(parent);
++  if(!child) {
++    fail("allocate pushed-handle duplicate");
++    goto out;
++  }
++  c = (struct Curl_easy *)child;
++  fail_unless(!c->state.initial_ssl_origin,
++              "ordinary duplication does not inherit a transfer origin");
++  fail_unless(!Curl_ssl_easy_config_clone_origin(c, p) &&
++              c->state.initial_ssl_origin &&
++              c->state.initial_ssl_origin != p->state.initial_ssl_origin,
++              "empty pushed handle receives an independent origin copy");
++  Curl_ssl_easy_config_reset(c);
++  if(ipv6) {
++    curl_url_cleanup(c->state.uh);
++    c->state.uh = curl_url_dup(p->state.uh);
++    if(!c->state.uh) {
++      fail("copy child URL for unresolved zone");
++      goto out;
++    }
++  }
++  fail_unless(!Curl_ssl_easy_config_complete(c, &origin),
++              "create an existing destination snapshot");
++  fail_unless(!Curl_ssl_easy_config_clone_origin(c, p),
++              "pushed handle inherits parent's original snapshot");
++  fail_unless(c->state.initial_ssl_origin &&
++              c->state.initial_ssl_origin != p->state.initial_ssl_origin,
++              "origin snapshots have independent ownership");
++  curl_easy_cleanup(parent);
++  parent = NULL;
++  origin.host.name = (char *)initial_host;
++  fail_unless(!Curl_ssl_easy_config_complete(c, &origin) &&
++              c->set.ssl.primary.clientcert && c->set.ssl.auto_client_cert,
++              "copied hostname and zone survive parent cleanup");
++  origin.host.name = (char *)other_host;
++  fail_unless(!Curl_ssl_easy_config_complete(c, &origin) &&
++              !c->set.ssl.primary.clientcert &&
++              !c->set.ssl.auto_client_cert,
++              "pushed redirect must not redefine the initial origin");
++  empty = curl_easy_init();
++  if(!empty) {
++    fail("allocate empty origin source");
++    goto out;
++  }
++  fail_unless(!Curl_ssl_easy_config_clone_origin(c,
++                                                (struct Curl_easy *)empty) &&
++              !c->state.initial_ssl_origin,
++              "copying an absent origin clears the destination");
++out:
++  curl_easy_cleanup(parent);
++  curl_easy_cleanup(child);
++  curl_easy_cleanup(empty);
++}
++
+ #endif
+ 
+ static CURLcode test_unit3303(const char *arg)
+@@ -121,6 +416,21 @@ static CURLcode test_unit3303(const char *arg)
+     curl_easy_cleanup(curl);
+     curl_global_cleanup();
+   }
++  curl_global_init(CURL_GLOBAL_ALL);
++  check_native_ca(CURLOPT_CAINFO, FALSE, FALSE);
++  check_native_ca(CURLOPT_CAPATH, FALSE, FALSE);
++  check_native_ca(CURLOPT_CAINFO_BLOB, TRUE, FALSE);
++#ifndef CURL_DISABLE_PROXY
++  check_native_ca(CURLOPT_PROXY_CAINFO, FALSE, TRUE);
++  check_native_ca(CURLOPT_PROXY_CAPATH, FALSE, TRUE);
++  check_native_ca(CURLOPT_PROXY_CAINFO_BLOB, TRUE, TRUE);
++#endif
++  check_origin();
++  check_origin_copy(FALSE);
++#ifdef USE_IPV6
++  check_origin_copy(TRUE);
++#endif
++  curl_global_cleanup();
+ #endif /* USE_SSL */
+ 
+   UNITTEST_END_SIMPLE
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl_8.19.0.bb b/meta/recipes-support/curl/curl_8.19.0.bb
index 2934ef0957..4a2a958bf9 100644
--- a/meta/recipes-support/curl/curl_8.19.0.bb
+++ b/meta/recipes-support/curl/curl_8.19.0.bb
@@ -49,6 +49,12 @@ SRC_URI = "https://curl.se/download/${BP}.tar.xz \
            file://CVE-2026-8926-dependent.patch \
            file://CVE-2026-8926_p1.patch \
            file://CVE-2026-8926_p2.patch \
+           file://CVE-2026-11564-dependent_p1.patch \
+           file://CVE-2026-11564-dependent_p2.patch \
+           file://CVE-2026-11564-dependent_p3.patch \
+           file://CVE-2026-11564-dependent_p4.patch \
+           file://CVE-2026-11564-dependent_p5.patch \
+           file://CVE-2026-11564.patch \
            "
 
 SRC_URI:append:class-nativesdk = " \
-- 
2.35.6
