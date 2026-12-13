Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.59244.1797186127276866552
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 10:22:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=bgn69CTH;
 spf=pass (domain: konsulko.com, ip: 209.85.221.50, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1858165f8f.2
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 10:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797186126; x=1797790926; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DwPvRHC2TdiGL6iYkiph5xNspiGJV1B7Ae3IWJ52+CI=;
        b=bgn69CTH63cTY/JkOf54hX6BA+W7wRj/EgQoqYhzJKECPYo64jVS9+IhWQ24FEBDBI
         4s1ZEnwCl5+nqL11m4f0Sa+6mEZ7MNNBsz8o+bCBGsAFriu1/kAv6zBNFwVNZQVAGGLf
         h3NZ5TPjuYMsvW4StQZNUqlN4k1cqrENgbpAA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797186126; x=1797790926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DwPvRHC2TdiGL6iYkiph5xNspiGJV1B7Ae3IWJ52+CI=;
        b=KtKkAXtF3UIHhirjbbFOK96GRoKAPm1eQUF9DEkBQx0TXv++R9VInJVdanX+/DAZ0P
         1SLODa3IwrIbI9bUbhDmd+lK+kQo2SJ59HLP103N2F9mjdHGygHz2bNyvdpSQ5620L0v
         RDgK+DzG4WtYJYgMhj2hfxnIFuwOyOkbfNtqeligh54vHeP8Cz+2oYyZ8ghnGiSMA0wa
         JUGoSlWlK6ucDQxio8Uf8UFRqK7DXKgqB3KrMxg7yGKB8XFSyKG6iHnHg6v9bN4kWmLf
         AVZhbbhiyMN+EEShO8XdyyjksN1rWy6rl7CjIGi/kxEr1YrKnVwySAUA/UgKEjvFdekg
         mUBg==
X-Gm-Message-State: APuU4Z/BTlpadwAiq8BOJmtH5GL59SaUEtHSFDbljpLV5sOeV25f3GAj
	mpwUoI2ZOh19pHGqKWF0ixNFQTHlYJl5MWOYRrUZtZBt7qYzqOJv/ta2he23EDyPaT60YTCFwLY
	47feiKtEHYw==
X-Gm-Gg: AZFdTZeZS18is+BCP036yRqE6pBbpvSHpQoMUC/idTPD0/4xdgF9onMmWRI8O7dBRgS
	FL36Xz7EZ19Yw3VLm6zTQKzAT4RgHpnNOR2YblnikMFFBroXcl9Q/Ja8lcW4YTo/YGBO7pxVxR4
	JlPmfQoOjUTgChZoEqu/QYvorwYYQtbCulQJFSV5sgRLrCcYk/XhwxiNelTONek0SGsAsqC0LkP
	5gxGegoPZX832kOA+RbqeKUbHBv/Eiy3OQ++eiQiuqaoX07SZHNeuwa3Z/+tnLrS5vDvjKmSZIL
	r1VB7QUh8SwK1MkezCUrM6iFZTPDR7kf8C9MveI5g9GNgGEzuiyC285UTBC0Yb1oDvLcl4ZqCHg
	tbvWUrgtzlzeQmVQlU0oAwO078ON7VPuTVyRc/cpVCnaWd7x0OFj/25FfonqbKBN+QC1NLl+7mC
	y8XEZ2llAhJJ1757wzPebYJ9yFhEi/NQ5pv6uhXQtBMJY7uJjYO2xuygXn0gzxUZAEX+4jwMSFm
	b8kVrj4LYX6SqpEa/sSiAqRzLsGLYJvKtpFAnVNCSmflrZ4LPSgA1KHpDSBx35ZZ5BuI8dY6yha
	1C9ZH/eEfoYG4WzRZwHsfXxH70JU5FtZW0DiyZbVTdupl3TFF86Zz2DcSWFFrS/HwLyOASMK+j0
	pbWiuq+oaQnsvXndrqPGEvULqObE=
X-Received: by 2002:a05:600c:19c6:b0:4bc:316f:8cb4 with SMTP id 5b1f17b1804b1-4bc34d8e448mr86387305e9.30.1797186125703;
        Sun, 13 Dec 2026 10:22:05 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan (184.87.114.89.rev.vodafone.pt. [89.114.87.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ca77sm4772502f8f.34.2026.12.13.10.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:22:05 -0800 (PST)
From: Filipe Pires <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: ross.burton@arm.com,
	denis@denix.org,
	MohammedRizwan.AShaikh@windriver.com,
	mathieu.dubois-briand@bootlin.com,
	Filipe Pires <filipe.pires@konsulko.com>
Subject: [PATCH v2 1/2] bitbake.conf: remove bzip2-native from ASSUME_PROVIDED
Date: Sun, 13 Dec 2026 18:22:03 +0000
Message-ID: <20261213182204.960566-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 18:22:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252714
Content-Type: text/plain; charset="utf-8"

bzip2 is much less important than it used to be. Build bzip2-native
when a recipe needs it instead of assuming the host provides it.

Recipes with .bz2 sources now really wait for bzip2-native before
do_unpack. bzip2-native was already built for the users of
bzip2-replacement-native and only depends on the basic autotools
native recipes, so this does not add a bottleneck. Building
core-image-sato from scratch for qemux86-64 took 12708s before and
12790s after (+0.6%, within run to run noise), and bzip2-native was
in the sysroot after about 150s in both builds.

ldconfig-native unpacks a local .tar.bz2, so its do_unpack now
depends on bzip2-native. A base_do_configure change then reaches it
through bzip2-native and printdiff no longer reports it as a starting
point, so drop it from test_image_minimal_vs_base_do_configure, which
only needs a representative list of native recipes.

[YOCTO #16255]

Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
Changes in v2:
- Drop ldconfig-native from the expected tasks in
  test_image_minimal_vs_base_do_configure (reported by Mathieu)

 meta/conf/bitbake.conf                      | 1 -
 meta/lib/oeqa/selftest/cases/sstatetests.py | 1 -
 2 files changed, 2 deletions(-)

diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 24a0c74c..b10f5ddc 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -217,7 +217,6 @@ DATETIME = "${DATE}${TIME}"
 ASSUME_PROVIDED = "\
     bash-native \
     bash-completion-native \
-    bzip2-native \
     chrpath-native \
     diffstat-native \
     file-native \
diff --git a/meta/lib/oeqa/selftest/cases/sstatetests.py b/meta/lib/oeqa/selftest/cases/sstatetests.py
index bb85d381..f6082887 100644
--- a/meta/lib/oeqa/selftest/cases/sstatetests.py
+++ b/meta/lib/oeqa/selftest/cases/sstatetests.py
@@ -880,7 +880,6 @@ expected_sametmp_output, expected_difftmp_output)
     def test_image_minimal_vs_base_do_configure(self):
         change_bbtasks = ('zstd-native:do_configure',
 'texinfo-dummy-native:do_configure',
-'ldconfig-native:do_configure',
 'gettext-minimal-native:do_configure',
 'tzcode-native:do_configure',
 'makedevs-native:do_configure',
-- 
2.49.0

