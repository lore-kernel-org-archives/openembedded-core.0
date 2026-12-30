Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12296.1798621851690889862
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hZ9f60Zv;
 spf=pass (domain: gmail.com, ip: 209.85.210.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b271e573adso3222542b3a.2
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621851; x=1799226651; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SyIWgo/6Wisg0WCCnLBJVs4UY0bRZ+EQfD/6Rjk/2tg=;
        b=hZ9f60Zv0GcCNlnqIo9WPn8J1c+r4rHEAh4A7vGknqdNVfVMgWuMoLBzb+0h0y1sdQ
         ZDNkO334tZXm4yLHYzCGNtR99LvdzFcyzp3fZDYgsYSH55hZ77J7GwYhSDmitfjiEBw2
         LOloWIykX2ifC/OcXrqaEynNRZ8FhmxfBUfHnXs69s/gqOvnXfev46LzECtRfbe/pyPu
         AWo9fLGDORAF+Ob/SOIpaG0LmuX69r0CHSWyTq6lTBKdkIoLW2pGIfGowP4V2OXLxuyu
         rJArTkMEKlgTeHLfFqjn+Ky4JWl9IyG7Q1PaVBO9gPF1GtDaJIV84AqInQFBUQgyLR2Q
         3APA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621851; x=1799226651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SyIWgo/6Wisg0WCCnLBJVs4UY0bRZ+EQfD/6Rjk/2tg=;
        b=2e84zxWUtVhOR0PthhLkLc0POHbB7akUoSoJ1wKIzvNlXm53yygN2TL7Eo3q6kxZru
         q8o+akfro84yEMbJTrbzcAZqPHENdd3ekgFApL5hs1rrxAZ99UKuabui4MO6O/mhMB7Z
         XTu1T0hR2fTUae03jZtQ4+vOrNYu+sYwcwhEaEywq0Hiejyw1FsoPmsPatomU1Wgx/id
         bNYeo5POTBJcqoJxLDczI3MhxfSSedF68h4pht4STwy21hzdkkOoFEqNYIEzEQPbmk9Y
         g/77sYMvZljxoHCTAbggEnWzhQRWLPyJYKIbCQoluAX9drxvT3CEcqEnojnc3kr+pfKj
         xJhg==
X-Gm-Message-State: AB4q+uG2xFHq0P5AC6AM2cpMA9wgw76upagx7kefBC2dW2rDBX2IIRYu
	SMshFdTkzzhzhNYN3RGS0RYYeZnyqC9rwBYmtRsKDpvS38/JWkp5qcpZWuherty1
X-Gm-Gg: AZFdTZe1KUTpAoKkq5vEetquGm4jpYEtuD3+7c8e2c8HFEAM2+T/HnssMsVb/8q2/Jz
	tBQIye8Pl4veNGutEqvJezRvKjcxzbYimxNx/3nEOixjk90HcRFo4gFqtF6ZfHilZln66zUQldx
	KaF55ZRE3X8P6fHnpHLE8RZlA8THEAmPQntP4snC2Iq36S9mLAlr3qMpEUkDGwaFduZf+fMmKn8
	6mCgrTbr0kyGmU8KZStnekwAnoIx603WU/Tn0gZUrsMkJ3iF7KafOcuc1r53vul+nlcq9VI3zGO
	9Ia5rihfju97oBwgt7fLOtHbNishZP+o9SxR873BxHX17c/gpc/2OEy28iLQ9kJv0+ss8LtsQUo
	7iSzazeGe46INafEv8rFcHbmZFZUurS2+Ws8fjcaaiFoliflcFs5TYejWK6+dyxazVgug7oR0c1
	uAUH+vvJDbt5U4ZcA2gSOKql8bt35v5l+V/Oq9WBt2yH3wN+shr4HHZCDc/sm/v7qr+QTxCiJ8l
	EpN0CIQNgwG4+XjMXlC0ogBYkdBsEit5Ul/nbGPYr9A8dxv098c9Bu0nLKW6f+3qK9orAUzzUG+
	YyW70JxEYYXjBpEO9nXppFf/+CuoaGKLk9W28wsQLewMfVWbS3O52ayHDwPb32wY4vPegixucU1
	s3SMPoT+/9bIHnI7E/SsBYS6Qq46W9rnPeJBvVbjCLWiZ
X-Received: by 2002:a17:90b:3c41:b0:3bb:7a8b:5374 with SMTP id 98e67ed59e1d1-3bbbb8dd673mr20106266a91.54.1798621850987;
        Wed, 30 Dec 2026 01:10:50 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:50 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 08/14] enchant2: upgrade 2.8.21 -> 2.8.23
Date: Wed, 30 Dec 2026 22:10:07 +1300
Message-ID: <20261230091013.1040055-8-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253838
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

v2.8.22
This release fixes some memory leaks.

v2.8.23
This release improves tag normalization, so that only subtags that looks
like a region are normalized.

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../enchant/{enchant2_2.8.21.bb => enchant2_2.8.23.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/enchant/{enchant2_2.8.21.bb => enchant2_2.8.23.bb} (91%)

diff --git a/meta/recipes-support/enchant/enchant2_2.8.21.bb b/meta/recipes-support/enchant/enchant2_2.8.23.bb
similarity index 91%
rename from meta/recipes-support/enchant/enchant2_2.8.21.bb
rename to meta/recipes-support/enchant/enchant2_2.8.23.bb
index 49d953a6c87..110eb010a16 100644
--- a/meta/recipes-support/enchant/enchant2_2.8.21.bb
+++ b/meta/recipes-support/enchant/enchant2_2.8.23.bb
@@ -12,7 +12,7 @@ DEPENDS = "glib-2.0 groff-native"
 inherit autotools pkgconfig github-releases
 
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/enchant-${PV}.tar.gz"
-SRC_URI[sha256sum] = "dd2a762697c463148a8f59867089a5ebf2dd1449d869f93764b76c12bcf8acc0"
+SRC_URI[sha256sum] = "aa9a4947d0eba335424ac8ea8710c233dd72de0c4c8bceaec59de2a12389e7fc"
 
 GITHUB_BASE_URI = "https://github.com/rrthomas/enchant/releases"
 
