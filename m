Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30394.1798696540354932095
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:55:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=jjVSIWtk;
 spf=pass (domain: mvista.com, ip: 74.125.82.172, mailfrom: rsangam@mvista.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so11820610eec.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 21:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1798696540; x=1799301340; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5smUzJMWTHuChK259Aqm6x03jk6ItpvLj59CQwRaG8Q=;
        b=jjVSIWtkm38ok0p1SYPPIsyUHNzq2NK0lvJz6cg1Q2jopxrQ0lNgo2KlZnYjpt6v4w
         rkq6bRV30vHM8QXdg6wsnU75ILw1DEgdwOw8Kw/lqvB/9T/bRp7kuvykfq0tT/Qe238i
         s7fZWT2dCLrMeQPkg5ZkvLewQtfBl1yGEwZts=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696540; x=1799301340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5smUzJMWTHuChK259Aqm6x03jk6ItpvLj59CQwRaG8Q=;
        b=qlnTQPnYgq/UfPkwVgubQtzYjrnyYHznzzkKmFh2pQrAkO9tawQWmbBxv4uUUgYoZJ
         k9ULO+zA+r7azVsJS7giffSrmeheTvhggZJK8sYBZOaKDhqrr+FxK91iBNv4tW/4yHA9
         yUfU0wI2Sxgpdxk3hqtYOCYFS+85XgSK0SVH1uUfBaL0sb0hyuhASz8e0dNStDELPulR
         buG/1Yktogv3ZvuRktwW2rL4LtfGlDvIEMeGKTDiqsv1qX+4MUgRU2lpkBLiXGgwQOlA
         70ddCBuJNaXbed0Uq5hj/CIDQZzfrJZJj5b3ixGB5VtHPdBv2I+FylmTepr+XZcqOKQi
         keag==
X-Gm-Message-State: AB4q+uFuNhE99DuobVoQdQguNX+B2bBKtvCgdYBEuDiiEdtaBoZyKDxm
	/mbqS5rcWWAOtu0bk3ZSSxTaN+YZjQgqdQyg7pMg9FhydNAR3UfPYSdeC2Cc9B5VieyfURLDFBl
	LoWO+
X-Gm-Gg: AZFdTZfR3xSxSNJNIdn6+87/uY7jA3YmsZS6QcSx72OE6xhbjsFvP25PIPkhfjmAAnZ
	WCq+mSFsF5hjBaZxkUpX+1ci+f8YkKrZDZ6q/50/5ptNYSQHTLDSjdSH8KPvjPa3widHGb01Dsi
	eY7SYZz/lSTvoDVcuvRpBVbY4IuHTXTuZ//Vb82h+dIN2X1tPzhVP6dyAzWkantTBDdAud9uRyP
	VxAycT32AOc6CyHyzYial8FFPRpuBLFE5bbtrCxBv+nhDXtqtiBAf8WCNAiZdnphL6wzR6qq7xE
	Ox8RhzdURILEJSSa/pEAuYykrpA3RtHuYkDLF1nRIYLJwfSClZl3zx0AIfMza6GxnVrS0WJktjO
	2180EWn6GD8Z4RYEQYK2PN2Rdf+FWw3vatIzOzf0VH0EnP89W1P3KaWGqUqD1+R4yJEzsQa6WTz
	ZBJSOrGtMtAEATdvoZZSoCfHLXTOhMBa+7ds4UCDYqNfwyWpLHb5Siti++9n+a+KCNZ5aPbRMla
	MX7FCzZHuFIh31RmnyQ77nLe+GwVI2pZdHid/MsOGbq/7LNJKClrm7vm2hi4rVnFvkqFfgNqxgV
	2ShcEMC5OgkCWFceHQe4gG1a5q/CaQ+D7cvWO2B/18mKE4yxV9MnI+5Abfc=
X-Received: by 2002:a05:7300:6ca8:b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38b2787c109mr40758736eec.8.1798696539328;
        Wed, 30 Dec 2026 21:55:39 -0800 (PST)
Return-Path: <rsangam@mvista.com>
Received: from MVIN00040.mvista.com ([49.207.198.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm81263787eec.12.2026.12.30.21.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:55:38 -0800 (PST)
From: Rohini Sangam <rsangam@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Rohini Sangam <rsangam@mvista.com>
Subject: [OE-core][blacksail][PATCH] sudo: Security fix for CVE-2026-96512
Date: Thu, 31 Dec 2026 11:25:31 +0530
Message-Id: <20261231055531.176687-1-rsangam@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 05:55:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253875
Content-Type: text/plain; charset="utf-8"

Pick patch from [1] and [2] also mentioned at Debian tracker in [3]

[1] https://github.com/sudo-project/sudo/commit/db669167ca599f2a94cd8a4c5fae9e473c81a2fd
[2] https://github.com/sudo-project/sudo/commit/1820a349687522f51023d1ae5925125f59679a8c
[3] https://security-tracker.debian.org/tracker/CVE-2026-96512

Signed-off-by: Rohini Sangam <rsangam@mvista.com>
---
 .../sudo/files/CVE-2026-96512-pre1.patch      | 73 ++++++++++++++++
 .../sudo/files/CVE-2026-96512.patch           | 83 +++++++++++++++++++
 meta/recipes-extended/sudo/sudo_1.9.17p2.bb   |  2 +
 3 files changed, 158 insertions(+)
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-96512-pre1.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-96512.patch

diff --git a/meta/recipes-extended/sudo/files/CVE-2026-96512-pre1.patch b/meta/recipes-extended/sudo/files/CVE-2026-96512-pre1.patch
new file mode 100644
index 0000000000..5759f1e448
--- /dev/null
+++ b/meta/recipes-extended/sudo/files/CVE-2026-96512-pre1.patch
@@ -0,0 +1,73 @@
+From db669167ca599f2a94cd8a4c5fae9e473c81a2fd Mon Sep 17 00:00:00 2001
+From: "Todd C. Miller" <Todd.Miller@sudo.ws>
+Date: Sat, 14 Mar 2026 13:13:17 -0600
+Subject: [PATCH] sudo: ignore user-specified TZ environment variable
+
+This avoids potential issues caused by a user-specified timezone
+when running sudo, such as the parsing of NOTBEFORE/NOTAFTER values
+in sudoers.  The TZ variable is still passed to the command being
+run unless blocked by sudoers rules.
+
+Credit:
+- XlabAI Team of Tencent Xuanwu Lab (xlabai@tencent.com)
+- Atuin Automated Vulnerability Discovery Engine
+- Guannan Wang, Zhanpeng Liu, Guancheng Li
+
+CVE: CVE-2026-96512
+Upstream-Status: Backport [https://github.com/sudo-project/sudo/commit/db669167ca599f2a94cd8a4c5fae9e473c81a2fd]
+
+Signed-off-by: Rohini Sangam <rsangam@mvista.com>
+---
+ src/sudo.c | 22 +++++++++++++++++++++-
+ 1 file changed, 21 insertions(+), 1 deletion(-)
+
+diff --git a/src/sudo.c b/src/sudo.c
+index 0ed0538..e5ff072 100644
+--- a/src/sudo.c
++++ b/src/sudo.c
+@@ -99,6 +99,7 @@ static void sudo_check_suid(const char *path);
+ static char **get_user_info(struct user_details *);
+ static void command_info_to_details(char * const info[],
+     struct command_details *details);
++static void set_time_zone(void);
+ static void gc_init(void);
+ 
+ /* Policy plugin convenience functions. */
+@@ -163,7 +164,8 @@ main(int argc, char *argv[], char *envp[])
+     bindtextdomain(PACKAGE_NAME, LOCALEDIR);
+     textdomain(PACKAGE_NAME);
+ 
+-    (void) tzset();
++    /* Use system time zone, not user-specified. */
++    set_time_zone();
+ 
+     /* Must be done before we do any password lookups */
+ #if defined(HAVE_GETPRPWNAM) && defined(HAVE_SET_AUTH_PARAMETERS)
+@@ -341,6 +343,24 @@ access_denied:
+     return EXIT_FAILURE;
+ }
+ 
++/*
++ * Set the time zone using tzset(3), ignoring the user's TZ
++ * environment variable.  The original value of TZ may still
++ * be present in the command's environment, depending on sudoers.
++ */
++static void
++set_time_zone(void)
++{
++    extern char **environ;
++    char **real_environ = environ;
++    char *empty[] = { NULL };
++
++    /* Use system time zone, not user-specified. */
++    environ = empty;
++    (void) tzset();
++    environ = real_environ;
++}
++
+ int
+ os_init_common(int argc, char *argv[], char *envp[])
+ {
+-- 
+2.34.1
+
diff --git a/meta/recipes-extended/sudo/files/CVE-2026-96512.patch b/meta/recipes-extended/sudo/files/CVE-2026-96512.patch
new file mode 100644
index 0000000000..be02aa0b33
--- /dev/null
+++ b/meta/recipes-extended/sudo/files/CVE-2026-96512.patch
@@ -0,0 +1,83 @@
+From 1820a349687522f51023d1ae5925125f59679a8c Mon Sep 17 00:00:00 2001
+From: "Todd C. Miller" <Todd.Miller@sudo.ws>
+Date: Fri, 28 Aug 2026 16:13:52 -0600
+Subject: [PATCH] Remove TZ from sudo's working environment without modifying
+ envp.
+
+The earlier change to prevent NOTBEFORE/NOTAFTER in sudoers from
+being affected by a user-specified timezone was not effective since
+the mktime() function re-reads the TZ environment variable each
+time it is called.
+
+Reported by Ermenson Junior
+
+CVE: CVE-2026-96512
+Upstream-Status: Backport [https://github.com/sudo-project/sudo/commit/1820a349687522f51023d1ae5925125f59679a8c]
+
+Signed-off-by: Rohini Sangam <rsangam@mvista.com>
+---
+ src/sudo.c                     | 31 +++++++++++----
+ 1 file changed, 24 insertions(+), 7 deletions(-)
+
+diff --git a/src/sudo.c b/src/sudo.c
+index e5ff072..e099c9b 100644
+--- a/src/sudo.c
++++ b/src/sudo.c
+@@ -344,30 +344,47 @@ access_denied:
+ }
+ 
+ /*
+- * Set the time zone using tzset(3), ignoring the user's TZ
++ * Set the time zone using tzset(3), removing the user's TZ
+  * environment variable.  The original value of TZ may still
+  * be present in the command's environment, depending on sudoers.
+  */
+ static void
+ set_time_zone(void)
+ {
+-    extern char **environ;
+-    char **real_environ = environ;
+-    char *empty[] = { NULL };
+-
+     /* Use system time zone, not user-specified. */
+-    environ = empty;
++    unsetenv("TZ");
+     (void) tzset();
+-    environ = real_environ;
+ }
+ 
+ int
+ os_init_common(int argc, char *argv[], char *envp[])
+ {
++    extern char **environ;
++    int envc;
+ #ifdef STATIC_SUDOERS_PLUGIN
+     preload_static_symbols();
+ #endif
+     gc_init();
++
++    /*
++     * Make a copy of environ[] that is distinct from envp[].
++     * This allows us to remove variables from sudo's environment
++     * while still providing the original envp to the plugins.
++     */
++    for (envc = 0; envp[envc] != NULL; envc++)
++	continue;
++    if (envc != 0) {
++	char **new_env = reallocarray(NULL, sizeof(char *), envc + 1);
++	if (new_env == NULL || !gc_add(GC_PTR, new_env)) {
++	    sudo_fatalx_nodebug(U_("%s: %s"), __func__,
++		U_("unable to allocate memory"));
++	}
++	for (envc = 0; envp[envc] != NULL; envc++)
++	    new_env[envc] = envp[envc];
++	new_env[envc] = NULL;
++	environ = new_env;
++    }
++
+     return 0;
+ }
+ 
+-- 
+2.34.1
+
diff --git a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
index e2843b24e1..e3a71f61b9 100644
--- a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
+++ b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
@@ -12,6 +12,8 @@ SRC_URI = "https://www.sudo.ws/dist/sudo-${PV}.tar.gz \
            file://CVE-2026-82474-regression_p2.patch \
            file://CVE-2026-82474-regression_p3.patch \
            file://CVE-2026-82474-regression_p4.patch \
+           file://CVE-2026-96512-pre1.patch \
+           file://CVE-2026-96512.patch \
            "
 
 PAM_SRC_URI = "file://sudo.pam"
-- 
2.34.1

