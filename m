Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13690.1798630621981267829
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 03:37:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=It+0mRR9;
 spf=pass (domain: gmail.com, ip: 209.85.128.43, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so46704125e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 03:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630620; x=1799235420; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aK1ltHgebGrws4Rq/a8e8kgfaJ051PFGRtBY5Q40hCc=;
        b=It+0mRR9PRDyFAD/qU1Hf5mBCRQrmFvl3AtWvcxXwG5h9rcSwilT2zfTyCbt2b5iz9
         fMfwnFJBlb5IR5dqLscPhNCMHq5KLGhipBQkJ5LZlVTN3c2pZIEfcEngjyMRlQYA9Cs7
         do436rasklS1YpSAQqIDT7hwm1XlYyzAy9yWX4M+qZVyUv6kkIALILwjqL065iBO7Jzv
         NeBtJrIOEUGWpCRBXI34hpPi5xA6cM6ZnK8BsAs3YoZZHXsIJ75+NyZTRKMNj+cB9qxY
         BTWlgPnBxBWsG5mVNcKdm+H1fnuSYz8p+7pFmr/V7m1Iyab7XCSEkZQFqlkw+B+jm0tc
         bzbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630620; x=1799235420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aK1ltHgebGrws4Rq/a8e8kgfaJ051PFGRtBY5Q40hCc=;
        b=CvT+PQzFh/EyOdlzmW6/eymeLS0EFqr1sVMWU/xUNPTWrc49CKAEWixnvikJgLPdyP
         CnMHXqmF+rpFA8ZBA5GbVfdNwAdf8Yi+ZSu/vJyVp9B2m7IW2x5gimcfzjymlFpRSLKv
         FDVHVVFSD3ceHjkK93Psbnp3L6VeVRnCUNausWnyZSnGhcbiOIBmTxTSSbVCyCKkn0UA
         R+4B8EaALVT3YhfQgL6Txc1jdi1jlIR1m52npbYikiU+VAr9gZ5BaRVPKqMTZZ2OYDf9
         Yqjz+R74d1Vwo+WFGBuId1MPvPssA0e/tV1SIIFFok6qWHq91fuXYag+u0qCYE45FS40
         NHrg==
X-Gm-Message-State: AB4q+uGnHuZ1knb0yDQgMFJD5W1hpZaXDF7i1Cae9tc1le9MPfXyhj5g
	2rR+GeWDWsjun8oXXgFeIrhz+52gsQkR8x77DVRkro20F3pCSEyJhZ0gMeZhTQ==
X-Gm-Gg: AZFdTZc9mj4djXrCCBUwnu9iCvJWJw/zI5D1a80j75g6w9E4Dn3X3w9WL3LlXm5hInE
	4NuIeX63rpFfU6AnvahKw6JRWfbxYRcPiVP7lXJR0rt+VD+Mg1cyT5o0ZLCivlP+uaKytrNPMBZ
	lNkaLJHXzYe6B/8qak4DqV8UM+1kG8CrzYWil2Q4ARiDdn27J4iXhwkiyTqFHtIRNecTED7TOkK
	dHZRvMzARjoPZKjCraspCuR2q5O1UVkNLS/b3Mj/o/Y1FHzAHjwROHrwZx64QUNfILohUC7vzjQ
	ZBBxM9dBLxMPOvD7i8WEYQbB4Ed3L1vW4Lz4QPFdEzCvemqYkvJsxUzZ007ndmqaubMAz1FqOo+
	ZfB64VVQ9UmjnwCXN6rK2QZtXzDXHH9gpiwEUMi0MmowfEaicxI6+TxjRdHTgEkykbU1aPx1SW+
	R1nnWqJUHMiEVJ7Z9pVaja509vEB1jTYqGpcXcsBl3s9nRccX+lz/Jidb+KkhFY7LzWBVwC86OM
	YrORFEA3+w+6UTkcx33yudonILnxsCY6j2f6UGkb6tW1zNEikcuxPLbbdyf1YfwySJ/rjDZ9g+D
	WhzI+96bG74364h9mbJKwdqWtf2mXBSvHWtT4QpaqahzXr42vpSWJ3dIIspjHV126t3QJWwhy8f
	nYIRnjewz1kyiV3iEWNMviMx+3fvFms2rVzFQQJwsy5pMm2Q=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr413713765e9.12.1798630620320;
        Wed, 30 Dec 2026 03:37:00 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm50183215f8f.15.2026.12.30.03.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:00 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 2/4] devtool/upgrade: show commits in check-upgrade-status for commit-tracking recipes
Date: Wed, 30 Dec 2026 12:36:53 +0100
Message-ID: <20261230113655.729625-2-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230113655.729625-1-alex.kanavin@gmail.com>
References: <20261230113655.729625-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 11:37:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253847
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Recipes with UPSTREAM_CHECK_COMMITS stay at the same version whatever
commit they are at, so the current and new version columns told nothing
useful ("git" and "new commits"). Show abbreviated commit ids there
instead, using the new 'cur_revision' status field. This makes the
trailing column with the full latest revision redundant, so drop it.

The output is meant to be read by humans and can change as needed.
Programs should use oe.recipeutils.get_recipe_upgrade_status(), or
devtool can gain a switch to write the status out as json.

AI-Generated: Claude Sonnet 5.5
Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 scripts/lib/devtool/upgrade.py | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/scripts/lib/devtool/upgrade.py b/scripts/lib/devtool/upgrade.py
index 73c55e3dfff..d387f3071b5 100644
--- a/scripts/lib/devtool/upgrade.py
+++ b/scripts/lib/devtool/upgrade.py
@@ -943,11 +943,18 @@ def latest_version(args, config, basepath, workspace):
 
 def check_upgrade_status(args, config, basepath, workspace):
     def _print_status(recipe):
-        print("{:25} {:15} {:15} {} {} {}".format(   recipe['pn'],
-                                                               recipe['cur_ver'],
-                                                               recipe['status'] if recipe['status'] != 'UPDATE' else (recipe['next_ver'] if not recipe['next_ver'].endswith("new-commits-available") else "new commits"),
+        cur_ver = recipe['cur_ver']
+        next_ver = recipe['status'] if recipe['status'] != 'UPDATE' else (recipe['next_ver'] if not recipe['next_ver'].endswith("new-commits-available") else "new commits")
+        # Recipes that track commits stay at the same version whatever commit
+        # they are at, so show the commits instead (cur_revision is only set for them).
+        if recipe['cur_revision'] != 'N/A':
+            cur_ver = "commit: " + recipe['cur_revision'][:10]
+            if next_ver == "new commits" and recipe['revision'] != 'N/A':
+                next_ver = "commit: " + recipe['revision'][:10]
+        print("{:25} {:18} {:18} {} {}".format(   recipe['pn'],
+                                                               cur_ver,
+                                                               next_ver,
                                                                recipe['maintainer'],
-                                                               recipe['revision'] if recipe['revision'] != 'N/A' else "",
                                                                "cannot be updated due to: %s" %(recipe['no_upgrade_reason']) if recipe['no_upgrade_reason'] else ""))
     if not args.recipe:
         logger.info("Checking the upstream status for all recipes may take a few minutes")
-- 
2.47.3

