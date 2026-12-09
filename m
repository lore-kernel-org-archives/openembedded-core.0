Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8389.1796855581471118342
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=KviITW92;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so1018993f8f.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855580; x=1797460380; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z58NCu4Gn/D0mDPDmk7bvgVj3G7R90zprWM/EAooGnM=;
        b=KviITW92c4tDZxv8q/+6jSEs2HozMA/k7uFD5mKYIH3Jc/wiZ0wRbyJd2oYcAV6MhP
         PbCltBRiNvOJcCdcEkVBOnoFLPPWkeHn1OU4zl7CVzkLcopPRXXIt6EBGSCxOIYd2TQR
         dd3v7mGDdrzORKx0z1YbZ/Aw2d54x0XmszuEOqFwl8tuWYtFj5A/fmQWMMt1QoUpR31o
         rxHZYaPZw4CFIULGIWG2jitOFJ0JmoptNoxTdQuEPiRSX86l22d73fP1MuBeDNAe7fQy
         1A/iQ38vH1asyEBSEFpsiWzwbIBqJwOHyPyXNRH1EJd88c59kOHEW9zKGxgXY1d/mctu
         zCAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855580; x=1797460380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z58NCu4Gn/D0mDPDmk7bvgVj3G7R90zprWM/EAooGnM=;
        b=mi5+H1mJxIat4kV2dIvWScCmUUeDHq+l00M2l7kFs+bW+6osPq35/chNd9L6Xymdbo
         qQRuPb2y5EPepYAuREs8f1jM6cxGjxAlsBjlrBZ2K5BtTn4Oe+FJ3/w2PHTxOROC0ZC8
         qWPaNqfuQLziz6w7RsgVOQ3u/k6tdVUjPw3UWXSKadJKtN4okUIVlc4e+q4bIiaCmPww
         NQqfDpnk/tl3mKDxkQlai2s3ULaHVQmCq7KD9osXOoLaU8axRvCo8Vz0+sr62duQLs5I
         gcA5/Epw709BW6d2w0wQO5mWD1xzQqb50Iyc06dq5sT/fduSC1bnQCd1+iPBfiK7/wrU
         sddQ==
X-Gm-Message-State: APuU4Z9gnsThE1JmbsNQ08SNo+FJNfNHIU/6sqV29hc27M+NZnVMsES+
	IpaoKHITU6MAfka/OYAbdBnQkSxbTt6/868JFL1YNT44IaaUf/M0PabXjBVWucb5hNEIjaCegFP
	GAXIb6IE=
X-Gm-Gg: AZFdTZc+bTOm1H3BQzZmhM9IBbuY9EFNLQQDa/bKz5mCODLXOUW/iVgbsEO0nnxrTS0
	/1QUCzYIQQbRNwuA7+ONubz6HbVK/jrAuI4kn4ldYusDKKZahwRh6AmCFYNUvDoCn7n5pOOJ6ld
	InV0VZZym0HL6igs1kr0yVhgOKn4/EHvJBZmkVR8ALjNCPDFQUaAhehyJuw92MXcwm4O5/ddlFP
	e3K9s+F88JGfmNXflPW6q2M32BxApKaNevye4MW0LJC96RigOHifazeC5hPU6gwZBxYpiWqmdtR
	+jhnJZpVjk9Ppkpme7Rb0LPIBy2F26WUvV5W/RKpNqC/XKxvPK5pSU8VZDWKULnk6Mr1mNF8Nbz
	iUxy4sdRRL/cwcAe3NwlD8K3SSirDVIROw9rcTjjwBDBw68m9Tyt3r2vTlUcxR8Tw8LgH4z3eaO
	BBTJrf9GoD+Bhe3Scu619hrnmLliYEfisQmP3Map9c4q2z34xkmCw1pjGB6LTDtDa5SDWp8Sz18
	tgKJ3U+3WLDn4/IelvbTqoFuX4dllMpOjN3QbZMMGzpHOIUdvSgdwc9/1EcuZcRBUMCBC89XWti
	mqufuEuLN3xwvUYZgAhLM+BgQDf4zlFINlyhMFq9OZH+eO6nVVrMtmgDSCC2fEKQfW/Sd/43MBE
	/Q17h4J5pfOD6Um/dkLHgEynvWeq8
X-Received: by 2002:a05:600c:3e83:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bc0ed594f6mr81364075e9.26.1796855579885;
        Wed, 09 Dec 2026 14:32:59 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.59
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:59 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 41/76] zip: patch CVE-2018-13410
Date: Wed,  9 Dec 2026 23:31:42 +0100
Message-ID: <4de0096e38f2fc966f9134fb61a36dedd72eb74c.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252446
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch from [1].
This patch is a precondition for patching CVE-2026-130335.
Remove related CVE_STATUS entry.
Zip is not maintained anymore, so there is no upstream.

[1] https://salsa.debian.org/lts-team/packages/zip/-/blob/debian/3.0-12+deb11u1/debian/patches/15-buffer-overflow-cve-2018-13410.patch

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 14ebf5bf6d48c1908491d47b2cec1bf6cd8dcaf4)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../zip/zip-3.0/CVE-2018-13410.patch          | 24 +++++++++++++++++++
 meta/recipes-extended/zip/zip_3.0.bb          |  2 +-
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch

diff --git a/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch b/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch
new file mode 100644
index 00000000000..81c1f13286e
--- /dev/null
+++ b/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch
@@ -0,0 +1,24 @@
+From: Florent 'Skia' Jacquet <florent.jacquet@canonical.com>
+Subject: Fix buffer overflow when using '-T -TT'
+Bug-Debian: https://bugs.debian.org/1093629
+Bug-Ubuntu: https://launchpad.net/bugs/2093024
+Forwarded: https://sourceforge.net/p/infozip/bugs/81/
+
+strlen(unzip_path) + strlen(zipname) + " " + "'" + "'" + '\0'
+The additional space required in the `cmd` buffer is 4, not 3.
+
+CVE: CVE-2018-13410
+Upstream-Status: Inactive-Upstream [lastrelease: 2008]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+
+--- a/zip.c
++++ b/zip.c
+@@ -1437,7 +1437,7 @@
+     /* Replace first {} with archive name.  If no {} append name to string. */
+     here = strstr(unzip_path, "{}");
+ 
+-    if ((cmd = malloc(strlen(unzip_path) + strlen(zipname) + 3)) == NULL) {
++    if ((cmd = malloc(strlen(unzip_path) + strlen(zipname) + 4)) == NULL) {
+       ziperr(ZE_MEM, "building command string for testing archive");
+     }
+ 
diff --git a/meta/recipes-extended/zip/zip_3.0.bb b/meta/recipes-extended/zip/zip_3.0.bb
index d1092551f7f..30d33654a77 100644
--- a/meta/recipes-extended/zip/zip_3.0.bb
+++ b/meta/recipes-extended/zip/zip_3.0.bb
@@ -19,12 +19,12 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/infozip/Zip%203.x%20%28latest%29/3.0/zip30.tar.
            file://0001-unix-configure-use-_Static_assert-to-do-correct-dete.patch \
            file://0001-configure-Include-dirent.h-for-closedir-opendir-APIs.patch \
            file://0001-fileio.c-fix-a-buffer-overflow-detected-issue.patch \
+           file://CVE-2018-13410.patch \
            "
 UPSTREAM_VERSION_UNKNOWN = "1"
 
 SRC_URI[sha256sum] = "f0e8bb1f9b7eb0b01285495a2699df3a4b766784c1765a8f1aeedf63c0806369"
 
-CVE_STATUS[CVE-2018-13410] = "disputed: Disputed and also Debian doesn't consider a vulnerability"
 CVE_STATUS[CVE-2018-13684] = "cpe-incorrect: Not for zip but for smart contract implementation for it"
 
 # zip.inc sets CFLAGS, but what Makefile actually uses is
