Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12275.1798621858796865072
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KfIPIgG9;
 spf=pass (domain: gmail.com, ip: 209.85.216.44, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so3296080a91.2
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621858; x=1799226658; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tYnvCpDDE7J0H2KGqkIytaOK4sqlr5kfbtKJmaP1tIQ=;
        b=KfIPIgG9YjX5exKFNYdXTxGbXv5CJLLHlQKQSbnI55oTNAFbupvXmU61lvXQrpODkG
         HoOf9rwIFtF/qK5Taff/coz3ge1rqWqniVmAt7Z5f1o+mHIjmRyIfqIN/OF2e8TLu9gJ
         kackHgjmxrwpUk5/Sj91sbimBBiAdas/7NBJJNWCxNwB0WSNnv7aPYCjB6EmAtqMrfu4
         wAq/GCebLdLQNQ3uYYOOVmOfdakOn1wlGlvV9KKN50CcX90qPeQQtl1p+/W2YN0EzDup
         P64JdTTYP3D9noL5b7tIe7lhBiJmOoSizJGFw7nteP7k+/5vsZ19vl6XxQAwMbKw+9Lq
         02Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621858; x=1799226658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tYnvCpDDE7J0H2KGqkIytaOK4sqlr5kfbtKJmaP1tIQ=;
        b=aPfEEaXRM6OLASnAX7GIhh0+JYVaMbmriJMvNxGdD5OlmctUxur8My1OUyiPMN5i7e
         EGaAqYMFTnb65y4CsPziL5PhOmIZ6u7idSD1JXXJPrt2QDoAvYcb+pPhxi9oGZUdcA4D
         zXXUIM+9PRASDj1a/LlyKc+NqXJoRslU52+cd4fKKSMTr3yVg1tfvEomwaWog6oXI17P
         hnE8iV3okfhNV13V7xcw7eycsWXAeeir5yuFCAlKOY+X7qOKXzYD+P4RLfWHVcyKzrZv
         d0Hn5KmTzhRbQWQRDUJPZW6u84xBSj0uV+JNYOZ5tFRuZV/xmV7Z3xfGidtIewH0LDPt
         RnAA==
X-Gm-Message-State: AB4q+uFC2kyHLvro6snahO0Q7DbzOT9qHdeNDH5BeHhJzAqXcLsk5yx7
	L9ntIWzm8J8cVYtZOYS1wbAykqfZ0PSyABSRpEKQhTgwrqxKTH1WGcmIMZs+4v+F
X-Gm-Gg: AZFdTZc3Pw01IgtS2QAJ14O8BI64EMp9JyTDkzX4SvDf0rNYiTTvpjRppOrCqdWMlJr
	9L0hTxxVKeaTxJHzBxkliKPH6olL5h7MufJBuiI05z7YpLnHQ5zkFo5QEeXm6pD+Xe9K1vUHgJs
	4sipP5u4KUrg/lkgMSZrH3mL0XU/Ooh7ZuWnb6gZ2o0iMSpg/UkjOoTyQisVzKP4lPoNlriBz5E
	QUp1MHJsEVjIdnVGzfnIe6M7L1KcuqngW0Sli1IBJbHss06BJT//qBk34bYEBwwy8xu7C0X3+Ee
	5oHZBF+9ZJ6JDbMkS344t8QKrOx1U9OQvMV1tIh118VdtlspFlVelrfD4xB7ul2RazHBuCwFOKO
	nkrBL3lVby6DyWg5zLUYynvfNR0DfKTJrfTF87G4A8A9eFZbN34kKj7+gxSRJjGeP8LxuJtsAPg
	2QZV81KQDxq0r3yGLBFiFwrfMLfj+y6LMyi0l7p8wrt19Rr7N5fU6MaCu26Gz6s+LKdEX/DAxoG
	atnWyyHb/Ynuv03qhrSxm7236dzd03BiEjEsRgU08aUicXiOA+PRU2CNZ3WSTrmlv/lb4Egx5lg
	fTtXwxivG8g6Kvcd3sIeWbQ+3JzK6YqzAH8z8DZaLijJQpLbhgXC1hN0ZQd8D+3/S1/+ZTgliCW
	34UjtT/fi1c4z65YS0nEb7IOY3Jihl/Ap0KrFT57mMx/1
X-Received: by 2002:a17:90b:5210:b0:3bb:ec78:d09 with SMTP id 98e67ed59e1d1-3bbec783a45mr16365252a91.36.1798621858206;
        Wed, 30 Dec 2026 01:10:58 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:57 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 11/14] mtools: upgrade 4.0.50 -> 4.0.51
Date: Wed, 30 Dec 2026 22:10:10 +1300
Message-ID: <20261230091013.1040055-11-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:11:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253841
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Improvements since the 4.0.50 release are:
- Minor manpage fixes (contributed by manpage-l10n project)
- Fixes for dealing with edge cases and bad input

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../mtools/{mtools_4.0.50.bb => mtools_4.0.51.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/mtools/{mtools_4.0.50.bb => mtools_4.0.51.bb} (93%)

diff --git a/meta/recipes-devtools/mtools/mtools_4.0.50.bb b/meta/recipes-devtools/mtools/mtools_4.0.51.bb
similarity index 93%
rename from meta/recipes-devtools/mtools/mtools_4.0.50.bb
rename to meta/recipes-devtools/mtools/mtools_4.0.51.bb
index 8e322a06080..f6b009c4d17 100644
--- a/meta/recipes-devtools/mtools/mtools_4.0.50.bb
+++ b/meta/recipes-devtools/mtools/mtools_4.0.51.bb
@@ -24,7 +24,7 @@ RRECOMMENDS:${PN}:libc-glibc = "\
 	glibc-gconv-ibm866 \
 	glibc-gconv-ibm869 \
 	"
-SRC_URI[sha256sum] = "f3a58e6cfc2634b03c240442548e3b00103692357afc28e1e7104744dd6478b5"
+SRC_URI[sha256sum] = "5771e1d400ff754fccb6db31d2c69e6c246ef48c427f1338844747ec85eaa5b0"
 
 SRC_URI = "${GNU_MIRROR}/mtools/mtools-${PV}.tar.bz2 \
            file://mtools-makeinfo.patch \
