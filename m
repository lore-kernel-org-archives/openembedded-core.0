Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28004.1798453636857378426
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:27:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=E/Ssekg6;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d1f92f073so2372315eec.1
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453636; x=1799058436; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKQ/L4wtJhovm/J9LVQ62vIY4tu4mBSj4SZurUgST+k=;
        b=E/Ssekg6MIsGwvpdap4YvYlQBwGWk2fzrRpzw6AXQ6WvZYHlj9eMQlnWewuC5Oe7l2
         189IT7+SzmjdS0NqBr8CS6qTffUoSaRUswaI5t9ktqpw3d7Cprc9b7A/kA0vnhp+Rmni
         4g6Ch9pRZX3hi7gfZ0nGb1/BMFUxcnygws6aqx686huZiDEk2ZBmQ0XEBjSqBauufOdj
         mBj+VsImQeYVIFiYjz3vbNU7A1VUd9wsz1GxoGpxBSDq3UndEbFkbGmRoMPkkbGPLrjL
         a6OOhNL/8MA5k4PPFHRq909H0qA/YM8gVVwstm0okPaQXiCjxnL+D+Ekv57lLFm0VnXx
         hOig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453636; x=1799058436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKQ/L4wtJhovm/J9LVQ62vIY4tu4mBSj4SZurUgST+k=;
        b=NEGrkjdzvbtJkzU3QI5c8tTbs7BOdxv/vOsuw1nbPxlqP+e1c0w3fS4RxbPpkrxdkO
         CLtXxPA1/lhvsXmEZRH6wPadXIAjb54lMKmJWEyI3dZUY3fdmw6rMdBApNCFb1b8HZk9
         DR0rU6DxuRL0j4/ISz/MaFJI6oOe9AvaLH4RPR+Y0WQjpOHw9wtCLOkIT7hSdjVFbhwH
         RUXwSJ98jpLGiGJQ/+RtKxly47w6lp3KgqqloXreSyp7AqhUuBu0SRDKL/FAml/U+yik
         tOf6tF7zlbSU6UwyYYpl6DiFaTRHuvKC6N3jO9cLNBc5GWFtEsmGsd4YCpaocazDXhIF
         nXzg==
X-Gm-Message-State: AB4q+uGBXpwcVGcxA82EHqwOk4El/xakACkMgDbQ0VekUcevd4y/d1Le
	0kq2FLt+3SP8kbnwSsBxDHJJrvapuNsL1NhEIeN/HmgjvuLcQz5mvXO5wZu2BSUs
X-Gm-Gg: AZFdTZf4Gu1ahLmxfKAqRqzyYHZ1J58BM66lJNLNNDVFG31NacH5Rlxjez8vyLq0v0b
	LWhCQ0MMTNU90p7CUjsTuQNRrGDG/3EcidNx0Cy8VV+b9XAWN/dgyau4apo0rj6DhsGffrFEdMY
	Ae5zGIkTlljrZ8tvRgBj1UGkSxCVvcEJ8FpOcbInDon0NDSFMKd0eP6ki5iisMBW4dTg/cpXa22
	/DP4afpAM5d3PhTE90V/i7erSCMNgLw6rLDirmagOiVePcXLRv+5Rb6/HMevIJ1EbkAU7mbkmk/
	mpytV++qSXTXex97FULpSBx0yGmHsVRGf8IQNR6dF/L75FMB4X0YMWLDBlhPVOVOmaJ5WnDoGAA
	jiunB/RZYN9SFIoSwepoaE1YlO3bPWfhejKzwK9cBxqQMSdkNkPXAHNfBPG5ZS+K0DWIaebPKoQ
	BuWeWeCDs6S2jn+LuhE1TeMvKhJeBZBwolH+cMexsYNtAPvvVgJXgc9dnTmmfkzdF54kYtpV951
	LUO0/pNdKnEM6n6yZ7W0/uDuj46MPx3zVd1mzG96NhSfKMEAfw7GxkXT43zC584Dkjv0d+OO7JP
	n2INnlmEUDQH98MKEHBaWY8BF6o183om0Sipqw4fLDhWfTNoUCQc0EPhnoYPldgVCj6gmELc
X-Received: by 2002:a05:7301:4206:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38ad4b287d2mr23266138eec.15.1798453636192;
        Mon, 28 Dec 2026 02:27:16 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm25811306eec.10.2026.12.28.02.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:27:15 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 5/8] libarchive: add a PACKAGECONFIG for libmd
Date: Mon, 28 Dec 2026 19:26:57 +0900
Message-ID: <20261228102700.758394-6-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228102700.758394-1-yamane07ynct@gmail.com>
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:27:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253753
Content-Type: text/plain; charset="utf-8"

libarchive-native was linked with libmd of the build host when its headers
were installed there.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 meta/recipes-extended/libarchive/libarchive_3.8.11.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-extended/libarchive/libarchive_3.8.11.bb b/meta/recipes-extended/libarchive/libarchive_3.8.11.bb
index 93b26a4eae..860de5df57 100644
--- a/meta/recipes-extended/libarchive/libarchive_3.8.11.bb
+++ b/meta/recipes-extended/libarchive/libarchive_3.8.11.bb
@@ -23,6 +23,7 @@ PACKAGECONFIG[nettle] = "--with-nettle,--without-nettle,nettle,"
 PACKAGECONFIG[lz4] = "--with-lz4,--without-lz4,lz4,"
 PACKAGECONFIG[mbedtls] = "--with-mbedtls,--without-mbedtls,mbedtls,"
 PACKAGECONFIG[zstd] = "--with-zstd,--without-zstd,zstd,"
+PACKAGECONFIG[libmd] = "--with-md,--without-md,libmd,"
 
 EXTRA_OECONF += "--enable-largefile --without-iconv"
 
-- 
2.43.0

