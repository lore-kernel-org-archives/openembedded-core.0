Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6872.1796682254803118000
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 14:24:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ejQFUvzG;
 spf=pass (domain: gmail.com, ip: 209.85.214.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03920c477so34231915ad.2
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 14:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682254; x=1797287054; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+nGczEc3tvomRjJaTw/JPPqMZ2C3f3UlB03u1Knb2zA=;
        b=ejQFUvzG3JO7481sG70SjVnA1TmiShAnjW3EjjgSvBh+TCanfwa9oMEoc0vZri3mqN
         yZayIIhPOyyPJ5dK3GTvcFWotsTYTlU2PYQh+LFb3iHqdL9eLmaJHoEAWMKlAr8Kthvi
         mA4sHji7IWJ7sxzq39ntK4slwOlPNR+nqyjs3V7I96jB3MBebZkaEanYyRKHIkdNq187
         Qh1MnKbSYTBCog/heCHnLMkHQczd3qB5iowrRzhBboXVcwdE3vlc1qMfEGU3BKaEkKhc
         pOQKcNMcWMP59EYbqG9dUfVrKvNbsvSk+0/UNJ5toDAYi7zUqFCO6t2oc9vSFWK4EwQg
         cMCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682254; x=1797287054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+nGczEc3tvomRjJaTw/JPPqMZ2C3f3UlB03u1Knb2zA=;
        b=TaJFMgdonqJqD8xf2udmBDGZa0yb45WflMJwcIBY3Y1NWGMl4whS3E6cXrwNsTWGcQ
         XCxMayETiodfbmWCV3mrT/J5y3FsFNPDaTiXIysK7ejqA+vFjaDofYWjw8RGEMhIYqIj
         0aPD7E/TJUnW3QmvGbCQLajSGUvHJj9bFST6TRBr9u3WqzbYfRPl5v6QcJ6+gVNGU4CI
         vhZ1pny4QqOV+XmIOy5qLn2ZFeUiI1NpGdDG7BNMGXQraMFIPGy0mQGoY7AgAdlapLBS
         xbIVck9qfXaQqBcxj2w05caMVUUuaaXLS3cCfrbhPPjJLXl9hQ6JrnHdh86/zVIoX5hT
         bS5g==
X-Gm-Message-State: AB4q+uEtgyV5PDU4QAKKDll5C4nwWo9U8I1d9JN31/ReN0vLWpp/MSjI
	mUw6WERaN+Zte6a8+T3RDQZsjf3uQU6kvYkbfCw9AMOV3/KItI6ylPPhreYvjEhe
X-Gm-Gg: AZFdTZe1NT9Cwp79gpVg0966QGYu9+5mZje1iIrZ7fGPfJGeqnubMKL1T62Xa8GxBjS
	zlcpCAdFpIlEOypPdHLC1VJ8gjc1CNu6B2gDjAuWvf7ajLYGvB68DZIC12lAs7kZjnHud8FueS8
	+t8g1wg2ck2C3kxeeck3RcE+BfggSmRTZuhgVj7F7uINz5GDvK3yXkzrPVjesYZmra/vRD0fV9U
	WeARUGzTXk5I490kSVsldEg3o4Jnb63qy83GBG3DhD1O+XTCVuBrQOiz2ExI5y5jlVDYnm3jMRg
	0lvqbdVn6lFnXcSGrIgfvzviymW9N+ifCGz+KRQyFQh4pTVddLjmHfNc5yRuIfhREC12idxKPpq
	rP7dKo+8xEBMhVKIJV20uqXMA1h5x8KDME0InpA7hOgQJOzIyEvk2KpxBHdekWdSn+6O4DlbmD6
	FteBT/nYsA+6CKI3qPtjJELg5G8vgHkYEBgsXhgY1jZb+e/6cZBMxaQVNoVF1AjNx1AMBEsRwow
	8TsWolVDqIgjoqlIAOc70/Mz754cIiBWdDEezRZXQ36URzRkiTrGucPAFvGsVF3vnJVhgM3obeF
	PV75OI0HYeRxZ3UAfzW1fcYX8ek/J/nzyOqWDwV87+17wVD93wylONqhenCI+Bw5DxgR2rnLKsX
	8jmqm+vnNTqMMYOP0GdZ4MFo=
X-Received: by 2002:a17:903:1ae6:b0:2f0:6cc3:74e9 with SMTP id d9443c01a7336-2f1ba2455aemr122675095ad.57.1796682254112;
        Mon, 07 Dec 2026 14:24:14 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.10])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79422f6sm55464405ad.53.2026.12.07.14.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:24:13 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 2/2] utfcpp: upgrade 5.0.0 -> 5.0.1
Date: Tue,  8 Dec 2026 11:24:01 +1300
Message-ID: <20261207222401.2730081-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207222401.2730081-1-ankur.tyagi85@gmail.com>
References: <20261207222401.2730081-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 22:24:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252222
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
- Add negative test coverage for UTF-16
- Mask trail surrogate word in unchecked::next16

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-support/utfcpp/{utfcpp_5.0.0.bb => utfcpp_5.0.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/utfcpp/{utfcpp_5.0.0.bb => utfcpp_5.0.1.bb} (94%)

diff --git a/meta/recipes-support/utfcpp/utfcpp_5.0.0.bb b/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
similarity index 94%
rename from meta/recipes-support/utfcpp/utfcpp_5.0.0.bb
rename to meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
index 5cfdc8d40d..e07eddef30 100644
--- a/meta/recipes-support/utfcpp/utfcpp_5.0.0.bb
+++ b/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=e4224ccaecb14d942c71d31bef20d78c \
 SRC_URI = "git://github.com/nemtrif/utfcpp;protocol=https;branch=master;tag=v${PV} \
            file://run-ptest"
 
-SRCREV = "3218d78a228e45b362d5b499d8dc9f60e6ce2e59"
+SRCREV = "e8d9f678e249b8553a168c5b3656231745428a33"
 
 inherit cmake ptest
 
