Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1517.1797377995147731711
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=CcYcR75q;
 spf=pass (domain: smile.fr, ip: 209.85.221.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1052315f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377994; x=1797982794; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MDZAkIqsrQUkcuYOhTQuDkmOCH14Ug3lbS89GjNJ3bg=;
        b=CcYcR75qYWm0Lywy4LDo90dyMHnlyeBM9i78XDQ0psTz4v2dXWVdHdLcJ2gnzSMoCn
         3oyvpUoMDndYK+El69dPsSjHK0F3LAk+RaFiitQOmEFDOLayGB88mmCUerVOYOG+tUTO
         xKl7zB6RxEmK2QFLne2B73SruQd6rNR6rmKFSfhJcjoMU5tXPmS4i6crF9K1Dmu7nA9q
         Qv3y+KdE9pHnNrOnREMRYoUL3frUwB0g9fmF30Ha7kOOghy644NOHJo0QLc81Ldyqr7G
         hqXASB1JdsbCGX+XRHPaXcG4mDQmWswXqQ6OHO5qDlxyO+wy3DpWGA2G4+BqFYWqofGH
         4+wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377994; x=1797982794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MDZAkIqsrQUkcuYOhTQuDkmOCH14Ug3lbS89GjNJ3bg=;
        b=DygITuj6mb84H9HTArrFfR0/OHUhkhJh1Oj9cvGcQs92L2KU/1MyCn0PgyUPeVjYHn
         5BPFut4h2J/8vjgVpmUNxDvS3F31dDDfrFg7DAwwg+LaNb8ViQ1g10Hwp4cXknRXfHyx
         M8a750hiI0hwKolJZGov271dJqLHRbJxeoslGvu4rc8znW5P11aaW6zbU/NkTRfT7E5Z
         IA/c8QRAU6Kf1AYb26y6Aho7MjcyIf7Da1tsKkdLO7uNDQFx/qg9j7qK5dZiEiZhnNZk
         ctxWsDsNuEMfa7VXtQVRmhG07R/y18dv/xWtQxny9yqsNghcyx1X5rpG9pHnYeQUF9FI
         s5aQ==
X-Gm-Message-State: AB4q+uEXSR8qNbuvj2T/ZahaJtFqYqlFZ96Ym//RY+s/ziy8PmTyJ5Po
	l5E7aVQTn2MADnyqD2hiDRlNxZSZKc1hvSnE3npEgXA/tFGP6M3XapiMPJCOc95VhAGOYyeCo17
	F/GWwun8=
X-Gm-Gg: AZFdTZdxsMHoQgWS0qjRMWmzioqASy3adiA4mmmHb/DT9P/7Y4FnTaR1npHQst5lxMW
	C1pLbH0QfOHcNw3WIia8PcodWMpAj34BMrdZnxpP8FcmpBFBzMj2LnwuDqJWZ2lfscbd7lv9c6q
	G8LJuIGxSEjxI+iD5gLEhz7p9tz2mV+VPw2BQ+trPO9jrUbcPuSUJDgXje+QhJk4Av9EQwnUuyF
	EHIXtAw9GKV/jb0QJHfccZJ1aJtN5fr/TJa9FL5lpGXjhZbkm9jpZi2cV0q7xy4rsO6HjvhsNjI
	nGxKqO6XCpEcgsd7ScYyoz9vsNrryHCr+bX92LTCQCYDjbtz69ZKxVl6OB4YN4zJin2Dw8Z+M7P
	bgxdK11euOMwegeUSHPvPgxm4z9ytKPVU2xD2odGSkTFIgFWQoJr7RlMO7yCnBWy3I0elfGUPoT
	pYSqYxUxpprv2VzJgZSRS59R/667XxkfI9PA5p79oKiS23UkckKJLTJWnU9Gha8KmumMDPwbWhA
	krBjlNC7Kvf77+nWM9+3ocoHamAc0shp4HV7jjrQtstxw8zWpTBv1Uu9eoed2/UWJ9h6/VYKcxm
	QcXPkte2WENN/pPWXnHpNsCF/c+FE0qq8gNsxRNG9j+stSG5z+J+mkMIpE0JWwdOPXZsLOBQLHi
	Gb6cxQxvNeg4NNma2Gv7HEK6e/FIjZl88gBvHGuKKHSy+47mslg==
X-Received: by 2002:a5d:6f0b:0:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4ea7a7921d4mr727264f8f.8.1797377993700;
        Tue, 15 Dec 2026 15:39:53 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.53
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:53 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 34/78] busybox: fix garbled ash tab completion
Date: Wed, 16 Dec 2026 00:38:29 +0100
Message-ID: <3ee6359b4f4f600533c515ed2995b191c8b0a17b.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252991
Content-Type: text/plain; charset="utf-8"

From: Alex Kiernan <alex.kiernan@gmail.com>

busybox 1.37 moved line editing to stderr (fd47f056765a) but left the tab
completion list on stdout, so a double-tab completion garbles the command
line and leaves the cursor a line low. Backport the two upstream fixes,
which are in 1.38.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 ...printing-lines-during-tab-completion.patch | 37 +++++++++++++++++++
 ...needit-fix-left-over-print-to-stdout.patch | 33 +++++++++++++++++
 meta/recipes-core/busybox/busybox_1.37.0.bb   |  2 +
 3 files changed, 72 insertions(+)
 create mode 100644 meta/recipes-core/busybox/busybox/0001-lineedit-fix-printing-lines-during-tab-completion.patch
 create mode 100644 meta/recipes-core/busybox/busybox/0002-lineedit-fix-left-over-print-to-stdout.patch

diff --git a/meta/recipes-core/busybox/busybox/0001-lineedit-fix-printing-lines-during-tab-completion.patch b/meta/recipes-core/busybox/busybox/0001-lineedit-fix-printing-lines-during-tab-completion.patch
new file mode 100644
index 00000000000..59ced37744d
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/0001-lineedit-fix-printing-lines-during-tab-completion.patch
@@ -0,0 +1,37 @@
+From 7e469dc3697df810973394b5cfaf81fbe48bc330 Mon Sep 17 00:00:00 2001
+From: Ahmad Fatoum <a.fatoum@pengutronix.de>
+Date: Tue, 15 Apr 2025 23:45:54 +0200
+Subject: [PATCH] lineedit: fix printing lines during tab completion
+
+Indentation and escape characters are all output to stderr now, but the
+matches themself remained on stdout leading to garbled output on Tab
+completion.
+
+Print the results to stderr as well to fix this.
+
+Fixes: fd47f056765a ("lineedit: print prompt and editing operations to stderr")
+Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+Upstream-Status: Backport [https://git.busybox.net/busybox/commit/?id=37abfb919dfa92132bc7a14c583016a46026729b]
+Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
+---
+ libbb/lineedit.c | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/libbb/lineedit.c b/libbb/lineedit.c
+index 543a3f11c3e4..1f4b011008b6 100644
+--- a/libbb/lineedit.c
++++ b/libbb/lineedit.c
+@@ -1170,9 +1170,10 @@ static void showfiles(void)
+ 			);
+ 		}
+ 		if (ENABLE_UNICODE_SUPPORT)
+-			puts(printable_string(matches[n]));
++			fputs(printable_string(matches[n]), stderr);
+ 		else
+-			puts(matches[n]);
++			fputs(matches[n], stderr);
++		bb_putchar_stderr('\n');
+ 	}
+ }
+ 
diff --git a/meta/recipes-core/busybox/busybox/0002-lineedit-fix-left-over-print-to-stdout.patch b/meta/recipes-core/busybox/busybox/0002-lineedit-fix-left-over-print-to-stdout.patch
new file mode 100644
index 00000000000..03edb41f457
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/0002-lineedit-fix-left-over-print-to-stdout.patch
@@ -0,0 +1,33 @@
+From d19748647d03ca9a067119ce6e040fbd7b45c695 Mon Sep 17 00:00:00 2001
+From: Ahmad Fatoum <a.fatoum@pengutronix.de>
+Date: Tue, 15 Apr 2025 23:45:55 +0200
+Subject: [PATCH] lineedit: fix left-over print to stdout
+
+There's code printing to stderr both before and after the single call to
+puts inside put_cur_glyph_and_inc_cursor().
+
+This is likely an oversight as we want everything to go through the
+same file descriptor, so switch it over to fputs.
+
+Fixes: fd47f056765a ("lineedit: print prompt and editing operations to stderr")
+Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+Upstream-Status: Backport [https://git.busybox.net/busybox/commit/?id=952a7b9cececa314b2f5a9827dac8213b1a74460]
+Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
+---
+ libbb/lineedit.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/libbb/lineedit.c b/libbb/lineedit.c
+index 1f4b011008b6..206fc36ef5c0 100644
+--- a/libbb/lineedit.c
++++ b/libbb/lineedit.c
+@@ -451,7 +451,7 @@ static void put_cur_glyph_and_inc_cursor(void)
+ 		 * have automargin (IOW: it is moving cursor to next line
+ 		 * by itself (which is wrong for VT-10x terminals)),
+ 		 * this will break things: there will be one extra empty line */
+-		puts("\r"); /* + implicit '\n' */
++		fputs("\r\n", stderr);
+ #else
+ 		/* VT-10x terminals don't wrap cursor to next line when last char
+ 		 * on the line is printed - cursor stays "over" this char.
diff --git a/meta/recipes-core/busybox/busybox_1.37.0.bb b/meta/recipes-core/busybox/busybox_1.37.0.bb
index b020c923be3..6cabd625265 100644
--- a/meta/recipes-core/busybox/busybox_1.37.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.37.0.bb
@@ -67,6 +67,8 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-29004-01.patch \
            file://CVE-2026-29004-02.patch \
            file://CVE-2026-38754.patch \
+           file://0001-lineedit-fix-printing-lines-during-tab-completion.patch \
+           file://0002-lineedit-fix-left-over-print-to-stdout.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"
