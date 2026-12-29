Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.873.1798506526369103632
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:08:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=mYHs6dZb;
 spf=pass (domain: konsulko.com, ip: 209.85.214.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f738ca2c22so34333615ad.2
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798506526; x=1799111326; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ejxS5Mzm+PB3IrtmX0sPI+CC3ocTFmOwd98NbId+Vg=;
        b=mYHs6dZbbx+W7eXs3Uu1toUuk3J9/PBgBy5rMkdVwYHHcSUjRocuveAb/LfJuHpdgY
         TuzHBwfvP7ny7pazaVlpL8nwgJIcNgymk4/zCM9CHhltKHjsCy6w0xdqojDFwKC4AXNS
         gnTQA+fM9uggzf9+Krm7dly9bQ1tXOfdre5yw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506526; x=1799111326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ejxS5Mzm+PB3IrtmX0sPI+CC3ocTFmOwd98NbId+Vg=;
        b=ArCW2TPYUnQn2PIJ7r+0Zuz7h7dbpig444r1hWn7w0riDF9mFLLmD3+AAksOue7OOp
         MSmeFBmNVh3jRu1l57uKWN8AVS5ke1xXPKHeNNEDJkmsxrHXR9qOJ61lQq1Q1aQvqfQz
         k/VUDkxoNLKHGG1Yr+NGVt8wNfRxrBYCtifRjx0nlHBEcTH7pcvBmLvpg1COoO8bncaU
         boXN+S+avGvVFfm9fcJTfv/KNc3w8Q9vg6xb9LU/4dkB0Ss2RmEwlyiO1W+o1l83IljR
         HPGbLPOrfHfsTQL5v1tjVf3LYLRvjgQxrLYqmIrVXC3e1LirigrV2YTaYBlS5/Fs0JBo
         iGSQ==
X-Gm-Message-State: AB4q+uG2gTeH1/O2ps2I847+Nm6H/tG6zgbClqAnSeoOM+WVtaq1k9hj
	msQEnk+e/w0N2xpoLl7VWMsQhn+PfWza4RbJNwF7DS6zfFLfcdZ7XrTpSx89HBU5XufLJ9lqr8c
	pUd07
X-Gm-Gg: AZFdTZdROaXFkWWoXVSM5wk5lfeDPaw0ClPJvKhiGk4kOobVr/YtB+hiQNrIdZ46Juk
	KQ9Uwk4ARU8OEbe/d8TpWTIKcIbQitCGBp71+eZsz7MdlCheeJI+Lexlz8EjLPHTUMfp1EzT2LV
	epUQ8uFnfHoICST7/Nuq6chbtuLVOrdefWKUiSV3pf/9VKm4QKmO8btfAI6l0DAUommofBT4jrJ
	owCxwC40UyyeeEvzni1+Ts78max7L7reZCa6e2LYhK+D7gD8VUEDgg6lUew/f6NSxgzO6umx7sN
	v1l+56hyEJ9k5qW+N29lpEjtl5YihvuFiSfE2fVOQEpFkg7F1+2VrbMjYjaBFIkCiaOj+Y8Un3X
	q0KXWAa4oAvsCC/rE5S+rrwopx4tH6jz7okQFedC4ISq0JttMhn5QC2evTqm533bDvzWom52hj8
	MspjhkKlZongYntvADIjeaS/BNM2xW3JJO1/DNfFJiU3sqxCIsJhZK5AciaDQigCCb9T1olSzBk
	JQ8mmYDL8RfF38NOFU/IoriTHJHIa2B9lginl/F1SDV4xogkdIQJgO7ayGInafgw8FXYQE383Gc
	g+a1bFiFrEwTEk1csBy/ReBxcFIv5/kX6U4nKTP8Xmra+TjW3FOWuxjbB1C4kAJ96yvXYImCQGZ
	bAksylUv0NzaOAluLYY0kNzTK5Lf+giJyj3s=
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr161992115ad.32.1798506525477;
        Mon, 28 Dec 2026 17:08:45 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:8aa:ec1c:f08:6f97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm192885615ad.59.2026.12.28.17.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:08:45 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 6/7] sudo: fix CVE-2026-149763, CVE-2026-155025 and CVE-2026-155918
Date: Mon, 28 Dec 2026 17:08:14 -0800
Message-ID: <20261229010820.1002351-6-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229010820.1002351-1-tim.orling@konsulko.com>
References: <20261229010820.1002351-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:08:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253772
Content-Type: text/plain; charset="utf-8"

Backport the upstream fixes, as 1.9.17p2 is still the latest release.

The first CVE-2026-149763 patch is adapted: 1.9.17p2 uses the log_id from
the RestartMessage directly as the path and has no decode_log_id().

Tested on qemuarm64 by restarting an I/O log with log_exit enabled, which
crashes sudo_logsrvd without the CVE-2026-149763 patches. The fixes for
CVE-2026-155025 (non-Linux only) and CVE-2026-155918 (needs SSSD or LDAP)
are only build tested, on qemuarm64 and qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../sudo/files/CVE-2026-149763-01.patch       | 98 +++++++++++++++++++
 .../sudo/files/CVE-2026-149763-02.patch       | 28 ++++++
 .../sudo/files/CVE-2026-155025.patch          | 63 ++++++++++++
 .../sudo/files/CVE-2026-155918-01.patch       | 59 +++++++++++
 .../sudo/files/CVE-2026-155918-02.patch       | 77 +++++++++++++++
 meta/recipes-extended/sudo/sudo_1.9.17p2.bb   |  5 +
 6 files changed, 330 insertions(+)
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-149763-01.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-149763-02.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-155025.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-155918-01.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-155918-02.patch

diff --git a/meta/recipes-extended/sudo/files/CVE-2026-149763-01.patch b/meta/recipes-extended/sudo/files/CVE-2026-149763-01.patch
new file mode 100644
index 0000000000..cea304c222
--- /dev/null
+++ b/meta/recipes-extended/sudo/files/CVE-2026-149763-01.patch
@@ -0,0 +1,98 @@
+From 63745aa5fbdaf808525c088ec314e5075508c1f3 Mon Sep 17 00:00:00 2001
+From: "Todd C. Miller" <Todd.Miller@sudo.ws>
+Date: Wed, 9 Dec 2026 19:34:46 -0700
+Subject: [PATCH] sudo_logsrvd: fix NULL dereference on restart when log_exit
+ enabled
+
+Fill in the event log struct based on the saved log info file (either
+JSON or traditional).  Otherwise, if log_exit is enabled, eventlog_exit()
+will lead to a NULL dereference when logging sudo-style via syslog
+since the event log struct is not filled in.
+
+Reported by: 0xbbuddha
+
+CVE: CVE-2026-149763
+Upstream-Status: Backport [https://github.com/sudo-project/sudo/commit/63745aa5fbdaf808525c088ec314e5075508c1f3]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: 1.9.17p2 uses msg->log_id as the path, it has no decode_log_id() or uuid check.
+---
+ logsrvd/logsrvd_local.c | 30 +++++++++++++++++-------------
+ 1 file changed, 17 insertions(+), 13 deletions(-)
+
+diff --git a/logsrvd/logsrvd_local.c b/logsrvd/logsrvd_local.c
+index f50115e..068bd86 100644
+--- a/logsrvd/logsrvd_local.c
++++ b/logsrvd/logsrvd_local.c
+@@ -457,6 +457,7 @@ bool
+ store_restart_local(RestartMessage *msg, uint8_t *buf, size_t len,
+     struct connection_closure *closure)
+ {
++    char *iolog_dir;
+     struct timespec target;
+     struct stat sb;
+     int iofd;
+@@ -465,15 +466,8 @@ store_restart_local(RestartMessage *msg, uint8_t *buf, size_t len,
+     target.tv_sec = (time_t)msg->resume_point->tv_sec;
+     target.tv_nsec = (long)msg->resume_point->tv_nsec;
+ 
+-    /* We must allocate closure->evlog for iolog_path. */
+-    closure->evlog = calloc(1, sizeof(*closure->evlog));
+-    if (closure->evlog == NULL) {
+-	sudo_warnx(U_("%s: %s"), __func__, U_("unable to allocate memory"));
+-	closure->errstr = _("unable to allocate memory");
+-        goto bad;
+-    }
+-    closure->evlog->iolog_path = strdup(msg->log_id);
+-    if (closure->evlog->iolog_path == NULL) {
++    iolog_dir = strdup(msg->log_id);
++    if (iolog_dir == NULL) {
+ 	sudo_warnx(U_("%s: %s"), __func__, U_("unable to allocate memory"));
+ 	closure->errstr = _("unable to allocate memory");
+ 	goto bad;
+@@ -481,24 +475,33 @@ store_restart_local(RestartMessage *msg, uint8_t *buf, size_t len,
+ 
+     /* We use iolog_dir_fd in calls to openat(2) */
+     closure->iolog_dir_fd =
+-	iolog_openat(AT_FDCWD, closure->evlog->iolog_path, O_RDONLY);
++	iolog_openat(AT_FDCWD, iolog_dir, O_RDONLY);
+     if (closure->iolog_dir_fd == -1) {
+-	sudo_warn("%s", closure->evlog->iolog_path);
++	sudo_warn("%s", iolog_dir);
+ 	goto bad;
+     }
+ 
+     /* If the timing file write bit is clear, log is already complete. */
+     if (fstatat(closure->iolog_dir_fd, "timing", &sb, 0) == -1) {
+-	sudo_warn("%s/timing", closure->evlog->iolog_path);
++	sudo_warn("%s/timing", iolog_dir);
+ 	goto bad;
+     }
+     if (!ISSET(sb.st_mode, S_IWUSR)) {
+-	sudo_warn(U_("%s: %s"), closure->evlog->iolog_path,
++	sudo_warn(U_("%s: %s"), iolog_dir,
+ 	    U_("log is already complete, cannot be restarted"));
+ 	closure->errstr = _("log is already complete, cannot be restarted");
+ 	goto bad;
+     }
+ 
++    /* Build evlog from info log file. */
++    closure->evlog = iolog_parse_loginfo(closure->iolog_dir_fd, iolog_dir);
++    if (closure->evlog == NULL) {
++	/* warning already logged by iolog_parse_loginfo() */
++	goto bad;
++    }
++    closure->evlog->iolog_path = iolog_dir;
++    iolog_dir = NULL;
++
+     /* Open existing I/O log files. */
+     if (!iolog_open_all(closure->iolog_dir_fd, closure->evlog->iolog_path,
+ 	    closure->iolog_files, "r+"))
+@@ -524,6 +527,7 @@ store_restart_local(RestartMessage *msg, uint8_t *buf, size_t len,
+     /* Ready to log I/O buffers. */
+     debug_return_bool(true);
+ bad:
++    free(iolog_dir);
+     if (closure->errstr == NULL)
+ 	closure->errstr = _("unable to restart log");
+     debug_return_bool(false);
diff --git a/meta/recipes-extended/sudo/files/CVE-2026-149763-02.patch b/meta/recipes-extended/sudo/files/CVE-2026-149763-02.patch
new file mode 100644
index 0000000000..f7b03292b7
--- /dev/null
+++ b/meta/recipes-extended/sudo/files/CVE-2026-149763-02.patch
@@ -0,0 +1,28 @@
+From 8ca2fba5d7a6db539987452c6c8a0bca13b182db Mon Sep 17 00:00:00 2001
+From: "Todd C. Miller" <Todd.Miller@sudo.ws>
+Date: Wed, 9 Dec 2026 19:48:28 -0700
+Subject: [PATCH] new_logline: return false if nothing was actually written to
+ lbuf
+
+Reported-by: 0xbbuddha
+
+CVE: CVE-2026-149763
+Upstream-Status: Backport [https://github.com/sudo-project/sudo/commit/8ca2fba5d7a6db539987452c6c8a0bca13b182db]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ lib/eventlog/eventlog.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/eventlog/eventlog.c b/lib/eventlog/eventlog.c
+index d56c4e4..f44bfeb 100644
+--- a/lib/eventlog/eventlog.c
++++ b/lib/eventlog/eventlog.c
+@@ -231,7 +231,7 @@ new_logline(int event_type, int flags, struct eventlog_args *args,
+     }
+ 
+     if (!sudo_lbuf_error(lbuf))
+-	debug_return_bool(true);
++	debug_return_bool(lbuf->buf ? true : false);
+ oom:
+     sudo_warnx(U_("%s: %s"), __func__, U_("unable to allocate memory"));
+     debug_return_bool(false);
diff --git a/meta/recipes-extended/sudo/files/CVE-2026-155025.patch b/meta/recipes-extended/sudo/files/CVE-2026-155025.patch
new file mode 100644
index 0000000000..67eb1d4d19
--- /dev/null
+++ b/meta/recipes-extended/sudo/files/CVE-2026-155025.patch
@@ -0,0 +1,63 @@
+From 508b5673d73d3caece10ccc3ab46297e34337763 Mon Sep 17 00:00:00 2001
+From: "Todd C. Miller" <Todd.Miller@sudo.ws>
+Date: Tue, 15 Dec 2026 20:27:37 -0700
+Subject: [PATCH] Prevent potential double free in DSO-based intercept in an
+ error path.
+
+On non-Linux systems, a DSO is used to implement intercept mode.
+If a command does not complete the InterceptHello exchange on the
+intercept fd, the intercept closure is freed twice when
+intercept_connection_close() follows the ptrace-based cleanup path
+instead of the DSO-based one.
+
+Reported-by: Ronny "rnocx" Nordstrand, 0xbbuddha
+
+CVE: CVE-2026-155025
+Upstream-Status: Backport [https://github.com/sudo-project/sudo/commit/508b5673d73d3caece10ccc3ab46297e34337763]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ src/exec_intercept.c | 22 ++++++++++++++--------
+ 1 file changed, 14 insertions(+), 8 deletions(-)
+
+diff --git a/src/exec_intercept.c b/src/exec_intercept.c
+index 005b7ed..6797f7d 100644
+--- a/src/exec_intercept.c
++++ b/src/exec_intercept.c
+@@ -194,6 +194,8 @@ intercept_connection_close(struct intercept_closure *closure)
+     sudo_ev_del(NULL, &closure->ev);
+     close(fd);
+     intercept_closure_reset(closure);
++    if (closure == accept_closure)
++	accept_closure = NULL;
+     free(closure);
+ 
+     debug_return;
+@@ -204,16 +206,20 @@ intercept_cleanup(struct exec_closure *ec)
+ {
+     debug_decl(intercept_cleanup, SUDO_DEBUG_EXEC);
+ 
+-    if (accept_closure != NULL) {
+-	/* DSO-based intercept. */
+-	intercept_connection_close(accept_closure);
+-	accept_closure = NULL;
+-    } else if (ec->intercept != NULL) {
++    if (ISSET(ec->details->flags, CD_USE_PTRACE)) {
+ 	/* ptrace-based intercept. */
+-	intercept_closure_reset(ec->intercept);
+-	free(ec->intercept);
+-	ec->intercept = NULL;
++	if (ec->intercept != NULL) {
++	    intercept_closure_reset(ec->intercept);
++	    free(ec->intercept);
++	}
++    } else {
++	/* DSO-based intercept. */
++	if (accept_closure != NULL) {
++	    intercept_connection_close(accept_closure);
++	    accept_closure = NULL;
++	}
+     }
++    ec->intercept = NULL;
+ 
+     debug_return;
+ }
diff --git a/meta/recipes-extended/sudo/files/CVE-2026-155918-01.patch b/meta/recipes-extended/sudo/files/CVE-2026-155918-01.patch
new file mode 100644
index 0000000000..27b1a59ece
--- /dev/null
+++ b/meta/recipes-extended/sudo/files/CVE-2026-155918-01.patch
@@ -0,0 +1,59 @@
+From 202323bcec3d0b150a24e0f50873ffc98e55ee74 Mon Sep 17 00:00:00 2001
+From: "Todd C. Miller" <Todd.Miller@sudo.ws>
+Date: Thu, 17 Dec 2026 18:59:54 -0700
+Subject: [PATCH] sudo_sss_getdefs: Only treat ENOENT and ECONNREFUSED as
+ non-fatal
+
+Other errors indicate a problem with the connection that should be
+treated as fatal.  It is possible for a global defaults query to
+fail while it is in progress and we do not want to skip applying
+the global defaults in that case.
+
+Reported-by: 0xbbuddha
+
+CVE: CVE-2026-155918
+Upstream-Status: Backport [https://github.com/sudo-project/sudo/commit/202323bcec3d0b150a24e0f50873ffc98e55ee74]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ plugins/sudoers/sssd.c | 18 +++++++++++-------
+ 1 file changed, 11 insertions(+), 7 deletions(-)
+
+diff --git a/plugins/sudoers/sssd.c b/plugins/sudoers/sssd.c
+index d9733d0..435ce2e 100644
+--- a/plugins/sudoers/sssd.c
++++ b/plugins/sudoers/sssd.c
+@@ -507,7 +507,8 @@ sudo_sss_result_get(const struct sudo_nss *nss, struct passwd *pw)
+ 	sudo_warnx(U_("%s: %s"), __func__, U_("unable to allocate memory"));
+ 	FALLTHROUGH;
+     default:
+-	sudo_debug_printf(SUDO_DEBUG_ERROR, "handle->fn_send_recv: rc=%d", rc);
++	sudo_debug_printf(SUDO_DEBUG_ERROR,
++	    "handle->fn_send_recv: rc=%d, sss_error=%u", rc, sss_error);
+ 	debug_return_ptr(NULL);
+     }
+ 
+@@ -763,15 +764,18 @@ sudo_sss_getdefs(struct sudoers_context *ctx, const struct sudo_nss *nss)
+ 	break;
+     case ENOMEM:
+ 	sudo_warnx(U_("%s: %s"), __func__, U_("unable to allocate memory"));
+-	debug_return_int(-1);
++	FALLTHROUGH;
+     default:
+-	/*
+-	 * Unable to connect to the sudo SSSD connector.
+-	 * SSSD may not be configured for sudo, treat as non-fatal.
+-	 */
+ 	sudo_debug_printf(SUDO_DEBUG_ERROR,
+ 	    "handle->fn_send_recv_defaults: rc=%d, sss_error=%u", rc, sss_error);
+-	debug_return_int(0);
++	if (rc == ENOENT || rc == ECONNREFUSED) {
++	    /*
++	     * Unable to connect to the sudo SSSD connector.
++	     * SSSD may not be configured for sudo, treat as non-fatal.
++	     */
++	    debug_return_int(0);
++	}
++	debug_return_int(-1);
+     }
+ 
+     switch (sss_error) {
diff --git a/meta/recipes-extended/sudo/files/CVE-2026-155918-02.patch b/meta/recipes-extended/sudo/files/CVE-2026-155918-02.patch
new file mode 100644
index 0000000000..6c4daef659
--- /dev/null
+++ b/meta/recipes-extended/sudo/files/CVE-2026-155918-02.patch
@@ -0,0 +1,77 @@
+From f18a2a7479d03cb101b9850ac7cec35c42ac3a3b Mon Sep 17 00:00:00 2001
+From: "Todd C. Miller" <Todd.Miller@sudo.ws>
+Date: Fri, 18 Dec 2026 10:40:56 -0700
+Subject: [PATCH] An error from a sudoers backend's getdefs() function is now
+ fatal.
+
+A parse error when applying the defaults is still non-fatal.
+This only affects the LDAP and SSSD sudoers backends and will
+catch a communication error when connecting to the server.
+
+Reported-by: 0xbbuddha
+
+CVE: CVE-2026-155918
+Upstream-Status: Backport [https://github.com/sudo-project/sudo/commit/f18a2a7479d03cb101b9850ac7cec35c42ac3a3b]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ plugins/sudoers/sudoers.c | 22 +++++++++++-----------
+ 1 file changed, 11 insertions(+), 11 deletions(-)
+
+diff --git a/plugins/sudoers/sudoers.c b/plugins/sudoers/sudoers.c
+index 1a80317..ed8c706 100644
+--- a/plugins/sudoers/sudoers.c
++++ b/plugins/sudoers/sudoers.c
+@@ -161,11 +161,11 @@ sudoers_reinit_defaults(struct sudoers_context *ctx)
+     sudoers_error_hook = NULL;
+ 
+     TAILQ_FOREACH_SAFE(nss, snl, entries, nss_next) {
+-	/* Missing/invalid defaults is not a fatal error. */
+-	if (nss->getdefs(ctx, nss) != -1) {
+-	    (void)update_defaults(ctx, nss->parse_tree, NULL,
+-		SETDEF_GENERIC|SETDEF_HOST|SETDEF_USER|SETDEF_RUNAS, true);
+-	}
++	if (nss->getdefs(ctx, nss) == -1)
++	    debug_return_bool(false);
++	/* Invalid defaults entries is not a fatal error. */
++	(void)update_defaults(ctx, nss->parse_tree, NULL,
++	    SETDEF_GENERIC|SETDEF_HOST|SETDEF_USER|SETDEF_RUNAS, true);
+     }
+ 
+     /* Restore error logging. */
+@@ -230,7 +230,7 @@ sudoers_init(void *info, sudoers_logger_t logger, char * const envp[])
+     sudoers_setlocale(SUDOERS_LOCALE_SUDOERS, &oldlocale);
+     sudo_warn_set_locale_func(sudoers_warn_setlocale);
+ 
+-    /* Update defaults set by front-end. */
++    /* It should not be possible for the initial defaults to fail to apply. */
+     if (!update_defaults(&sudoers_ctx, NULL, &initial_defaults,
+ 	    SETDEF_GENERIC|SETDEF_HOST|SETDEF_USER|SETDEF_RUNAS, false)) {
+ 	goto cleanup;
+@@ -244,14 +244,14 @@ sudoers_init(void *info, sudoers_logger_t logger, char * const envp[])
+ 	}
+ 	sources++;
+ 
+-	/* Missing/invalid defaults is not a fatal error. */
+ 	if (nss->getdefs(&sudoers_ctx, nss) == -1) {
+ 	    log_warningx(&sudoers_ctx, SLOG_PARSE_ERROR|SLOG_NO_STDERR,
+ 		N_("unable to get defaults from %s"), nss->source);
+-	} else {
+-	    (void)update_defaults(&sudoers_ctx, nss->parse_tree, NULL,
+-		SETDEF_GENERIC|SETDEF_HOST|SETDEF_USER|SETDEF_RUNAS, false);
++	    goto cleanup;
+ 	}
++	/* Invalid defaults entries is not a fatal error. */
++	(void)update_defaults(&sudoers_ctx, nss->parse_tree, NULL,
++	    SETDEF_GENERIC|SETDEF_HOST|SETDEF_USER|SETDEF_RUNAS, false);
+     }
+     if (sources == 0) {
+ 	/* Display an extra warning if there are multiple sudoers sources. */
+@@ -1235,7 +1235,7 @@ set_cmnd(struct sudoers_context *ctx)
+     }
+ 
+     TAILQ_FOREACH(nss, snl, entries) {
+-	/* Missing/invalid defaults is not a fatal error. */
++	/* Invalid defaults is not a fatal error. */
+ 	(void)update_defaults(ctx, nss->parse_tree, NULL, SETDEF_CMND, false);
+     }
+ 
diff --git a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
index e43a67a6ea..939fce7323 100644
--- a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
+++ b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
@@ -14,6 +14,11 @@ SRC_URI = "https://www.sudo.ws/dist/sudo-${PV}.tar.gz \
            file://CVE-2026-82474-regression_p3.patch \
            file://CVE-2026-82474-regression_p4.patch \
            file://CVE-2026-150135.patch \
+           file://CVE-2026-149763-01.patch \
+           file://CVE-2026-149763-02.patch \
+           file://CVE-2026-155025.patch \
+           file://CVE-2026-155918-01.patch \
+           file://CVE-2026-155918-02.patch \
            "
 
 PAM_SRC_URI = "file://sudo.pam"
-- 
2.47.3

