Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6692.1796809775571045964
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:49:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Nu7IYPw8;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EA2EE4E41925
	for <openembedded-core@lists.openembedded.org>; Wed,  9 Dec 2026 09:49:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AB391601DE
	for <openembedded-core@lists.openembedded.org>; Wed,  9 Dec 2026 09:49:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 743DB11ED08DF;
	Wed, 09 Dec 2026 10:49:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796809772; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=olU+u1wrTdb8/U557T9a3cvIUu32Eme9gNMWkxKARco=;
	b=Nu7IYPw8IPF5zLSSkTNZgVd8QFyN05wCYjK4vn1barTkXhf93ewVNe2LzoUiSfqJ4alSoV
	a+m1LAZCKWShVsxCN+4qQ9cRSd4x1y4401Y2j29qa3i8F2sBzOvNdg2l1dzILsFENq0NYy
	oyJp5k4AdSsVQPhTFhmAxHibGR6H56IsVc6hSn9vJ8sHc+uSjKQCxloEPXvUfewZA6Q083
	KN/69gXXcnnj/FJEKz6430sx/NwBU2AEkQx5gJMhXJv6kNM3dahqYtTabVtbxLTgq3qUna
	MHynxGXbN1DZ4KCQnuMNXpLop1uaQuu22nM1xVAYhjiS/xyXYhQwbQetkPpw6g==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Wed, 09 Dec 2026 10:49:29 +0100
Subject: [PATCH] oeqa: gitarchive: Ignore invalid ls-remote lines
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mathieu-bug-16536-v1-1-f392d973f5ca@bootlin.com>
X-B4-Tracking: v=1; b=H4sIACgkGWsC/x2MuwqAMAwAf0UyGzCVVuqviEPVVDP4oLUiiP9uc
 bsb7h6IHIQjtMUDgS+Jsm9ZqCxgXNw2M8qUHVSlDKnK4urORTjhkGYko2uDemq8z0jaWsjdEdj
 L/T+7/n0/ieMmOmMAAAA=
X-Change-ID: 20261209-mathieu-bug-16536-5d7ff1651599
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796809772; l=3610;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=ElpDm828/3lvsx1YFTzsG+9aRiymSCrtKN4SN8i9G9E=;
 b=skJGacd8HhvV+kBTE0DWaO5VkmzqfDh6hZFgHz5aPEz/3pgzKUwTqkgUbQJSoliJItyHyAyBu
 1I9l612LUypA1MuYyRaimf7N0TSm2KdXsv5Im7jOXFax3ICuWcrS58O
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:49:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252360

Print a warning and skip the line, when parts of `git ls-remote --refs
--tags` is not parsed correctly.

[YOCTO #16536]

---
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 meta/lib/oeqa/selftest/cases/gitarchivetests.py | 14 ++++++++++++++
 meta/lib/oeqa/utils/gitarchive.py               | 17 +++++++++++++----
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/gitarchivetests.py b/meta/lib/oeqa/selftest/cases/gitarchivetests.py
index 454f4bd46837..d89e7190fb7c 100644
--- a/meta/lib/oeqa/selftest/cases/gitarchivetests.py
+++ b/meta/lib/oeqa/selftest/cases/gitarchivetests.py
@@ -134,3 +134,17 @@ class GitArchiveTests(OESelftestTestCase):
         with self.assertRaises(GitError):
             tags = ga.get_tags(git_obj, self.log, pattern="yocto-*", url=url)
         delete_fake_repository(path)
+
+    def test_parse_ls_remote_tags_skips_unparsable_lines(self):
+        """Lines which are not <sha> <tag ref> must be skipped with a warning,
+        not crash.
+        """
+        output = "\n".join([
+            "0123456789abcdef0123456789abcdef01234567\trefs/tags/tag1",
+            "warning: something unexpected",
+            "0123456789abcdef0123456789abcdef01234568\trefs/heads/master",
+            "0123456789abcdef0123456789abcdef01234569\trefs/tags/tag2",
+        ])
+
+        tags = ga.parse_ls_remote_tags(output, self.log)
+        self.assertEqual(tags, ["tag1", "tag2"])
diff --git a/meta/lib/oeqa/utils/gitarchive.py b/meta/lib/oeqa/utils/gitarchive.py
index 6ec17d36958c..1200261104a9 100644
--- a/meta/lib/oeqa/utils/gitarchive.py
+++ b/meta/lib/oeqa/utils/gitarchive.py
@@ -100,6 +100,17 @@ def git_commit_data(repo, data_dir, branch, message, exclude, notes, log):
         if os.path.exists(tmp_index):
             os.unlink(tmp_index)
 
+def parse_ls_remote_tags(tags_refs, log):
+    """Parse <sha> <ref> lines from git ls-remote output into tag names"""
+    tags = []
+    for line in tags_refs.splitlines():
+        fields = line.split()
+        if len(fields) < 2 or not fields[1].startswith('refs/tags/'):
+            log.warning("Ignoring unparsable line from git ls-remote: '%s'", line)
+            continue
+        tags.append("".join(fields[1].split('/', 2)[2:]))
+    return tags
+
 def get_tags(repo, log, pattern=None, url=None):
     """ Fetch remote tags from current repository
 
@@ -115,8 +126,7 @@ def get_tags(repo, log, pattern=None, url=None):
     if pattern:
         cmd.append("refs/tags/"+pattern)
     try:
-        tags_refs = repo.run_cmd(cmd)
-        tags = ["".join(d.split()[1].split('/', 2)[2:]) for d in tags_refs.splitlines()]
+        tags = parse_ls_remote_tags(repo.run_cmd(cmd), log)
     except GitError as e:
         # If it fails, retry with repository url if one is provided
         if url:
@@ -125,8 +135,7 @@ def get_tags(repo, log, pattern=None, url=None):
             cmd.append(url)
             if pattern:
                 cmd.append(pattern)
-            tags_refs = repo.run_cmd(cmd)
-            tags = ["".join(d.split()[1].split('/', 2)[2:]) for d in tags_refs.splitlines()]
+            tags = parse_ls_remote_tags(repo.run_cmd(cmd), log)
         else:
             log.info("Read local tags only, some remote tags may be missed")
             cmd = ["tag"]

---
base-commit: da52530003a2467399bf7e15951692d2cf2c1206
change-id: 20261209-mathieu-bug-16536-5d7ff1651599

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

