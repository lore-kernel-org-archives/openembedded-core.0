Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12293.1798621835016827619
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ljzMcFbH;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so3238332a91.3
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621834; x=1799226634; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=77UnXUT/NQwlJcSzCy8jhZ4YoMeWXXgT9jsehQw1WS8=;
        b=ljzMcFbHxfg3f7rliMON1XHkzRkhlfa0kwXckKiaPrHUH/gseRn7VGRrRS4SIPXBlE
         qxoCJE1poPl3oJbawQO2UgbFvmMZM56mwCV57GQSPoq/0JL93r9n10I66EgTmdRxQNTA
         3/RlURdGIqxSzLT6NvU0p4+2s9H4xhynNy9mpbKdxWRWuRM1+ObOJz0v975ylq/4cb8a
         Csu9rD5Fsg5l5uvtNpPd0JNrTzYX6Le7NxYyKCZOCSopfXQHT+BTR4YhEfGSXkfC8RjI
         w3Ix3qTwOJ8JNdqZLZ7sfREKEnwic5PeZrua1hlIHNcb2R1dpjunl5rFAq8pBD29BfUX
         /ejA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621834; x=1799226634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=77UnXUT/NQwlJcSzCy8jhZ4YoMeWXXgT9jsehQw1WS8=;
        b=DdjriOrUrCMsvfYC/p4+gTNHRnH2nLFsHCUvw5uU2OWHd6mxxnqp97GYBmUQCY/qIX
         Beblet6kiReg55j8mrQl58N4SP+c56mXgjsvGESFpx0lbwLDDcVg02QaB0rByu43tmiw
         uMQUJip/v9bcQGYdFRerxufwmhXuXtAK2n9Uk5vaGjWvRuHjbhjkD9dxJlQwo711M8F8
         zrR2HE3C9MavlLU4osz0C4h6D5akAVkDCQhUJh9WUHy8OJGVY7NnA/SSIzfUqGVFulOO
         /axW4nZOO8G8Wx+ddXZhRZtz01LlqIFIX0Bz9Vn7Wl04ke+ngPHASLcNOlLqQ0cwMljW
         Qm2w==
X-Gm-Message-State: AB4q+uEYqxTX8qFNQrnDapv1U67X+BDLdO5xzUcYPbdffm4/zLiJyqOk
	AkJnq8VVP1J9r4Y9paCknfjS0qDiXhbZLi9gMbmEAxY4cyv+sULbXHLk40DzdA==
X-Gm-Gg: AZFdTZeRZPNn9Az+yvFrWu/DGctGFR5oeQgWoKHewEPOZ9OdDDGN0fNzU3qJzpAx9XA
	sZFBKSaCYfu/E3hF62xcjaXAb6O5pQYILB9AJ/mvepzM4JL9cuyLyzp3opUoo4zg1Rqd7LADFWI
	suNs/3fZYhEUpar+Y0QmHClfqoEkw0VQfonYM41U5xaJebAQ4GbGSngsImsShWYWGzs+6gGSNSb
	JtYviuCsiVYliLPTrtQbk4MxXers8wt3F1B75DiPzvTmlKGCcB1E9NfoLO40n2SaPncBIvZj0dq
	xlzwHU2UI5qqO0CTSESEtSKzg9A41qICedasEx5/eyhg8WJ9XV00/R8MsmJOuoRn6+a3iA8AwC6
	yWasnmfpKtXHs34hpUFW8e0+A8bQV4RuSvxl1zOibI1tp/f9tde0S8QdtE7yVxHdmrJ6862Y4u7
	D8b5e4Bqytxxrdinp5qBE/tn3IYrk4bXoRUuYYuykKHESGSsfGrnHDdtwX/7KB+CVQkmye3lUVV
	WdCcZik/p3s97ZVCuYSNoK717GFNbJJt4wA6sTAee0Mbz61NbrjaL2ZNLUIS43upG64sZSxCpic
	AiQuUZyVljdwXbVQvwegS5GrcNxKGHvTvrOqBQ9w2feARtX6Tc9S2ygVl3OONXXcPGlTxWUGK2r
	3ZtuhrvXP+negHQECS26otffjCK2UMSkpNzKscy3sfQUZ
X-Received: by 2002:a17:90b:1a8d:b0:3bb:721d:d69e with SMTP id 98e67ed59e1d1-3bbbb7e0191mr18148195a91.45.1798621834390;
        Wed, 30 Dec 2026 01:10:34 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:34 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 01/14] glib-2.0-initial,glib-2.0 : upgrade 2.90.2 -> 2.90.3
Date: Wed, 30 Dec 2026 22:10:00 +1300
Message-ID: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253831
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Security and bug fixes
https://gitlab.gnome.org/GNOME/glib/-/releases/2.90.3

PTEST PASS:
SUMMARY: total=313; passed=312; skipped=1; failed=0; user=829.0s; system=556.7s; maxrss=139168

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{glib-2.0-initial_2.90.2.bb => glib-2.0-initial_2.90.3.bb}  | 0
 .../glib-2.0/{glib-2.0_2.90.2.bb => glib-2.0_2.90.3.bb}         | 0
 meta/recipes-core/glib-2.0/glib.inc                             | 2 +-
 3 files changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-core/glib-2.0/{glib-2.0-initial_2.90.2.bb => glib-2.0-initial_2.90.3.bb} (100%)
 rename meta/recipes-core/glib-2.0/{glib-2.0_2.90.2.bb => glib-2.0_2.90.3.bb} (100%)

diff --git a/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb b/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.3.bb
similarity index 100%
rename from meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb
rename to meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.3.bb
diff --git a/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb b/meta/recipes-core/glib-2.0/glib-2.0_2.90.3.bb
similarity index 100%
rename from meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb
rename to meta/recipes-core/glib-2.0/glib-2.0_2.90.3.bb
diff --git a/meta/recipes-core/glib-2.0/glib.inc b/meta/recipes-core/glib-2.0/glib.inc
index 3cdd36e52b9..fea92fefe30 100644
--- a/meta/recipes-core/glib-2.0/glib.inc
+++ b/meta/recipes-core/glib-2.0/glib.inc
@@ -244,7 +244,7 @@ SRC_URI:append:class-native = " file://relocate-modules.patch \
                                 file://0001-meson.build-do-not-enable-pidfd-features-on-native-g.patch \
                               "
 
-SRC_URI[archive.sha256sum] = "edf473b4f5ee70a31d2410622ee605dc4a2c8c46dbc0ec53c9abbaf3960232fd"
+SRC_URI[archive.sha256sum] = "03210c169b2e5f122fd7e12070c7423f4fbf9139cecdeb9c6a11ef4d46773574"
 
 # Find any meson cross files in FILESPATH that are relevant for the current
 # build (using siteinfo) and add them to EXTRA_OEMESON.
