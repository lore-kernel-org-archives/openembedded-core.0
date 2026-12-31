Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32086.1798708589295963580
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 01:16:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=LvyaK7vt;
 spf=pass (domain: mvista.com, ip: 74.125.82.177, mailfrom: rsangam@mvista.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so37395eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 01:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1798708589; x=1799313389; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P+emhkbw5KAkJmLaUhN+A/AmeolqnTJpvZ4bBz3rmWA=;
        b=LvyaK7vtmRSAZuuvkxcjH9KdtFKrPu/6w4ExMpHQLmREvB2uQ8lVOJ36cfxhkYvjJx
         3cEHGfiJi/cIs6SQc8y+b1UG5ZBoN+iuf3oGJqwXkMhX5QAGcoBSL7NXtVpqr4DQkdst
         CRrldPMGR6kDEZldp3ScFAtU9BmYsGjC7z6bk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708589; x=1799313389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+emhkbw5KAkJmLaUhN+A/AmeolqnTJpvZ4bBz3rmWA=;
        b=IgVWfSkwxZS0Ro/dpxKX0XMQWFRFZpRHLFkJqOeLlFKonK2+9floGThe3oqmqDP0lT
         o+Ek7/Xp1erv1exe+91X7SIxdh4klTxM4HKZ43ThGoqD8E7ijouH0cyTng6NjX16RLB5
         YX6f9TM2o1/feJm6h/G1tosRBIFoDnvJiuW1r5fk7jn9IVUkGZ6gjn6SW94hUOVAzLDt
         ycm82txLt4FUJjpNYlTQFb4uD7+/9lwL9K8D00iYiMuYzbs8lFnal7rUspBoCELDm2jr
         TXT5M3iNr9KdRVHHR3KrVf3pRe1CjhXVtr91OuD4P1ZI8VrpACoojEE26G/b0RiptUNV
         3xjA==
X-Gm-Message-State: AB4q+uFr03UBoix3+lbMhfs1qoIncDoiFclSdRRGME1h4ZpfwApfGCtA
	6RvnwUmlsCH9VmfOZ+B+u/3hB1wUaSActWAGX+HP8n4LtCCw0sur7INHiNxh8DKpiZTWtfB99EJ
	edrzK
X-Gm-Gg: AZFdTZfPGorPzD/kQP4zy2tz+KjToOPpw8L7ivmQ6McHrVA07meSObKzRaVUwHi5ADh
	jPUmc4VY89DTa8JoZGoqrHa5ZXbp9A4dPBWC84M9Pw4aI1xaA9D4X/63E0s+4EL0yy76Fqubl6H
	E2PQOOVm+jfX2Hy9bBVGiYp9U+mxQX80QFQidVCj4CAbyC1W8kFAsfF9KD+NBoRR9MzVsrBUjvb
	qVmE3c7bIg/9WaYOx5c+tAC8ROKARlqmnuqIWJeJp6eMnDENwk7Z49Wd21BD21NlUQsmQ1D2fOL
	YYv+/j4mHLx/NRpZJcXbGe6DFGox3jeU/RSjLmio8+bCnW08f5BlV7/ilOQvHECDDNUPZujzawW
	C5k0UU4pWxgnFRsWZQvY5WbC8KVNEUvSihZsOhO0WipxJnIMPLK6lVA2etzcDDuCuUeWPldEJef
	Po+WucFGVEN9gBuNTUlY+PuNlUKIL1aUOTFQ0IFIJ+ytkUwfeWpFC7lzCFLK2tnx18VPv0nhOV7
	s8NS2n7wRSttchIGdY9cwI3Avfv+LBBfJEDs6ZHuv9h9NS647udqoxtS64O52NQaEZuRkJ+pyxt
	ylJjwXVEc4BhKrd6nZkBC86dh6RQsGXoEVz2zwMROI8VMtPnn/pEoH84ErZ7
X-Received: by 2002:a05:7301:1293:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38d472d5fe9mr21067649eec.6.1798708588462;
        Thu, 31 Dec 2026 01:16:28 -0800 (PST)
Return-Path: <rsangam@mvista.com>
Received: from MVIN00040.mvista.com ([49.207.198.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm95370128eec.15.2026.12.31.01.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:16:27 -0800 (PST)
From: Rohini Sangam <rsangam@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Rohini Sangam <rsangam@mvista.com>
Subject: [OE-core][wrynose][PATCH] sudo: Security fix for CVE-2026-96512
Date: Thu, 31 Dec 2026 14:46:19 +0530
Message-Id: <20261231091619.182650-1-rsangam@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 09:16:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253876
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
index 0000000000..99d382ab04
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
+2.44.4
+
diff --git a/meta/recipes-extended/sudo/files/CVE-2026-96512.patch b/meta/recipes-extended/sudo/files/CVE-2026-96512.patch
new file mode 100644
index 0000000000..c3d219b5a2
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
+ src/sudo.c | 31 ++++++++++++++++++++++++-------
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
+2.44.4
+
diff --git a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
index 489c0db09d..1f37d09803 100644
--- a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
+++ b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
@@ -5,6 +5,8 @@ SRC_URI = "https://www.sudo.ws/dist/sudo-${PV}.tar.gz \
            file://0001-sudo.conf.in-fix-conflict-with-multilib.patch \
 		   file://0001-m4-Backport-ax_prog_cc_for_build.m4-macros.patch \
 		   file://CVE-2026-35535.patch \
+		   file://CVE-2026-96512-pre1.patch \
+		   file://CVE-2026-96512.patch \
            "
 
 PAM_SRC_URI = "file://sudo.pam"
-- 
2.34.1

