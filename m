Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77560.1797261730385855867
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=K+RcZonF;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so8528045e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261729; x=1797866529; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5UTeam5/HH1wafsr2ZCKCaG5ecnW11hvxTOtJpy5kmA=;
        b=K+RcZonFvvlAP4S2zgEUsUb93iukXQZTj8k2B5mD5oDGgLIJ4MUqF4VgwcavO9dged
         E+eVd5b9MUOawrLVMya46bNpSfW9mGKEYh/GkkEp4TB75xoh+xi0n65MXwXSykIJnjnu
         ll/ROB3Zq0dtX3qrzfpxJgcOcF+1Pqb7L6H5U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261729; x=1797866529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5UTeam5/HH1wafsr2ZCKCaG5ecnW11hvxTOtJpy5kmA=;
        b=Ypqc+xGszxG8s/pbfz1uiC0RuI1QCBERGNcTI4cTy03WF9Mqa9u2JTXbpF2h/nV3Ak
         /aokRYkVIaQn+yX4e1ZE8I3eXk3BCKkextgQnR3qbWNkd47bNeJuNBNEc2Q1v+5pgByJ
         4d0Xq+Yf7VXjW8evKUxl+G35ZXQwAAyNyz91fJGUszbHML/B/HJAmceb/1RiCWFyv96p
         0RGISEkEhnytaVZfqjUgjr+PLBtZa/Se1tLJom4U0vcJ+SCSf9b2oZsyMO1PiLHqRG4/
         XbPFIi0qWYkbmvoZx+NQZ7j7KU2aWjya2guerXBTMomk9k+X+E3EwYE/kC/A4X+Cznt5
         72sg==
X-Gm-Message-State: APuU4Z+qiwtaizh41d95ls8zdtbFLKYNOtfMiukD757sPs1vWTKsx0ZH
	AzG7U1ytFNmTSfvWN2r/TSstjPniaHc/U/exd06CMqzmBITJnCLvCN3rKUGk/Xh8agNg849PN3x
	+HPjKiEI=
X-Gm-Gg: AZFdTZdK2t6j2p8GAsGHiht5XmfRgfyJJUKNJ9A/oTobcoDDnenmroLQFtBHmA67lJI
	/ZK3J2tmHwxHjI6FJ4/DnbfD2+61kKXaPloL/HnVPNFot8u9OOhBCPfIHtEoLYr3WXLO/zn3iLg
	+Di2Gj/OPOo6c5eiRFlnGjOtWORBrrCoZoxkGEs6lcTs8hoOkenSNB41X8wTG/7UZaS5zQiQwHm
	vWrLeo2Kfvro4+THNkV+NaMxPGbxyrHxFfPhm186zj5W7SuMvXoJbUyQlcg1P4AYD2VZp7PnV60
	2N2BZGlo0J/EWGyQHy3FRONdZOwP46anialxcKrWIEUMgL4bwVEVaZRzev9FhjD0e6YQqghrH33
	vQLJ4hfM1nt0cx8K1H8H6Hu6PkWtM4OONXagTR3Q9Pdu+73lNetMFG8K0n/HJrASHaylByG7NC1
	7+fNoaFapGzJMQW3mW1njS/hyDuN1P4lKYB5EWdsmG6zpeo29J7fJxJTz0kb+N1/oGtGYESB7ER
	1SYRTgWy2n6OyAx8cBCh/CT1Rn+deDJCg/59pIhcsINjKg7/M38Z+0fux2Mtv6yvj721lsoe53O
	S0B8lvYxS9IP2fuIUFS6hXVnwBEMjJLJ/GbovOV+SctXKkVb3L3qqLlftSsIYG/8a/m3bGFJybz
	xbQ==
X-Received: by 2002:a05:600c:c167:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd88e558cdmr18193445e9.15.1797261728579;
        Mon, 14 Dec 2026 07:22:08 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.07
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:08 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 08/26] npm: Use getBool() for NPM_INSTALL_DEV
Date: Mon, 14 Dec 2026 15:21:39 +0000
Message-ID: <20261214152157.592491-8-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252820
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/npm-update-dependencies.bbclass |  2 +-
 meta/classes-recipe/npm.bbclass                     | 10 +++++-----
 scripts/lib/recipetool/create.py                    |  2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/meta/classes-recipe/npm-update-dependencies.bbclass b/meta/classes-recipe/npm-update-dependencies.bbclass
index 43b00b9b1bc..bf9e84ba898 100644
--- a/meta/classes-recipe/npm-update-dependencies.bbclass
+++ b/meta/classes-recipe/npm-update-dependencies.bbclass
@@ -29,7 +29,7 @@ python do_update_npm_deps() {
         shrinkwrap = json.load(f)
 
     destdir = os.path.relpath(d.getVar("S"), d.getVar("UNPACKDIR"))
-    dev = bb.utils.to_boolean(d.getVar("NPM_INSTALL_DEV"), False)
+    dev = d.getBool("NPM_INSTALL_DEV")
     try:
         entries = oe.npm.shrinkwrap_src_uri(shrinkwrap, destdir, dev)
     except ValueError as e:
diff --git a/meta/classes-recipe/npm.bbclass b/meta/classes-recipe/npm.bbclass
index e0d3d88d2b6..7703c5fffff 100644
--- a/meta/classes-recipe/npm.bbclass
+++ b/meta/classes-recipe/npm.bbclass
@@ -15,7 +15,7 @@
 #       Override the auto generated npm architecture.
 #
 #  NPM_INSTALL_DEV:
-#       Set to 1 to also install devDependencies.
+#       Set to True to also install devDependencies.
 #
 #  NPM_PACK_EXTRA_EXCLUDES:
 #       Space-separated list of paths to exclude from ${S} when
@@ -28,7 +28,7 @@ RDEPENDS:${PN}:append:class-target = " nodejs"
 
 EXTRA_OENPM = ""
 
-NPM_INSTALL_DEV ?= "0"
+NPM_INSTALL_DEV ?= False
 
 NPM_NODEDIR ?= "${RECIPE_SYSROOT_NATIVE}${prefix_native}"
 
@@ -116,7 +116,7 @@ def npm_check_src_uri(d, shrinkwrap):
     import oe.npm
 
     destdir = os.path.relpath(d.getVar("S"), d.getVar("UNPACKDIR"))
-    dev = bb.utils.to_boolean(d.getVar("NPM_INSTALL_DEV"), False)
+    dev = d.getBool("NPM_INSTALL_DEV")
     try:
         expected = oe.npm.shrinkwrap_src_uri(shrinkwrap, destdir, dev)
     except ValueError as e:
@@ -245,7 +245,7 @@ python npm_do_configure() {
             progress_done += 1
             progress.write("%d/%d" % (progress_done, progress_total))
 
-    dev = bb.utils.to_boolean(d.getVar("NPM_INSTALL_DEV"), False)
+    dev = d.getBool("NPM_INSTALL_DEV")
 
     if has_shrinkwrap_file:
         foreach_dependencies(orig_shrinkwrap, _count_dependency, dev)
@@ -316,7 +316,7 @@ python npm_do_compile() {
         args = []
         configs = npm_global_configs(d)
 
-        if bb.utils.to_boolean(d.getVar("NPM_INSTALL_DEV"), False):
+        if d.getBool("NPM_INSTALL_DEV"):
             configs.append(("also", "development"))
         else:
             configs.append(("only", "production"))
diff --git a/scripts/lib/recipetool/create.py b/scripts/lib/recipetool/create.py
index cc18b1b0ec8..8bbe640fd25 100644
--- a/scripts/lib/recipetool/create.py
+++ b/scripts/lib/recipetool/create.py
@@ -781,7 +781,7 @@ def create_recipe(args):
         lines_after.append('')
 
     if args.npm_dev:
-        extravalues['NPM_INSTALL_DEV'] = 1
+        extravalues['NPM_INSTALL_DEV'] = "True"
 
     # Apply the handlers
     if args.binary:
