Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1528.1797377998535099070
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=prNl2EX2;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so937111f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377997; x=1797982797; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oN4AdsgHAsh+pssq61lO2j6jCQDit+w7HKD64TB70aE=;
        b=prNl2EX2lPQ+Mbw1Xxl8E880AnslU4qYO8UyK8SVV7OekEHCMgU0f7u8z+J+TNLjP6
         CSVayQusSFakd1zIrPCJHrrTUSiSjy9JjPihd2isNgcWk6IFSM1Cwo3olU1wCef4wYR9
         XGI+2egb/APOxp3AWfsowD/1W36iZANKKtICY4KzudglV2obg7zBRyLSAVEdwyZfOZcJ
         grAT3zzaco4MRjJjRWFmTEp8+B0WZYbOzYNt9bwk5ozYPeoMO5NXRnfvl2LdGgD48Rl/
         UKt29F7cpK/LsFMbVJteNa0+n/gOYJI1dF1avvEhM53XGm8RnQyCIvsfllj6SuNTU9ki
         j61w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377997; x=1797982797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oN4AdsgHAsh+pssq61lO2j6jCQDit+w7HKD64TB70aE=;
        b=2FmtTowZMEn82Sig2C+s5xMkUWcD+JZ7qEkaNaUtGF+QZlAyK4XeHgJ80bsERfLh3P
         MLKvmHp3+VdJG0QCRbwVV8jPokNVGIo8c5tmrruHhBEhH7/6mB/gQ9rXNYh4YzA39M8L
         9W4zE8Rf+4nbOg0o+MXFGTLMiTnaaL3RLSqBhBpHzeDcJZPHI0kb1Mcy2cAXY76U/fcw
         xDFR1Uojf0wFAzOZl9iacsqfu+IxRa5TTOroTDZOKcnfgywCUbYhlfGuwhM1Hs3beccy
         3jf6MijISrp4DzT6GBzqf1k0kG9GlQvk8HJICyfzNDruy3L+H3ooXTaUryHQR++AlEwW
         h+mA==
X-Gm-Message-State: AB4q+uF7jKlNlGmvMCcPCYLTAm5E4zzthoPM81y4HFsEoKx2Pa8rH/3U
	LZ8ZjIbEZDsWfUXcqzDFWjvid2+RidvBxDZWQpE5+HmHAkUHmmOkKZ7MekKB/O2bA94LLw5SZRS
	1Fxz7cu8=
X-Gm-Gg: AZFdTZe3m1MjyszUqgmkNcMEWB+e1LAhfvce/kgjPuPUBbrsOdSzRrh400PtFejbOyS
	cGxh9N2EOIZNlUSwAaz14NXF/DI6Iv7PfjZk9M1er7yuL8Vg0Ilqg00nkJa+w0rry/SAkK6DiCp
	4FrMTPhg8L5IgEwo2qkMGUDg9GWYLZJfA8wEOMbzZglyPSV3VOxXP+GHc1pWYkOypViyt7FA3O9
	5fWjY5nwjfHT3qgC5EzmO+AIlsZY7czGMWT0eu+v4iJF1lJc+ba228E64Wb7uTaDV1oAA6V0yBi
	hnQJ/cOQ3oMZJSIy+OqDIqzNqpKO6BXyRrLbmGL64k/yOwsy7AiwADx/HnGCDj8dXROVagxQfxr
	0SlLFbVYgDYlGz0c/N1LnaWo2FVMMZpY5YxTvH1PAJ/odtXwaKQrZboZaHQkapRfIr8WMxXt4zd
	ZSah8DxyCnX7o4BalsZlGFRYuSYcdQvygyGQbOwkqyMdunjdPsE6ZzDQ56WN13BBa33/2l9+W6V
	xrzalbDep4tJp2eL5/ovezvggF8tzyj7U+sJa6kwFL2vvQ2GInAB7NoyuRH5eJYbBLS6TzzFZok
	MAlNF+8YfW/+utmWRaBh5fNFVQBGdYmOISZDPbgI7MzwxinPLJSrD+p4Yk4y1IjZITnEzd8GkMx
	HxzPO36cR7Xg2VQN+vMe5sdYkuIRAadtwLkrr4y1iwTsmn/xk4Q==
X-Received: by 2002:a05:6000:2b87:b0:48f:db47:6ebf with SMTP id ffacd0b85a97d-4ea7f760b63mr425567f8f.38.1797377997045;
        Tue, 15 Dec 2026 15:39:57 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.56
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:56 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 39/78] efibootmgr: backport get_entry() fix to return entry once found
Date: Wed, 16 Dec 2026 00:38:34 +0100
Message-ID: <899cea7a1c9ba6dd18911ba8118d168423b17315.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252996
Content-Type: text/plain; charset="utf-8"

From: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>

get_entry() does not stop when the requested entry is found and keeps
iterating over the list, overwriting the result. It only returns a
valid entry when the requested one is the last of the list.

As a consequence, every command relying on it fails for the other
entries, e.g. activating or deactivating a boot entry:

  $ efibootmgr -A -b 0005
  efibootmgr: Boot entry 5 not found
  Could not set active state for Boot0005: No such file or directory

The fix was merged upstream in 2022 but is not part of any release yet,
so backport it.

Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 240b76752421983ef0c07c1becad4a3217b019a6)
Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../efibootmgr/0001-Update-efibootmgr.c.patch | 31 +++++++++++++++++++
 meta/recipes-bsp/efibootmgr/efibootmgr_18.bb  |  4 ++-
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch

diff --git a/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch b/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch
new file mode 100644
index 00000000000..6727498dd81
--- /dev/null
+++ b/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch
@@ -0,0 +1,31 @@
+From 6e85adb6ac0dbab5e1aefe8e262c8260f60b2cd3 Mon Sep 17 00:00:00 2001
+From: kmicki <1463619+kmicki@users.noreply.github.com>
+Date: Tue, 15 Nov 2022 14:37:25 +0100
+Subject: [PATCH] Update efibootmgr.c
+
+get_entry: return entry if it was found before reaching the end of the list
+
+Upstream-Status: Backport [https://github.com/rhboot/efibootmgr/commit/3eac27c5fccf93d2d6e634d6fe2a76d06708ec6e]
+
+Signed-off-by: kmicki <1463619+kmicki@users.noreply.github.com>
+(cherry picked from commit 3eac27c5fccf93d2d6e634d6fe2a76d06708ec6e)
+Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
+---
+ src/efibootmgr.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/efibootmgr.c b/src/efibootmgr.c
+index b980bcd..4b15d6d 100644
+--- a/src/efibootmgr.c
++++ b/src/efibootmgr.c
+@@ -1192,6 +1192,7 @@ get_entry(list_t *entries, uint16_t num)
+ 			entry = NULL;
+ 			continue;
+ 		}
++		return entry;
+ 	}
+ 
+ 	return entry;
+-- 
+2.56.1
+
diff --git a/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb b/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
index 6f4178216b0..906579c6c7d 100644
--- a/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
+++ b/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
@@ -10,7 +10,9 @@ DEPENDS = "efivar popt"
 
 COMPATIBLE_HOST = "(i.86|x86_64|arm|aarch64).*-linux"
 
-SRC_URI = "git://github.com/rhinstaller/efibootmgr.git;protocol=https;branch=main"
+SRC_URI = "git://github.com/rhinstaller/efibootmgr.git;protocol=https;branch=main \
+           file://0001-Update-efibootmgr.c.patch \
+           "
 SRCREV = "c3f9f0534e32158f62c43564036878b93b9e0fd6"
 
 inherit pkgconfig
