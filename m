Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24560.1798432649443497642
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 20:37:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=JE1W4fg8;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68220bec72=venkata.navuduri@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS4K3PZ2729023
	for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 20:37:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=/WV2aqfmW
	cZ5E9bKOJzrs/hAYRfLnP3sfUYomNw7Frg=; b=JE1W4fg8atuFeJENdNcj9usgf
	G5N8AKjrjQdcqkQ/8IThm3spCP8nU5QijSkQ5TqUfCoLH2jbl7EotH2lff2eCcUs
	V3tt3JL4HT1OZqceuvO1l54u2iDTJCAJ0zfABbE+eLuzchXgDOLETgV3ZfDEEYVw
	+FMNKEHManB0/+OUS0QTI5O0jUFu/kGCCR1ym1ebyzd6ebPM10BKEJAXr/1IgqXi
	KK7dXHC/GndqoJFd9UiNgT8+sYv52wzDVz3U3gVVOBm15XXeUP0o2i1hmiihIU3A
	eb/y6nLGvWKZZv033cd5qcT+jvmTjbwwONZZuNAgcZSQMhnXJl028bBZ7wJIA==
Received: from ala-exchng02.corp.ad.wrs.com (ala-exchng02.wrs.com [128.224.246.37])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jtdyj104t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 20:37:28 -0800 (PST)
Received: from ala-p2exch02.corp.ad.wrs.com (10.11.226.102) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Sun, 27 Dec 2026 20:37:27 -0800
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-p2exch02.corp.ad.wrs.com (10.11.226.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 27 Dec 2026 20:37:27 -0800
Received: from oak-lpgbuild12.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Sun, 27 Dec 2026 20:37:27 -0800
From: Venkata Adhitya Navuduri <Venkata.Navuduri@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <Randy.MacLeod@windriver.com>,
        Venkata Adhitya Navuduri
	<Venkata.Navuduri@windriver.com>
Subject: [PATCH] coreutils: upgrade 9.12 -> 9.13
Date: Mon, 28 Dec 2026 04:37:25 +0000
Message-ID: <20261228043725.68735-1-Venkata.Navuduri@windriver.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 2EwMN58MPVNXMCulureFjuOHyTCmaWnw
X-Authority-Analysis: v=2.4 cv=Cbidd7rl c=1 sm=1 tr=0 ts=6b31e788 cx=c_pps
 a=Lg6ja3A245NiLSnFpY5YKQ==:117 a=Lg6ja3A245NiLSnFpY5YKQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=iKiJcTA2PjBS6x5JeXcw:22 a=mDV3o1hIAAAA:8 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8
 a=BCVRRYYnAAAA:8 a=HBIzq_mHRPzIkjn2IPMA:9 a=FdTzh2GWekK77mhwV6Dw:22
 a=Yfo1nd69h7ycsZ8reatu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAxNyBTYWx0ZWRfX/LQlbPJREvaY
 rKnhCv8htNl7XdpNvM1GZuEAwAmxZ6Sx2riDl0uoHg9FtO4knTdvV+jZ92sZ6wW3tf2jFD71w1O
 rLjeK4VffDmhknppPr5lQVdJdXVvtvNBqY4Fvn+v/CFOzp8dXL6okFhLtKuT1NymjCCvyjAmNJf
 fHTSgIN46Zm0cwdTVbLQ98GgnQL90EBVsRkKTtQI+5ujv5mJQ/7BjLYk2Eb2AVcdQQo2Hwx1K/e
 GeNzkck5+ayvN88IikawFOs1t8hzYWfKgSFeGAZylqi5BIZPC4QVUnwhd5uHEzlo+ISKGrxtvQa
 Tl6x/g1EFDNo26y8dxbHC4cDNsZ93EFoGIEW+XSCPWfQATNCAjuXoDzf50iz2mZAy4KmBo9jvzK
 UJanocrfblTjCj+6eQ3n+KasoJaHnWvkN1kP+BUueiWjA8PE6/HRAd5CXSGtyVWKCUpq3OIySHr
 3DdCgsgXqV6vUe5YD0g==
X-Proofpoint-ORIG-GUID: 2EwMN58MPVNXMCulureFjuOHyTCmaWnw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAxNyBTYWx0ZWRfXwFjUxHF0t1M6
 8NeIXZQ6uQNAmajNj+kOtnN59XIqPgx1cRKfbp75vPnOREQitn3hKMQ9u7GF9kfiGeL2xvyZobv
 GxAXgsqeEKVvFaHvPEF9ozFcrbAqcdaqfiUuQkag0QUMYfU9aB/8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 phishscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280017
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 04:37:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253727
Content-Type: text/plain; charset="utf-8"

Release notes:
https://lists.gnu.org/archive/html/coreutils-announce/2026-12/msg00000.html

Drop 782a1e5bc2090212273bb731dceee2cc2a071e54.patch, as it is
included in 9.13.

Tested on qemux86-64 with core-image-minimal: env and ls report 9.13,
and env quotes values only when writing to a terminal.
coreutils-native also builds.

Signed-off-by: Venkata Adhitya Navuduri <Venkata.Navuduri@windriver.com>
---
 ...1e5bc2090212273bb731dceee2cc2a071e54.patch | 208 ------------------
 .../{coreutils_9.12.bb => coreutils_9.13.bb}  |   3 +-
 2 files changed, 1 insertion(+), 210 deletions(-)
 delete mode 100644 meta/recipes-core/coreutils/coreutils/782a1e5bc2090212273bb731dceee2cc2a071e54.patch
 rename meta/recipes-core/coreutils/{coreutils_9.12.bb => coreutils_9.13.bb} (98%)

diff --git a/meta/recipes-core/coreutils/coreutils/782a1e5bc2090212273bb731dceee2cc2a071e54.patch b/meta/recipes-core/coreutils/coreutils/782a1e5bc2090212273bb731dceee2cc2a071e54.patch
deleted file mode 100644
index 06d8e62b11..0000000000
--- a/meta/recipes-core/coreutils/coreutils/782a1e5bc2090212273bb731dceee2cc2a071e54.patch
+++ /dev/null
@@ -1,208 +0,0 @@
-From 782a1e5bc2090212273bb731dceee2cc2a071e54 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?P=C3=A1draig=20Brady?= <P@draigBrady.com>
-Date: Tue, 15 Sep 2026 20:26:28 +0100
-Subject: [PATCH] env,printenv: only quote when outputting to terminals
-
-To support albeit non-robust but existing use cases like:
-
-  env | grep SPARK_JAVA_OPT_ | sort -t_ -k4 -n |
-   sed 's/[^=]*=\(.*\)/\1/g' > java_opts.txt
-  readarray -t SPARK_EXECUTOR_JAVA_OPTS < java_opts.txt
-  ...
-  CMD=("${JAVA_HOME}/bin/java" "${SPARK_EXECUTOR_JAVA_OPTS[@]}" ...)
-
-* src/env.c (main): Restrict quoting to terminals.
-* src/printenv.c (main): Likewise.
-* tests/env/env.sh: Adjust accordingly.
-* tests/misc/printenv.sh: Likewise.
-* doc/coreutils.texi: Likewise.
-
-Link: https://github.com/coreutils/coreutils/issues/355
-
-Upstream-Status: Backport [https://github.com/coreutils/coreutils/commit/782a1e5bc2090212273bb731dceee2cc2a071e54.patch]
----
- doc/coreutils.texi     | 16 ++++++----------
- src/env.c              |  2 +-
- src/printenv.c         |  2 +-
- tests/env/env.sh       | 31 +++++++------------------------
- tests/misc/printenv.sh | 40 ++++------------------------------------
- 5 files changed, 19 insertions(+), 72 deletions(-)
-
-diff --git a/doc/coreutils.texi b/doc/coreutils.texi
-index b769e64c17..9d78885112 100644
---- a/doc/coreutils.texi
-+++ b/doc/coreutils.texi
-@@ -15519,13 +15519,9 @@ The program accepts the following option.  Also see @ref{Common options}.
- 
- @end table
- 
--If no @var{variable}s are specified, @command{printenv} quotes
-+If standard output is a terminal @command{printenv} quotes
- environment variables and their values using the @samp{shell-escape}
--style.  If @var{variable}s are specified, @command{printenv} only quotes
--their values using the @samp{shell-escape} style if standard output is a
--terminal.
--
--The environment variable @env{QUOTING_STYLE}
-+style by default. The environment variable @env{QUOTING_STYLE}
- specifies the quoting style.  Valid quoting styles are:
- @quotingStyles
- 
-@@ -17497,10 +17493,10 @@ If no command name is specified following the environment
- specifications, the resulting environment is printed.  This is like
- specifying the @command{printenv} program.
- 
--The printed environment variables and their values are quoted using the
--@samp{shell-escape} style.   The environment variable
--@env{QUOTING_STYLE} specifies the quoting style.  Valid quoting styles
--are:
-+If standard output is a terminal, the printed environment variables
-+and their values are quoted using the @samp{shell-escape} style by default.
-+The environment variable @env{QUOTING_STYLE} specifies the quoting style.
-+Valid quoting styles are:
- @quotingStyles
- 
- For some examples, suppose the environment passed to @command{env}
-diff --git a/src/env.c b/src/env.c
-index e646cba96d..8fff89e72f 100644
---- a/src/env.c
-+++ b/src/env.c
-@@ -1113,7 +1113,7 @@ main (int argc, char **argv)
- 
-   /* Get the value from QUOTING_STYLE before unsetting environment
-      variables.  */
--  if (!opt_nul_terminate_output)
-+  if (!opt_nul_terminate_output && isatty (STDOUT_FILENO))
-     {
-       int qs = getenv_quoting_style ();
-       if (qs < 0)
-diff --git a/src/printenv.c b/src/printenv.c
-index dba87f373f..00ca29f55b 100644
---- a/src/printenv.c
-+++ b/src/printenv.c
-@@ -113,7 +113,7 @@ main (int argc, char **argv)
-   bool quote_output = false;
-   idx_t const n_args = argc - optind;
- 
--  if (!opt_nul_terminate_output && (n_args <= 0 || isatty (STDOUT_FILENO)))
-+  if (!opt_nul_terminate_output && isatty (STDOUT_FILENO))
-     {
-       int qs = getenv_quoting_style ();
-       if (qs < 0)
-diff --git a/tests/env/env.sh b/tests/env/env.sh
-index be822e3460..8853e01633 100755
---- a/tests/env/env.sh
-+++ b/tests/env/env.sh
-@@ -91,18 +91,14 @@ EOF
- compare exp out || fail=1
- 
- # env shouldn't care what encoding name or value is
--cat <<\EOF >exp || framework_failure_
--NON_UTF8_TEST=''$'\240'
--EOF
-+printf 'NON_UTF8_TEST=\240\n' > exp || framework_failure_
- env $(printf 'NON_UTF8_TEST=\240') env > all || fail=1
- grep '^NON_UTF8_TEST' all | LC_ALL=C sort > out || framework_failure_
- compare exp out || fail=1
- 
--cat <<\EOF >exp || framework_failure_
--'NON_UTF8_TEST'$'\240'=1
--EOF
-+printf 'NON_UTF8_TEST\240=1\n' > exp || framework_failure_
- env $(printf 'NON_UTF8_TEST\240=1') env > all || fail=1
--grep "^'NON_UTF8_TEST" all | LC_ALL=C sort > out || framework_failure_
-+grep "^NON_UTF8_TEST" all | LC_ALL=C sort > out || framework_failure_
- compare exp out || fail=1
- 
- # PATH modifications affect exec.
-@@ -193,29 +189,16 @@ EOF
- compare err_exp err || fail=1
- done
- 
--# QUOTING_STYLE affects redirected output.
--cat <<\EOF >exp-noargs-literal || framework_failure_
--a b=c d
--EOF
--cat <<\EOF >exp-noargs-shell || framework_failure_
--'a b'='c d'
--EOF
--tr "'" '"' <exp-noargs-shell >exp-noargs-c || framework_failure_
--for qs in literal shell c; do
-+# QUOTING_STYLE does not affect redirected output.
-+printf '%s\n' 'a b=c d' > exp || framework_failure_
-+for qs in literal shell-always invalid; do
-   env -i PATH="$PATH" QUOTING_STYLE=$qs 'a b'='c d' \
-     env >out-t 2>err || fail=1
-   grep -vE '^["'"'"']?'\
- '(__CF_USER_TEXT_ENCODING|QUOTING_STYLE|(LD_ORIGIN_)?PATH)["'"'"']?=' \
-     out-t >out || framework_failure_
--  compare exp-noargs-$qs out || fail=1
-+  compare exp out || fail=1
-   compare /dev/null err || fail=1
- done
- 
--# Check the behavior with an invalid value for QUOTING_STYLE.
--printf 'env: ignoring invalid value of environment variable %s\n' \
--  "QUOTING_STYLE: 'invalid'" >exp || framework_failure_
--env QUOTING_STYLE=invalid env >out 2>err || fail=1
--grep '^QUOTING_STYLE=invalid$' out || fail=1
--compare exp err || fail=1
--
- Exit $fail
-diff --git a/tests/misc/printenv.sh b/tests/misc/printenv.sh
-index b8c3696c40..33ad6cc51f 100755
---- a/tests/misc/printenv.sh
-+++ b/tests/misc/printenv.sh
-@@ -80,48 +80,16 @@ compare exp out || fail=1
- returns_ 1 env a=b=c printenv a=b > out || fail=1
- compare /dev/null out || fail=1
- 
--# QUOTING_STYLE affects redirected output.
--cat <<\EOF >exp-noargs-literal || framework_failure_
--a b=c d
--EOF
--cat <<\EOF >exp-arg-literal || framework_failure_
--c d
--EOF
--cat <<\EOF >exp-args-literal || framework_failure_
--c d
--c d
--EOF
--cat <<\EOF >exp-noargs-shell || framework_failure_
--'a b'='c d'
--EOF
--cp exp-arg-literal exp-arg-shell &&
--cp exp-args-literal exp-args-shell || framework_failure_
--for t in noargs arg args; do
--  tr "'" '"' <exp-$t-shell >exp-$t-c || framework_failure_
--done
--for qs in literal shell c; do
-+# QUOTING_STYLE does not affect redirected output.
-+printf '%s\n' 'a b=c d' > exp || framework_failure_
-+for qs in literal shell-always invalid; do
-   env -i PATH="$PATH" QUOTING_STYLE=$qs 'a b'='c d' \
-     printenv >out-t 2>err || fail=1
-   grep -vE '^["'"'"']?'\
- '(__CF_USER_TEXT_ENCODING|QUOTING_STYLE|(LD_ORIGIN_)?PATH)["'"'"']?=' \
-     out-t >out || framework_failure_
--  compare exp-noargs-$qs out || fail=1
--  compare /dev/null err || fail=1
--  env -i PATH="$PATH" QUOTING_STYLE=$qs 'a b'='c d' \
--    printenv 'a b' >out 2>err || fail=1
--  compare exp-arg-$qs out || fail=1
--  compare /dev/null err || fail=1
--  env -i PATH="$PATH" QUOTING_STYLE=$qs 'a b'='c d' \
--    printenv 'a b' 'a b' >out 2>err || fail=1
--  compare exp-args-$qs out || fail=1
-+  compare exp out || fail=1
-   compare /dev/null err || fail=1
- done
- 
--# Check the behavior with an invalid value for QUOTING_STYLE.
--printf 'printenv: ignoring invalid value of environment variable %s\n' \
--  "QUOTING_STYLE: 'invalid'" >exp || framework_failure_
--env QUOTING_STYLE=invalid printenv >out 2>err || fail=1
--grep '^QUOTING_STYLE=invalid$' out || fail=1
--compare exp err || fail=1
--
- Exit $fail
diff --git a/meta/recipes-core/coreutils/coreutils_9.12.bb b/meta/recipes-core/coreutils/coreutils_9.13.bb
similarity index 98%
rename from meta/recipes-core/coreutils/coreutils_9.12.bb
rename to meta/recipes-core/coreutils/coreutils_9.13.bb
index 78c71e8732..e46b7b7aa3 100644
--- a/meta/recipes-core/coreutils/coreutils_9.12.bb
+++ b/meta/recipes-core/coreutils/coreutils_9.13.bb
@@ -14,11 +14,10 @@ DEPENDS:class-native = ""
 inherit autotools gettext texinfo
 
 SRC_URI = "${GNU_MIRROR}/coreutils/${BP}.tar.xz \
-           file://782a1e5bc2090212273bb731dceee2cc2a071e54.patch \
            file://remove-usr-local-lib-from-m4.patch \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "a480198559733e9b3da999e90543ac6f888a2caa544d8d664c5a1f17e528e210"
+SRC_URI[sha256sum] = "10eecd69e248a3c78c8103acbedb28eaa40e8d411f0f2bc779ba1c016daa78f9"
 
 CVE_PRODUCT = "gnu:coreutils"
 
