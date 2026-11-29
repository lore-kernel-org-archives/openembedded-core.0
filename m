Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21398.1795991661485987354
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 14:34:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=EKPE6Reb;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so6897698f8f.3
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 14:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1795991660; x=1796596460; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j1wOnI/G9/vJu6K1Q3n2tqVCxvtC+TuQ6QueWjN8UFg=;
        b=EKPE6RebkIPX6drCUf2IQ4brXCKIwths6cQnAgeVUsfliBmRuFMyT0dHSJtDDlug1T
         nOjxqIlVDFHVtjqZ0syvb7Ie0LGCNH35Fy2rYU0B32NPhmbrERm7oUORACvQGpGFWZQN
         MDcKA9Tj2oeZCrztaYcBZwuyAIEIsOv5SfDk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991660; x=1796596460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j1wOnI/G9/vJu6K1Q3n2tqVCxvtC+TuQ6QueWjN8UFg=;
        b=sXyPxlAsmbFfzQemu5XOpXIrYWkdIdmLNF14QKJHbgF2ZYBJlyKEm/KmAynmukTgC4
         mH57u/M+F8X+nB2qx+SLpbYGE+WSIZFm/Lfhi3qH2JjgXmy753KpltKWAR8+Ojb3tY8L
         cO7RAgfHXV11AG6Wd0aRIVl9II3ELel8t4YBzcdQyN81pP/ovxLoInTsuoSRmveOVrxu
         FWEMgfeArmOOYYh0I6VJcIWS+SK6FtLyUlDvb6WvePW/wjlObUI0eKKKRcZUf+TnqNzP
         uTRIKWA0W6J6BGQm4n12YSsKWN40SzSYmEjTgQVGwv2KTng6DdVcT9fcjI/XcIx4nYEW
         yoLQ==
X-Gm-Message-State: APuU4Z9fp7rDji0IgXhDmrFiOMR54t5jqiIroTZVBlEf4mEX4gK8URHh
	4udmwOL59n3u4rM+BUOQQvDvrStBlBJKwIeNEWsE1nEedQyyg7DSIMAQTzrqvbYsSD/ywtNADZx
	XgOalW0Y=
X-Gm-Gg: AZFdTZeJtLyyNES714eXLqBHpFAFMOYiSEvlgRRfWmGh+/qW6AY5HMV/yCTlOSHyfKl
	pVP5C0nUUXw9iwvfJsWQ/8TKijKx9EplsDHW6j05pyPcjAN6dLjLtt7CpLRQWO9VKe1reT/SXvX
	plzIBJOHSnDRSYdTvNur7g/AH4a02x5DBjZVX1jaO+r7B7gEh7YSE3WL6LKQIISF4HiKueDafP2
	7iHTpBg97lRb+7xi00Lc55C9OHWu2sTDnTKqpcxwissB4QoJLR5lyA/hJPp73+yPX219PcJRZuD
	yYtK/qht37JFfj6TFNo8O82ZuLEpvhoqIrsg34k+ryeeIJrqYP609hamZJNUL7CcMtlUMqFUlBz
	bA8TLEImHsIxVihCFFvk8A9oc6X5zZZTj3UMZh9owjq63Y3Eqa9E+Lk8hxIT6cJwKnKQ95tO57T
	B6s/GCHfsVtc5Sl8it40bp3RLFMJfxrONScCdDgXFWM6wXUVOVBOKKjzl8uKN1SfENcUgT0cZzi
	xhMTaZGX9gsoScVcPOlGHy5E18C6/DdfMyJpDIWyasA++J0xXIVFTztNSKheCAilVPc2wO8LiAC
	CWTaSq5o68JUzp+W1Pkk13jewRxNkdftwP5K+lB6OuQI5ZStUATpYPnHbQ==
X-Received: by 2002:a5d:5d0a:0:b0:4a8:eed3:760 with SMTP id ffacd0b85a97d-4abb225faa7mr67103925f8f.31.1795991659689;
        Sun, 29 Nov 2026 14:34:19 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:ae29:e6c2:9d28:81a7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm46002844f8f.19.2026.11.29.14.34.16
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:34:16 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 5/5] bitbake.conf/base: Further HOSTTOOLS cleanup
Date: Sun, 29 Nov 2026 22:34:07 +0000
Message-ID: <20261129223407.2976672-5-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129223407.2976672-1-richard.purdie@linuxfoundation.org>
References: <20261129223407.2976672-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:34:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251555
Content-Type: text/plain; charset="utf-8"

Move several fetcher specific tools to become RECIPE_HOSTTOOLS
(scp, ssh, sftp, aws, gsutil). This means errors are clearer, earlier
for those with recipes that use them.

It is assumed mercurial (hg) now comes from mecurial-native.

ld.gold is being removed from binutils so we can drop.

The bazaar fetcher (bzr) was dropped so the hosttool can be too.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/base.bbclass | 12 ++++++++++++
 meta/conf/bitbake.conf           | 17 +----------------
 2 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/meta/classes-global/base.bbclass b/meta/classes-global/base.bbclass
index f814f7fec47..1c8b5102639 100644
--- a/meta/classes-global/base.bbclass
+++ b/meta/classes-global/base.bbclass
@@ -670,6 +670,18 @@ python () {
             d.appendVar("EXTRANATIVEPATH", ' python3-native ')
             d.appendVarFlag('do_fetch', 'depends', ' mercurial-native:do_populate_sysroot ca-certificates-native:do_populate_sysroot')
 
+        elif uri.scheme == "gs":
+            d.appendVar("RECIPE_HOSTTOOLS", ' gsutil')
+
+        elif uri.scheme == "sftp":
+            d.appendVar("RECIPE_HOSTTOOLS", ' sftp')
+
+        elif uri.scheme == "ssh":
+            d.appendVar("RECIPE_HOSTTOOLS", ' ssh scp')
+
+        elif uri.scheme == "s3":
+            d.appendVar("RECIPE_HOSTTOOLS", ' aws')
+
         # OSC packages should DEPEND on osc-native
         elif uri.scheme == "osc":
             d.appendVarFlag('do_fetch', 'depends', ' osc-native:do_populate_sysroot')
diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 4cb4f9f9c6e..8ff14158d9a 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -541,22 +541,7 @@ HOSTTOOLS += " \
 "
 
 # Link to these if present
-HOSTTOOLS_NONFATAL += "aws gcc-ar gpg gpg-agent ld.bfd ld.gold nc pigz sftp socat ssh sudo"
-
-# Used by bzr fetcher
-HOSTTOOLS_NONFATAL += "bzr"
-
-# Used by ssh fetcher
-HOSTTOOLS_NONFATAL += "scp"
-
-# Used by Mercurial fetcher
-HOSTTOOLS_NONFATAL += "hg"
-
-# Used by gcp fetcher
-HOSTTOOLS_NONFATAL += "gsutil"
-
-# Link to git-lfs if present
-HOSTTOOLS_NONFATAL += "git-lfs"
+HOSTTOOLS_NONFATAL += "gcc-ar git-lfs gpg gpg-agent ld.bfd nc pigz socat sudo"
 
 CCACHE ??= ""
 
