Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1538.1797378009705064175
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=lKDpo1Ru;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so978554f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378008; x=1797982808; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XC2VdxmwLaIHcvkW9BM3m8ILowbCTbVkwzrdIT/UZKI=;
        b=lKDpo1RurBjndJliMBzSWZyhGOvnUPzjFwTnsQa3P4fgpCHByOxRSorqUpH5FkG2Y7
         xrCNHIV1pgtHx1n+cQESxb/sXDfvZGTJvW/XMJu0Jf4AXfnIhFIx4S4eJ7IXwlG/F+UE
         sgKlFeji6u0tRJnxE7TmSTXAPFR6IyuCtOSaflkS4pNbVQdYT5we/9BBS0XAyQp+bg53
         9IJGpQSG3iZk+bsgvbp3d5Gj+nEFfmg8igkZuqLwFT77WC0wuVCmu0NgoAN6+wvInD5D
         RsHFRHXeRSl95VWzxsO3JNdwqstS+Us/Qg05a520TdHX9hWVbVWUQws6C3OpaesV/b7P
         DUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378008; x=1797982808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XC2VdxmwLaIHcvkW9BM3m8ILowbCTbVkwzrdIT/UZKI=;
        b=psM1bwUSPG7h0FLIEYPephjYOw8sedQ0JLZiKpHS2kNqnmGXTc1O+VyE7qbFTyU48y
         974XmRwFOpV0mLTveWhi5oKUVxo4ZwHkYJNmTz9uPCl1P8y9U0bbHKY/J/acFHTJupMk
         4kc6c0U7hKMmR2pJVese2QXsb70iLokHHflbU8fOqNBMpKfHUMKw51/GTfqvZC52SgM/
         cS/qRIl7Ks/2zTmenJMgYp2Lp5UtRZ3nyA2pjdnRr6zkhy3L78YegHLsIyg6gnuZfeOe
         eyru3xywda1IUbL/uYhBGbTIrCYu8O6YzKATmaDDIV3Xczu6ZsPUZZQvkStq4uR+EZ77
         DcQQ==
X-Gm-Message-State: AB4q+uFoc10LLFjYrz/o3bj098/rbvl/nTtsJ6AvcLci2pS0DeKTWhti
	7ltQZP7Cole/q6FtbvoRHesb6wsz5RQPQZNXvqDdav1LpsyBhssh6mGzJDW0UgYhe87b0bDdVQk
	Y58gdijI=
X-Gm-Gg: AZFdTZfGXpoEY2I1UWzjf05CUI160inZ2hIod1s7wmZ2o87VzCLd+AnlL3lSCP44x/o
	JgpgIXyQ4jqaPDFOsdit0m3F1jQwITitQ1sOBixVT2mxnDRRkqFkOtfzTWyYBHV4UxKFbsaPqav
	9Mpf15cF8f+s/fUIyCTgnqJa3v4+BE2jz+/WY2CP0CAoZ7rAx3uIJWrm+j9n+NB9ntAsLYqygKl
	LsbfHwkN1Se+SzdsM/OR4ByW68pPAxeV2z0VxJ6bnxoQcfoWgGApbUfR5FKw6b0xlO5VztyfCiQ
	nghHd19Hp8kHwH+haWvf/kR98GxBWL1JglKwNeRPhkWF44lPhfR5MNhYnjtQIUgsRfkeMc3X7Wr
	ZJlyZ86I+pElv1zQ9yryHDTAx8aGuppK3qoHxYj6jCxmCiqPY6BMHe6hhT+/NNYq6xDlYb+lS/d
	vxpDTfkv0OoueG3qhViV4Z5/Wm+PVxQaqMO8odimXxzZLwGD5chbB/PyBDyHXo4wG+CF/zCFDyc
	KMBj76MvCShIQg5yOFn5MlXSXXReo+9RLPJn0xWrNXv7no9CKlvYGzkyN890gxg6QN1XisdzDEV
	qHxWeI9dcxgrz+qSTDVyNWUPqCrhFg02LkDk70/4WZIrm7j6FCyHZ8mco7tdRwmg7/9USv107ed
	3qOyK7R4Nu/8/F4kIJKjs+5by8BMh0GdOOFs6f4Jw1TvZVO8r6A==
X-Received: by 2002:a05:6000:18a5:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4ea7c946ce8mr751503f8f.18.1797378008318;
        Tue, 15 Dec 2026 15:40:08 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.06
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:08 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 60/78] inetutils: patch CVE-2026-95510
Date: Wed, 16 Dec 2026 00:38:55 +0100
Message-ID: <dd1c7a06ea61e103103ad611f07b1c69d410df4e.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253017
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch referencing this CVE.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit be8a31ed37bce05cffbf902faad589eedd9173c7)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../inetutils/inetutils/CVE-2026-95510.patch  | 40 +++++++++++++++++++
 .../inetutils/inetutils_2.7.bb                |  1 +
 2 files changed, 41 insertions(+)
 create mode 100644 meta/recipes-connectivity/inetutils/inetutils/CVE-2026-95510.patch

diff --git a/meta/recipes-connectivity/inetutils/inetutils/CVE-2026-95510.patch b/meta/recipes-connectivity/inetutils/inetutils/CVE-2026-95510.patch
new file mode 100644
index 00000000000..9160b0b618c
--- /dev/null
+++ b/meta/recipes-connectivity/inetutils/inetutils/CVE-2026-95510.patch
@@ -0,0 +1,40 @@
+From f756321da9b964fc27fc43652b73913117883047 Mon Sep 17 00:00:00 2001
+From: Brian Mak <brian.mak@hpe.com>
+Date: Mon, 14 Sep 2026 15:44:23 -0700
+Subject: [PATCH] libinetutils: zero-initialize sigactions and sigvecs
+
+This commit fixes CVE-2026-95510.
+
+* libinetutils/setsig.c (setsig): Initialize the siactions and sigvecs
+to zero.
+Copyright-paperwork-exempt: Yes
+
+CVE: CVE-2026-95510
+Upstream-Status: Backport [https://cgit.git.savannah.gnu.org/cgit/inetutils.git/commit/?id=f756321da9b964fc27fc43652b73913117883047]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ libinetutils/setsig.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/libinetutils/setsig.c b/libinetutils/setsig.c
+index de7fa7a5..29c6980e 100644
+--- a/libinetutils/setsig.c
++++ b/libinetutils/setsig.c
+@@ -30,7 +30,7 @@ sighandler_t
+ setsig (int sig, sighandler_t handler)
+ {
+ #ifdef HAVE_SIGACTION
+-  struct sigaction sa, osa;
++  struct sigaction sa = { 0 }, osa = { 0 };
+   sigemptyset (&sa.sa_mask);
+   sigemptyset (&osa.sa_mask);
+ # ifdef SA_RESTART
+@@ -42,7 +42,7 @@ setsig (int sig, sighandler_t handler)
+   return osa.sa_handler;
+ #else /* !HAVE_SIGACTION */
+ # ifdef HAVE_SIGVEC
+-  struct sigvec sv, osv;
++  struct sigvec sv = { 0 }, osv = { 0 };
+   sigemptyset (&sv.sv_mask);
+   sigemptyset (&osv.sv_mask);
+   sv.sv_handler = handler;
diff --git a/meta/recipes-connectivity/inetutils/inetutils_2.7.bb b/meta/recipes-connectivity/inetutils/inetutils_2.7.bb
index eb8b669e7ca..fe579198137 100644
--- a/meta/recipes-connectivity/inetutils/inetutils_2.7.bb
+++ b/meta/recipes-connectivity/inetutils/inetutils_2.7.bb
@@ -23,6 +23,7 @@ SRC_URI = "${GNU_MIRROR}/inetutils/inetutils-${PV}.tar.gz \
            file://CVE-2026-28372.patch \
            file://CVE-2026-32746.patch \
            file://CVE-2026-32772.patch \
+           file://CVE-2026-95510.patch \
            "
 
 inherit autotools gettext update-alternatives texinfo
