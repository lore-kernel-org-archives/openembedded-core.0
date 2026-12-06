Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.950.1796583581063120641
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:59:41 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=Tn9FaClu;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=6047; q=dns/txt;
  s=iport01; t=1796583581; x=1797793181;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ep1NNL/STPh9tHUbFtaC0qkR/fhq/Pp0F9qjWPA7/PM=;
  b=Tn9FaCluwpPEUJ0b722ekFEDAf2uQkUE4K3pFflL2hFkkjVgX/B/4MhH
   N9bwJ2jMwXsG/ToqAkKxvwH7a6nmTEcgvZ9mITrlvS/CuWxRPpHtjbWVA
   UfDO/9XkiDFm9IWhRnxtyZO1TKal8h3IMDlQ5Se7v8VIFRkV8IpKAHjcZ
   M0bxBD+aApVbrpHJRTux23vafaS7+QUC6Cpc7Xe+hfEiZhihuhW7/gAih
   7oeteBkINovJXWkGUFYG2g/Er/W4I548LXjjEatAnFNoVPSk3ewvOjhgK
   rqL8ydDp0K6KqRQ3uOiOdu0+cj/+IHZ1zTZbdW80MwUvyc2iOMN8gmXoK
   g==;
X-CSE-ConnectionGUID: octCwtcCSj2PYzOkzUEqkw==
X-CSE-MsgGUID: y90nJaSNQVKs8NTW+rTeaA==
X-IPAS-Result: =?us-ascii?q?A0BFAgD5rxVr/85K/pBaglmCV3VgQ0mWTZ4tgX4PAQEBD?=
 =?us-ascii?q?0QNBAEBhQWOJgImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBBwWBD?=
 =?us-ascii?q?hOGTw2QEgECASoLARgBLSwDAQJaIyGDAgGCdAMRujuBeTOBAYMKHwGBVNszA?=
 =?us-ascii?q?QsUAYE4hUKIJ10ZhH4nGxuBcoQJdoEFAYFbAogmBIIigQyBVBgGbYwGAoFIi?=
 =?us-ascii?q?XJIgR4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBK?=
 =?us-ascii?q?yZdASGBBoF2AoJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VD?=
 =?us-ascii?q?GcLGgVhCAINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQdmGA1IE?=
 =?us-ascii?q?Sw3FRkEPm4HlRqDDQsHLU4JCgEHJIFNBIEVknQHkkCBNZ9cCiiDe4wllTsaM?=
 =?us-ascii?q?6pzmQiOC5ZUhGuBaDyBWXAVgyIJShkPji4LC4NgiErGEScyAgkyAQEHAgcOA?=
 =?us-ascii?q?wuBaJACLXFgAQE?=
IronPort-Data: A9a23:k87bAalpqX1ZaIu7Jy3ubf/o5gzVJ0RdPkR7XQ2eYbSJt1+Wr1Gzt
 xIfDW/Ua6uJa2Hxfd4jOYyz9kwB7ZTVytEyS1Rp+C1nFFtH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+Zy31GONgWYubDtOs/zb8nuDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FYoT5s1oHWplz
 v5CEAEfSRORus+vw63uH4GAhux7RCXqFIoSoDRkiDreF/tjGc2FSKTR7tge1zA17ixMNa+CO
 4xDNGYpM0iGOUURUrsUIMpWcOOAinrydzRZuVu9rqss6G+Vxwt0uFToGISPIYTXGpQL9qqej
 nOXp2LbCyo8DeK80mqjzk3vnNPClAquDer+E5X9rJaGmma7wXQeDhATX1a3rfS1z0W5Qd93L
 00P5jFoqrA/8kGuRNTxUxC05nmesXYht8F4GuAgrQXIwa3O7kPBWy4PTyVKb5ots8peqSEW6
 2JlVujBXVRH2IB5g1rHnltIhVte4RQoEFI=
IronPort-HdrOrdr: A9a23:zkFVKKphxvJt19ZXXFANnZ4aV5odeYIsimQD101hICG9vPb2qy
 nIpoV/6faaslcssR0b9OxoW5PwI080i6QU3WB5B97LN2PbUQCTQr2Kg7GP/9SZIVycysdtkY
 F9bqN5FNr8SXJ+jcr8/U2ENuxI+qjizEht7t2uqUuEimpRGsZd0zs=
X-Talos-CUID: 9a23:WtGlGWzpvrmUPnPTbqaXBgUTEdwObWHW50zSeXeJG0FqWoC4UFyPrfY=
X-Talos-MUID: =?us-ascii?q?9a23=3A0jFObQ8rZLRFzvOWs3FO51aQf9Y5u6KMAXsrqKs?=
 =?us-ascii?q?loJmiCRMzIQuQhR3iFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,82,1794873600"; 
   d="scan'208";a="62305796"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 06 Dec 2026 18:59:38 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id 97AD01800020F;
	Sun,  6 Dec 2026 18:59:38 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 4AFFECC1611; Sun,  6 Dec 2026 10:59:37 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][PATCH] sudo: fix CVE-2026-82474 intercept regression
Date: Sun,  6 Dec 2026 10:59:34 -0800
Message-Id: <20261206185934.582880-1-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-05.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 18:59:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252129
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

The existing CVE backport can treat a failed execve or execveat as a
verification failure. It may end the traced process before the caller
can handle the syscall error.

Backport the upstream correction [1] and its i686/s390x build fix [2].
Both follow the CVE fix already merged in master [3].

Validation: all recipe patches applied to sudo 1.9.17p2 without fuzz.
The patched exec_ptrace.c compiled with intercept enabled.

[1] https://github.com/sudo-project/sudo/commit/3b1617ff2f17b962bdd1d1074bdccca030a9dbf6
[2] https://github.com/sudo-project/sudo/commit/1815241c464259564541cc6306e12f2763691d92
[3] https://github.com/openembedded/openembedded-core/commit/11ae01ba0d705f5b7e450eef0e25ecccb71723f0

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
 .../files/CVE-2026-82474-regression_p3.patch  | 72 +++++++++++++++++++
 .../files/CVE-2026-82474-regression_p4.patch  | 34 +++++++++
 meta/recipes-extended/sudo/sudo_1.9.17p2.bb   |  2 +
 3 files changed, 108 insertions(+)
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p3.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p4.patch

diff --git a/meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p3.patch b/meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p3.patch
new file mode 100644
index 0000000000..4fdeeccdce
--- /dev/null
+++ b/meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p3.patch
@@ -0,0 +1,72 @@
+From 3b1617ff2f17b962bdd1d1074bdccca030a9dbf6 Mon Sep 17 00:00:00 2001
+From: "Todd C. Miller" <Todd.Miller@sudo.ws>
+Date: Fri, 7 Aug 2026 13:35:23 -0600
+Subject: [PATCH] ptrace_verify_post_exec: if execve/execveat fails just
+ continue
+
+If the execve(2) or execveat(2) system calls fail, the process
+status will be SIGTRAP without PTRACE_EVENT_EXEC being set.  In
+this case, we can just continue and allow the program calling
+execve/execveat to handle the error.
+
+CVE: CVE-2026-82474
+Upstream-Status: Backport [https://github.com/sudo-project/sudo/commit/3b1617ff2f17b962bdd1d1074bdccca030a9dbf6]
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ src/exec_ptrace.c | 28 ++++++++++++++++++++++++++--
+ 1 file changed, 26 insertions(+), 2 deletions(-)
+
+diff --git a/src/exec_ptrace.c b/src/exec_ptrace.c
+index 8cb5996..2ee3dea 100644
+--- a/src/exec_ptrace.c
++++ b/src/exec_ptrace.c
+@@ -83,6 +83,16 @@ get_stack_pointer(struct sudo_ptrace_regs *regs)
+     }
+ }
+ 
++static inline int
++get_sc_retval(struct sudo_ptrace_regs *regs)
++{
++    if (regs->compat) {
++	return compat_reg_retval(regs->u.compat);
++    } else {
++	return reg_retval(regs->u.native);
++    }
++}
++
+ static inline void
+ set_sc_retval(struct sudo_ptrace_regs *regs, int retval)
+ {
+@@ -1723,7 +1733,7 @@ verify_execve_args(pid_t pid, struct sudo_ptrace_regs *regs,
+ 
+ /*
+  * Verify that the command executed matches the arguments we checked.
+- * Returns true on success and false on error.
++ * Returns true on success (or execve failure) and false on error.
+  */
+ static bool
+ ptrace_verify_post_exec(pid_t pid, struct sudo_ptrace_regs *regs,
+@@ -1758,7 +1768,21 @@ ptrace_verify_post_exec(pid_t pid, struct sudo_ptrace_regs *regs,
+ 	goto done;
+     }
+     if (status >> 8 != (SIGTRAP | (PTRACE_EVENT_EXEC << 8))) {
+-	sudo_warnx(U_("process %d unexpected status 0x%x"), (int)pid, status);
++	/* No PTRACE_EVENT_EXEC, did execve(2) fail? */
++	struct sudo_ptrace_regs newregs;
++	memset(&newregs, 0, sizeof(newregs));
++	if (!ptrace_getregs(pid, &newregs, regs->compat)) {
++	    sudo_warn(U_("unable to get registers for process %d"), (int)pid);
++	    goto done;
++	}
++	if (get_sc_retval(&newregs) != 0) {
++	    /* execve(2) failure, nothing to verify. */
++	    ret = true;
++	} else {
++	    /* should not happen */
++	    sudo_warnx(U_("process %d unexpected status 0x%x"), (int)pid,
++		status);
++	}
+ 	goto done;
+     }
+ 
diff --git a/meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p4.patch b/meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p4.patch
new file mode 100644
index 0000000000..88fca069ad
--- /dev/null
+++ b/meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p4.patch
@@ -0,0 +1,34 @@
+From 1815241c464259564541cc6306e12f2763691d92 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Alejandro=20L=C3=B3pez?= <allopez@redhat.com>
+Date: Wed, 16 Sep 2026 11:26:02 +0200
+Subject: [PATCH] Fix build on i686 and s390x
+
+In exec_ptrace.c the function get_sc_retval() is defined when
+SECCOMP_AUDIT_ARCH_COMPAT is declared, but not in its #else branch.
+Build fails on architectures falling in this branch.
+
+CVE: CVE-2026-82474
+Upstream-Status: Backport [https://github.com/sudo-project/sudo/commit/1815241c464259564541cc6306e12f2763691d92]
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ src/exec_ptrace.c | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/src/exec_ptrace.c b/src/exec_ptrace.c
+index 2ee3dea..b8743c9 100644
+--- a/src/exec_ptrace.c
++++ b/src/exec_ptrace.c
+@@ -235,6 +235,12 @@ get_stack_pointer(struct sudo_ptrace_regs *regs)
+     return reg_sp(regs->u.native);
+ }
+ 
++static inline int
++get_sc_retval(struct sudo_ptrace_regs *regs)
++{
++    return reg_retval(regs->u.native);
++}
++
+ static inline void
+ set_sc_retval(struct sudo_ptrace_regs *regs, int retval)
+ {
diff --git a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
index 6e99c45f17..5fb50c0a7d 100644
--- a/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
+++ b/meta/recipes-extended/sudo/sudo_1.9.17p2.bb
@@ -11,6 +11,8 @@ SRC_URI = "https://www.sudo.ws/dist/sudo-${PV}.tar.gz \
            file://CVE-2026-82474.patch \
            file://CVE-2026-82474-regression_p1.patch \
            file://CVE-2026-82474-regression_p2.patch \
+           file://CVE-2026-82474-regression_p3.patch \
+           file://CVE-2026-82474-regression_p4.patch \
            "
 
 PAM_SRC_URI = "file://sudo.pam"
-- 
2.35.6
