Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21395.1795991654166933785
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 14:34:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=JEu/7DyO;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7658015f8f.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 14:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1795991652; x=1796596452; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=klfOz5KrGLQZThk929O7ERaMG0Vcm5sbK2DNCg1mux0=;
        b=JEu/7DyO98vzhMkp1iDObt1P1Th45+VgI3N8juoRvAfsvAraSvrCHlVx5c+Q9jRWMO
         +7JRzpmgsJa7Kve9zmc+YIC+HwxjKeKIvWASptJ/n9ey4gY01CV7krX/XxwsKaaMvh/Q
         mStoel6N5RVz1cdcCvXJMac9FkrbDB0wlNwHc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991652; x=1796596452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=klfOz5KrGLQZThk929O7ERaMG0Vcm5sbK2DNCg1mux0=;
        b=iHT48G0bkS5frdyA2oQiwaazeZOCDjXhWrcky4J1k52iU98v6Uz06Dg9kXz5WYcpN7
         FLRZfj/TIzxuqc9/GPzpVDy8CnHyu+7hP9snCvWn6On34FfMx/L6hJZRxjzXZcSUrgKi
         j0EqzstnjHX6am1AVAGoLnKz6MVX07/jOi0ak2re1493dkiykWxOaIGSdwnKJsMMFalb
         wRjV32sr5aWisTaOWyu+xHZaxvlWRAG5NsEvlb1zilEYa2oNe2kcKhiqdvpRlZ9G5EAT
         ATRdzjisaUvCeakT97uyLmMCSFLltvkGA76SOdVq88cqxhKdzK0s6ljPq32rQ38Dq0Z1
         bxMQ==
X-Gm-Message-State: APuU4Z8N13oW4V8617Imuq/n9tCV0zmC/nmAIew/yYN55B9FmbaLqzbt
	J29h2aWAAFuryHZXO2+RRKyVQVmD5of4AaWB54yad36NnyqCcrjJyBg7MrpTp1KWp9HHogz+G8G
	AWigpggA=
X-Gm-Gg: AZFdTZeP6pp1Ew0cjlTZtnHScUeWXoUd9YGkFlf/JEVB0/yJUkDv8eFpYWAn530Xl+N
	kkouQ4eC0EVvKlgf7XMmKJTqLCExsHBxKvymAw2OnNqFc/L8HszQgNe7kOfO6yjC12p6OsBE53W
	DdTnCoriGd1T4375YE+/Cq6nvssE41X0IzOTbVhxs+fLt+yBncrVfhewwyIfTB1CqDpkr9Oq+6N
	zTc0hcI3GbLsuw1ZeYxNIiVu9LztLLp2dDvq5gYk25SvUE7q9jB7HYZNPnkZAp392LqAUEoZ9HL
	mZMBHBRXaElov67stqoKdoNulVtrm9PXY6BbHQ0iqGAT1fiA72SeEMzOOSK6JA3tba6BmdC64Vz
	16YVGTyDTp7E5IoH47q7vKOEaEi8r3BAPJvEExGHUpmM2HsMQd7Ljkt4X36NynuU9l1XXaJpepF
	oXCceZSmM9meaiPt0KaFvZOkUwS7cwcfcJvEffdovSSmqrDYHBQVhUA5yhsFBWBWua9h3TH8JDd
	Dof/YEcktow7lma07ZRMCILR7TR6PigYX87Ui54aMYmtviUp76WdUHxHBajhvQWFn5NaECkfZcq
	rWjKGL/JewszrBJe7X/SKLXP3d+sQDAol/QDB+RmCmrvwun1Q9p3XWTqkl3KTZeA3nBKF/tzwe3
	COHBj
X-Received: by 2002:a05:6000:2401:b0:4b4:2ce4:6dc4 with SMTP id ffacd0b85a97d-4b42ce46e8amr44836210f8f.48.1795991652310;
        Sun, 29 Nov 2026 14:34:12 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:ae29:e6c2:9d28:81a7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm46002844f8f.19.2026.11.29.14.34.10
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:34:10 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/5] bitbake.conf/base: Add recipe hosttools warning to the start of builds
Date: Sun, 29 Nov 2026 22:34:04 +0000
Message-ID: <20261129223407.2976672-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129223407.2976672-1-richard.purdie@linuxfoundation.org>
References: <20261129223407.2976672-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:34:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251552
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/base.bbclass | 27 +++++++++++++++++++++++++++
 meta/conf/bitbake.conf           |  1 +
 2 files changed, 28 insertions(+)

diff --git a/meta/classes-global/base.bbclass b/meta/classes-global/base.bbclass
index 5aaa63ce505..f814f7fec47 100644
--- a/meta/classes-global/base.bbclass
+++ b/meta/classes-global/base.bbclass
@@ -298,6 +298,33 @@ python base_task_eventhandler() {
             setup_hosttools_dir(toolsdir, 'RECIPE_HOSTTOOLS', d)
 }
 
+addhandler base_recipetools_eventhandler
+base_recipetools_eventhandler[eventmask] = "bb.runqueue.RecipeCheckEvent"
+python base_recipetools_eventhandler() {
+    recipedata = e.recipedata
+    needed = set()
+    for recipe in recipedata:
+        tools = recipedata[recipe]["RECIPE_HOSTTOOLS"].split()
+        for tool in tools:
+            needed.add(tool)
+
+    origbbenv = d.getVar("BB_ORIGENV", False)
+    path = origbbenv.getVar("PATH")
+    # Need to ignore our own scripts directories to avoid circular links
+    for p in path.split(":"):
+        if p.endswith("/scripts"):
+            path = path.replace(p, "/ignoreme")
+    notfound = set()
+    for tool in needed:
+        # Prefer gnu-prefixed binaries, if available
+        srctool = (bb.utils.which(path, "gnu" + tool, executable=True) or
+                   bb.utils.which(path, tool, executable=True))
+        if not srctool:
+            notfound.add(tool)
+    if notfound:
+        bb.fatal("Tool(s) '%s' are needed by recipes due to be built but are not available on this system. Please add them first." % (" ".join(notfound)))
+}
+
 addhandler base_eventhandler
 base_eventhandler[eventmask] = "bb.event.ConfigParsed bb.event.MultiConfigParsed bb.event.BuildStarted bb.event.RecipePreFinalise bb.event.RecipeParsed bb.event.RecipePreDeferredInherits"
 python base_eventhandler() {
diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 99e76b704dc..795c220a8e5 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -522,6 +522,7 @@ export PATH
 # Build utility info.
 ##################################################################
 
+BB_CACHE_EXTRAVARS += "RECIPE_HOSTTOOLS"
 # Directory with symlinks to host tools used by build
 HOSTTOOLS_DIR = "${TMPDIR}/hosttools"
 RECIPE_HOSTTOOLS_DIR = "${WORKDIR}/recipe-hosttools"
