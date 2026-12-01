Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17476.1796147553165440360
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 09:52:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=qUoTjcoE;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-256628-20261201175221cec0e4caf4000207e1-osgh1y@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 20261201175221cec0e4caf4000207e1
        for <openembedded-core@lists.openembedded.org>;
        Tue, 01 Dec 2026 18:52:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=aB+Je/Dd6N8jO95G+k15VmL1pUnLoqBoe+2JddSybxA=;
 b=qUoTjcoE+TD4mIYzhqYLDTsj7sdyKjX/fs5lPDRrYheOPxVx6at1d5Dv205Ui+oDr6Kmss
 u1+snpD4wn5pONJFnEiZZDAT5ek6A7SjOg9J47WCyziUZpDW8bQY3HJ5NhmrAUHwsmlCksDB
 NZdf3y/8X2VisKY1HfqqVreRoVZ7zh51fNBrvZI3vr42nDlAWqVwf7GrwHnQ+RDe9T020KVu
 K7apvmI2/FVdkc8hjDj9/PioLsIS6f5mRbUV0uU2b1ADu0q/lWKqIqnSV3b6YIszqLMrotMF
 JwJc9qlKAh3b7f456VNKinqAtMd9LdPApc70mQrv9L0lR9qCQdOVwedw==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [blacksail][PATCH] openssl: upgrade 4.0.3 -> 4.0.4
Date: Tue,  1 Dec 2026 18:52:15 +0100
Message-ID: <20261201175215.3527046-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 17:52:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251768
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Release information [1]:

OpenSSL 4.0.4 is a security patch release. The most severe CVE fixed in this release is Moderate.
This release incorporates the following bug fixes and mitigations:
* Fixed ECH server name verification bypass after HelloRetryRequest. (CVE-2026-120665)
* Fixed heap buffer overflow when re-encoding cached ASN.1 items above INT_MAX. (CVE-2026-120667)
* Fixed unbounded memory growth in ECH transcript buffer from repeated ClientHellos. (CVE-2026-123780)
* Fixed out-of-bounds read in TLS 1.3 key-share processing with Suite B flag. (CVE-2026-35190)
* Fixed unbounded out-of-order fragment reassembly in QUIC streams. (CVE-2026-84785)
* Fixed possible NULL dereference in non-SMTP DANE clients. (CVE-2026-84786)
* Fixed use of uninitialized stack data in QUIC automated peer detection. (CVE-2026-88822)
* Fixed AES-GCM-SIV AAD forgery after a zero-length incremental AAD update. (CVE-2026-88823)
* Fixed use-after-free on retransmitted QUIC CRYPTO frames. (CVE-2026-95691)
* Fixed out-of-bounds read and incorrect IV length handling in AES-GCM-SIV. (CVE-2026-95692)
* Fixed use-after-free in PEM_X509_INFO_read_bio_ex() on stack append failure. (CVE-2026-107493)
* Fixed unbounded QUIC RETIRE_CONNECTION_ID frame sending queue. (CVE-2026-107494)
* Fixed infinite loop in CMS_encrypt() with an EC group order of 1. (CVE-2026-107496)
* Fixed AES-SIV silently ignoring Additional Authenticated Data supplied after plaintext. (CVE-2026-120666)
* Fixed relative CRL distribution point names rebuilt per CRL in X.509 verification. (CVE-2026-121482)
* Fixed unbounded memory retention in QUIC server for rejected streams. (CVE-2026-124709)

[1] https://github.com/openssl/openssl/blob/openssl-4.0/NEWS.md#major-changes-between-openssl-403-and-openssl-404-1-dec-2026

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 .../openssl/{openssl_4.0.3.bb => openssl_4.0.4.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/openssl/{openssl_4.0.3.bb => openssl_4.0.4.bb} (99%)

diff --git a/meta/recipes-connectivity/openssl/openssl_4.0.3.bb b/meta/recipes-connectivity/openssl/openssl_4.0.4.bb
similarity index 99%
rename from meta/recipes-connectivity/openssl/openssl_4.0.3.bb
rename to meta/recipes-connectivity/openssl/openssl_4.0.4.bb
index 122bf61f595..52208bd5a0d 100644
--- a/meta/recipes-connectivity/openssl/openssl_4.0.3.bb
+++ b/meta/recipes-connectivity/openssl/openssl_4.0.4.bb
@@ -18,7 +18,7 @@ SRC_URI:append:class-nativesdk = " \
            file://environment.d-openssl.sh \
            "
 
-SRC_URI[sha256sum] = "325b5c806167c13b40b1ffeadfe0248197c00eccc4cf123ec1e28d2d2fd216d9"
+SRC_URI[sha256sum] = "88224ea8adb1e1802465e2c9095decc7ab8b44b55b9bcf734745bfc2acfa4cd2"
 
 inherit lib_package multilib_header ptest perlnative manpages
 
