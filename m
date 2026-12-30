Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16767.1798643739030117846
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 07:15:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HWXF122u;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d387cb0a3so3343079eec.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 07:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643738; x=1799248538; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKQ/L4wtJhovm/J9LVQ62vIY4tu4mBSj4SZurUgST+k=;
        b=HWXF122uYN/BTtKncXK7X3iUPYbzPn/jRQoF0oGJM6sF5mmdYLo3FBx3XjA8mGRRai
         lBm3w07KQpGfXxOE0AOZDCyPoNHqEDYkbc/XC0uDe06Xu/ZjdN+/jgPti5bY3HLQAa8n
         MUeXqK1oL+BIROd/4BgCNrIjpNLeeJaEGAxXpdEYHavMRHriQcTSf8+nVT/jZKxEiA2Z
         MQ/yTX0vug/PQ75+0K5gb568GgQueRdQFB8Cc6GfcRjojNVpUTUBRhslkwkwNJRSiXvZ
         Z/CLdRE2E3oMxjxZ8HY06BYShzoMgQRbRowpWdiVgP+d0Z9Ofy7aIlBp9kmos9qyHSh+
         ZgCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643738; x=1799248538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKQ/L4wtJhovm/J9LVQ62vIY4tu4mBSj4SZurUgST+k=;
        b=AnNV07R/6Us8KQYYQjdzvlb4GxrHoEOj+YdP8o5M6vRfQSfhIqph8pBB5xF9b0u7sC
         letzLQWwpObZ6Tl3WPzHs0gXy18IrAwL8XPF5AaOVCQ3GZbzughv0ibg4UGwqvuhxmQZ
         9w3aPt1lSJzpL2jNs0s3vmAenopD+nlXbrvJSySs7M1qI+TWhC1S/mB2t8mNjwuhlrLK
         TZF21mzTCSMbGyASS9FqXzu/iuUUdRd5G8PaE67MK2nUJwOi92fLaXjnuswq0Z4MpQdH
         2tDlvvOSMya6Q86gI9aCVz9ho0FZC+4nWE1zZ+Kp2FmRBi4Gbo/41a0W5PHSTKRz4z2x
         Pwqg==
X-Gm-Message-State: AB4q+uFfRRV+2T0+xt7e5Va2UcEl5UprmS5fOzc/DRJeT01Y8eJLwG1V
	AcGFpy3qgt4a8EoglbXpfoklvBSsL0g1Xds5+GK5JDeo7LKZm9d+pshXGEKafI2H
X-Gm-Gg: AZFdTZdJzDgpWQPaX8QkosWO0ONPlohyLTmBTioGbqqb4XqHMjMSnHF5jqBV0kJq1sQ
	V8IVHXESxWjulnFdMrgSvSG7YV685nQaoDj/SAk3DJLsv5isEpnYbFabBtdwK+MuPJ6TZNu+MLv
	48NbtXr/DT0mSCgOb1nRxdTSq0su9hodYmZ2nvsj0cc/9wHwXTnyIqRiPSSS+JsvJsAj1kDjvbQ
	AmMof60Pc1N0mqY6uAjDg1Y+AkfaLSLdkZgWRoOoWjgpK0W1OoexyWvWoOvaPy10z0xVdhmPQ45
	F2R91ubCasp1BJY4T9aK/8D6uB3JpB/FBCyzxBDiwPkME32k9IWFBg21oSR+sQiEgLCSseKUD9h
	BM23LwanFwfrlwraKKO9dCxarlo3SgtkXFTmks0zukwKyjEuili0zchanP7PEIu9RYEWEspOR0v
	loXuhWR+Ipdl5EQsApHiDxvJunDRz2Ot+dLJHmIWsT28PYs9TrAB/KLZgUMCDmYtYPCVo4MJe9N
	h3UTastqV74bxKVLg5zWxRcNr4XXwoZN79pWW+nzORRzzlwjO8IkJwub1w0g+n7LCby1u4LQswc
	ZIUuYFDKeXr4RU9RDGdvvrZ6AamHBsvvwsv0nVuiIa5os42DkR2SIeVsgBdLZkV3WhJ/6jJp
X-Received: by 2002:a05:7300:115e:20b0:38d:5916:bfe4 with SMTP id 5a478bee46e88-38d5916c4demr9639760eec.13.1798643738295;
        Wed, 30 Dec 2026 07:15:38 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm48484177eec.6.2026.12.30.07.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:15:37 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH v2 5/8] libarchive: add a PACKAGECONFIG for libmd
Date: Thu, 31 Dec 2026 00:15:24 +0900
Message-ID: <20261230151527.1135568-6-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151527.1135568-1-yamane07ynct@gmail.com>
References: <20261230151527.1135568-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:15:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253859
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

