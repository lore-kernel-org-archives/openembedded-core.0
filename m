Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1506.1797377987193246144
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Bl4eML4Z;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492690dd5daso1073312f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377986; x=1797982786; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4FqTRiUR2BA9IJM3cEKri6e6BFD69o4PVxpxdo29InI=;
        b=Bl4eML4ZZJP+VjTGXbNQMFE0VRhmHvEbmz5djP/bjceK9dxC/I6d3Pts3ilu2VRRxY
         wW9XMmGGUNkJaRJvElLoC3xJlurD0JZb7/8KWlO/m3VnGH/AH2fd0NT73pu7w4EdxE4n
         MKizzYSxXW6xCOMi3QqNdfc/zlMNJ0OP/Eyb0xh5GeqsN9n7DIh7YENroFrEEZfmklc5
         ZfokpNxsofzv3FlGwvjTqZiWGWOlPJJc1UCqFoyGhyijqGrwhdoUsrKm9WuXSJwrdgdl
         91hmyIHn7yS1t/KCP/hjniJW2Elhj2zKEmjJkmhGVmjK9vjaJmxKJ7OO8bpIjx3lv9Ra
         C53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377986; x=1797982786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4FqTRiUR2BA9IJM3cEKri6e6BFD69o4PVxpxdo29InI=;
        b=MjCNdoy8Ah4sv7RZMqEg5WsdF3i2bvdC4y0O/PJrrSgu6juCpxpV8Uwoaw7kxcmxMB
         Lz1fcx5zopeSiSKYwqDvuUZYmDsayO8UylCIFrLpllddg5yC/aDE5oLqGZ7eDJShR6Cu
         XvXAyAwCykUuhURL4OD4hmcnhDzIG7sQBE9c3Izwh1da1vEWN31GUC69VrigzTcxM0CX
         abeYyZ9ptqsa0q++79qb/Dm47lF1AIE9F0J8Xnuk1IaTsFkNuKH0IKEoyY/YApVTkTVf
         wPFFIf1kY6PigIREr0TeJrsHiAghS3vu1nGzSFdxZT4XRmvoB2t0NEpLti+vn2z1e1cg
         6PxA==
X-Gm-Message-State: AB4q+uEgPMg7/bJrVH/3Rl6/cCdmV7XqKd0R5bLjdWL9Wz00mz1trmfg
	LRZ3pUQEMn8gF5DDtI7fKSorCpv43RBISk2+rChS3Kwx1/IyNBgQRKsThrfw5hD40Ndda0NrCbn
	1Sdy5d+s=
X-Gm-Gg: AZFdTZdiPAtm3NKrX3QRkuIF/5aCexVJcZMDkuXwyZiaSuctae3oiv1wJUOnKz+kZpa
	hvtuQJuVRu8ZSDUhK+wcPf0ra5pIInheYChPWwyHjdhXGj45S+yHbXyNTTEQnEguc6sDHtj2zoz
	RXkwHtqKq89TlB3LCdP3Wa7RP+x9BDZjw3nGpUoJ6OKpF3NJmJ4d+wm82dCBHPuVDXJR6fE/4tY
	DQ3/9o71RqiCGaT9yMiCZWf8b7pRR1Zz4xVf5U41/4vO0uBaAVKSXoBTU6A7WdeE1ZmPF2Ip/cW
	l1/5rm3r2cvn9T5gSyovHPHBpFNtqodUrYiVZ+s8+vTgQ4UnMPH5qnrCZb10cVgJ9f+Ic4J64l8
	r/UaLYgaA2LQKaYvyR0e2erWIMARRSww0OqjuG0liM7YoYM/KK8OIHZCi6TLyi5S+DqsEPkkJoT
	Y5r9vWtTAFlRru4gPMjn81KtvkdnymVwqlWL030EYdgargHNdZfIbfT/zcYyKDaBwgd2fs25cVy
	hyaSWEtfy25n5eP4hOdJWiffjQB7+fpfQocQFBZm8t87E2O4A5EXZ6LSTU6UP89k2a34iJH1K70
	A0No6rKYUqT5tQvk477h2K1uL7KUtyIaQH5CHY0Sm0lqKPO/hfCtJqG84lfs/aC5iibk3kFhZ0+
	VPUNd268ZOr4pX6VZ2o8x2xw2Ihm7/2xwKIA/mcj2Sew/C2RAew==
X-Received: by 2002:a05:6000:178b:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4ea7f856b33mr667789f8f.57.1797377985579;
        Tue, 15 Dec 2026 15:39:45 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.44
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:45 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 19/78] python3-pytest: Fix CVE-2025-71176
Date: Wed, 16 Dec 2026 00:38:14 +0100
Message-ID: <5c95064a8371a5b438715cbf2ce31daab04dac6b.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252976
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix referenced in [2], using the commit
shown in [1].

[1] https://github.com/pytest-dev/pytest/commit/ddee02a578da30dd43aedc39c1c1f1aaadfcee95
[2] https://github.com/advisories/GHSA-6w46-j5rx-g56g

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../python3-pytest/CVE-2025-71176.patch       | 127 ++++++++++++++++++
 .../python/python3-pytest_9.0.2.bb            |   2 +
 2 files changed, 129 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-pytest/CVE-2025-71176.patch

diff --git a/meta/recipes-devtools/python/python3-pytest/CVE-2025-71176.patch b/meta/recipes-devtools/python/python3-pytest/CVE-2025-71176.patch
new file mode 100644
index 00000000000..9caf85a9eee
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-pytest/CVE-2025-71176.patch
@@ -0,0 +1,127 @@
+From 263b38a2172b4171be69ded95e5d46958ecf8766 Mon Sep 17 00:00:00 2001
+From: Ran Benita <ran@unusedvar.com>
+Date: Tue, 7 Apr 2026 17:43:09 +0300
+Subject: [PATCH] Merge pull request #14343 from bluetech/cve-2025-71176-simple
+
+tmpdir: fix insecure temporary directory vulnerability (CVE-2025-71176)
+(cherry picked from commit 95d8423bd24992deea5b9df32555fa1741679e2c)
+
+CVE: CVE-2025-71176
+Upstream-Status: Backport [https://github.com/pytest-dev/pytest/commit/ddee02a578da30dd43aedc39c1c1f1aaadfcee95]
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ changelog/14343.bugfix.rst |  1 +
+ src/_pytest/tmpdir.py      | 26 ++++++++++++++++++++++++--
+ testing/test_tmpdir.py     | 31 +++++++++++++++++++++++++++++++
+ 3 files changed, 56 insertions(+), 2 deletions(-)
+ create mode 100644 changelog/14343.bugfix.rst
+
+diff --git a/changelog/14343.bugfix.rst b/changelog/14343.bugfix.rst
+new file mode 100644
+index 000000000..a52028d9f
+--- /dev/null
++++ b/changelog/14343.bugfix.rst
+@@ -0,0 +1 @@
++Fixed use of insecure temporary directory (CVE-2025-71176).
+diff --git a/src/_pytest/tmpdir.py b/src/_pytest/tmpdir.py
+index 855ad273e..66ca9f190 100644
+--- a/src/_pytest/tmpdir.py
++++ b/src/_pytest/tmpdir.py
+@@ -9,6 +9,7 @@ import os
+ from pathlib import Path
+ import re
+ from shutil import rmtree
++import stat
+ import tempfile
+ from typing import Any
+ from typing import final
+@@ -170,16 +171,37 @@ class TempPathFactory:
+             # Also, to keep things private, fixup any world-readable temp
+             # rootdir's permissions. Historically 0o755 was used, so we can't
+             # just error out on this, at least for a while.
++            # Don't follow symlinks, otherwise we're open to symlink-swapping
++            # TOCTOU vulnerability.
++            # This check makes us vulnerable to a DoS - a user can `mkdir
++            # /tmp/pytest-of-otheruser` and then `otheruser` will fail this
++            # check. For now we don't consider it a real problem. otheruser can
++            # change their TMPDIR or --basetemp, and maybe give the prankster a
++            # good scolding.
+             uid = get_user_id()
+             if uid is not None:
+-                rootdir_stat = rootdir.stat()
++                stat_follow_symlinks = (
++                    False if os.stat in os.supports_follow_symlinks else True
++                )
++                rootdir_stat = rootdir.stat(follow_symlinks=stat_follow_symlinks)
++                if stat.S_ISLNK(rootdir_stat.st_mode):
++                    raise OSError(
++                        f"The temporary directory {rootdir} is a symbolic link. "
++                        "Fix this and try again."
++                    )
+                 if rootdir_stat.st_uid != uid:
+                     raise OSError(
+                         f"The temporary directory {rootdir} is not owned by the current user. "
+                         "Fix this and try again."
+                     )
+                 if (rootdir_stat.st_mode & 0o077) != 0:
+-                    os.chmod(rootdir, rootdir_stat.st_mode & ~0o077)
++                    chmod_follow_symlinks = (
++                        False if os.chmod in os.supports_follow_symlinks else True
++                    )
++                    rootdir.chmod(
++                        rootdir_stat.st_mode & ~0o077,
++                        follow_symlinks=chmod_follow_symlinks,
++                    )
+             keep = self._retention_count
+             if self._retention_policy == "none":
+                 keep = 0
+diff --git a/testing/test_tmpdir.py b/testing/test_tmpdir.py
+index 363172110..789e80051 100644
+--- a/testing/test_tmpdir.py
++++ b/testing/test_tmpdir.py
+@@ -5,6 +5,7 @@ from collections.abc import Callable
+ import dataclasses
+ import os
+ from pathlib import Path
++import shutil
+ import stat
+ import sys
+ from typing import cast
+@@ -619,3 +620,33 @@ def test_tmp_path_factory_fixes_up_world_readable_permissions(
+ 
+     # After - fixed.
+     assert (basetemp.parent.stat().st_mode & 0o077) == 0
++
++
++@pytest.mark.skipif(
++    not hasattr(os, "getuid") or os.stat not in os.supports_follow_symlinks,
++    reason="checks unix permissions and symlinks",
++)
++def test_tmp_path_factory_doesnt_follow_symlinks(
++    tmp_path: Path, monkeypatch: MonkeyPatch
++) -> None:
++    """Verify that if a /tmp/pytest-of-foo directory is a symbolic link,
++    it is rejected (#13669, CVE-2025-71176)."""
++    attacker_controlled = tmp_path / "attacker_controlled"
++    attacker_controlled.mkdir()
++
++    # Use the test's tmp_path as the system temproot (/tmp).
++    monkeypatch.setenv("PYTEST_DEBUG_TEMPROOT", str(tmp_path))
++
++    # First just get the pytest-of-user path.
++    tmp_factory = TempPathFactory(None, 3, "all", lambda *args: None, _ispytest=True)
++    pytest_of_user = tmp_factory.getbasetemp().parent
++    # Just for safety in the test, before we nuke it.
++    assert "pytest-of-" in str(pytest_of_user)
++    shutil.rmtree(pytest_of_user)
++
++    pytest_of_user.symlink_to(attacker_controlled)
++
++    # This now tries to use the directory when it's a symlink.
++    tmp_factory = TempPathFactory(None, 3, "all", lambda *args: None, _ispytest=True)
++    with pytest.raises(OSError, match=r"temporary directory .* is a symbolic link"):
++        tmp_factory.getbasetemp()
+-- 
+2.35.6
+
diff --git a/meta/recipes-devtools/python/python3-pytest_9.0.2.bb b/meta/recipes-devtools/python/python3-pytest_9.0.2.bb
index 007db2e7322..031a63f3d4d 100644
--- a/meta/recipes-devtools/python/python3-pytest_9.0.2.bb
+++ b/meta/recipes-devtools/python/python3-pytest_9.0.2.bb
@@ -5,6 +5,8 @@ DESCRIPTION = "The pytest framework makes it easy to write small tests, yet scal
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=bd27e41b6550fe0fc45356d1d81ee37c"
 
+SRC_URI += "file://CVE-2025-71176.patch"
+
 SRC_URI[sha256sum] = "75186651a92bd89611d1d9fc20f0b4345fd827c41ccd5c299a868a05d70edf11"
 
 DEPENDS += "python3-setuptools-scm-native"
