Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8127.1797590316058992201
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 02:38:36 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=GkQQPaOc;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D8EA74E41A1E;
	Fri, 18 Dec 2026 10:38:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A18596054E;
	Fri, 18 Dec 2026 10:38:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 24CF7103C10BC;
	Fri, 18 Dec 2026 11:38:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797590313; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=9k2y9/Jj8ksZqF0zdXAtyVpZgnYEcox+eJHwvYm53gk=;
	b=GkQQPaOczKIDxVn+QIGREX/huT4kP0c+NkzS+gOLTUVD4DsNwVgX5xm3ARJg+Nly6BadH1
	sqkT7o5ADoENkvqYZz0CcN5xIG01fPv9LSp6f+4biRBIe6HHel6RkCzisYLFt8qlprU78m
	gg7gJe8MTJzUIU8gtaQzpGftCg4sO85u4o/vdlAfSZPKiEbDJ5gsQ9nCyxVu/W4vnVDH2z
	X4ni+Dyv0XBea4qdmm5UGm7g7fpZ43BOlOfcFMfPDvIiXDkaWtJNoCbfXJr6N5DUYtLRWN
	OGpjl5YGfaNYI4lpggpgmVKVeQnVfZkrp4cXxqqYlYqwUQMF1N9LsY9/DI73DQ==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [scarthgap][PATCH] sudo: fix CVE-2026-150135
Date: Fri, 18 Dec 2026 11:38:18 +0100
Message-ID: <20261218103818.3602999-1-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 10:38:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253280

A patch [1] to fix this vulnerability, marked as High [2], is available i=
n
'main' branch of sudo.

See 'Notes' section in Debian's Security Tracker [3].

Backport the fix to sudo v1.9.17p2.

[1] https://github.com/sudo-project/sudo/commit/7d1eeddb41c0fea2ecd9500f3=
5965fa09e8defa3
[2] https://nvd.nist.gov/vuln/detail/cve-2026-150135
[3] https://security-tracker.debian.org/tracker/CVE-2026-150135

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
---
 .../sudo/files/CVE-2026-150135.patch          | 54 +++++++++++++++++++
 meta/recipes-extended/sudo/sudo_1.9.17p2.bb   |  1 +
 2 files changed, 55 insertions(+)
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-150135.patc=
h

diff --git a/meta/recipes-extended/sudo/files/CVE-2026-150135.patch b/met=
a/recipes-extended/sudo/files/CVE-2026-150135.patch
new file mode 100644
index 0000000000..ae2609de98
--- /dev/null
+++ b/meta/recipes-extended/sudo/files/CVE-2026-150135.patch
@@ -0,0 +1,54 @@
+From d49af5653b37cbfe5be391c2974b1abe30d138e4 Mon Sep 17 00:00:00 2001
+From: "Todd C. Miller" <Todd.Miller@sudo.ws>
+Date: Fri, 4 Dec 2026 20:47:35 -0700
+Subject: [PATCH] sudo_logsrvd: Don't set closure->evlog in store_alert_l=
ocal()
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+The evlog created by store_alert_local() only contains the info for
+the alert message whereas the evlog stored in the closure is expected
+to describe the command that is being run.
+
+This resulted in the AlertMessage's evlog being used by any
+AcceptMessage that is received after the AlertMessage instead of
+creating a new one with the details of the command being run.  This
+causes two problem:
+1. No I/O log file is created by the AcceptMessage since evlog is
+   already set in the closure.  I/O logging is not performed.
+2. If there is a second AcceptMessage, sudo_logsrvd will try to
+   strdup a NULL pointer (the I/O log file path) and crash.
+
+Reported-by: Ermenson Junior
+
+CVE: CVE-2026-150135
+Upstream-Status: Backport [https://github.com/sudo-project/sudo/commit/7=
d1eeddb41c0fea2ecd9500f35965fa09e8defa3]
+
+Signed-off-by: Jo=C3=A3o Marcos Costa <joaomarcos.costa@bootlin.com>
+---
+ logsrvd/logsrvd_local.c | 5 +----
+ 1 file changed, 1 insertion(+), 4 deletions(-)
+
+diff --git a/logsrvd/logsrvd_local.c b/logsrvd/logsrvd_local.c
+index 15bca5bed..f50115e3d 100644
+--- a/logsrvd/logsrvd_local.c
++++ b/logsrvd/logsrvd_local.c
+@@ -544,8 +544,6 @@ store_alert_local(AlertMessage *msg, uint8_t *buf, s=
ize_t len,
+ 	    closure->errstr =3D _("error parsing AlertMessage");
+ 	    goto done;
+ 	}
+-	if (closure->evlog =3D=3D NULL)
+-	    closure->evlog =3D evlog;
+     }
+     alert_time.tv_sec =3D (time_t)msg->alert_time->tv_sec;
+     alert_time.tv_nsec =3D (long)msg->alert_time->tv_nsec;
+@@ -558,8 +556,7 @@ store_alert_local(AlertMessage *msg, uint8_t *buf, s=
ize_t len,
+     ret =3D true;
+=20
+ done:
+-    if (closure->evlog !=3D evlog)
+-	eventlog_free(evlog);
++    eventlog_free(evlog);
+=20
+     debug_return_bool(ret);
+ }
diff --git a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb b/meta/recipes-e=
xtended/sudo/sudo_1.9.17p2.bb
index 69bd654d08..a3724127ea 100644
--- a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
+++ b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
@@ -4,6 +4,7 @@ SRC_URI =3D "https://www.sudo.ws/dist/sudo-${PV}.tar.gz \
            ${@bb.utils.contains('DISTRO_FEATURES', 'pam', '${PAM_SRC_URI=
}', '', d)} \
            file://0001-sudo.conf.in-fix-conflict-with-multilib.patch \
            file://CVE-2026-35535.patch \
+           file://CVE-2026-150135.patch \
            "
=20
 PAM_SRC_URI =3D "file://sudo.pam"
--=20
2.55.0

