Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30243.1797765245646804115
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 03:14:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=ZQPcAXQz;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so29607665e9.2
        for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 03:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797765244; x=1798370044; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RUYhd6DyZZsuxEEIeyLwHMwvVvy+Xr/rBlYt/8ZS/oU=;
        b=ZQPcAXQz9oeGRXcBYjhvkv1dNONCE7BB4r5JbCByvbWDyoJHGmu1XbQZWEsLVApJaR
         Lq29zUCAIXpzcVDgoSxPX6v5BA0A62VxHTkXCzHhlo580t2MOzDf0gZj5VGD7tQgLGxk
         +bRMD2eekN1kxJxwg9iH8lPCP9FfI/ASxcSB0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797765244; x=1798370044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RUYhd6DyZZsuxEEIeyLwHMwvVvy+Xr/rBlYt/8ZS/oU=;
        b=AiZC9/tv4QXw9zE9dWBSImoaGc80nvZERbYna27C0qNJl3mkSZPQfos5Lzxg8oudul
         lwad5cOl7yzaxMHxVb9Pjocm0l461FUQDxQHVYOBcfVaPPjN72Q/KJ2MnPjCfTJC8leo
         jGYfIXeQsg1n8g76ZTtkT+DNny1C5NGgCq1l6OyS5mpGYTw9z8jR6q+hptpw4d1syB2C
         CgRu6khCVuKMekYKE37cz2XSXieC1c43sbYgGisviJaE7VbAHWXHQsdcxQNzZGoFJxoJ
         ZPq/aNI3sb/6oSFoIg4IJvcyNjMq4NbOw/LX2aZbdhBBZKl3Q3ZyFkQQt13qmnpsBrP1
         Hc6Q==
X-Gm-Message-State: AB4q+uG95/IxEntPGtM3TbGK3Rqes/SxkAdgX+VDEIABVswvbZErjiLc
	D6rg7vMiHkV0Gya4eRSpJRRCptUrTSUbQldnbvmpE4V8vywJxGQwvUIGts5dw0W7cAljNS7SVNB
	mGcUDzGo=
X-Gm-Gg: AZFdTZfJ1q2nQJ18cBuR+OkaZgTJRiyeXLCB+3mLBYpfu6fnQ3odMETzup76zbyfZ6w
	pBYN/A5ZnM3n2202nZlOyXwiOOJnr71qfupoakrx7jUmaB3cH6qxTj8R4p81aT/hJq7B8oDh0rK
	/v8Hl97En7wVAcEsGb1j+DU99U8CXS9F9nPryzjboV4vdivQLlceQuKHNsgTdtOHMLdIJe3s6GM
	hjQSY7Dp1Bpo2bUk/2I1T3T+6KhuEAMSIaQ/6dT6yNjAiFeexTUE4vHMatIWA1DbMI2P2fUAKFh
	SZNvLRw+RhrguIGxe84/rHaV//Gbj1CQAyoqdHjOrRyY6KdH6SEaCN0ZKtdChH+233fCoIg0WtO
	y/jSQy/WLmqW9CmJRkSG6WEt91o7hCzpGx236AxbY8gtQqT8zx17xM8FrAqdi/2eDfTQ47Ik5Vg
	upPE/ZdQJhEw6iYs966SwmOAzOVNO2l/f41Aers5o1YOQvBh3kJOVtWwN7KdpZejCW+kjm58lIr
	BGWOaqDyMcpKWpChMlK8Fh3pBIUrL2cL3wgBQt+iWw0BWq3eUgL6tWu9Lrmj1wZUS2lIkbckZJ1
	Kcn+/yp+CeqSeO8tlS6DVSKDJwZIXnmhNHlnP4ShyZP+qQuuz9IUzOtTXsIwDKy5oIivCJ3iN8v
	zAe8=
X-Received: by 2002:a05:600c:4e53:b0:4bd:94ff:c1e3 with SMTP id 5b1f17b1804b1-4bdb28dae42mr68971405e9.32.1797765243838;
        Sun, 20 Dec 2026 03:14:03 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:6e80:533:64f1:d497])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm9534437f8f.17.2026.12.20.03.14.02
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:14:03 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/3] staging: Use unihash instead of task has for manifest filenames
Date: Sun, 20 Dec 2026 11:14:00 +0000
Message-ID: <20261220111402.336008-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 11:14:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253415
Content-Type: text/plain; charset="utf-8"

If we use taskhash, the next build will uninstall and reinstall the sstate
objects, which explains an annoying behaviour I've been trying to spot for
a while. If we use unihash, the work is done and we won't do that.

AI usage note: AI advises strongly against this! Let's hope I know what
I'm doing.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/staging.bbclass | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/meta/classes-global/staging.bbclass b/meta/classes-global/staging.bbclass
index 00998ac14c3..142bb61d0c6 100644
--- a/meta/classes-global/staging.bbclass
+++ b/meta/classes-global/staging.bbclass
@@ -502,15 +502,15 @@ python extend_recipe_sysroot() {
         c = setscenedeps[dep].pn
         if c not in installed:
             continue
-        taskhash = setscenedeps[dep].taskhash
-        taskmanifest = depdir + "/" + c + "." + taskhash
+        unihash = setscenedeps[dep].unihash
+        taskmanifest = depdir + "/" + c + "." + unihash
 
         if os.path.exists(depdir + "/" + c):
             lnk = os.readlink(depdir + "/" + c)
-            if lnk == c + "." + taskhash and os.path.exists(depdir + "/" + c + ".complete"):
+            if lnk == c + "." + unihash and os.path.exists(depdir + "/" + c + ".complete"):
                 continue
             else:
-                bb.note("%s exists in sysroot, but is stale (%s vs. %s), removing." % (c, lnk, c + "." + taskhash))
+                bb.note("%s exists in sysroot, but is stale (%s vs. %s), removing." % (c, lnk, c + "." + unihash))
                 sstate_clean_manifest(depdir + "/" + lnk, d, canrace=True, prefix=workdir)
                 os.unlink(depdir + "/" + c)
                 if os.path.lexists(depdir + "/" + c + ".complete"):
@@ -524,18 +524,18 @@ python extend_recipe_sysroot() {
         c = setscenedeps[dep].pn
         if c not in installed:
             continue
-        taskhash = setscenedeps[dep].taskhash
-        taskmanifest = depdir + "/" + c + "." + taskhash
+        unihash = setscenedeps[dep].unihash
+        taskmanifest = depdir + "/" + c + "." + unihash
 
         if os.path.exists(depdir + "/" + c):
             lnk = os.readlink(depdir + "/" + c)
-            if lnk == c + "." + taskhash and os.path.exists(depdir + "/" + c + ".complete"):
+            if lnk == c + "." + unihash and os.path.exists(depdir + "/" + c + ".complete"):
                 msg_exists.append(c)
                 continue
 
         msg_adding.append(c)
 
-        os.symlink(c + "." + taskhash, depdir + "/" + c)
+        os.symlink(c + "." + unihash, depdir + "/" + c)
 
         manifest, d2 = oe.sstatesig.find_sstate_manifest(c, setscenedeps[dep].fn, "populate_sysroot", d, multilibs)
         if d2 is not d:
