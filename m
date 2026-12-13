Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.61912.1797195659772098842
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 13:01:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=A4NezITJ;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.225, mailfrom: fm-1329275-20261213210056de7a2fc5a7000207c7-bhyncm@rts-flowmailer.siemens.com)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261213210056de7a2fc5a7000207c7
        for <openembedded-core@lists.openembedded.org>;
        Sun, 13 Dec 2026 22:00:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=AZ973GA88EDJdxdIJt+64PqlSCZxNLckONLCn2jSDIU=;
 b=A4NezITJQ3UpVQkk1SPQmnUAeD1W/ctXXbGQ9oTttI2gNvL0QXhhN20+G7uXNsSMg065dP
 lJ+zsn/sN2IkhfEATVboM8Mwu0C6cfkklUpY5MwukQTi1edbF+Z7GMw4th8IUXt4OjizbLLl
 NndZWh29GAt6FZhDNQLZF7Qq215vtuJXcPe7zW/z6+Mj+88mOjIYXXT9Yq4vs1HkaTX6W7AS
 lEcLjD+w4/POHkZLStXOJetmQQpZckn0NhqvQYAJDsNv0GxiffnllaDJN3Y0DhMCEZJHS0zP
 xCR0saCJt+IqKtbvVyw62tA0dSSDF7KmHg4sEeiW7jwX69FRfht081JQ==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 2/2] devtool: deploy: use umask 022 when deploying into a local rootfs
Date: Sun, 13 Dec 2026 22:00:09 +0100
Message-ID: <20261213210024.1098587-3-adrian.freihofer@siemens.com>
In-Reply-To: <20261213210024.1098587-1-adrian.freihofer@siemens.com>
References: <20261213210024.1098587-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 21:01:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252724
Content-Type: text/plain; charset="utf-8"

A deploy into a local rootfs directory runs the deploy script on the
host, so the files and directories it creates itself, such as the
.devtool manifest, got the umask of the user's shell. With a
restrictive umask such as 077 they ended up with different permissions
than an ssh deploy, which runs the same script on the target. Files
extracted by tar are not affected, as tar runs as root under pseudo
and restores their modes from the archive.

Use umask 022, matching what a typical target uses.

Fixes devtool.DevtoolDeployTargetTests.test_devtool_deploy_target_path
when oe-selftest runs with umask 077.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 scripts/lib/devtool/deploy.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/scripts/lib/devtool/deploy.py b/scripts/lib/devtool/deploy.py
index e3890a0113..afa8195625 100644
--- a/scripts/lib/devtool/deploy.py
+++ b/scripts/lib/devtool/deploy.py
@@ -441,7 +441,8 @@ def _deploy_local(args, destdir, filelist, ftotalsize, tar_relpaths, allowed_fil
             ret = 2
         else:
             shell_env = build_fakeroot_env_no_d(fakerootenv, path)
-            ret = subprocess.call('%s | %s' % (tar_send_cmd, tar_receive_cmd), env=shell_env,
+            # Match a typical target's umask rather than the host user's for files the script creates
+            ret = subprocess.call('umask 022; %s | %s' % (tar_send_cmd, tar_receive_cmd), env=shell_env,
                                 cwd=recipe_outdir, shell=True)
             if ret == 0 and os.path.exists(tar_send_status_path):
                 with open(tar_send_status_path) as f:
-- 
2.56.1

