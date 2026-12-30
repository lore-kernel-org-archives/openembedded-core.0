Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12259.1798621797491691674
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:09:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=b9IRcgf2;
 spf=pass (domain: mvista.com, ip: 74.125.82.169, mailfrom: rsangam@mvista.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so8320129eec.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1798621797; x=1799226597; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TzxUdLo0vtVXQuHk8BxYObv3GQ6H3mq2VxQxb7MDaKI=;
        b=b9IRcgf2H4A33QXi9m52fXj3w3VXKeZDDkPa0ib2urvPYdmVHVcCxmqwoKNJhWbVZM
         E4jIwdUd/zPlGM4FwAdQEGMVRfOGeBjob53YelW5ThdjQIJsHb6y4O4W/stnEzkjeEzu
         ujj3lq5s3iGHrNTsDqQ02S20alA8tVJ6I3VJU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621797; x=1799226597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TzxUdLo0vtVXQuHk8BxYObv3GQ6H3mq2VxQxb7MDaKI=;
        b=OGcwSRoyvBakAsF1trC2AJzgwRVq/x2/2EyRB9mPzNXi8eTkCUoawSQPx6OSrOIl9c
         eKI4YMbIdPzfgOhbS9K1IPv4b0O1OrcUM41H7QKehC65b+Nlob0CJXndqbXVvFMCcB0u
         SOyZp3d9a4OGxLOU2GI+YLnB6TfyYRoBpycjiE9WQKfia9N019APv9TrkpYuEJulrwru
         /z4AXfIKiSflkWJPSXfbhdx9LncuGtxPmAR77RnsS+riEN440qGtKQwu2AgsFzj4Y5R9
         0QZbX8PZwTlIan7IQoJZs7CXc2f+dDYBTzD4F9+Z2JmsG8M5d4d6gJUhbHJhnlPd0tCz
         HtBg==
X-Gm-Message-State: AB4q+uGFozlI5wAI7x+D/s+AwbunIqCzjLRoHKbYiG1nv6/CE4CfyzO1
	KGLUw08f4bb3XGdGQDi4B0YE9RBk+6B+cHuwFOKRgQvuwHXQpJ3GRFFQVO79LPCQZvf1shlhk7b
	FqzdN
X-Gm-Gg: AZFdTZeftOFM6PrXuC89bP4dXSy8iUD8IEpGSuMlz1ZIteg3I9B5Sk28aefDAF0LQsf
	oh8M07LQrW6ljwabAbZwZ9pYT3LQpkAXCjD3PN/t81PlgKYbDsDGCzqDSgOZ4IzgTJ7xy/l5a64
	8EuKdfZq6kJSYFAMBn1KN1bTii0fMjxvjZ3GcPN+3b0gx21x+a1ImyckvW9hz81eIkR/5PfTRn+
	zGvznQRX0nqxfJZO53l+OKQjf1sjxXPRHdqdvvzPCsHx0n8AWvhfGfVf/GP0KWsBT9zZfOHpQ3b
	iNJ6SgbDeX/RPRF7wvAbfacdkbJ954VYvSI+DJVSb41SF4DpgRY4ZvQ38gqOWW/dbwRXw7Ggnft
	x3ingoEGqeYXGmPGsaN/vxL6ASbGKNprVwBX0PDE1r2HgoO0r7tkX+XvEBsePoyIJu0HdFcQ7AF
	DGxOMVXpk7Oyzph6xsZ6Fnu9KzJE9DO1Fj7/ijDLpmdao+1HmY4XSTIUmnx7Icad9XnVmL0R1My
	R4ulTzQWsa2CFR/h6HO65cXv8q/rxJRvWeWG5xj0QaJ1B2jJ780d6oYYvvAqxFhSLPEhalH+tSH
	iwDGWh6alJ8CFOzqL1pb/N8RWNBz6i9vYSzK4ZZ5PqAag2P4AAWVfVpTHMS97xdxNB50ZKtChyv
	EnXre
X-Received: by 2002:a05:7301:3e1b:b0:38d:36bc:73a3 with SMTP id 5a478bee46e88-38d36bc7b19mr21578223eec.23.1798621796580;
        Wed, 30 Dec 2026 01:09:56 -0800 (PST)
Return-Path: <rsangam@mvista.com>
Received: from MVIN00040.mvista.com ([49.207.198.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm81397144eec.0.2026.12.30.01.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:09:56 -0800 (PST)
From: Rohini Sangam <rsangam@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Rohini Sangam <rsangam@mvista.com>
Subject: [OE-core][master][PATCH] sudo: Security fix for CVE-2026-96512
Date: Wed, 30 Dec 2026 14:39:47 +0530
Message-Id: <20261230090947.160190-1-rsangam@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253830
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
index e43a67a6ea..b4db16971a 100644
--- a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
+++ b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
@@ -14,6 +14,8 @@ SRC_URI = "https://www.sudo.ws/dist/sudo-${PV}.tar.gz \
            file://CVE-2026-82474-regression_p3.patch \
            file://CVE-2026-82474-regression_p4.patch \
            file://CVE-2026-150135.patch \
+           file://CVE-2026-96512-pre1.patch \
+           file://CVE-2026-96512.patch \
            "
 
 PAM_SRC_URI = "file://sudo.pam"
-- 
2.34.1

