Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13713.1798630621190296229
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 03:37:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DZAnbUVQ;
 spf=pass (domain: gmail.com, ip: 209.85.128.54, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so65730355e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630620; x=1799235420; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5eIw9OydfuKiAbvUPCV70W5+aRjx9DwyHEfJmPxvGqI=;
        b=DZAnbUVQCeKEkm0Yy1xPU7PJq8RmusccTkqOkCRmmuhplZYfJyIZlwALw05hGEi2bC
         b8zUvRIHuRotcb3ZXnfORvr1hEds9/7R1CV4LluLHPBBDcJjOLTlRHecS3ir5Wk+Cv5I
         yAmzeUOeFcVGd3aRIegNl9PvAs91fNeD64PDmmhAXR9evC4Gtno4x76N9AtpRhbIgHlw
         I62y+OUyw9nZXRJxxEjWpSy8M006/8ENhpJyZsKn1yzEtfC7b9g++SGIKzWRR5VDOKLb
         jgEhrzR2bPHbqehZIuvqQtc/VzJIjAOQqbydVijW+TmDTrn+TGd+5CmeOFo1aNM558TT
         A+4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630620; x=1799235420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5eIw9OydfuKiAbvUPCV70W5+aRjx9DwyHEfJmPxvGqI=;
        b=vf15fxq8QBumkPuSfpqgRSbQ7o0fBjG9UHsSjfNFuQbxAhcYjnoFKiACZ1PRmSUNbZ
         Lh1TFkNTaAooGAlf66XpsMm29uYOcaPIhg1kW1i4036i+M+ja0pw3Q3cycgvgZk17iOk
         jjyGxGGrT7g9/c56iT1CHmKZyHI8MK0e9FNPa9Mmiv4Zj47QVSKOScEocJfsvE5ST87X
         f9JyMYGmftTrRHwMvlsJTtIdULfDpQTAhV40pMCzMDSdv23ljJF5lyK/0RdOH286Up76
         QxvI3fbBM16s/kqfyvaCA05v1Hprk9+dcNS8VwJ3ZEXx5rutk62jyEpNZHrbfWrEk3AF
         4ejQ==
X-Gm-Message-State: AB4q+uFYmnnA6B0hvyNN+uVg77tv3fq4gBsw2VD/zbSzA/KFhWVB3d0G
	9Z8qxOAb9ReofxzQrFsmMqVDd6dl+flh+fGt5FvIgs+YZwOw3hk7nT4JXQsJiA==
X-Gm-Gg: AZFdTZe2bmkGzhKsBmCgMozlKgYl2k6iSoVVXenzb213h5A1JxAS9TAohwnFvRwQCRO
	nctqUgY39UEy/njQEdrafk/QFYuQc35g1WsNymqNAoeOI3jiPNHpW6DvZdkljcRuJqI8vBKduyW
	wkeQ7liBl44SlMOfqQ+whHss+Ai1Hts6I0134vkxv+fE5tq5fsaxCqwi6n3F98CwbR+/c2LXleL
	ZKNH9qejdOKT5MiD3H68lCvS9p4avc8/KBOyPqYR2MiuzM5TIpigMA1b/7rhsLbOQ1r+UH7Xuc2
	kg9hwwjLPsqIW1MUmLhbrooHrDImCOvvXaBGR0SLDWyrvVDH2t/XAVIz6kZNUuD1fU5k/l7kEpH
	RR9HPszBjgsYssTiuRDNKYmh8VZ9LkPGK0CY6xllFgLa4WuJFqEuY+FsSvUOfgCmo7RsiZw5m7U
	YmtqBFldWTOje7CnIGSqCAyuYYHtzi1edjzsjRWI90R8mHRlSwvP4ASLBE+8UVq01eYyYAgmIf+
	VwLzm6imA3xYzCb9Pq0rkviNZ1ZG8fpBFExPdGa0IWeZu80OETzIOvYN+Hdaj3FqlBcof8Be0br
	wPTodEsBLkF4i+/0xQPIpHAfJLLyi9OPkOJbrOVLgRe88mlNKxW8jh3Sr9vlWuDkyq5wBYJ2jaH
	ZIU4Q9sUylSmi90tkBAp4kmUzdaTZj2XjHM1cTkSAdsuGHc0=
X-Received: by 2002:a05:600c:e546:b0:4bd:8494:a60a with SMTP id 5b1f17b1804b1-4bdcf8b1a80mr293684185e9.23.1798630619558;
        Wed, 30 Dec 2026 03:36:59 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm50183215f8f.15.2026.12.30.03.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:59 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 1/4] oe/recipeutils: report the current revision of commit-tracking recipes
Date: Wed, 30 Dec 2026 12:36:52 +0100
Message-ID: <20261230113655.729625-1-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 11:37:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253846
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

For recipes with UPSTREAM_CHECK_COMMITS the version never changes, so the
upgrade version checks cannot tell whether the recipe was moved to a newer commit
since it was last looked at. Expose the revision the recipe is currently
at as 'cur_revision' ("N/A" for recipes that do not track commits), next
to the existing 'revision' (the latest upstream one). Auto Upgrade Helper
needs this to track how long a recipe has been behind upstream.

AI-Generated: Claude Sonnet 5.5
Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 meta/lib/oe/recipeutils.py | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/meta/lib/oe/recipeutils.py b/meta/lib/oe/recipeutils.py
index d5a2c204c2a..358fb6e736e 100644
--- a/meta/lib/oe/recipeutils.py
+++ b/meta/lib/oe/recipeutils.py
@@ -997,7 +997,10 @@ def get_recipe_upstream_version(rd, stable_upgrade=False):
             FetchError when don't have network access or upstream site don't response.
             NoMethodError when uri latest_versionstring method isn't implemented.
 
-        Returns a dictonary with version, repository revision, current_version, type and datetime.
+        Returns a dictonary with version, repository revision, current_version,
+        current_revision, type and datetime. current_revision is only set for
+        recipes with UPSTREAM_CHECK_COMMITS, where the version alone does not
+        identify what the recipe is currently at.
         Type can be A for Automatic, M for Manual and U for Unknown.
     """
     from bb.fetch import decodeurl
@@ -1009,6 +1012,7 @@ def get_recipe_upstream_version(rd, stable_upgrade=False):
     ru['type'] = 'U'
     ru['datetime'] = ''
     ru['revision'] = ''
+    ru['current_revision'] = ''
 
     # XXX: If don't have SRC_URI means that don't have upstream sources so
     # returns the current recipe version, so that upstream version check
@@ -1056,6 +1060,7 @@ def get_recipe_upstream_version(rd, stable_upgrade=False):
                 revision = None
             else:
                 bb.fetch.get_srcrev(rd)
+                ru['current_revision'] = ud.revision
                 upversion = None
                 revision = None
                 try:
@@ -1108,10 +1113,11 @@ def _get_recipe_upgrade_status(data, stable_upgrade):
 
     next_ver = uv['version'] if uv['version'] else "N/A"
     revision = uv['revision'] if uv['revision'] else "N/A"
+    cur_revision = uv['current_revision'] if uv['current_revision'] else "N/A"
     maintainer = data.getVar('RECIPE_MAINTAINER')
     no_upgrade_reason = data.getVar('RECIPE_NO_UPDATE_REASON')
 
-    return {'pn':pn, 'status':status, 'cur_ver':cur_ver, 'next_ver':next_ver, 'maintainer':maintainer, 'revision':revision, 'no_upgrade_reason':no_upgrade_reason}
+    return {'pn':pn, 'status':status, 'cur_ver':cur_ver, 'next_ver':next_ver, 'maintainer':maintainer, 'revision':revision, 'cur_revision':cur_revision, 'no_upgrade_reason':no_upgrade_reason}
 
 def get_recipe_upgrade_status(recipes=None, stable_upgrade=False):
     pkgs_list = []
-- 
2.47.3

