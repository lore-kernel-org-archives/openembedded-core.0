Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19400.1797702979833766813
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=CS17rZ++;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so26911665e9.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702978; x=1798307778; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e1Dnc79vPy2t4du/qyofI3Wtisgbs3vxumV6Q62TgCg=;
        b=CS17rZ++GYEmPzsrcxlnhploM/a4UvUsmHRlQQto7o+f+KNvdb1Nqsvsd2U+mV1kD6
         +VBJgf2LHz0GazkSZAdxe0ozeBX0asp4CEIqDssA2vY0He3wT0q8P1S87jamm33CXjPt
         uUnsOTOxOUa9QHdp8lZGzHmdVzk4tFYPDojMeLOIPJ8rMmmNREuszq3dD8DAD/pvFeH0
         rdlGCjRj4Ndx9EohSRLj/IAQLFoAh1JkfJ3Cmc6HGtYUG0j2NseVx9gExVBBgiTNTJOE
         cZ+yIk/kGFUyvoFh3TwBwMgPNUHM/qGE9Pov39hz47PavbERVwXDZtMF8bd6xIc52C9I
         6yQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702978; x=1798307778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e1Dnc79vPy2t4du/qyofI3Wtisgbs3vxumV6Q62TgCg=;
        b=HMIi/ojJn5zGSKaPmYnQc37uP32m3BEHL4LJDca7DxyTWQSb4wo4GC7A9M1Q52Q7dl
         o0x7GWwmqFvSB3NQL8S2TjSoqI9uwP2+K4nFQTINXwCd0nxBM0kYUFDiTNvFHtlhcszZ
         hlrLubknnQP5UhjWfmpQhQy98RPOQGPOYnxNSlCz2vQJcso+jIjN8wY8CKUywL/8QGNZ
         D1+d7+FAkhDo1hBqIq1ALNdtCaTS6HUMU9NVMr+NVf5eS77K+GkjxzPKl985wZXrJIQ3
         2Vx+/BCBldBFeFoNrhgc44WawrQDvVIBdOXAJNLQm9RYOxffwkF9hf8seH7imEabQ/00
         YHFA==
X-Gm-Message-State: AB4q+uE2Mt+g50vCSSCQZ6IDAwQtNOW120vw8uFOX49D0AJm5AX8ORgX
	O+TYJ48VFQ/WYw3joYMUTzGqj/fsxHJz3jX8xrJhP2b9PGJ2Ti017p/JITcSR6SoDLkVimvsT2L
	0Ys+R70Q=
X-Gm-Gg: AZFdTZcvnwe1J2speny23ChPNCcueSNYnTSiuYKjeb0Xq81ue4o5hEHnuk06QR0GATP
	lO9xQeWafxoYtB3D8magAmWyAzbfgXgfl+9E+axc6xJsDWO9Wahe/zHf+CTVIJJKW/NXZLTsdKA
	iNjhMZ7LJ/tMd+tvKRjAJZ+xP4i/WvwJ7N1drbhnI+Sv2V7XhlCwEoD1H/Cr6Cpisxt+BDXujUc
	NvzxfGbLy6ByLaZ+X8mP2ZU3LGbLO+KQEqXLKG+KqP9m8vVAsdgLirtTfqoITBXu9a2c4RJTBLz
	sd1Mfs9vAHIL7XoEuxoPjpri/epiHxAFEe+am+NzEVWLuR8chcR+cr29l7iCCfHrd68JaEmdiJO
	uxhYCeyOjx9ovS+9ZM9ApQZJaBCVxedcU/PKuBCwQZoccCiz8dFtrfvlQhdeTpnIhEh57MPAekc
	dzxorIGW8GJEGJRoYMDf9Jl1Us3G4KzZRYeZLcUeQyrhyEbaJyh0SKVoba+57FEnBf4LO9i44CL
	jbKPkAZbMxKf9t2wfY/bdJAl8S2SnkeZjX6OZLI00E+81HE+XT8WvNBnbKvLZS8x12REqGCWTQ5
	2+1I5YqUiCqQi81U7a2JwC65E5p9efNC5zPoWL3ulbbTl8qwP0SHqcuM2dasqB+BrPabTHV3LNj
	jfc8z5BsV3qRvJVDA5peg+NrirKh93ID5CukEFLnNH3BAvV559A==
X-Received: by 2002:a05:600c:3e16:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bdb2540289mr43094355e9.7.1797702978354;
        Sat, 19 Dec 2026 09:56:18 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.17
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:17 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 22/25] kernel-fit-image: Skip sign key check for PKCS #11 URI
Date: Sat, 19 Dec 2026 18:54:25 +0100
Message-ID: <888855708e49aeedfffd02bcc517d1625b0d6435.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253404
Content-Type: text/plain; charset="utf-8"

From: Jonas Juffinger <jonas.juffinger@liebherr.com>

The run_mkimage_sign function checks if the required keys exist
in the keydir because mkimage does not return with an error if
the keys do not exist. This check fails if the keydir is a PKCS
 #11 URI.

This patch skips the check if the keydir is a PKCS #11 URI by
checking if it starts with "pkcs11:".

Signed-off-by: Jonas Juffinger <jonas.juffinger@liebherr.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit b606b7153001b76de3467e1fd8a66ae6396de5c1)
Signed-off-by: Vyacheslav Yurkov <uvv.mail@gmail.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oe/fitimage.py | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/meta/lib/oe/fitimage.py b/meta/lib/oe/fitimage.py
index 2304119902b..7d9885fdc6e 100644
--- a/meta/lib/oe/fitimage.py
+++ b/meta/lib/oe/fitimage.py
@@ -584,14 +584,16 @@ class ItsNodeRootKernel(ItsNode):
             bb.debug(1, "FIT image signing is disabled. Skipping signing.")
             return
 
-        # Some sanity checks because mkimage exits with 0 also without needed keys
-        sign_key_path = os.path.join(self._sign_keydir, self._sign_keyname_conf)
-        if not os.path.exists(sign_key_path + '.key') or not os.path.exists(sign_key_path + '.crt'):
-            bb.fatal("%s.key or .crt does not exist" % sign_key_path)
-        if self._sign_individual:
-            sign_key_img_path = os.path.join(self._sign_keydir, self._sign_keyname_img)
-            if not os.path.exists(sign_key_img_path + '.key') or not os.path.exists(sign_key_img_path + '.crt'):
-                bb.fatal("%s.key or .crt does not exist" % sign_key_img_path)
+        # Some sanity checks because mkimage exits with 0 also without needed keys.
+        # If the keydir is a PKCS#11 URI, skip this check.
+        if not self._sign_keydir.startswith('pkcs11:'):
+            sign_key_path = os.path.join(self._sign_keydir, self._sign_keyname_conf)
+            if not os.path.exists(sign_key_path + '.key') or not os.path.exists(sign_key_path + '.crt'):
+                bb.fatal("%s.key or .crt does not exist" % sign_key_path)
+            if self._sign_individual:
+                sign_key_img_path = os.path.join(self._sign_keydir, self._sign_keyname_img)
+                if not os.path.exists(sign_key_img_path + '.key') or not os.path.exists(sign_key_img_path + '.crt'):
+                    bb.fatal("%s.key or .crt does not exist" % sign_key_img_path)
 
         cmd = [
             self._mkimage_sign,
