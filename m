Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29642.1797760713927589082
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 01:58:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zU1aaxHs;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: akashsrocks1234@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso5934341eec.0
        for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 01:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797760713; x=1798365513; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cfE7K0GQMLcHzxSND2ztl3Yx2+tLdaALyDsiJbtq2Ok=;
        b=zU1aaxHskfEsZxqfBuXunqCirjMJ5xfYcD/UA3spBSChFdkXrBqlxP6DJgiW0MwmOO
         Z8v7rlI452mnKCGlcDDA91PZ1Y2pE+FEinGyqTIAfONrURX/wKYppZcICHD8yP1xfMQN
         8r6UVGBF/wey0EnNeWjrLARyH4MjEQATuLBc5IB/6ZXVbH7IeORM7Ig/PxLDPjWATn3k
         DWnT8DpvK1FqdV8Zlh3Sad7Mprc0mNgyHe0t2Iuie/zkZXxwCFBONEtjJEPZ0Goy3jJX
         ZHymh8M20fYADDQ5XNcpXxsXRtImhVaBIujf7ilvyXCeEzYultdDexLTt9tp9OHOyoLS
         pH3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797760713; x=1798365513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cfE7K0GQMLcHzxSND2ztl3Yx2+tLdaALyDsiJbtq2Ok=;
        b=yhzfqfx9jjDWcgSdn6I12+ZxhIjmKPBOuJI72IF6QnjirNPLQGRWnKQ+NHyM4ywaZl
         Km8mlilYKdiNLITJbvsKr2mYob6xhF4/cDyeCvnQAYl3QyWuRBmcMoHMQK7dcZklyuAW
         sHQvOpTh5DdeiglSDP7dbLgCEALAj4302IevanNhyrrywemH95VnukuqN1/8J7HE4zYl
         sswKZkge48DKYJRDHrpsj8nT0ACIVOF43gkCMHDC6BsfBLb5IKIS4+y08YVObJB9d29o
         4GttqELjRkR+Et3L6ZU9/6VSFZDxoVeIMgktSDz6gozihPc7edTgsdqmBifPp76eJKW5
         1tRw==
X-Gm-Message-State: AB4q+uFh5uXPVAQXbjeQmOx13eejvwniT1iXND2IBSZ6HPeHPVR7kqwv
	t2FcIwA0R0YRuHU3gLXwgkedR1WEAb/JTqTF+NHHJqq+CIAl+a8eozcsnpv8dQ==
X-Gm-Gg: AZFdTZcjLziWMWZYic5ceo+9UI07k1muuEupBl4xiLhVAdeM/zcpp+UNOJf9IKHwF7+
	lK5xXaSwSA7Sdp1PenhcFA9XgjCZxOE+2eZi+OrOrt/fqVKRR1Y1nG9TXFZBZbQ2x6yGTRGnd/D
	mVuEhijYoUaGKjBVioxAfknWpz/aIWZ1Gy0o1ud1TDlLkRoVfA5E4qV+lRh752VjhiUZEd1NB2q
	GwRglSyeLnTRDhYDiV7N1UhAYTEfrnUcvq73qdYOOo0tgEmKbyd2BdzzTniaM8NcukeWwH9k3zy
	SCMYLFaorb2VLoyzMvhf8BBJOlMlpSwPKhYVxxoPatIx5bQKDs484f+Hjs+btnVXoLEavON7EBf
	UoR19iSvlt9RrFJl+qmyZlAwbAXIx1tfGGAHDoqKPi98FZzboi//mAPgsgEPt77NfLlc37IVYBi
	2JFpasm4CjyO0nM+Ks6XtyuehXXki/XJWy2BsjACiqOpV89S8KrahbDcfhkBVaTbi/goc7/nfoq
	IAIMBDsH1crpXuI2LAFxCFcZuybceLmTX3xRxumY43yxp/hD/cUCPqf+SdwHM23mAz07orKu/Pb
	fVpRF4GKbdIRl1WQvnujMMJd7zNUoqsgiCVEg2ojXILPwMuLmggQk5wlSvD2lhI=
X-Received: by 2002:a05:7300:d09:b0:376:b957:bfb with SMTP id 5a478bee46e88-38a9a4d1b1fmr6204382eec.17.1797760713041;
        Sun, 20 Dec 2026 01:58:33 -0800 (PST)
Return-Path: <akashsrocks1234@gmail.com>
Received: from akash-ms7e56.. ([49.207.144.214])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm14774525eec.7.2026.12.20.01.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:58:32 -0800 (PST)
From: Akash Suresh <akashsrocks1234@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Akash Suresh <akashsrocks1234@gmail.com>
Subject: [PATCH] libva-initial: set an empty PACKAGES list and inherit nopackages
Date: Sun, 20 Dec 2026 15:27:46 +0530
Message-ID: <20261220095746.30452-1-akashsrocks1234@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 09:58:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253414
Content-Type: text/plain; charset="utf-8"

libva-initial was added by b697f0446f9b016c6c229edda1bf20ca3a7c88ce,
with the intention of breaking a circular dependency between libva and
mesa.

While the '-initial' suffix takes care of sysroot handling, a
conflict can still occur when building image SDKs containing both libva
and mesa with the 'va' PACKAGECONFIG enabled and PACKAGE_CLASSES set to
package_deb. The following error arises from this when building the sdk:

    trying to overwrite '/usr/include/va/va.h', which is also in package libva-initial-dev

Setting PACKAGES = "" and inheriting nopackages fixes this conflict by
preventing packages from being created. The sysroot is populated the
same as before, preserving its existing functionality.

Recipes such as libgcc-initial and glib-2.0-initial follow the same
pattern.

Signed-off-by: Akash Suresh <akashsrocks1234@gmail.com>
---
 meta/recipes-graphics/libva/libva-initial_2.24.1.bb | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta/recipes-graphics/libva/libva-initial_2.24.1.bb b/meta/recipes-graphics/libva/libva-initial_2.24.1.bb
index 453096822f..de4f306b33 100644
--- a/meta/recipes-graphics/libva/libva-initial_2.24.1.bb
+++ b/meta/recipes-graphics/libva/libva-initial_2.24.1.bb
@@ -1,7 +1,11 @@
 require libva.inc
 
+inherit nopackages
+
 PACKAGECONFIG ?= ""
 
+PACKAGES = ""
+
 do_install:append () {
 	rm -f ${D}${libdir}/*.so*
 }
