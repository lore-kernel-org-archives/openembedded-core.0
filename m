Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8395.1796855585273712268
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=B6PVA3Wz;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso14069215e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855584; x=1797460384; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VySkrMkWwyjMT8UbMVhBI2AjQ6UMYEMcNDGQDFI0ds8=;
        b=B6PVA3WzH9IlEUX1myVUYe0sAknIdcRp4/CnavgVFa0e/mqR7Iq/p7Y456ZlpX4viL
         1axQumxCVsHXiDCUeanXCqdprjOjlcl6vPGkxaWXVMgcaZyaeNfMd8jCSg8fsLW+gKJI
         FM4zh8REgNJpqoqRXw13s+P0dWkdLqUbKXERjkOgIq0vKr+Yb/iPnj4+W2ep7XdrVmL/
         cYPYKRZHBAvJxCBDNrFWLVEaNh6IEwbiEhiq8k0AiT8RkSYjg8ayKkMWZfEXNW1VgKRw
         r5AZ71feJiwG5Og8DHHKxkeSAe3BJ189dRpcDiJeljD8g71+QorGeS+ps+wZjDT+hih1
         heKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855584; x=1797460384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VySkrMkWwyjMT8UbMVhBI2AjQ6UMYEMcNDGQDFI0ds8=;
        b=t7entj7GKAPuroOVwMepq0i+7nP9YjCIeA2vC8zkF1gF6wDuBCBitBWwmR1nVt/y2S
         AlIH0RJbhBThiA1IVcDvdFMOuMsbxSCKx5YMxRc3GNKFym9zTAu1L66VejrvO9PVHwQR
         UYyHAyVTKN/LDDHxOZbDq40BxGHLdNp1XSUpuwKIYI9n4rzoWPgmKgcKRuMhmDHUvToJ
         phlCDUHRBSd0r5uQnUrGvRF5hv82T+b44EsyfvoZ1Pw+ZXYvkq+gG3i4fjA1id7Covdx
         zQtjT25yBu3Mk3G3QWGvs+FLFDh6Mvtlmk8NcipAgjtZ8xL61+1Z95jejZvRdTshR93L
         UtAg==
X-Gm-Message-State: APuU4Z9mljC6pj4CvPex2S1c83WSUVCXttikQfGsJKe6QGtq4yJGPfIF
	d3m4KB+r6NSkCZ4e3VGCxz5P7B/TLuLSjZ4D+sEb+iO+PBQUBQsNLB6ZtnCsp4t0q2R7Womyrgr
	/UOOtScg=
X-Gm-Gg: AZFdTZcR5KGMaGfCREykw++HPqEbfeNgkYdiUHwvZbl99k5TCAbJw8E5a9FiFwgtCcf
	ui6O3JbwsIrfLyoHlCtpRj5MGVpGt/m09T+Y2YeuLOGjg3iAdq4zgqRu7Jk4bS8xKXuH+JMPMOK
	xb2c0k/rG8WcNj10T+aDQHk8cVmgiGJ2sKxNb3Zqij0YxLoenvH2asL/D8+nemRvwvcGvonlHK5
	o+jeV9xBcRvueS76gm9zr1M3QgHkoSGD6uoXoNYFo2El+7x3OBN7YUjuAhp4B91Z+dhMuFoM0S3
	nTg553gB1zd9oci+d2lzloA8KGy4XHfnNirYl8ldOfZAoVDcOOlnqyVxJzVr7n13qZgEIhCyloG
	VVtKF8DTwaQ1U/8UdsYnN5Ke1U/3sSudlapz9mZcjoez7wE5FgRZFCXne/IkuZW/CIq3L4m0wgk
	MpI+nAjXW55E0BWL4JF1u7stDIr4By7uAWwF0JDleIr9BL43TDKFDmlc8iVnsLyDatZdizcvhmj
	feB13VUz4v8992RS/hEgT36mwlw0eUZTTqJFmIGnW2HftMiqYDv18PKvEAlR5M/Fm62voTXx5g7
	tGnl103S7dLlnOoXNT+fWWOSeGr1aEObg6jRw5eDynrpBkaFGuiYy2vxmP4NGOr0CJ7TjXrlKHj
	kNRAJ+rAVf39SNNOrZv9jESl55kQ9Dl8/5SC8s2c6iyy7WasmEw==
X-Received: by 2002:a05:600c:698c:b0:4bb:ef0d:80ea with SMTP id 5b1f17b1804b1-4bc0ed14adcmr73783705e9.8.1796855583780;
        Wed, 09 Dec 2026 14:33:03 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.03
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:03 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 48/76] openssl: upgrade 4.0.3 -> 4.0.4
Date: Wed,  9 Dec 2026 23:31:49 +0100
Message-ID: <1b365f49678651293ae22fdb39c3517b262767b6.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252454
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
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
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
 
