Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18758.1797014649593070097
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 10:44:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xcNxwUSm;
 spf=pass (domain: gmail.com, ip: 209.85.221.50, mailfrom: uvv.mail@gmail.com)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso811571f8f.0
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014648; x=1797619448; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uByNXyMqMODtykP8W7K3JNYNppdLMwjOZRIgt2plIUQ=;
        b=xcNxwUSmFwYA6nZJGeE0Eup1coo6S8/utdUPBV2W3YBftKGWzXS+ExG4exAVs+K0c/
         jdMxkA4SIRw7OHCqUkFRByCpz7woqIAh/2GbgL7xj8JBIRfoEC7JPZ5QbUD7Z8uplWx+
         rhCXF3Z++fP6Y/TcFfoTdWlGcozZQ7RmSyi7DWxfdruwq8ZPTf4JVHavAqBP4zahgqWa
         JtPQjWv8u3V+9a2OWQLFhdyElf1/ezLbIARzTtveynf7ghUOq9QKo+bppUEUjFvoXZLR
         5gBSYJQeSdnFzl5b2ONJy8no+vBgI2bXtzgBFZgnPUq4/xYIJDehKarELhG2ru3oJxdp
         9g5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014648; x=1797619448;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uByNXyMqMODtykP8W7K3JNYNppdLMwjOZRIgt2plIUQ=;
        b=Eajp9iAo2Kc6fcg9Wvj7wk539WXP6sT49U/9eO4TFspN381YTrm/wk1E8Fz5kFZGZo
         VTzXz5qGkZoOnDpzPkmss/CEgWytBpSC/khMC58z3PcvvAf2S+/sQJc4mMUHR8VhjTTk
         6kIGRGf0oGbLAmBL9adJUl3psU2QHoRJHm9t2HD6YudSrJvYwIttmuTz+3qsqmW3OeSp
         j5hNEQNsRt5A3gfn/5LHcsuZjdx4n76iQVdZs19TOCrgGoK3ckvD3G4EsO3WemQlrzu2
         qlvumLF9kR2H4bxpImKsZvWGQKp2lXsFMuIAYEmkgrVCoqMgweLkx4p4SlTCmdrkwtg1
         Eypw==
X-Gm-Message-State: AB4q+uFROeFkIcWfRJK6iyZsan5w0Ohh/PSmba4uclwu+wCnRTdvidSf
	JwN1/7yWoG1j3RLL3xETD48pAzGfOtmdLllXdDwKXVnTf/iLaT4BYzBD4/0mzA==
X-Gm-Gg: AZFdTZcTsX6Fgws26KMd5NZn0I8Kl3yjFc1vDt+t4lhDi8H7TXrKJl6Oellu5D6v/+O
	6GfzE8IRSXWIjr6QAx45cQ+3Dkxd4nA0sh0P/0LS/moSb6fg9SCKKFW3UWwBkyvEX7w3UZkACwa
	1wvRyoz+RlywgyAvapJ8zyFvSUPNxW0atsE0hkHfLJSyBQny+3i80kGqN4VroeTYycLV0PQq94S
	k0QQdeWImiYGvi1tV4tD1c/4+owH1+zU3oUJ6z50QB4IXdclPrXbDCVeoBkRgfeXkJiaJzV4bij
	ykkvPDJAGxH1GOPsbRsfXuZt94S8KRSlTH3pjPEUUh2xsjEpicYoZh9P2QCfLmCjKmlrgLSZt0R
	kBlcbQjXuQpXaTC8ZdCAedtbPpmuuvWHGWUvvlXIxOCd5hoRpFPCSZ7cs86Gu0jgKLQ2MJ/3maI
	TpibpTEV0rE+BipTc1CvcJhPOPc3IYAPmJ5mBB2xPSRdvBgH4rUSCizT0qRHPGKa16Nyw1MmYhh
	XZFB+YUdlXHfusJqp/kfyGubPA18ixGqjomXSyzVOkqcSJV+hNfRBa0AEBX2qwHb/Z3q0vG2381
	QarrZvV5GSOzJT5mMud/yJvbxx56v3U=
X-Received: by 2002:a05:6000:1ac9:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4e349500579mr6974543f8f.31.1797014647984;
        Fri, 11 Dec 2026 10:44:07 -0800 (PST)
Return-Path: <uvv.mail@gmail.com>
Received: from Ubuntu-2204-jammy-amd64-base.. ([2a01:4f8:272:3f67::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b2124sm7191904f8f.19.2026.12.11.10.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:44:07 -0800 (PST)
From: uvv.mail@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Jonas Juffinger <jonas.juffinger@liebherr.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Vyacheslav Yurkov <uvv.mail@gmail.com>
Subject: [wrynose][PATCH] kernel-fit-image: Skip sign key check for PKCS #11 URI
Date: Fri, 11 Dec 2026 18:43:42 +0000
Message-ID: <20261211184342.1067176-1-uvv.mail@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 18:44:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252673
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
Signed-off-by: Vyacheslav Yurkov <uvv.mail@gmail.com>
---
 meta/lib/oe/fitimage.py | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/meta/lib/oe/fitimage.py b/meta/lib/oe/fitimage.py
index 2304119902..7d9885fdc6 100644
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
