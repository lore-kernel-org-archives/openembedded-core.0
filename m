Received: from naesa03.arrow.com (naesa03.arrow.com [216.150.161.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98727.1797337654020156255
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:27:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@einfochips.com header.s=NAESA-Selector1 header.b=k3yp3UwA;
 spf=pass (domain: einfochips.com, ip: 216.150.161.23, mailfrom: parth.kansara@einfochips.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=8751; q=dns/txt;
  s=NAESA-Selector1; t=1797337654; x=1828873654;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=QrXeIdWiZmyyIwdtwDt9YsOMTvfDSsWTzJ+S2islCPk=;
  b=k3yp3UwAqU9pBeT1mWAK5fUfO6mIhSpNYuON+VrON72jpR42bSHMLNBT
   qo4qMLBJx1BQ50WJi4kTeFuAUR8yzW9VKdZ3JvtuGn8YJM0U98mOS5xtv
   rRYZ0XiwfeV6vYoWlWPNXtGMu24ZSKp9/wSaZTJphYd2DInC6Xi1k953d
   uTrEwjhJlrtJyNV1+zfEtJ+AgJ0pIcrNDBK+luyqym2MNaLvp0QmgjKOr
   i7Qvhq7S2fWmdseoacNCX4gHlJUgDsqSsPQsooAyo3w2x9CUXUbldiYZc
   XZeupQ/LzhLIduhjWJoI3UTx2zKQnyi+UhU32qTMxbXQWtDHzjaxG27ms
   Q==;
X-CSE-ConnectionGUID: GHfI7XP+RcSH/b85E1eGFA==
X-CSE-MsgGUID: pbJ2IBDyQ4m5+ULRfJ8QFQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="130481263"
Received: from unknown (HELO AHMCPU2478.ap.corp.arrow.com) ([10.126.18.101])
  by naesa03out.arrow.com with ESMTP; 15 Dec 2026 05:27:32 -0700
From: Parth Kansara <parth.kansara@einfochips.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] screen: Fix for CVE-2026-71409 CVE-2026-71410 CVE-2026-71411
Date: Tue, 15 Dec 2026 17:57:26 +0530
Message-ID: <20261215122731.3016487-1-parth.kansara@einfochips.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:27:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252881
Content-Type: text/plain; charset="utf-8"

Pick the patch from [1], [2], and [3] , also referenced in the NVD report [4], [5] and [6].

[1] https://cgit.git.savannah.gnu.org/cgit/screen.git/commit/?h=screen-v5&id=15a1481ad85309835c466a49f99a55537a78d596
[2] https://cgit.git.savannah.gnu.org/cgit/screen.git/commit/?h=screen-v5&id=21aef43ea720b5c810b913830e3add075e517dbb
[3] https://cgit.git.savannah.gnu.org/cgit/screen.git/commit/?h=screen-v5&id=3dea5ff20c58ad497062d094b6a9b80a7535a7db
[4] https://nvd.nist.gov/vuln/detail/cve-2026-71409
[5] https://nvd.nist.gov/vuln/detail/cve-2026-71410
[6] https://nvd.nist.gov/vuln/detail/cve-2026-71411

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
 .../screen/screen/CVE-2026-71409.patch        | 44 +++++++++++++
 ...-71409_CVE-2026-71410_CVE-2026-71411.patch | 65 +++++++++++++++++++
 .../CVE-2026-71410_CVE-2026-71411.patch       | 51 +++++++++++++++
 meta/recipes-extended/screen/screen_5.0.1.bb  |  3 +
 4 files changed, 163 insertions(+)
 create mode 100644 meta/recipes-extended/screen/screen/CVE-2026-71409.patch
 create mode 100644 meta/recipes-extended/screen/screen/CVE-2026-71409_CVE-2026-71410_CVE-2026-71411.patch
 create mode 100644 meta/recipes-extended/screen/screen/CVE-2026-71410_CVE-2026-71411.patch

diff --git a/meta/recipes-extended/screen/screen/CVE-2026-71409.patch b/meta/recipes-extended/screen/screen/CVE-2026-71409.patch
new file mode 100644
index 0000000000..3a71724bc1
--- /dev/null
+++ b/meta/recipes-extended/screen/screen/CVE-2026-71409.patch
@@ -0,0 +1,44 @@
+From 04ad6e62f7ae136b983d06237bc7af613b82fd31 Mon Sep 17 00:00:00 2001
+From: Alexander Naumov <alexander_naumov@opensuse.org>
+Date: Mon, 21 Sep 2026 22:27:13 +0200
+Subject: [PATCH] add SocketPath size check
+
+(cherry picked from commit 15a1481ad85309835c466a49f99a55537a78d596)
+
+CVE: CVE-2026-71409 CVE-2026-71410 CVE-2026-71411
+Upstream-Status: Backport [https://code.videolan.org/videolan/vlc/-/commit/15a1481ad85309835c466a49f99a55537a78d596]
+
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ socket.c | 9 +++++++--
+ 1 file changed, 7 insertions(+), 2 deletions(-)
+
+diff --git a/socket.c b/socket.c
+index 94508a7..c3cfe07 100644
+--- a/socket.c
++++ b/socket.c
+@@ -444,14 +444,19 @@ void SendCreateMsg(char *sty, struct NewWindow *nwin)
+ 	int s;
+ 	Message m;
+ 	char *p;
+-	size_t len, n;
++	size_t len, n, used;
+ 	char **av;
+ 
+ 	if (strlen(sty) > FILENAME_MAX)
+ 		sty[FILENAME_MAX] = 0;
+ 	if (strlen(sty) > 2 * MAXSTR - 1)
+ 		sty[2 * MAXSTR - 1] = 0;
+-	sprintf(SocketPath + strlen(SocketPath), "/%s", sty);
++
++	used = strlen(SocketPath);
++	if (used + 1 + strlen(sty) >= sizeof(SocketPath))
++	    Panic(0, "Socket path too long.");
++	snprintf(SocketPath + used, sizeof(SocketPath) - used, "/%s", sty);
++
+ 	if ((s = MakeClientSocket(1)) == -1)
+ 		exit(1);
+ 	memset((char *)&m, 0, sizeof(Message));
+-- 
+2.43.0
+
diff --git a/meta/recipes-extended/screen/screen/CVE-2026-71409_CVE-2026-71410_CVE-2026-71411.patch b/meta/recipes-extended/screen/screen/CVE-2026-71409_CVE-2026-71410_CVE-2026-71411.patch
new file mode 100644
index 0000000000..9388a5951a
--- /dev/null
+++ b/meta/recipes-extended/screen/screen/CVE-2026-71409_CVE-2026-71410_CVE-2026-71411.patch
@@ -0,0 +1,65 @@
+From 800bccfb805adb4caa93b61a1a8c6bd0c880d0f4 Mon Sep 17 00:00:00 2001
+From: Alexander Naumov <alexander_naumov@opensuse.org>
+Date: Sun, 28 Jun 2026 13:53:36 +0200
+Subject: [PATCH] =?UTF-8?q?fix=20buffer=20overflow=20=E2=80=94=20SendCmdMe?=
+ =?UTF-8?q?ssage()?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+When a user invokes screen with the -Q flag (query mode)
+and the STY environment variable is set,
+the function appends "/{sty}" to the global SocketPath
+buffer using a plain sprintf() without first verifying
+that the resulting string fits within the buffer's bounds.
+
+Thanks for reporting to Michał Majchrowicz <mmajchrowicz@afine.com>
+
+Signed-off-by: Alexander Naumov <alexander_naumov@opensuse.org>
+(cherry picked from commit 21aef43ea720b5c810b913830e3add075e517dbb)
+
+CVE: CVE-2026-71409
+Upstream-Status: Backport [https://code.videolan.org/videolan/vlc/-/commit/21aef43ea720b5c810b913830e3add075e517dbb]
+
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ attacher.c | 7 ++++++-
+ socket.c   | 4 +++-
+ 2 files changed, 9 insertions(+), 2 deletions(-)
+
+diff --git a/attacher.c b/attacher.c
+index f2b60f0..5372fb7 100644
+--- a/attacher.c
++++ b/attacher.c
+@@ -431,7 +431,12 @@ void SendCmdMessage(char *sty, char *match, char **av, int query)
+ 			sty[FILENAME_MAX] = 0;
+ 		if (strlen(sty) > 2 * MAXSTR - 1)
+ 			sty[2 * MAXSTR - 1] = 0;
+-		sprintf(SocketPath + strlen(SocketPath), "/%s", sty);
++
++        size_t used = strlen(SocketPath);
++        if (used + 1 + strlen(sty) >= sizeof(SocketPath))
++            Panic(0, "Socket path too long.");
++        snprintf(SocketPath + used, sizeof(SocketPath) - used, "/%s", sty);
++
+ 		if ((s = MakeClientSocket(1)) == -1)
+ 			exit(1);
+ 	}
+diff --git a/socket.c b/socket.c
+index c3cfe07..5f298e9 100644
+--- a/socket.c
++++ b/socket.c
+@@ -193,7 +193,9 @@ int FindSocket(int *fdp, int *nfoundp, int *notherp, char *match)
+ 			} else
+ 				cmatch = (*(n + matchlen) == 0);
+ 		}
+-		sprintf(SocketPath + sdirlen, "/%s", name);
++        if (sdirlen + 1 + strlen(name) >= sizeof(SocketPath))
++            continue;   /* skip entry — path would be too long */
++        snprintf(SocketPath + sdirlen, sizeof(SocketPath) - sdirlen, "/%s", name);
+ 
+ 		errno = 0;
+ 		if (stat(SocketPath, &st)) {
+-- 
+2.43.0
+
diff --git a/meta/recipes-extended/screen/screen/CVE-2026-71410_CVE-2026-71411.patch b/meta/recipes-extended/screen/screen/CVE-2026-71410_CVE-2026-71411.patch
new file mode 100644
index 0000000000..bf3d382d8e
--- /dev/null
+++ b/meta/recipes-extended/screen/screen/CVE-2026-71410_CVE-2026-71411.patch
@@ -0,0 +1,51 @@
+From 9d4513c567bd51d58652c07c2c1b6de3ae3467ad Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Micha=C5=82=20Majchrowicz?= <mmajchrowicz@afine.com>
+Date: Sun, 28 Jun 2026 14:22:50 +0200
+Subject: [PATCH] TOCTOU + chown-follows-symlink in socket directory creation
+
+Replace the access()+mkdir()+chown() sequence in screen.c
+with a pattern that eliminates the TOCTOU race and uses
+lchown() to prevent symlink following.
+
+Changes:
+  - Remove access(SocketPath, F_OK): mkdir() itself is the atomic
+    test-and-create; no separate existence check is needed.
+  - Replace chown() with lchown(): lchown() does not follow symlinks,
+    so a symlink placed at SocketPath between access() and chown() can
+    no longer redirect ownership to an arbitrary target.
+  - Only call lchown() when mkdir() succeeds (returns 0): this guarantees
+    we are chowning a directory we just created, not one that already
+    existed or a symlink that was raced in.
+  - Retain Panic() on errno != EEXIST to preserve existing error handling.
+(cherry picked from commit 3dea5ff20c58ad497062d094b6a9b80a7535a7db)
+
+CVE: CVE-2026-71410 CVE-2026-71411
+Upstream-Status: Backport [https://code.videolan.org/videolan/vlc/-/commit/3dea5ff20c58ad497062d094b6a9b80a7535a7db]
+
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ screen.c | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/screen.c b/screen.c
+index bc6cc3e..a79463c 100644
+--- a/screen.c
++++ b/screen.c
+@@ -852,10 +852,10 @@ int main(int argc, char **argv)
+ 					Panic(0, "Directory '%s' must have mode %03o.", SocketDir, n);
+ 			}
+ 			sprintf(SocketPath, "%s/S-%s", SocketDir, LoginName);
+-			if (access(SocketPath, F_OK)) {
+-				if (mkdir(SocketPath, 0700) == -1 && errno != EEXIST)
+-					Panic(errno, "Cannot make directory '%s'", SocketPath);
+-				(void)chown(SocketPath, real_uid, real_gid);
++			if (mkdir(SocketPath, 0700) == 0) {
++				(void)lchown(SocketPath, real_uid, real_gid);
++			} else if (errno != EEXIST) {
++				Panic(errno, "Cannot make directory '%s'", SocketPath);
+ 			}
+ 		}
+ #endif
+-- 
+2.43.0
+
diff --git a/meta/recipes-extended/screen/screen_5.0.1.bb b/meta/recipes-extended/screen/screen_5.0.1.bb
index 0155ece374..2d4e72e39c 100644
--- a/meta/recipes-extended/screen/screen_5.0.1.bb
+++ b/meta/recipes-extended/screen/screen_5.0.1.bb
@@ -18,6 +18,9 @@ RDEPENDS:${PN} = "base-files"
 
 SRC_URI = "${GNU_MIRROR}/screen/screen-${PV}.tar.gz \
            ${@bb.utils.contains('DISTRO_FEATURES', 'pam', 'file://screen.pam', '', d)} \
+           file://CVE-2026-71409_CVE-2026-71410_CVE-2026-71411.patch \
+           file://CVE-2026-71409.patch \
+           file://CVE-2026-71410_CVE-2026-71411.patch \
            "
 
 SRC_URI[sha256sum] = "2dae36f4db379ffcd14b691596ba6ec18ac3a9e22bc47ac239789ab58409869d"
-- 
2.43.0

