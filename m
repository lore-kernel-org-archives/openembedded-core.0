Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8837.1797647092306272786
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:24:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mvJw3JC0;
 spf=pass (domain: gmail.com, ip: 209.85.219.53, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-91c847584b8so13221786d6.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647091; x=1798251891; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TObjtRFsSylOrZBTiEDynDV+Ch10KSxIeIDdExm/C3k=;
        b=mvJw3JC0RSZ4EBoRWAoqCQiTibpWPRO/LI2lTUjFyJNA7Tx8GJW02v81vEkyhjWoOW
         SjVSmBdz2ckt3X+uToTw2SFmoc8iqpFH5Loti3mENJMN4HbUNSVtbrVgLX5d+4PZksE6
         kYcVa3ZYE/g8CjKhCYsQWClEg2/6KT4BJ9LQmZn2bB+ktNhh6VPaD8sTQ2nOzfZQEfzB
         zwkGezepsloOYqS+Po2a66+KqX9guFDKD4Sm7HUz/978EGBJH1Se+kV1jtqX3ks0ikG2
         7rTuVoqWaZZikSW2g2Dp6sgOD7XUEsAAjLuTrVnfg7pyfaGnvHcMP4BolEtAVSwSGegR
         zvGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647091; x=1798251891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TObjtRFsSylOrZBTiEDynDV+Ch10KSxIeIDdExm/C3k=;
        b=bsS5gU5WrHGpIYTdUnrcjzDglBdcpC3ZCHkNxcBmPSQDwIrE6e1W3rMjhmGHDFKnzM
         gG2Il7VQrZubYYhprzt4luBtwEiBslHm1YEn5KRZOb7hqY/P2df4lalsvLXv55pOcNK+
         FrYy2nCyt3tQYGT174+eMmaRpGNdzCtjML+SsecoJha0vYxZAGOzjyQsyVg/ejgsT+Zw
         jDuM6V2SgwyVndFnZEbOItizbAWFF+/DjKcd3WEQF3vd45GqlEJaYPnT3ohHpOE11E8w
         1kbBpYgReLxzMm5okPdx5Rx+3R0V/EYRj8DnNBFSLm2vCAeuvMztU09QUA5OIStY7NtJ
         BV0A==
X-Gm-Message-State: AB4q+uGr7ALjVICyeyfuc1i3HQOodYA9iKzsO20Q5PfW88VfLCU+bVOK
	nUd9gK8I0BauVUENILEuU7D7XBtQRQIALNR8z7NDKiCfZ/n3/JGFFAh2wPPlMovF
X-Gm-Gg: AZFdTZdzvg/qg2asJu6g6aiiUSxE2tgYIsRiuEWf97P1kWbTp9+rftp87iIHXCpBlns
	gm3OaECU79eY0XBuF/N1IUIG5Xf+4NSrxKcghGNnI0O55NGSteAywAv9ncOS9yUo63lJlQOndAP
	ZT8/LUkiZ8z+667oUl+a2QZonHkIjPnd6t7D9PHNxhlpMdDyghZ+Z2ErIHJH+GcoDPtrRYMSo9q
	iH3+uVLTGbGGohL9menoNhwA7F93njLlOJVEGibfbqjTtDZN5SBATIZCv6yxZ9SnicvEo2QGdVG
	M+AIqykW2dWeWuzklE9mLs16rdGqLEoyRVaecs3VQQkajHRmI84OPlKzUxflm2W+EpifVqPPPeb
	ac/Mxsa8+J+w0VTqOE89SpxeXkl+IMJWUIsQXw5881DF6EVIZxjBTUrrKSB3AhCzgrfYdiC8djf
	WzYGek+PXTryLEYM4mT0spLDndxKGhsFXzLFjxY6hSo44eWOnPKe3FGG0gnPoDGeuhme2WSVeHB
	P5eM5shIVjb6+vansq799CvovOTYdE8zIRxfFgGmf0ySFZRqtPYPiA+JZ6Xtm6VnBTCiSYNWCoo
	ZNqw8/TBh9NGU5fj46j65c/5AMccJ3RJihtETpbUxzT18kwup7/dh1lutSV4TinFBtgWC/ENFLZ
	z98Z7EOGE7r2z6MbmtMaCekiiJyDWajhuhdfWBSTYgEELK8d8SkZW+WeQtz99LUu6yDfueBIL6k
	CK0kjLS8DDGGi+4+9rKS85UUxYfyBTV5GLcKYXOQGiTKbWXCo08ZBc3CsI4n8lLiRk
X-Received: by 2002:a05:6214:27c6:b0:924:436b:3da1 with SMTP id 6a1803df08f44-924699fb5f4mr36205486d6.15.1797647091092;
        Fri, 18 Dec 2026 18:24:51 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm2752126d6.10.2026.12.18.18.24.50
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:24:50 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/4] kernel-yocto: log kern-tools stderr when the tools succeed
Date: Fri, 18 Dec 2026 21:24:44 -0500
Message-ID: <20261219022445.3045345-4-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219022445.3045345-1-bruce.ashfield@gmail.com>
References: <20261219022445.3045345-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:25:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253341
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Since stderr is captured from subprocess.check_output() (600b6c7eba
"kernel-yocto.bbclass: capture stderr from subprocess.check_output()"),
it is only reported when a tool fails. Before that, the tools' stderr
went to the task log. On success it is now dropped, which loses the
run-time warnings symbol_why.py and the other kern-tools print there
(defaults applied, missing classifiers, ...), while stdout holds the
analysis results the class writes out.

Add kernel_tools_output(), which runs the command, is fatal with stdout
and stderr in the message on a non-zero exit (as before), and logs any
stderr with bb.note() on success. Use it for the seven kgit, scc and
symbol_why.py calls, replacing the per-call try/except.

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/classes-recipe/kernel-yocto.bbclass | 48 ++++++++++--------------
 1 file changed, 20 insertions(+), 28 deletions(-)

diff --git a/meta/classes-recipe/kernel-yocto.bbclass b/meta/classes-recipe/kernel-yocto.bbclass
index 31272eb625..6dc4c281ac 100644
--- a/meta/classes-recipe/kernel-yocto.bbclass
+++ b/meta/classes-recipe/kernel-yocto.bbclass
@@ -522,6 +522,19 @@ do_config_analysis[depends] += "kern-tools-native:do_populate_sysroot"
 CONFIG_AUDIT_FILE ?= "${WORKDIR}/config-audit.txt"
 CONFIG_ANALYSIS_FILE ?= "${WORKDIR}/config-analysis.txt"
 
+# Run a kern-tools command and return its stdout. A non-zero exit is
+# fatal, with the command's stdout and stderr in the message. On success
+# the tools can still print run-time warnings on stderr, so log them
+# rather than dropping them.
+def kernel_tools_output(cmd, errmsg, **kwargs):
+    import subprocess
+    p = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, **kwargs)
+    if p.returncode != 0:
+        bb.fatal("%s when running '%s': %s\n%s" % (errmsg, " ".join(cmd), p.stdout, p.stderr))
+    if p.stderr:
+        bb.note("'%s' reported:\n%s" % (" ".join(cmd), p.stderr))
+    return p.stdout
+
 python do_config_analysis() {
     import re, string, sys, subprocess
 
@@ -547,18 +560,12 @@ python do_config_analysis() {
     for c in config:
         for action in ["analysis","audit"]:
             if action == "analysis":
-                try:
-                    analysis = subprocess.check_output(['symbol_why.py', '--dotconfig',  '{}'.format( d.getVar('B') + '/.config' ), '--blame', c], cwd=s, stderr=subprocess.PIPE, text=True, env=env)
-                except subprocess.CalledProcessError as e:
-                    bb.fatal( "config analysis failed when running '%s': %s\n%s" % (" ".join(e.cmd), e.output, e.stderr))
+                analysis = kernel_tools_output(['symbol_why.py', '--dotconfig',  '{}'.format( d.getVar('B') + '/.config' ), '--blame', c], "config analysis failed", cwd=s, env=env)
 
                 outfile = d.getVar( 'CONFIG_ANALYSIS_FILE' )
 
             if action == "audit":
-                try:
-                    analysis = subprocess.check_output(['symbol_why.py', '--dotconfig',  '{}'.format( d.getVar('B') + '/.config' ), '--summary', '--extended', '--sanity', c], cwd=s, stderr=subprocess.PIPE, text=True, env=env )
-                except subprocess.CalledProcessError as e:
-                    bb.fatal( "config analysis failed when running '%s': %s\n%s" % (" ".join(e.cmd), e.output, e.stderr))
+                analysis = kernel_tools_output(['symbol_why.py', '--dotconfig',  '{}'.format( d.getVar('B') + '/.config' ), '--summary', '--extended', '--sanity', c], "config analysis failed", cwd=s, env=env)
 
                 outfile = d.getVar( 'CONFIG_AUDIT_FILE' )
 
@@ -593,10 +600,7 @@ python do_kernel_configcheck() {
     # passed a valid meta-series for processing
     kmeta = d.getVar("KMETA")
     if not kmeta or not os.path.exists('{}/{}'.format(s,kmeta)):
-        try:
-            kmeta = subprocess.check_output(['kgit', '--meta'], cwd=d.getVar('S'), stderr=subprocess.PIPE, text=True).rstrip()
-        except subprocess.CalledProcessError as e:
-            bb.fatal( "configcheck failed: %s\n%s" % (e.output, e.stderr))
+        kmeta = kernel_tools_output(['kgit', '--meta'], "configcheck failed", cwd=d.getVar('S')).rstrip()
 
     env = os.environ.copy()
     env['PATH'] = "%s:%s%s" % (d.getVar('PATH'), s, "/scripts/util/")
@@ -610,10 +614,7 @@ python do_kernel_configcheck() {
     if 'clang' in toolchain:
         env['CLANG_FLAGS'] = " -fintegrated-as"
 
-    try:
-        configs = subprocess.check_output(['scc', '--configs', '-o', s + '/.kernel-meta'], stderr=subprocess.PIPE, text=True, env=env)
-    except subprocess.CalledProcessError as e:
-        bb.fatal( "Cannot gather config fragments for audit: %s\n%s" % (e.output, e.stderr))
+    configs = kernel_tools_output(['scc', '--configs', '-o', s + '/.kernel-meta'], "Cannot gather config fragments for audit", env=env)
 
     config_check_visibility = int(d.getVar("KCONF_AUDIT_LEVEL") or 0)
     bsp_check_visibility = int(d.getVar("KCONF_BSP_AUDIT_LEVEL") or 0)
@@ -629,10 +630,7 @@ python do_kernel_configcheck() {
        extra_params = "--classify"
 
     # category #1: mismatches
-    try:
-        analysis = subprocess.check_output(['symbol_why.py', '--dotconfig',  '{}'.format( d.getVar('B') + '/.config' ), '--mismatches', extra_params], cwd=s, stderr=subprocess.PIPE, env=env, text=True )
-    except subprocess.CalledProcessError as e:
-        bb.fatal( "config analysis failed when running '%s': %s\n%s" % (" ".join(e.cmd), e.output, e.stderr))
+    analysis = kernel_tools_output(['symbol_why.py', '--dotconfig',  '{}'.format( d.getVar('B') + '/.config' ), '--mismatches', extra_params], "config analysis failed", cwd=s, env=env)
 
     if analysis:
         outfile = "{}/{}/cfg/mismatch.txt".format( s, kmeta )
@@ -651,10 +649,7 @@ python do_kernel_configcheck() {
     extra_params = ""
     if bsp_check_visibility > 1:
         extra_params = "--strict"
-    try:
-        analysis = subprocess.check_output(['symbol_why.py', '--dotconfig',  '{}'.format( d.getVar('B') + '/.config' ), '--invalid', extra_params], cwd=s, stderr=subprocess.PIPE, env=env, text=True )
-    except subprocess.CalledProcessError as e:
-        bb.fatal( "config analysis failed when running '%s': %s\n%s" % (" ".join(e.cmd), e.output, e.stderr))
+    analysis = kernel_tools_output(['symbol_why.py', '--dotconfig',  '{}'.format( d.getVar('B') + '/.config' ), '--invalid', extra_params], "config analysis failed", cwd=s, env=env)
 
     if analysis:
         outfile = "{}/{}/cfg/invalid.txt".format(s,kmeta)
@@ -670,10 +665,7 @@ python do_kernel_configcheck() {
                 warnings_detected = True
 
     # category #3: redefined options (this is pretty verbose and is debug only)
-    try:
-        analysis = subprocess.check_output(['symbol_why.py', '--dotconfig',  '{}'.format( d.getVar('B') + '/.config' ), '--sanity'], cwd=s, stderr=subprocess.PIPE, env=env, text=True)
-    except subprocess.CalledProcessError as e:
-        bb.fatal( "config analysis failed when running '%s': %s\n%s" % (" ".join(e.cmd), e.output, e.stderr))
+    analysis = kernel_tools_output(['symbol_why.py', '--dotconfig',  '{}'.format( d.getVar('B') + '/.config' ), '--sanity'], "config analysis failed", cwd=s, env=env)
 
     if analysis:
         outfile = "{}/{}/cfg/redefinition.txt".format(s,kmeta)
-- 
2.43.0

