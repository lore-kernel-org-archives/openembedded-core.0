Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77538.1797261723741892138
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=eQIGwjtI;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso25243045e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261722; x=1797866522; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x7FyUUgWZvrALJ3anmDDTc1zK9y7bhHWr6MWjeFJbPw=;
        b=eQIGwjtIeoEe/9L+8mnnaTJ/Y7cRkOY9Vkr0iVZcQkDG3Q87xCElAUcrSV0ENh4TPq
         tZizAY9pVnPsOsWgwAAAGFuILzwZzNbfEznpH9mvoBIp6cQM4D+NxFYLc8lRl5LsnIRG
         Y3HylOvBYI3C3cVadv8QpDYHp2TbSCHWHrOI8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261722; x=1797866522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x7FyUUgWZvrALJ3anmDDTc1zK9y7bhHWr6MWjeFJbPw=;
        b=T1wyqGdsaRhggRdx56RriJl/bPKhtd/ndfubDgJkZJWZU4JgaIkVrfdGaDMEFKWJu8
         Yg6EWIcqL8dINtA9g6/cOIbGBm7Sc+dB0QEAuCDCDreGDeeuS4+isB+XG3ZN74fBw48j
         6m0n05cdJbAz5PZRAOQs35R3IKPxxfZ8OZ20xG4RgQ+ZXQZtAZHgVdRNSboAMZLZUn2C
         4Dr480fYjH/4Oi8LaNge+ejuu/lMGY75XkVtj+qUIl3AmhK2KnzWAfF7KZ2QyGxPv/uF
         KMmNPq10py0YueMpIsmnRpAw+KTWcmdqjYq3vUiifMAl/0zNO0IRUwpOeX+p3gpws75I
         zaZA==
X-Gm-Message-State: APuU4Z9izhP9/2KX6x0iNGNLzPz5QwOEYMgDPdL8MG/9bdJ7+XOEdTg+
	fO2iP+4Fu4FaaBn7DxAOUOAzfl6hlhTEBNod41v0H5BXKoivHahZl1EWimmT7m9TuRQrrszbCXi
	+LJldWQY=
X-Gm-Gg: AZFdTZdKPKRwoY4jkk6tZwdeSW8pRgHqJ18HwwXAf1O770qNe+/m6YMmd/wtqV/tWDm
	JyP3IxvBFtBUZ4mnc1ad75wAoqraOzCVWMj4T3m7QrJZIAl2Bli2ze7Ehl3EhZR5xKS7xKoYCLt
	umtlpxoxY8d2c7NyOigk4TTfABSGhhLtkmilt3wzkyF6kENai6UkgRXEVgTo/kr/Um4O+UdRJqV
	UxuBlAbpYk/5P3Y/dhpRs/HzctPoY5sr1pfwNzXVimmRNWicK2NCgmXmg/2JTqhLFjXwxcZEabF
	VG03QyKpRITrOru3uCgyO3Y8Xq4FWzSrNTG9T5oTyezUqSbUdx3xESd87sWshZMhZemIB8W1COS
	Bqm0DsspR9y3mIOiU6G4xoenqs1RkOYChB7zLZWIkPkOO4QJNoRaI6/Yy0qIo4jNfhYDS7ioaCm
	PAOTs2KJjLq+e8oeEAAFDZx0eTKV87wzdjUgrscWn+EYIvqpGcPg4DBmSzrFI52o0EACjox4t7S
	KfR2LldGTXar2lN0g42oc9vRqzMHGqTY7qtOJr86NtcnAwN6XA6W9G3WTI0/4N7ZxZEO7GafAAa
	B9cmpE9h1+E6byoO0IVDS44Uqy3q8USDwOjm4hcpaRqDlo5ztwz7BQIX
X-Received: by 2002:a05:600c:3508:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc34d23d5cmr134395695e9.15.1797261722145;
        Mon, 14 Dec 2026 07:22:02 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.00
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:01 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 03/26] sstate: Use getBool() for SSTATE_VERIFY_SIG
Date: Mon, 14 Dec 2026 15:21:34 +0000
Message-ID: <20261214152157.592491-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252814
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/sstate.bbclass      | 8 ++++----
 meta/lib/oeqa/selftest/cases/signing.py | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/meta/classes-global/sstate.bbclass b/meta/classes-global/sstate.bbclass
index 4f8128d3d4c..4d9549f71ce 100644
--- a/meta/classes-global/sstate.bbclass
+++ b/meta/classes-global/sstate.bbclass
@@ -114,7 +114,7 @@ SIGGEN_LOCKEDSIGS_TASKSIG_CHECK ?= "error"
 SSTATE_SIG_KEY ?= ""
 SSTATE_SIG_PASSPHRASE ?= ""
 # Whether to verify the GnUPG signatures when extracting sstate archives
-SSTATE_VERIFY_SIG ?= "0"
+SSTATE_VERIFY_SIG ?= False
 # List of signatures to consider valid.
 SSTATE_VALID_SIGS ??= ""
 SSTATE_VALID_SIGS[vardepvalue] = ""
@@ -353,7 +353,7 @@ def sstate_installpkg(ss, d):
     d.setVar("SSTATE_CURRTASK", ss['task'])
     sstatefetch = d.getVar('SSTATE_PKGNAME')
     sstatepkg = d.getVar('SSTATE_PKG')
-    verify_sig = bb.utils.to_boolean(d.getVar("SSTATE_VERIFY_SIG"), False)
+    verify_sig = d.getBool("SSTATE_VERIFY_SIG")
 
     if not os.path.exists(sstatepkg) or (verify_sig and not os.path.exists(sstatepkg + '.sig')):
         pstaging_fetch(sstatefetch, d)
@@ -741,7 +741,7 @@ def pstaging_fetch(sstatefetch, d):
     # we will build the package
     uris = ['file://{0};downloadfilename={0}'.format(sstatefetch),
             'file://{0}.siginfo;downloadfilename={0}.siginfo'.format(sstatefetch)]
-    if bb.utils.to_boolean(d.getVar("SSTATE_VERIFY_SIG"), False):
+    if d.getBool("SSTATE_VERIFY_SIG"):
         uris += ['file://{0}.sig;downloadfilename={0}.sig'.format(sstatefetch)]
 
     with bb.utils.umask(bb.utils.to_filemode(d.getVar("OE_SHARED_UMASK"))):
@@ -829,7 +829,7 @@ python sstate_create_and_sign_package () {
         return False
 
     sign_pkg = (
-        bb.utils.to_boolean(d.getVar("SSTATE_VERIFY_SIG")) and
+        d.getBool("SSTATE_VERIFY_SIG") and
         bool(d.getVar("SSTATE_SIG_KEY"))
     )
 
diff --git a/meta/lib/oeqa/selftest/cases/signing.py b/meta/lib/oeqa/selftest/cases/signing.py
index e36a5cd0f67..24eb5ab5eaa 100644
--- a/meta/lib/oeqa/selftest/cases/signing.py
+++ b/meta/lib/oeqa/selftest/cases/signing.py
@@ -148,7 +148,7 @@ class Signing(OESelftestTestCase):
 
         feature = 'SSTATE_SIG_KEY ?= "testuser"\n'
         feature += 'SSTATE_SIG_PASSPHRASE ?= "test123"\n'
-        feature += 'SSTATE_VERIFY_SIG ?= "1"\n'
+        feature += 'SSTATE_VERIFY_SIG ?= True\n'
         feature += 'GPG_PATH = "%s"\n' % self.gpg_dir
         feature += 'SSTATE_DIR = "%s"\n' % sstatedir
         # Any mirror might have partial sstate without .sig files, triggering failures
