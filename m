Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26204.1796014122924636488
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 20:48:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=iDrusVEs;
 spf=pass (domain: mvista.com, ip: 74.125.82.173, mailfrom: rsangam@mvista.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso13530409eec.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 20:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1796014122; x=1796618922; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dzhkKDk/bysszKFs9Yo3XGIe68SzUxoGtio+Pt7MTpg=;
        b=iDrusVEsaPEK4FTXSzY4aJLrdEpghoFXDpnDe8wVUnh7ebCnp5KX23YzIXj5whRGZ+
         7iWX65yNvxkXAdquwntgYJnOj9OFX8TOkaQjwh0aH60omSS5uTaMq2gs1udlAiG/XEC4
         UGGg1wEHLwqq17w8knhsLECFGI2igYI6Xlw/s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014122; x=1796618922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzhkKDk/bysszKFs9Yo3XGIe68SzUxoGtio+Pt7MTpg=;
        b=EDbtfRISC3LBZLLABR6QROBIn4AuRqDbMefwbvTpaEVpAN0aSXdblz5v/3jyx5OfVZ
         o8MVILHZHqzkaJNp2ZOUg6M1DddUfMJVgmJp9d5XVZoYC0DD7frHyjBroFffmV53me5j
         laYy9TZTV5L8FoBhMtw9DAYA0BZs7igMbab1UCLXLdHDzHtP8NUYgzQuudgN4IPbU2Yi
         jWYT8VPjOU0WRyOq3+oo3WIdeZxWHNcZVIIAYwwMZ4O5B22zxfGeS4XVvw+o5kuF4+5f
         Vqcjgam+ezMQ5/vcmuoDmito3IHek71Njma6W1K9KBFjl+Fho4e4EiLbBF29hJYBFpTl
         dLPg==
X-Gm-Message-State: APuU4Z8dv413viuvz52enNHzuV/8sUxc/bH0pt/1gNdVyn+tFW2H8InL
	JtNNOS6MYAAiGDphexcY6PrUfLkjA4Jxpf7xjvARozVoRDlxOHgQhlNWJoy6gFMGJj9t41tb2Au
	GDLS+AaM=
X-Gm-Gg: AZFdTZc6ix+g1U8x+bFCpR7kzqShtKSqlUzMyBw0k3QmW56xMHffljmItjgkUNSE1JY
	wjE9TsRVaZ+8WiFrFeGIaTNvD33Sov0wcmWSUtPge5laSlKH2zXz+z/BuApFh6Nv2lvTt73LI3F
	h5MP/Ey4Ys2BTSmI7ksK+3dDCpv1n7c4LSlCOA030Lm5Odrzz3cJbSEhjR177p0cDxpODEJFkQI
	vr0gqjhU/YeW05sEhiviQ/VA9lMWjGx9PWdG9R4zk7KC8mq1YhzxjwfmCjJDJ8rzkO+3eeNalHl
	jsApvQKohoVmqwUlyWvlC3eSESdLSHEZpoibxOnoJNUVdSkFXZbP1PNt0PTyrRZQTmIgnGD8Z3P
	vE2bsKw05NJHpFRLrm9G+Io/BWqJndqg3hfod84isrByXNv1b7GX4kBMgi87uLzvnRqalfLl5WV
	qPBm/skjldGdCuYOVxY2TsKXFxdcyRu9SP47WDxOAUCyxseMtDffoe1MwQPfzGq6ha+BdUx0GU5
	/GQxISYI+zlWiryUVySTsMSSc8JAE++ujpFvj1h3TvO3vVsFkNcgZDBtSLzxuJMAtOmzQysj3tZ
	8ggFWla/t707x7F+bH/mJtdvX40u5IHxyUO/
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr47291570eec.2.1796014121984;
        Sun, 29 Nov 2026 20:48:41 -0800 (PST)
Return-Path: <rsangam@mvista.com>
Received: from MVIN00040.mvista.com ([49.207.233.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm101781640eec.14.2026.11.29.20.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:48:40 -0800 (PST)
From: Rohini Sangam <rsangam@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Rohini Sangam <rsangam@mvista.com>
Subject: [OE-core][scarthgap][PATCH] sudo: Security fix for CVE-2026-96512
Date: Mon, 30 Nov 2026 10:18:32 +0530
Message-Id: <20261130044832.224300-1-rsangam@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 04:48:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251570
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
index 69bd654d08..88bcd7880b 100644
--- a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
+++ b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
@@ -4,6 +4,8 @@ SRC_URI = "https://www.sudo.ws/dist/sudo-${PV}.tar.gz \
            ${@bb.utils.contains('DISTRO_FEATURES', 'pam', '${PAM_SRC_URI}', '', d)} \
            file://0001-sudo.conf.in-fix-conflict-with-multilib.patch \
            file://CVE-2026-35535.patch \
+           file://CVE-2026-96512-pre1.patch \
+           file://CVE-2026-96512.patch \
            "
 
 PAM_SRC_URI = "file://sudo.pam"
-- 
2.34.1

