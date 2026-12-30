Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13714.1798630622751755029
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 03:37:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Cl1a+BI2;
 spf=pass (domain: gmail.com, ip: 209.85.221.53, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3262962f8f.3
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630621; x=1799235421; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuAklnVDUP4bQzFBzUniICCkpWIjPM5HE56bCJYpKww=;
        b=Cl1a+BI2dGQwkopPl54xVy081r0MynxDSAE52gfErvsL5ABQQqJ520ujopkUnEozqf
         9+OatjBMdYUMtBaEwkaITJ5F2IdqkMYPPQSYDVoFbZ6HLorwmftjeGmMup48ij6Dti/l
         9KrBxBSi/7VldNmveNE3ylVuWDNlXvRhFdVG8yRtQL/EE2kJB29nAM5biMT7f2lwjwZM
         rTbH6Ys4+i3YZZpYgNUHOHTzCri8UNlE17xKioDYCS8rm5kToaru3K2ootJxpyhDsV2f
         yITozB807yVDEboz3YRJIgJdIhiXreyWBTn2QhCYHybx4DgdQ/wLEhPMrPr0dXvv84Ai
         g3RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630621; x=1799235421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xuAklnVDUP4bQzFBzUniICCkpWIjPM5HE56bCJYpKww=;
        b=1V6hhQpis0BnjtDeH5zME+nWRm/ChKH9aj04n0soHpiSoDBQxYvDQZI8IRcN733ENX
         2rH2IMxieKR8b5zCRvHLPpHfsu3Qd+njonWdZ93cieLWy7TO1oPqDetvsltfFSENrnK2
         lmXXU4/ag41snia/23x9/A0ml4+AaWr0fGRNjhhknYszA7RBccnRprEA1Agw0KPRneAJ
         5P6ViTPqQJLB7KidKdVN9eUWkH2LlPCIEUyQTZyrbVRUqxIsxIQ4WQdyBDXTddtsh3ep
         J0sHvZ8+Kv5XXp2BsOLgkUGjizlw3MRKKiEuQm1OlD9LghCcEj0AiYc2q5Rru9yz5U9G
         LcHg==
X-Gm-Message-State: AB4q+uGOW4Qg9m8WNiJ7f5uLlf27z8YMt/W8cD9qLaQ+S5M39N4JQHka
	jbabsnXOdxrBrdrQGqZiB6pySipond1/ueF9/TGP8H1hrcCY5jwMtYlXUQtSIQ==
X-Gm-Gg: AZFdTZeuqhtmjTkRkHqDvIqjQYKJzBRF7pt4cEsiduX0y1PSfq3370pqvfROGz4UffX
	by7XU7blKY7Fs49z19YW+K7gRopA2eiOGjdG9vAy5vWEIm9hXJlqy1ZIOwcY2kmQZA7xGJSQeNX
	+lGLWEhbQ6DQDZ1nuTXK6nkiPtbKrLPa+HkuviU1aLCXhGhAxef42ehXHWCFIWSSuEspKLuNHy7
	W7ZUNpei3cbf674/wJmwB6u1lkhutgdu+uRWYi/220/nASGlOEJJ+nrI3yzTNtsOMzsMDAKNtUm
	Av/e0tdwjbpvZYfpXEP5KbzoAX+SFCIEkJlA+gcto7oM3OzT4nK4BCc8KMa1VfG78kGQ0ySpicw
	AINvGLp+YdePrJG6pxMF+b6cutWuV7hHnYRTEzwgnvjy0gbw5nhCHfoABsMwpOG9RzZ5JJzg0G5
	3iyOEAu546UdZHmwsty9t4sbA0dGAjzv/9454LP2GUYbKCv+7ClwK3BLwWyYvwHZvVmLJzLMaTp
	87NyAAzYHeg8Rfw33HxPU8xJDbmxRZowOAkJzVr5uxfphMpIhTc6IA4UYbPvy2ad6qt0wBwaAEE
	hMFEnf6Oli80Afo3+2Me85gv/+tYIXs66tTdfWqajQuw2nT149ZZWkNEheqrewVodXxAUlNsADb
	I+AR+y5pKUN1J/v38zU861q8QeltIBh9K+bmKP2uHYKIUq9U=
X-Received: by 2002:a05:6000:1883:b0:4ef:f89e:1d2a with SMTP id ffacd0b85a97d-4effb7b5f1fmr39701468f8f.7.1798630621077;
        Wed, 30 Dec 2026 03:37:01 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm50183215f8f.15.2026.12.30.03.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:00 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 3/4] oe/recipeutils: report whether a recipe tracks commits
Date: Wed, 30 Dec 2026 12:36:54 +0100
Message-ID: <20261230113655.729625-3-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230113655.729625-1-alex.kanavin@gmail.com>
References: <20261230113655.729625-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 11:37:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253848
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

The upstream version of a recipe with UPSTREAM_CHECK_COMMITS gets a
"-new-commits-available" suffix when upstream has new commits, and users
of it had to match that string to tell such recipes apart. Return an
explicit 'tracks_commits' from get_recipe_upstream_version() and
get_recipe_upgrade_status() instead, and use it in devtool.

AI-Generated: Claude Sonnet 5.5
Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 meta/lib/oe/recipeutils.py     | 11 +++++++----
 scripts/lib/devtool/upgrade.py | 14 +++++++-------
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/meta/lib/oe/recipeutils.py b/meta/lib/oe/recipeutils.py
index 358fb6e736e..8f60198b329 100644
--- a/meta/lib/oe/recipeutils.py
+++ b/meta/lib/oe/recipeutils.py
@@ -998,9 +998,10 @@ def get_recipe_upstream_version(rd, stable_upgrade=False):
             NoMethodError when uri latest_versionstring method isn't implemented.
 
         Returns a dictonary with version, repository revision, current_version,
-        current_revision, type and datetime. current_revision is only set for
-        recipes with UPSTREAM_CHECK_COMMITS, where the version alone does not
-        identify what the recipe is currently at.
+        current_revision, tracks_commits, type and datetime. tracks_commits is
+        True for recipes with UPSTREAM_CHECK_COMMITS, which are checked for new
+        commits rather than new versions, so the version alone does not identify
+        what the recipe is at; current_revision tells that.
         Type can be A for Automatic, M for Manual and U for Unknown.
     """
     from bb.fetch import decodeurl
@@ -1013,6 +1014,7 @@ def get_recipe_upstream_version(rd, stable_upgrade=False):
     ru['datetime'] = ''
     ru['revision'] = ''
     ru['current_revision'] = ''
+    ru['tracks_commits'] = False
 
     # XXX: If don't have SRC_URI means that don't have upstream sources so
     # returns the current recipe version, so that upstream version check
@@ -1052,6 +1054,7 @@ def get_recipe_upstream_version(rd, stable_upgrade=False):
     else:
         ud = bb.fetch.FetchData(src_uri, rd)
         if rd.getBool("UPSTREAM_CHECK_COMMITS"):
+            ru['tracks_commits'] = True
             if stable_upgrade:
                 # UPSTREAM_CHECK_COMMITS recipes only track git HEAD, not a
                 # version number, so there's no way to filter for a "stable"
@@ -1117,7 +1120,7 @@ def _get_recipe_upgrade_status(data, stable_upgrade):
     maintainer = data.getVar('RECIPE_MAINTAINER')
     no_upgrade_reason = data.getVar('RECIPE_NO_UPDATE_REASON')
 
-    return {'pn':pn, 'status':status, 'cur_ver':cur_ver, 'next_ver':next_ver, 'maintainer':maintainer, 'revision':revision, 'cur_revision':cur_revision, 'no_upgrade_reason':no_upgrade_reason}
+    return {'pn':pn, 'status':status, 'cur_ver':cur_ver, 'next_ver':next_ver, 'maintainer':maintainer, 'revision':revision, 'cur_revision':cur_revision, 'tracks_commits':uv['tracks_commits'], 'no_upgrade_reason':no_upgrade_reason}
 
 def get_recipe_upgrade_status(recipes=None, stable_upgrade=False):
     pkgs_list = []
diff --git a/scripts/lib/devtool/upgrade.py b/scripts/lib/devtool/upgrade.py
index d387f3071b5..8b5aa0c54e7 100644
--- a/scripts/lib/devtool/upgrade.py
+++ b/scripts/lib/devtool/upgrade.py
@@ -847,7 +847,7 @@ def upgrade(args, config, basepath, workspace):
         # try to automatically discover latest version and revision if not provided on command line
         if not args.version and not args.srcrev:
             version_info = oe.recipeutils.get_recipe_upstream_version(rd, args.stable)
-            if version_info['version'] and not version_info['version'].endswith("new-commits-available"):
+            if version_info['version'] and not version_info['tracks_commits']:
                 args.version = version_info['version']
             if version_info['revision']:
                 args.srcrev = version_info['revision']
@@ -929,8 +929,8 @@ def latest_version(args, config, basepath, workspace):
         if not rd:
             return 1
         version_info = oe.recipeutils.get_recipe_upstream_version(rd, args.stable)
-        # "new-commits-available" is an indication that upstream never issues version tags
-        if not version_info['version'].endswith("new-commits-available"):
+        # Recipes that track commits do so because upstream never issues version tags
+        if not (version_info['tracks_commits'] and version_info['revision']):
             logger.info("Current version: {}".format(version_info['current_version']))
             logger.info("Latest version: {}".format(version_info['version']))
             if version_info['revision']:
@@ -944,12 +944,12 @@ def latest_version(args, config, basepath, workspace):
 def check_upgrade_status(args, config, basepath, workspace):
     def _print_status(recipe):
         cur_ver = recipe['cur_ver']
-        next_ver = recipe['status'] if recipe['status'] != 'UPDATE' else (recipe['next_ver'] if not recipe['next_ver'].endswith("new-commits-available") else "new commits")
+        next_ver = recipe['status'] if recipe['status'] != 'UPDATE' else recipe['next_ver']
         # Recipes that track commits stay at the same version whatever commit
-        # they are at, so show the commits instead (cur_revision is only set for them).
-        if recipe['cur_revision'] != 'N/A':
+        # they are at, so show the commits instead.
+        if recipe['tracks_commits'] and recipe['cur_revision'] != 'N/A':
             cur_ver = "commit: " + recipe['cur_revision'][:10]
-            if next_ver == "new commits" and recipe['revision'] != 'N/A':
+            if recipe['status'] == 'UPDATE':
                 next_ver = "commit: " + recipe['revision'][:10]
         print("{:25} {:18} {:18} {} {}".format(   recipe['pn'],
                                                                cur_ver,
-- 
2.47.3

