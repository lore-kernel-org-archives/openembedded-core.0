Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12274.1798621856448827653
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0VPiyObe;
 spf=pass (domain: gmail.com, ip: 209.85.216.49, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so3447478a91.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621856; x=1799226656; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+OfOASDwktgGFmmu5dIByrdT48CZ6vU136fNtXGUVY0=;
        b=0VPiyObeVg3eTwb20n7kiFYM3O7tja58FAc/+Fu0nIN1gH6jQ5j2AzOcg4fqLRsDJ1
         bjDBdSaji9GOIH9DGJHab4+gpfo6YzrlcTl/E7tTkCGvSLU8oinONc8cbcOfm6G1I7C3
         L+IvOdvL0y/Qt99ofkfFNiczo24Tu46CBNGmHKkZV7KO1+Ry/gS1qzQz1+GKwPEB57ue
         Z7P/gX/E+qEBP53pvvEyzCQBd/lpF/b4bod0htGZSBfnj8Bf3+397cwJQJS0iTq/qhO2
         mnaTyq94f8s8dByE7WiZiy0yYjgCcWXj+O8b2o0Jt6xy/YLpW85Hm3VKGzL8xukLsSYj
         rAhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621856; x=1799226656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+OfOASDwktgGFmmu5dIByrdT48CZ6vU136fNtXGUVY0=;
        b=e2X9Oyy8ny+DNcM5RNd878sIlt7e8TBO2ddrlMS46MQkpW8mGfG1tRmf+qWtanRv9I
         dtG/cCEFHtCZ0ihzdLKH7/KLEKhZtc/DxRyF78jR7Hrl5/bLmA8lm/LBwxfBMggnG4E4
         ZFZEnCgdmRksXecunodgasMmtHsAKzZb2dqFlo848SoBmFE6odV3gTrV8xWdWOGAXNkJ
         N0F69vSBG8KmkuCNFTkzytpA41x6D9TBY3yDuEwSMfZXF40LKjcbLLSITfQ6eguzDv+e
         MFmCekOjrBSYGjo7Nje/h2+Rfm0sgu59oOUkTAGhKQsxiwJORAD/TRWBvN+gXfbEJZT/
         zBWw==
X-Gm-Message-State: AB4q+uFg8kOLyxYJo0TQKEvARxAo+9U7isn9eQiU6CdwbsHCY6yO/TFx
	Jt8I4y7foUZwlaW1DIMwisZuuzqSAv3qNNMs3ot03LvzRF+U360Byrq8vd3uov5j
X-Gm-Gg: AZFdTZeqPP3eGT98qZWZd8DpWRSc6HffJSysLnJ0d4Rx34qNqtOWjD3ZaDByZ51BAXH
	HU38nr1mCPsItyzmNLT8SSmHbsUVNoxWSMOpQBwMnwcC9N75hyaXVH+wlt5bXg2pDuU+q9iVkxX
	NIbgOCLSoLYR2/9tYjp5nAt5haKLOcbZTJUqMH2L6ePHZ7MVCqKzkeVIpFSsNoLU05OnB0KYO27
	lkE3fUd5udauySD9OOC410o7t6nsfYaqfrLp+tMR4KgOGq/zV59wNlea4vvyEVRiQw77+lKlvHT
	5SrNAQr8gY9qCXjKjTJ7eDlw3IJKP7/DmbgmZ0SOHYqhQnayy2WC65iicSN3BGg7m1RjrACUrsz
	ucP7WT5dEyva0RYOhdOVyWdouym0zxFk6SI6Kp+fwEO36ycNGaFD0RJ1Xy968ASTkIzcewqmoYy
	+gZtsSKcYIYrKOeGioqRaL3O8ODEKjgUK2+RvK8w8FoS2vJk45ZrQACJdBpPwrCDiaFo5NJK2HX
	NeEio9iM91CVKUL6BK2ISRDJ4Msx5OiqwMpPEx4w9bxrad8lkh31Db2gfOxM4V9vUiUV0aJYMdW
	fyyyfB2fcmnnC9oEh1VAHO6dyC3k0gOj+jlDZXkKpE5jE9YYPQJVz5/eUdhpkbbcxNfz1bW2Fea
	dH+WlVmNef825NnFX7xp9S6jDAQx07pgDXijsgUEV+vFp
X-Received: by 2002:a17:90b:39a5:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3bbbb7b4640mr13683012a91.30.1798621855777;
        Wed, 30 Dec 2026 01:10:55 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:55 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 10/14] libslirp: upgrade 4.9.8 -> 4.9.9
Date: Wed, 30 Dec 2026 22:10:09 +1300
Message-ID: <20261230091013.1040055-10-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253840
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

* tcp_input: Avoid double-free when connect() fails with ECONNREFUSED
* tftp: Only agree to a blksize that fits in one packet

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../slirp/{libslirp_4.9.8.bb => libslirp_4.9.9.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/slirp/{libslirp_4.9.8.bb => libslirp_4.9.9.bb} (92%)

diff --git a/meta/recipes-connectivity/slirp/libslirp_4.9.8.bb b/meta/recipes-connectivity/slirp/libslirp_4.9.9.bb
similarity index 92%
rename from meta/recipes-connectivity/slirp/libslirp_4.9.8.bb
rename to meta/recipes-connectivity/slirp/libslirp_4.9.9.bb
index e0db9316644..710a66f2887 100644
--- a/meta/recipes-connectivity/slirp/libslirp_4.9.8.bb
+++ b/meta/recipes-connectivity/slirp/libslirp_4.9.9.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=f95a9bf4a7e411164fe843697ccda59e \
                     file://LICENSE;md5=cfea6044642fd63b90ce9d79f5db64d9"
 
 SRC_URI = "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "73e7e5f592966de8cda3479869328c3dd7a13ef8"
+SRCREV = "822342ad49160b59d73de802f2b93cb9d6ed0acc"
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 DEPENDS = "glib-2.0"
