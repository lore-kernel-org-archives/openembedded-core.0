Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8337.1796855592180448135
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=OielrLZN;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so10773145e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855591; x=1797460391; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+vvVnZvB2FH3ZEoTXpki5I4ASpsVUSJMcXpf//+4Mss=;
        b=OielrLZN9Jo1CAcbvAKTRy9J1dQK3/9OqilaxoAkvrm/UoEG2aMWW4HNt9bv4LsR32
         0m+Poi0ruNRBX2tHas3c6CulZtCfEy/V/4VKCG2t1TUCBH/375FzkTsfOFF/owI+fTbq
         mT1ZocYXo4ZUyaFC4wa6mBuiNKFSyOVKohv4deY/k6uk3FNmUCwLd4vX3k6zgd1u/LsY
         b9qi16Zw8rhR56Z4NmRhD6oQLtauvfk7w9f4zNq1oHGZHwOJ+Fgm5sSksdumjbkxUXEO
         2RL8g7VIbBZ1iX9QGoi0zOlVDoAC07AiPLR/lmHKv5Spis/sFdnd9bS4K3dPFZKbtKRX
         2DsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855591; x=1797460391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+vvVnZvB2FH3ZEoTXpki5I4ASpsVUSJMcXpf//+4Mss=;
        b=n0omWmQfysHq18CV2vtFaatr1J/ewrbDj7K4PfMbgWYnv86wHiJ6eY82n8V/WSlOrp
         +32iELluh3mEzFsLkPS6LDS8FQr37v9E6UdT7+XuNePd4T6FGJBclFHNX+yYTBd/ZPNI
         o8ODc3nuiGndyGYawEQcppZ4kl/tEJR3xEwnH8D2uZNnd81C33KDgBkWW+ulkw4E0UFH
         vSPdqJlnMK6qmXo40qEGgbPNsLstmBnTIz6PaCKR1wUk9K9xUsWuXm+SJsxpu6sVjoNC
         AyBtl+lb58R2SLKj26lAWFa5UM8/Z+T54OIKK9SbFMi0BfnvpG1RtXT/PcatMMNMDDh9
         /QDg==
X-Gm-Message-State: APuU4Z/yl+yk+yDqL3a5sP0QxN4QZVpqkyqaWvKCiPQoaBRkdg4z5p46
	Q6wbmulkUpOf/4Z2z4sFoRwI3n5/IzqlqdDhNyjwtwO1NFNO2M533bsyBI0VVkLqH6elAy6UK/l
	i2XGPFvw=
X-Gm-Gg: AZFdTZeJdmwjp9Z9xbv0AFxFh7PGkzeA/TAEdVv42Mo45RmtGgDlvPiCF1N77En3+tW
	93i5GuaPJCboRG/VXMVWf/lhtCdEhgBChjqCpbcwU/+yJpBidhA6UsaYW9GML4tLfSkIPxtKgF0
	heYF9peeAtavlR8QwT8aNguLFR7wUHZWO1ay01fHAwwpDYNybsnY3QXCLKHveGHv7PJbNJv3/WN
	wMH9ukuTDg6cU0d5fn+PFmtnG2pYZQwRfTxMafKraPC3b+fL+8w0lSgsCqojaEmS2rnEREyzJWZ
	JFNqiTVQ3yar4MozfUK1I912bN4YxGNn/o4DZyfOYugTDlmVMrzOw/WdFAQI9HpV9gXZFNqhHcB
	TIUcllvCmTUbwWhLT+u9J2Y6aoY2+YnMKXOpmxWkR2XcmNQZYeN54MOgXm1fjg3HazS/1YixeS9
	aVhZ2PXyalHtKO1czCD8xuMuxGbJW3BOSNHv0VXEO3MJ8yfCwbbIogcnA0ZnFqurysXQ/7Ngjgh
	HKq80pn2pAzhdlqcZ2IYC6HItAF+5+UWYg0X8lNqK+tZJOlPxJlQXJ1eZsB1eUAVfkAu+numwIC
	fWXAEdhqoFh7Uhr5keS//qAR3waxvOuIRxx/nGzM8dM0rkdXc29+fRRzFp5pbmXQc84bsxkRAaY
	cMeZLEsKzErEn0BwdechpGtKd17PmwpbtIhjlqFaUj540NYlVUA==
X-Received: by 2002:a05:600c:a00d:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bc0ed28b87mr79966035e9.31.1796855590643;
        Wed, 09 Dec 2026 14:33:10 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.10
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:10 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 61/76] gpgme: patch CVE-2026-129975
Date: Wed,  9 Dec 2026 23:32:02 +0100
Message-ID: <5ff56e906920d3a37a037b8db0b4060dcda6cbaf.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252467
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch per https://security-tracker.debian.org/tracker/CVE-2026-129975

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../gpgme/gpgme/CVE-2026-129975.patch         | 64 +++++++++++++++++++
 meta/recipes-support/gpgme/gpgme_2.1.2.bb     |  1 +
 2 files changed, 65 insertions(+)
 create mode 100644 meta/recipes-support/gpgme/gpgme/CVE-2026-129975.patch

diff --git a/meta/recipes-support/gpgme/gpgme/CVE-2026-129975.patch b/meta/recipes-support/gpgme/gpgme/CVE-2026-129975.patch
new file mode 100644
index 00000000000..dcf0317c8a4
--- /dev/null
+++ b/meta/recipes-support/gpgme/gpgme/CVE-2026-129975.patch
@@ -0,0 +1,64 @@
+From 14499348b966cd7b3d72afee15a5cd51cdd0a727 Mon Sep 17 00:00:00 2001
+From: Werner Koch <wk@gnupg.org>
+Date: Sat, 14 Nov 2026 13:43:00 +0100
+Subject: [PATCH] Fix a double free in the status line read code.
+
+* src/engine-gpg.c (read_status): Immediately assign the realloced
+buffer to the context and not just at the end.
+(read_colon_line): Ditto.
+--
+
+This fixes a 24 years old bug introduced with
+Fixes-commit: f12433c1e476f52c92496a885c1ffcd10fa2a322
+GnuPG-bug-id: T8557
+Reported-by: Johan Carlsson (https://hackerone.com/joaxcar?type=user)
+
+CVE: CVE-2026-129975
+Upstream-Status: Backport [https://github.com/gpg/gpgme/commit/14499348b966cd7b3d72afee15a5cd51cdd0a727]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ src/engine-gpg.c | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/src/engine-gpg.c b/src/engine-gpg.c
+index eea97bc7..66e567b0 100644
+--- a/src/engine-gpg.c
++++ b/src/engine-gpg.c
+@@ -1494,7 +1494,9 @@ read_status (engine_gpg_t gpg)
+       buffer = realloc (buffer, bufsize);
+       if (!buffer)
+ 	return gpg_error_from_syserror ();
+-    }
++      gpg->status.bufsize = bufsize;
++      gpg->status.buffer = buffer;
++   }
+ 
+   nread = _gpgme_io_read (gpg->status.fd[0],
+ 			  buffer + readpos, bufsize-readpos);
+@@ -1606,8 +1608,6 @@ read_status (engine_gpg_t gpg)
+     }
+ 
+   /* Update the gpg object.  */
+-  gpg->status.bufsize = bufsize;
+-  gpg->status.buffer = buffer;
+   gpg->status.readpos = readpos;
+   return 0;
+ }
+@@ -1647,6 +1647,8 @@ read_colon_line (engine_gpg_t gpg)
+       buffer = realloc (buffer, bufsize);
+       if (!buffer)
+ 	return gpg_error_from_syserror ();
++      gpg->colon.bufsize = bufsize;
++      gpg->colon.buffer  = buffer;
+     }
+ 
+   nread = _gpgme_io_read (gpg->colon.fd[0], buffer+readpos, bufsize-readpos);
+@@ -1726,8 +1728,6 @@ read_colon_line (engine_gpg_t gpg)
+     }
+ 
+   /* Update the gpg object.  */
+-  gpg->colon.bufsize = bufsize;
+-  gpg->colon.buffer  = buffer;
+   gpg->colon.readpos = readpos;
+   return 0;
+ }
diff --git a/meta/recipes-support/gpgme/gpgme_2.1.2.bb b/meta/recipes-support/gpgme/gpgme_2.1.2.bb
index 32db75fdfd7..ba35354dae4 100644
--- a/meta/recipes-support/gpgme/gpgme_2.1.2.bb
+++ b/meta/recipes-support/gpgme/gpgme_2.1.2.bb
@@ -22,6 +22,7 @@ SRC_URI = "${GNUPG_MIRROR}/gpgme/${BP}.tar.bz2 \
            file://0001-use-closefrom-on-linux-and-glibc-2.34.patch \
            file://0001-posix-io.c-Use-off_t-instead-of-off64_t.patch \
            file://0001-autogen.sh-remove-unknown-in-version.patch \
+           file://CVE-2026-129975.patch \
            "
 
 SRC_URI[sha256sum] = "0687a95b299871c4141f507c0f740de6b429c9ac067d0fa4e062e3264df5fb77"
