Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16769.1798643740358415899
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 07:15:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=idpO2nL6;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so4481217c88.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 07:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643740; x=1799248540; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8wFs4Sa+CIqPkrck0MdoTCFYnU+8U8rJ4WooBPADJWQ=;
        b=idpO2nL6FQEiEPRgUYxog8dqv3erk+ZXoWgC38dvpH30afLNfhb/Bv1EU6GghxnPXd
         5cV0ZabYTz+SgUErH1b8v5/sgCi/o0hwERtqqOAEY2vUDKWXJ5meKk7CxiFNKQuG5X/3
         iIpc6x0hU+ckjjep4xWkz7rONlWHk3LNsxpKe1s/M9S2XLocHF8eYfR1f/Sj/bw3uv+8
         OMJ8yzwEBGdvNqwsT5ljwkdI4czfdJ1yH30NaxIBdSJ3QrCrYD7QH2iHVFGplYJ6v2yJ
         zKMXMCUqFRXzcZAaMlOylYoAV5U8k9Dx110KGe0R/JkkwSFzeEW4CCPNJntkZKXpJQKa
         7LxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643740; x=1799248540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8wFs4Sa+CIqPkrck0MdoTCFYnU+8U8rJ4WooBPADJWQ=;
        b=RusRKJDD2x5CVcQAPws+eJNuK6NdyjCEYlWT+GxfAmL1lxzG2ThQZyqapTQSyj3vkE
         qF6Hi3cGTZr/fOwgWc2pNvK/NY+WTJedrGQLxW8dAq/y3wdzZgGSwHC3Dt3YIDPMH/NB
         OUWVzq6NuQOQ1KlrJGdh6lLYDYIntdkhN0kFeacrxckxh7ORWaQOABmsAkPczKXMHy9v
         k58N2L8YNlpmprFVbJRDLgbSZZCxP4ACobbZ13865pIlIntRZoLAhX6BceMNXcy3tUG4
         gC00AQ2zrBS0Jcm+z/nJ+kKKmF74DL11rzuQyulHjQfgOnTLVRerIC4m9NzxIaMpllrM
         Pb3g==
X-Gm-Message-State: AB4q+uGVZKESWUkp4Zy8XUKX4usAZMgGT7nXC3SFzZ/9kwSjdKICl54v
	sDvVhrJZ9OfDB9Cbf7D6E3akAVyij9RZdj7xVtvPM53ZWJw+PRU9ld7jCZS/4uKG
X-Gm-Gg: AZFdTZeLEisb6wdVXl2rXK1SU5kOsLi8QpGvschivy5M2i6oauIVZI/u8Hs984FSfIT
	ISfWvv+Q1gs60wBfUb84m1hG4FaL+AVVWn4cjmUYvconp9nMrWJB0TLORwANujwyzJ1TP+lBZvS
	Mn179nMuDB5WExpq8u7GKAVRzB01sP75QbvZQ0CJCKEND1pZltRJyRo6j4+Bz1Lb6rnYXmst9Zo
	awLk3HRO5sWMbPHf5sAvHfnKHLqjuntcCom2uN4v/VGdSKIZ0vjm/+2t/ENMXZpjGu0JGzw4HeI
	kJ8gCiVbOMpILdqZ3xSIx7nc2HhCxcze3XaMJ3QyXQrqtD2HGAe22eTqJdp8XQ4kmEWe658oGuG
	ZPBD4H5hhXSenL365XEfqo/16DerEeByJSiP03QIZUgN1YD8vLCcmdWYzUgp+fxKgurLDEKDs/h
	AJxMTlMtjOLo48qXGY18s1/qJC5C4wgR2/pRvQO04t8YElmwh3ARYFTTgLFuGehnDg+OW/4UNSx
	BGsfeD89Q/8ueiqwuQsuocWAEdQDGdsXgo/xgdEUtC2eaSgMZLV0OGQ79rZTFfF733Deb2EhJFR
	dKAC42N36J/Fh2boOdlbsxTbu7mHXw/E1PGUW99++WoBCkHmR27e5OWAn+2oBbY+oknzY7c3
X-Received: by 2002:a05:7300:2302:b0:38a:9ce4:6aa with SMTP id 5a478bee46e88-38b278af0c0mr36797064eec.32.1798643739469;
        Wed, 30 Dec 2026 07:15:39 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm48484177eec.6.2026.12.30.07.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:15:39 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH v2 6/8] elfutils: disable stackprof for native
Date: Thu, 31 Dec 2026 00:15:25 +0900
Message-ID: <20261230151527.1135568-7-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151527.1135568-1-yamane07ynct@gmail.com>
References: <20261230151527.1135568-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:15:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253860
Content-Type: text/plain; charset="utf-8"

elfutils-native linked eu-stackprof, a profiler, with libpfm of the build
host when that was installed there.

Even without libpfm the result depended on the host: configure only builds
eu-stackprof when the compiler has the C++20 <format> header. GCC has it
since version 13, but supported hosts such as Debian 12 have an older one.

Nothing uses the native eu-stackprof, so do not build it.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 meta/recipes-devtools/elfutils/elfutils_0.197.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
index 7514eb387e..f4a0b13f44 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -27,6 +27,9 @@ SRC_URI[sha256sum] = "1fdf525f22dcf796d99a99ba3ea00a1f7b1ae5421bc62e8443a708920b
 inherit autotools gettext ptest ptest-skip-executable pkgconfig
 
 EXTRA_OECONF = "--program-prefix=eu-"
+# Nothing uses the native eu-stackprof. The build host would decide whether it is built
+# and whether it is linked with libpfm.
+EXTRA_OECONF:append:class-native = " --disable-stackprof"
 
 # Only used at runtime for make check but we want deterministic makefiles for ptest so hardcode
 CACHED_CONFIGUREVARS += "ac_cv_prog_HAVE_BUNZIP2=yes"
-- 
2.43.0

