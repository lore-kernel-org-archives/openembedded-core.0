Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9232.1796986243182888204
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:50:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=LKoLwG8r;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ADF401682
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 02:50:39 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 04DB63F632
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 02:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796986242; bh=AzJfGSzQLAlscCqVBwHGGJpVUQ+7j4dFgucAjqGdQBw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=LKoLwG8r1bfPKrQFMr7xPUo37QFhVtsOQtEa7nL8ISKNQyIKxJCik9o8+GCtC5ZgT
	 ME5QrlVLUtM4mLNyWD91ug9YaHbZ4BNa1Pq/4ZuuUVShe0C6xL8cESrnuY+axJ7zq1
	 WvPu5lStQ2Mb+/4Hf0W+nsrEt6WtilVQ3cRt391g=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/4] glib-2.0: backport fix for timing issue in tests
Date: Fri, 11 Dec 2026 10:50:25 +0000
Message-ID: <20261211105037.3608665-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211105037.3608665-1-ross.burton@arm.com>
References: <20261211105037.3608665-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:50:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252616

The glib/mainloop.test occasionally fails because there's an off-by-one
in the assertions. Backport a patch from upstream to fix this.

[ YOCTO #16495 ]

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 ...rounding-difference-in-ready-time-ch.patch | 34 +++++++++++++++++++
 meta/recipes-core/glib-2.0/glib.inc           |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 meta/recipes-core/glib-2.0/files/0001-tests-Allow-1us=
-rounding-difference-in-ready-time-ch.patch

diff --git a/meta/recipes-core/glib-2.0/files/0001-tests-Allow-1us-roundi=
ng-difference-in-ready-time-ch.patch b/meta/recipes-core/glib-2.0/files/0=
001-tests-Allow-1us-rounding-difference-in-ready-time-ch.patch
new file mode 100644
index 00000000000..ed7986f62bd
--- /dev/null
+++ b/meta/recipes-core/glib-2.0/files/0001-tests-Allow-1us-rounding-diff=
erence-in-ready-time-ch.patch
@@ -0,0 +1,34 @@
+From 088366a3847204d9c28aa37caf9c22955ef66045 Mon Sep 17 00:00:00 2001
+From: Dimitriy Ryazantcev <dimitriy.ryazantcev@gmail.com>
+Date: Tue, 10 Nov 2026 19:13:05 +0200
+Subject: [PATCH] tests: Allow 1us rounding difference in ready-time chec=
k
+X-ARM-No-Footer: NoDisclaimer
+
+g_source_get_ready_time() rounds up to microseconds while
+g_source_get_time() rounds down, so with a nanosecond-resolution clock
+they can differ by 1.
+
+Upstream-Status: Backport [https://gitlab.gnome.org/GNOME/glib/-/commit/=
088366a3847204d9c28aa37caf9c22955ef66045]
+Signed-off-by: Ross Burton <ross.burton@arm.com>
+---
+ glib/tests/mainloop.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/glib/tests/mainloop.c b/glib/tests/mainloop.c
+index 28f67d1ed..ebc02409f 100644
+--- a/glib/tests/mainloop.c
++++ b/glib/tests/mainloop.c
+@@ -1258,7 +1258,9 @@ clear_ready_time_dispatch (GSource     *source,
+   uint64_t ready_time_ns;
+=20
+   g_assert_cmpint (g_source_get_ready_time (source), !=3D, -1);
+-  g_assert_cmpint (g_source_get_ready_time (source), <=3D, g_source_get=
_time (source));
++  /* g_source_get_ready_time() rounds up whereas g_source_get_time() ro=
unds
++   * down, so they can differ by 1=C2=B5s even if ready time <=3D curre=
nt time. */
++  g_assert_cmpint (g_source_get_ready_time (source) - 1, <=3D, g_source=
_get_time (source));
+   g_assert_true (g_source_get_ready_time_ns (source, &ready_time_ns));
+   g_assert_cmpuint (ready_time_ns, <=3D, g_source_get_time_ns (source))=
;
+=20
+--=20
+2.43.0
+
diff --git a/meta/recipes-core/glib-2.0/glib.inc b/meta/recipes-core/glib=
-2.0/glib.inc
index 7258cf3170c..ba9bf2a7701 100644
--- a/meta/recipes-core/glib-2.0/glib.inc
+++ b/meta/recipes-core/glib-2.0/glib.inc
@@ -238,6 +238,7 @@ SRC_URI +=3D "file://run-ptest \
            file://0001-tests-gdbus-server-auth-Create-the-long-path-insi=
de-.patch \
            file://0001-girepository-Only-prepend-library-path-for-g-ir-s=
cann.patch \
            file://0001-Wsign-conversion-warning-on-arm64-OpenBSD-in-GStr=
ing-tests.patch \
+           file://0001-tests-Allow-1us-rounding-difference-in-ready-time=
-ch.patch \
            "
 SRC_URI:append:class-native =3D " file://relocate-modules.patch \
                                 file://0001-meson.build-do-not-enable-pi=
dfd-features-on-native-g.patch \
--=20
2.43.0

