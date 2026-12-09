Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8406.1796855591436651362
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=nUX+qL/q;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1026961f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855590; x=1797460390; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYNhGr8vWTCvm3O1RE2bku9Mdik/oJ8/XmtHdi4VutM=;
        b=nUX+qL/quBwHjpixiYni90KmqQgEsqyBVUMe6btS9Cy9qPRyEIaMts4TReukkS35HM
         y4cyL/1Vdb19vR4IN06cNJ9UuoiRyE3n5GbbJLztLzfrX1bFnVZgNHYeFyGbSPJHEYM0
         DzSDi71fonlSUQUb935vaUORvsPKZdLjDBPorMpJ+Wni9MI4ppvUcXwZSkFnpIPXu6GU
         tD2aSaERxn/13TLfcP/E/3rpbCCz+w8pidulP9n5XxHLfAQ/lDDsIi37Zj1uj74qbeJR
         pAuf96uEE6DVVHBpZE0uwclXknJtt0xOotDTb0PhrPeuo9z4EoR6ApopK4z48fKop8eG
         QS+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855590; x=1797460390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OYNhGr8vWTCvm3O1RE2bku9Mdik/oJ8/XmtHdi4VutM=;
        b=Jgz4bmglbm16uU3QMy9hDhAriWymc5uP/2scjeNfRqEOiRXkoCQiubTS5/ZHnc9gfT
         Y9PLwtIVCQ0L/imAP4Dc9/TsmWbvTi6XNLso/r9A6WVgxEFdKsxZqGG983GT+aGNdh5a
         SDW5e7zAjxYoybXEFIPrgw2yFeL30JSZPhulerBX8H6rHj2RmmgXQTZ+KBUPBZe7+CCf
         r6RnEMFLdGErq8J+mPkvEiZMCp+HOaOaa4L9dRsdaF7dmDRuLGAVX9RBuARWVZEJVYvi
         3fA/pjo5b79NT0OX1uD7yyk+X4rNaW6MS+yUI8aeLpdkI74pp202XqsHe7XRYleBqrAv
         zl7A==
X-Gm-Message-State: APuU4Z+04bE57flySrFa48qnIBd1HCwc23mJCl78blOU/VrHqS2qesD7
	//MhjpEwMEfWn45kfgga209OvtlSJwgtQgL551qLQ7NPzvIDKJ/u2d87naId4U/Y0HJ6ljV6UMo
	uD1gWTrg=
X-Gm-Gg: AZFdTZdMEZAE3NgFHbZVwdTcQPperzGU44VisnyXjqWGj1a0XQ3Oh5Qaaw7ASOKk2VY
	ZLbgv5J3IH+Zfj3Yogh7Rm0bXYc93yliASK72ucFqO81L8oMVErYARU66bRLmaMDI8LXIKWQMu+
	UODEkTD5SUj3jOGzx1E9LYR6NqPUx42TzjaYS2GMllD7OoRVSX82AU62b5TRhcbx2GCbrL2697R
	1a9yNiVSlJ9tJqBMOKRoyPl2MMoEavypMuFiaC+R0J1hgmjhRpiE5CJwKakcaJwQ9BmRH+ofI7Y
	LHpWm28qqx9wHE0sqU4BGZJlIEsQODaGL3smP+N0vSV0hY0itq2NphjDilsTqecPK4E7EmXZQxQ
	fDTPThyYK5Hf7wVRb16dq/1Kx2nIfCiYq2p6IST3GMdS++QMWmn4GJLy/n/671xWnEjAncHUv8A
	V3byM/pULtkyqxXXrGPiwpb+PmrD7gbHwQJub4+NeDlIbo0sDgHZ92H2HtyEpkk3lyyowOPmcnD
	9qEnGVVRBC9abJGBbG+TESJY7Tc0/WklSy5uyerh1p9N/yntMPOfTWSaaUCs11nZem8CMo1InKa
	6eQmRcTuir5dt49KyBjD6/XbPARJwiy5Lq4Q6+rMw8U0pE7m8hoFdz0mYlRQlwXOrH7fMd9GcGE
	/f5PB5oCrJUyD2ZEtPorJfUWsk98lj0S9tRU8TadG3Tc/byQafQ==
X-Received: by 2002:a05:600c:8184:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc0ed277d4mr72465945e9.25.1796855589977;
        Wed, 09 Dec 2026 14:33:09 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.09
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:09 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 60/76] inetutils: patch CVE-2026-95510
Date: Wed,  9 Dec 2026 23:32:01 +0100
Message-ID: <76326d1d779649fce54a15a9ca82ac88735a23c0.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252466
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
 .../inetutils/inetutils_2.8.bb                |  1 +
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
diff --git a/meta/recipes-connectivity/inetutils/inetutils_2.8.bb b/meta/recipes-connectivity/inetutils/inetutils_2.8.bb
index b87c0ede43b..982940e4958 100644
--- a/meta/recipes-connectivity/inetutils/inetutils_2.8.bb
+++ b/meta/recipes-connectivity/inetutils/inetutils_2.8.bb
@@ -18,6 +18,7 @@ SRC_URI = "${GNU_MIRROR}/inetutils/inetutils-${PV}.tar.gz \
            file://rsh.xinetd.inetutils \
            file://telnet.xinetd.inetutils \
            file://tftpd.xinetd.inetutils \
+           file://CVE-2026-95510.patch \
            "
 
 inherit autotools gettext update-alternatives texinfo
