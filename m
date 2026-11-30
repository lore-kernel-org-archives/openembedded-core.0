Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34555.1796052433500548585
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:27:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=A2ko5SHX;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7230711f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 07:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052431; x=1796657231; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j1wOnI/G9/vJu6K1Q3n2tqVCxvtC+TuQ6QueWjN8UFg=;
        b=A2ko5SHXhk3PnhelwNpQG1Ux5sEgMCD9oGtr9DVBCOYcGU4SKcl1WdvTxsCtMrMQIn
         t1hzoNC37CaVWGWZOKzQnWInkm/6Ic1s68B9KG9UVwQgXIX40w0b1gLgADSm1rlvVwRH
         oEifKdJ4sXqSq+5WbOsNwYNo1YvR7Rn5CV+lo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052431; x=1796657231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j1wOnI/G9/vJu6K1Q3n2tqVCxvtC+TuQ6QueWjN8UFg=;
        b=NooaqI6PyQCWpxlIpW38PN5TnvgPVxwsiuQhIw8+f2K/qzlc7pRkuIHMpczEc6GXYd
         fB2ALQeYP9XBPCbk14aT/UUlRwlqIpdmcCaNAt2rd2k/FLaQ20maKROumTzT0PzQHDf1
         ujgF25K0MNKdZnM2u4QqFZKmwttKmIiaEUFFFXorVJHSuI7lhtDZdlI19gYQK+uv6IWc
         1AFN/wGVdb/m6uf4gC8uabigsgjzM+wKllpNyYKyn9cDsMhiUlutui/5/2CV4nBcVeer
         WSk8hEcpTuts9uKjlHJ2J9nS6ObO1b4ItAThN+p8offN0HRPSdyrufDbybsVutObXFGM
         9qOw==
X-Gm-Message-State: APuU4Z9TEtnsZ2zS/b7VR0bkpjzyA5e83aOXc9BceNMw0ir+qtSXLMCc
	HZeYw/M8VeJyujmV3BEeFvHymsXyvk+x37FPZxW2zqnQb8nozd1X8I0RSSsKC0RntxvAr/W8Asp
	bOj3Z6Gg=
X-Gm-Gg: AZFdTZdmyG68MzMYjgjr90U2ELeayq+hKh4DgdDXyitpCeyxPBDmM5ANoQy/CbKkPOm
	w5qrBuJ80WTjeafI5y3PD+zMSpDOlvI6PFph0S00EaFM1RxxynWcAYAeq3kvFRCxl39zNwPN6tG
	KjakqNYvAFqeJkzy/X0EqxooeWRYsKe1lAiU6Peqb7vf9XonmPveBgBUgHvVc52iHdAbNbzLYhe
	2VbMvIEFYertPJWMZGs/LPjIgwq9egprBvdylCK9tNSx+ngNYPK6L5rzrwrH/YhlzM7YT4udtAu
	A0M+Lv3eOXbiibTrTUIM4YlW0lHVEvyECgRea4aKV9lgupRyZYc/TyTPt5h3+AQ6XW7kDg018r2
	FbUTlaGRMD+rMwYtqYOqCARIO/KokdQlpg2jih/MvSoekQSo5eSByWEvIJZH4rOzDRWm+/yIYo6
	IC5b/Z4hVXRcc75k+YBupURbsDXBR298MsU8YZTwh1xfShSlNUmV/H/qYQa2ku+7gM7pL6mJDka
	i9suaMX1ypT0GrrH3SifDFJKkjCAGB/0HrplGvJ9uifdP2LW4CuoBJI30dVVwgGEi3gO8xk8+Od
	EwULaGyxJ+icLSJVXcDM0mXM7hilgKWED+ikwVaJElCRQunLaTZ7bCfvWpE=
X-Received: by 2002:a05:600c:a085:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bb8881092bmr689628585e9.13.1796052431390;
        Mon, 30 Nov 2026 07:27:11 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1704014155e9.4.2026.11.30.07.27.10
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:27:10 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 05/16] bitbake.conf/base: Further HOSTTOOLS cleanup
Date: Mon, 30 Nov 2026 15:26:53 +0000
Message-ID: <20261130152704.3471590-5-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
References: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 15:27:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251614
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
 
