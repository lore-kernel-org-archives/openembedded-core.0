Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.305.1798307913288645621
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 09:58:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Dl4F6km0;
 spf=pass (domain: konsulko.com, ip: 209.85.210.175, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2084783b3a.3
        for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 09:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798307913; x=1798912713; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9TTuRhZNsDOEb1uVq9OS4+AiroCTNF74JoKeItOw778=;
        b=Dl4F6km0y2RbppHsl1sTZZ3sk8DsyhMHRD/KnNpO9aKvLu4n9/gl7Rj36RAVktQIPG
         IGC+Nt1EcvQIOwz9kDYZjORWoqNHu/ijQD8jvDVQXsRbGtub5YLHVC8BsErhp5hF9Jp8
         3DIdCHjdSFaYMkhXpb7bC5XFL42Eif1dXFLm0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307913; x=1798912713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9TTuRhZNsDOEb1uVq9OS4+AiroCTNF74JoKeItOw778=;
        b=OUxrG0dK1YlD1grt41LYYOK8/3YJifxmKIdrqJ3Pv7C+4Im7+yy3Ir5JM31WThEGYd
         1ECdxFGgVRMlm2NuAE6xXDooH0AdJS1saRUrkWGAUzW11YRLEqU4/E9B+8Slutgd/2X1
         iXM7N9HH7yj27fBnsyW8cPfeoBEvpHrZd0Z/+Wfrlwnu0M5us8yEOOCLd5q/1I+Scbvw
         ceciVjmAvxBv3magje5lbQO5a2TgNTkOy5fMunzPpqzKFVaFJH1gr74FZUyyvlG295QY
         X+MNsOF0A+yv5kkXi77Goit9PSW7WeEphonrzi7z+ouEWnnUmf2vTiyp15djHvgZ/uMG
         plGg==
X-Gm-Message-State: AB4q+uHf6QXBP4dicntI20tUGKN+UuZhgHPlyMVSfw+W/RnOnuk8Akol
	hdaPh1UfdgN/lDBg+Lqt2ugjGHpJJtw+aiDBYOXZJtpsZR8zyjtWmvgVgSNfMvT/uvHagz5VDQC
	eW0wX
X-Gm-Gg: AZFdTZcmujWoqeIS9bYqGCiRVqwlCbr9sE417HwnYHYFrDbo9G4O84srWp3e/s3X+Xp
	DKECfqoOClwJmqFrcLOfrLbok5sOipGpscLZ+RtjmxGlsa94ttegbWKxcXNzZeCWqHTgkpyq4Cb
	GndfsiT7sq8RRoxaw61tyFZfDta2O80j5mdJU7HY7dcfJP8eCJQN5P0CKyLuj9mUQPBxFIqzo04
	0UtddDxMVUHF8h4jy3tBZYac1klnI0AQsd24SiXtw5YDQvgUhG3f3eCxpbAqfusi+2e1SezHxGv
	5rsvuCgKmpXlJUrXQldu43G2CWt00R0nKTmGb6UwuW1b96dQPF/cSgYPXcoER4rVCMIokbtrMWY
	OjkWJmcu+sK+6XjQUI0saq3bB/NFRMZ1udhsz2+Gc66+VEjwh2WoMl0vx0LoIzFBO01tOBGIwvt
	05emKJl6+jadY0V9h/m9ieJR1OUbnitoJeKL/lPPdI7ZXhIsRQZyf2pOUJmKrbQUakovufSGk45
	d2BbdoT15sMTu97fM4Cb16eJi8AyuxhkG7tHC89gw0gKIfKJQc22CYojiCpO+aiweURPKexiIrn
	F3p6OFbbCiTyFKeox8NLJEOUHZQJcga+pF+IXfWVxUIFbVGhWTYss6OgAr/U8PhwmccjP2/Kmev
	dtXY2mL7h7AYdnN3T+Q1Kh2vU01jNgme7b4AwNw==
X-Received: by 2002:a05:6a00:2ea3:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f274ba1d02mr12340734b3a.1.1798307912612;
        Sat, 26 Dec 2026 09:58:32 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:112d:7d8c:64e5:758d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm16813493b3a.18.2026.12.26.09.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:58:32 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] python3-sphinx-rtd-theme: upgrade 3.1.0 -> 3.1.1
Date: Sat, 26 Dec 2026 09:57:53 -0800
Message-ID: <20261226175756.1203363-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226175756.1203363-1-tim.orling@konsulko.com>
References: <20261226175756.1203363-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 17:58:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253689
Content-Type: text/plain; charset="utf-8"

Adds support for docutils 0.23, which oe-core ships (0.23.1), and is
tested with Sphinx 9.1 and 9.2. Unused font files are no longer in the
published package.

Changelog:
https://github.com/readthedocs/sphinx_rtd_theme/blob/master/docs/changelog.rst

Drop redundant SECTION = "devel/python" already set by pypi.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...nx-rtd-theme_3.1.0.bb => python3-sphinx-rtd-theme_3.1.1.bb} | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)
 rename meta/recipes-devtools/python/{python3-sphinx-rtd-theme_3.1.0.bb => python3-sphinx-rtd-theme_3.1.1.bb} (84%)

diff --git a/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.0.bb b/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb
similarity index 84%
rename from meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.0.bb
rename to meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb
index 4afe6d2dfc..419fbe6b7a 100644
--- a/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.0.bb
+++ b/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb
@@ -1,6 +1,5 @@
 SUMMARY = "Sphinx Theme reader"
 HOMEPAGE = "https://github.com/readthedocs/sphinx_rtd_theme"
-SECTION = "devel/python"
 LICENSE = "MIT AND OFL-1.1"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a1db7d4ef426c2935227264e1d4ae8f9 \
                     file://OFL-License.txt;md5=4534c22e0147eadb6828bd9fe86d4868 \
@@ -12,7 +11,7 @@ RDEPENDS:${PN} += " \
     python3-sphinxcontrib-jquery \
 "
 
-SRC_URI[sha256sum] = "b44276f2c276e909239a4f6c955aa667aaafeb78597923b1c60babc76db78e4c"
+SRC_URI[sha256sum] = "a075b2114163d74050edb00c8b693d8ef29090ec0c3766ae729283520c4eb777"
 
 inherit setuptools3 pypi
 
-- 
2.47.3

