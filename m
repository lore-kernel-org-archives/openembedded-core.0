Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9931.1796574153805675065
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 08:22:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=aWgfBjCp;
 spf=pass (domain: konsulko.com, ip: 209.85.216.47, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso830043a91.1
        for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 08:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796574153; x=1797178953; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NjlyPBCvNtjpUfAcjobV7TgY04oNJlLX4kXP6OcQgaU=;
        b=aWgfBjCp3zdsHJNj8Qtbks/DoRDQhhb58ett0QV1rhLiDCxjVeWnqIrGx3Z4ue6Ub0
         zqInVmiu6WJbz/1drR1xLn94V9af3KlmXCwsE2nCSOBj59ATKNfWZVcmouRWN0L64VqI
         g+Hyu62H7Qo0YENwT5QG+fxNucN7kRJTZLz3A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574153; x=1797178953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjlyPBCvNtjpUfAcjobV7TgY04oNJlLX4kXP6OcQgaU=;
        b=hZTmF9xaEz3rLP+NliZtITOz7OUOuOYroOaxG7VgXtP4uYeRH7fZvFW1v6nu8wE5Fc
         nb2tLPxKfY5xI8XZ2dvNICGWby7Z3OsiJ18kgcmCFJN4oSbgqmnsSvZofKmBssxiqst6
         x5ynNyd0Y4nvknKvFK9g46uP6GnvS7R2VIl09QUMHjHRKmzL96iXyLMIdar3priHxyBE
         BxG+0voF6CFV9hExttXuuBeivmnIeCr3eDSQDTzKyPoWFCoREgSKU9Uw0aWLa7/NpAEz
         sQVTgL4OX/lvJFYOtfPs6g1YBZhVpnqmWUcFIqq2g/4oRlAlkpyOxTV5JTZpNJlg9wJu
         FM3w==
X-Gm-Message-State: AB4q+uH9Vhy6TpXUm8jKSNBuIpfSXSsCn/GhpwxgjeEJbf3PaZUFUpr0
	Gx2YILi7FrUe2Wvdju+AZxGWhrU/WVq2NetaS33yvllKQMwP/BX5Loq1VPe8jeuVISmkB/pdLtQ
	JzXcv
X-Gm-Gg: AZFdTZeeZ6kpUMKoTbJ8ccQ7jvc4dmeKcKl3fexMj0UySJ1fJUt13yGbF3uKx3mpIVw
	HTRsxMdmYbTe3l6FGSX+K5EOlBCY2Q099Evth+LlLsedMFGsZwm4G+JQpxnt5n8pkawK6WElIoF
	E8pQONQWw/TZgADKjwYEKAkUqwmZrc9IuwM6xB1IGkjZIe8Sv5//y5CTD753D0ehDhICBOfH8I6
	V5YP81U0gDGvi4afCHgYgpaBO8ctfeiQRwmD8F7nfPDDGTMqikmuOu/L9TuNv/BYjIUcNZfnsZ+
	ZMvTvTjPp82LDQbgIa+dSiE0EefCXU9SLiHk0XxVT4hRhjefWGtf65nm+9isW792HEkvIss5Lei
	tAtCelVlXLICY+H55i40HaZ9EIfKX+GGrC98N+3VAPi1lLeRROuNE6YBC/0Z9BB1YjJbWqJ5fag
	uHdx64QyJYwik1rMLtQ8thr+4rybwxLk9wDSAuYjnRGrlFsyIIC5dQr/yEsy9KxV8znutRNX/qF
	veHNDXV657Zf0hk1JUdkn7jPEH/PSosTODxURqeoutvN33kaDgnbqP0Gq6qG/K6WJn4bMThhPk+
	UqBhavzt7PLMTfbYyV4Ncdpd70zq26Nq2EXLyF4Rrsvi/fpYotHvYbS9NsRsbImfAYgbxX97bVW
	oIhd3wL+yHe5wVlSIfrfMf55oRuQj9agxzVNFrQ==
X-Received: by 2002:a17:90b:548d:b0:3b1:ba59:56a1 with SMTP id 98e67ed59e1d1-3b5e06bb494mr7357640a91.39.1796574153142;
        Sun, 06 Dec 2026 08:22:33 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:f15b:d45f:b3e2:d8b4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm18925023a91.8.2026.12.06.08.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:22:32 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Hongxu Jia <hongxu.jia@windriver.com>,
	Antonin Godard <antonin.godard@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Tim Orling <tim.orling@konsulko.com>
Subject: [OE-core][scarthgap][PATCH] flac: fix compile failed on musl
Date: Sun,  6 Dec 2026 08:22:11 -0800
Message-ID: <20261206162230.2633082-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 16:22:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252125
Content-Type: text/plain; charset="utf-8"

From: Hongxu Jia <hongxu.jia@windriver.com>

While not including security_flags.inc

$ echo "TCLIBC = 'musl'" >> conf/local.conf
$ echo "MACHINE = 'qemux86'" >> conf/local.conf
$ bitbake flac
...
| libtool: link: (cd .libs/libFLAC++-static.lax/libFLAC-static.a && i686-oe-linux-musl-gcc-arx
"/buildarea5/hjia/oe-core/build/tmp/work/core2-32-oe-linux-musl/flac/1.5.0/build/src/libFLAC++/
../libFLAC/.libs/libFLAC-static.a")
| build/tmp/work/core2-32-oe-linux-musl/flac/1.5.0/recipe-sysroot-native/usr/bin/
i686-oe-linux-musl/../../libexec/i686-oe-linux-musl/gcc/i686-oe-linux-musl/15.2.0/ld:
.libs/metadata.o: in function `FLAC::Metadata::VorbisCo
mment::set_comment(unsigned int, FLAC::Metadata::VorbisComment::Entry const&)':
| /usr/src/debug/flac/1.5.0/src/libFLAC++/metadata.cpp:913:(.text+0x2032): undefined reference to `__stack_chk_fail_local'
...

Refer [1], make gcc pass -lssp_nonshared to the linker whether
including security_flags.inc or not

[1] https://www.openwall.com/lists/musl/2018/09/11/2

Signed-off-by: Hongxu Jia <hongxu.jia@windriver.com>
Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 831fcbebf3ddbcf3b84eb9b0540cc9ac4d0b0635)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/recipes-multimedia/flac/flac_1.4.3.bb | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta/recipes-multimedia/flac/flac_1.4.3.bb b/meta/recipes-multimedia/flac/flac_1.4.3.bb
index 87b67bee1f..304fcc3ba9 100644
--- a/meta/recipes-multimedia/flac/flac_1.4.3.bb
+++ b/meta/recipes-multimedia/flac/flac_1.4.3.bb
@@ -24,6 +24,10 @@ EXTRA_OECONF = "--disable-oggtest \
                 ac_cv_prog_NASM="" \
                 "
 
+# /usr/src/debug/flac/1.5.0/src/libFLAC++/metadata.cpp:913:
+# (.text+0x2032): undefined reference to `__stack_chk_fail_local'
+LDFLAGS:append:libc-musl = " -lssp_nonshared"
+
 PACKAGECONFIG ??= " \
     ogg \
 "
-- 
2.47.3

