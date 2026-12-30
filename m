Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16771.1798643742955082406
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 07:15:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T6P+dBN7;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so17157485eec.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 07:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643742; x=1799248542; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h3LgWz8dOd3kEGihaRXq5cVu/pgem6pSRTFkzRBcDvA=;
        b=T6P+dBN7/+BNsk30Pdt0w2wmcDK790yaDit05Fo+a/DNWPmbAUMEeN1n8v9pl8wEXE
         iPWASSiJ6XJ4KxYya++mX70ZTwIbkn+MFx9vsENtz4aMygoX4H/JWbciDzVIAniTOV7l
         hVugSYvedEq2IA1/e1B0eZpRHCwGN0xyk5Xe5BjTaPepX+4DGotGW1L7IyWmPssFQwva
         2eax2LuK9phex7OXunct9DSivqvEeFvdGOCdQ7k/FpJyIPQBXOnnDqdxgFSUngJdKk/h
         Ez6O3gpMqqEHce5gE+B0TmDEX9SWhotHd0gWI9bFZpp5iWQR8Z5GdGV8aYv2rKP43ZOp
         KzUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643742; x=1799248542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h3LgWz8dOd3kEGihaRXq5cVu/pgem6pSRTFkzRBcDvA=;
        b=nza6eDVIGwpHKNauvJL5DB05tKk9iAA8n1sEoT/Xpks8Cr+NY3FeM5adcrqvbwE9PY
         Ry8UtqipmmlK2DjcLaGQ6oerKR1EW73BKaK1oRRnxpKRRUzc1OKmYI6G6/G3L4Pbkb2l
         MPaRmun8cdkFUNWmWcwIhvyVE2mOoLH0veWjQodnsWZiU+clZiJJbSVTTJwzaR0n1/g2
         UpFKFaQ1jiofdxNaQAncJeaDN1uGvzVApHF7mK/i9N3R2356cCrHZv3RN9m7uxxfPtT8
         2iKCwvD3Big2Nm21/e3iqzntgvYovJ4jeq2sEagFAYokaAEeA7d7oHYrNIeElc7GKVAc
         b6Nw==
X-Gm-Message-State: AB4q+uGrRJJrkiHdtzzUel/j3W/RkiVRJHc25kZRT8ebfhgENA/wG/0y
	5K4qd7+MRqTE83MUddXPiqHgsf/mVq1OGQqkUMAQZfd9lbbARxJ1uQoa1/95I7nl
X-Gm-Gg: AZFdTZcuyZo/J/dK2znjvoTU0OE9XZ+9ue2WxsVwYqQ0yHnZh3bXht1nzvFtDSDX7nE
	2ofv69/jClR9nqVvZ6VhfquwbE5w5Wft3hLUR/FNPNLd6bmO9PfqV8isybqIXHro3dTRr+bc2Vz
	q4tp995CXc6ZuWTcgggFs1Yu3yr+Qg9Sd3NLDbJUI4cCFPTTZB7ZYbt+WIwF3p1ibQjMZROio4y
	V02P3HMRqc5Lk3iWpsyr/8MWRvyRYT9FwcaKPxh+Ga+VkM2EsJaod3wxftXv7Uh5Ih1d14khlxp
	hw7SIRZdAR8Ep6tmg0Zmsnj25AIYaWYVmI60peZGortVn9JkPBqeSvhGwIonrX1eeiz9rxiXxFR
	LbJ0dTgXfqI9utCn6dbc5i6TmCz1dq8iwbe5gZ0shc5qCHsPFUJqazwwahZGGwCjifEDmF0ixkS
	LCa9cozWjelcazcu4Hm6dMwq0Kmg/fejHz81Bd/MCDfFwUZ9hb1c2oPg3IJfNIPlnP6kvgNtCM9
	gx+Ua4Ka0By8LOCNPzCiPBq1pWk7QsFJZZafrIQdnemCY+LXS1IdRPNN1SQ2WOBAqeX7n1kzEQ2
	irD5uMCVr6IrQCj1uSwuZukRegfFm7imfDkGJg+kgwCApgDySK31iRzSmLLoydks1kRzNrNm
X-Received: by 2002:a05:7300:6115:b0:38a:cbdb:36a3 with SMTP id 5a478bee46e88-38b278d06eamr38206061eec.15.1798643742188;
        Wed, 30 Dec 2026 07:15:42 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm48484177eec.6.2026.12.30.07.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:15:41 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH v2 8/8] gdb: add PACKAGECONFIGs for xxhash and intel-pt
Date: Thu, 31 Dec 2026 00:15:27 +0900
Message-ID: <20261230151527.1135568-9-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151527.1135568-1-yamane07ynct@gmail.com>
References: <20261230151527.1135568-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:15:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253862
Content-Type: text/plain; charset="utf-8"

gdb-cross was linked with libxxhash and libipt of the build host when their
headers were installed there.

OE-Core has no recipe for libipt, so enabling intel-pt requires one from
another layer.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 meta/recipes-devtools/gdb/gdb-common.inc | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-devtools/gdb/gdb-common.inc b/meta/recipes-devtools/gdb/gdb-common.inc
index 474cdf6514..b818bd7ee8 100644
--- a/meta/recipes-devtools/gdb/gdb-common.inc
+++ b/meta/recipes-devtools/gdb/gdb-common.inc
@@ -39,6 +39,8 @@ PACKAGECONFIG[tui] = "--enable-tui,--disable-tui,,ncurses-terminfo-base"
 PACKAGECONFIG[xz] = "--with-lzma --with-liblzma-prefix=${STAGING_DIR_HOST},--without-lzma,xz"
 PACKAGECONFIG[debuginfod] = "--with-debuginfod, --without-debuginfod, elfutils"
 PACKAGECONFIG[source-highlight] = "--enable-source-highlight,--disable-source-highlight,source-highlight"
+PACKAGECONFIG[xxhash] = "--with-xxhash --with-libxxhash-prefix=${STAGING_DIR_HOST},--without-xxhash,xxhash"
+PACKAGECONFIG[intel-pt] = "--with-intel-pt --with-libipt-prefix=${STAGING_DIR_HOST},--without-intel-pt,libipt"
 
 GDBPROPREFIX = "--program-prefix=''"
 
-- 
2.43.0

