Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6664.1796809667172441140
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:47:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=r5EL+OYH;
 spf=pass (domain: est.tech, ip: 52.101.72.23, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y7e8SXXoUu6M/uAmMEUvF8A1dqqGufaJnbbZkoX1y5mRW87hMpmpB/pOVj4aSXG2RGWJmOdO58R2D7iSmO/Cx+/UROPiA2rlqbLk2P09+M5x/QKfliFtUxkf5l0H6WcKOJpxcDDXBN5LBiDRk1tR8+4REvcbzgl/WEhL/LRD9+4a1uBdNUTxCBUJKJkVo/uYizFug2dWyg+ujqNBW2TSl7AAg4PnLWAO29o3rvRT7vPYQQrXfKeC/QrpORoGe6khhhI+WlTE5VphBKYIlJWUTw8NA+qATpcqz00sDnbjBlpCkJqSQ9VsalHYlJ568ajzdoj/ko9TUOrhwfqcWnr1SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AWFsKJ6dgV+Fd1qCHgRwqbW32kPYq1RxjOrCxVgdmh8=;
 b=wsiPqX01QxbrVnNGXURLDz7au+UkbqEVy6RA3K95Grv3SOPbLySM0/Emg4eeazG5AfDW4MBUcBqEBYKzhcffY+BYjUjK9zr5iNmSlnHF8hBnxwvNKxLsPzNTAWnkBP0nOJB7rcbNc1OwJ9LWjIjjHKT5aeRyZNsmPPV1ODYDKC7w4qPRRNR4soj0HPgjosgn3aUhcOpAHpWC9eCRqHKLY/fDP/LVeLBHytWQfWqCdP9BGzPBY1qpnXebVYP1GXB5kq6kKdnR119E0IyUAWoPn7vXQUfXJ0+qNzogr39dQP6KSbzdkfNL1avlumh14ND38fKKtvyHcEIcyCgPvqKNDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AWFsKJ6dgV+Fd1qCHgRwqbW32kPYq1RxjOrCxVgdmh8=;
 b=r5EL+OYHXf0/RWUSqaS4UTLZBBl1iO2vn54S2am1g2sivCJp9Wy/f9OiCgFmvBP5E367iWQrtEEjhTgetADutp7KKRASQk7CWQ2d6gT88hNN7mLGvFLCrf1CbMNnNlqv9p5TtHdY7xNQLdTTq+zlA/90gfafu8atVeOVUG1dH//WN9u/JaopgfD4fSzILyNQ/zNRELlXtQMBfp6RWfXoO/J+x2yA2IfYzT3qaIl+EFsUpZaABnsdIZNUF8rQEhHkVyePs9VEQh4aOJRPxPcvUCeGcmVYlwJRJN8NXLbNNKqNyqT2sD4PK/PDjgswREhBRE1Loj36E818IbyTdvucQA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DBBP189MB1258.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 09:47:43 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:47:43 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 1/5] classes/ptest-skip-executable: support skipping individual ptest executables
Date: Wed,  9 Dec 2026 10:47:36 +0100
Message-ID: <20261209094740.36789-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
References: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0162.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DBBP189MB1258:EE_
X-MS-PublicTrafficType: Email
client-request-id: 52e62faf-c1f5-401d-ba24-991971623f38
request-id: faafc8f3-0ff4-404a-41f8-08df55d97890
X-MS-Office365-Filtering-Correlation-Id: faafc8f3-0ff4-404a-41f8-08df55d97890
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|11063799006|56012099006|18002099003|22082099003|3023799007|260925022911599003|10067099003|261022105027099003|260925021311599003|260925021911599003|261026121527099003|261026140227099003|261022113327099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Oi6rIB7m+IAAL7vJ81DYGvCaf9P64J8l9IjEEO0FaoX+PvII0QhlAzP1Ie/zUvVzYRalX9SzUEptZUMLMyPqig110KThapgaKZzuM96Sq6y7AhMxabrFBRVUCH7TDgSFEDSnadiA7CKq57y3LfHl3GR8iPh4B8wnwmU0ew8XAqf8O9OSOn+nb/qZTLL7v7qGruwNnLFmC9qsUQlJtMWaZQCzkTRwOYUBWNe7x3skSkz6x9x4mpIfp5ryihyad/mfiacywvDURGgozPHkIt8V2knFNtvWoApSwvjHrhj9zGodaaJOKO4R3FGVy7M7PhPJCXfC9k9tTzmmYIVd9dyuHyegyzKCL7hhm9OgdiRityrhpTFwL2ybAGvkDma9KGxXkNFffu6n6K210sta25tfaLg7KIdNos32pVFY2JUzqmVEViY91dtfjtSGmyvt0JBmP8PvTWXs7Uuw/NUXQwZeCBoPuh3sM8hxBd5LbNPZ1JPQC4703BfjmrwbgW8Pyp9rso3O5pfPNu9Ogrr+gN/xhaMiAEO/uw30BSB2J8JWtEGP3mHIkCPGfWwKl894eEalBHOmYwOIpffyfEjoDaBTficw7ZVJelG6BJ/Xpi9ukVjU3iIrQ4i1s7k9IN29ifMw9J18KV97k9GtzMXClEAFGcji4yrBvc1NmTHfxIhV3XA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(11063799006)(56012099006)(18002099003)(22082099003)(3023799007)(260925022911599003)(10067099003)(261022105027099003)(260925021311599003)(260925021911599003)(261026121527099003)(261026140227099003)(261022113327099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?43YHgM6R12S1LS1BqggV1lZp4FLliTUKalYwV4Rs4BDS5jMD9Ltv1tZVJj3w?=
 =?us-ascii?Q?qCKEN1uGGuI2BNFb0039PHFy+Z+msw1bb3vdkznhNEya67VQkHHWiWTeLxtr?=
 =?us-ascii?Q?T08m4osVIiakc0PUZWTUQuVV5MaDgnl18wsv3zuTHS6e913BBNF7ypZ2Nd8u?=
 =?us-ascii?Q?wTqAVGkZOC1/0H+oeooQe2ViBYUPkyNZCsqpM1Oq/Vln+yQ+kRm6m24VrNnb?=
 =?us-ascii?Q?oC1Vs42Zc0qKKT4oDBQQJTkCMMaCQzdN8HUZOMmIs/XDhzHxO/lij9SkTyMc?=
 =?us-ascii?Q?hYpWShnJEwKMKDsHP6CveTyzd70jYYdIF9GEUi33Do7+3RprfkrH6TxWIdo0?=
 =?us-ascii?Q?+n51kdBAn/ZakOJ4dIk7MmRk4U8Vacn9F+nYAOLshZ4+lIITE7UONbdqjyCc?=
 =?us-ascii?Q?gCIdu5fOo/wyFhwV4jDwelPNJEzkD35tqISqSwN5JABITI55LmCX4M/th9NW?=
 =?us-ascii?Q?/EQa8cXh8jlrFMtH9XxoXXkVYRcH/3k5Z3kgpLv304v4tnzflodn0jZ/TfaH?=
 =?us-ascii?Q?tfOwwgjfCFDBXs9PiKF3ulSpfHiB8lGOnByJTSuO/UTDmEphVGOosO/pHQoE?=
 =?us-ascii?Q?+XMNlIMjWyqKu7ouORYMfrpz2RtkSi3ZVbf8ouHi4XctSNfxbbaSScspDb46?=
 =?us-ascii?Q?s0HFt/yVTM9ie9NskGTV0aNeuAXC3o3/852LLhIp2d9wieSRkKFE3pRtftdg?=
 =?us-ascii?Q?xluUzeImoZqNx4siCTPUyF1ZJ0QwTc+li4Bax+IG6rTMlV9QMd8zkuJMpZeG?=
 =?us-ascii?Q?4L25eiSiBq2eTqLYOAp5Tj4WQJwJ+odHEhCKz9fbAiGLYZgnZeEsSlUzTaZt?=
 =?us-ascii?Q?E2lxpHGf9zm9PfM+YxP0JRd6TP3XCmt9qQLnKzTT7eJ+RP5F1TGepS6vhoNO?=
 =?us-ascii?Q?4QfhSVfW8GXAvwGC69WqIAMWrkxioD6xBu2tIFmlNr18BXPyLKXFdCIRzSA0?=
 =?us-ascii?Q?Vfl42rdYfmpICScDfLkt4a/ruDcAYoQ04Q2H4ytIULQpdgXmZcMUZ0bvJgr1?=
 =?us-ascii?Q?GEMDsirFHxVJMPWwgGM8ty2mm2mLmuyMdo+6qgK1EkbGlX0lg6YveAw98eMO?=
 =?us-ascii?Q?cvlILhIzySxYOWFbNx35cbKx/nciqwPglFRE8vCBFXPepbmnqMn1LrAsOPLu?=
 =?us-ascii?Q?2whSU5JLyHLOB18OLG/LbtcbCW9aqgk2WX0HB95hQn4IOgVumx3DyrGpLxqR?=
 =?us-ascii?Q?rb8GDvavGYhPC66kI4dJ/IsQmFloBDfpXBWsxHi+F5Os1EOyK2OoOlzRUlJC?=
 =?us-ascii?Q?qOwgexD3M+vii1md/LNLVstEm3rsqPVVnBns2DqfEH7iEILjnrVqZwFMtrYY?=
 =?us-ascii?Q?pFEQ3vfN0eMHr2pJZtyofpSx7Y82AZWeT5WgFPyCLW1bz1eTg43Lg5bxyc+K?=
 =?us-ascii?Q?3B2ZmGx+YXdUx10l7ngfvX31lDd92y07RQs4vFhYHJHUik+O8SkCVxd/OD6B?=
 =?us-ascii?Q?7jn9XVi4NO1dUdp5MwIN5UZKeLP6Gnz6sWnKouOKFL9VDcT+LY4z2DnYJsFJ?=
 =?us-ascii?Q?8vtmI1VEMZHV+u4msLLeLQ58X+6Ww21Z6qxyKs1NbnaXQXwfRGROexYaEl5w?=
 =?us-ascii?Q?oVRYgvyTQQQqzDznJTS2zdx4yXgfbvSRdOAq7PzDLMcT4aSAhO0pDZPsUWf4?=
 =?us-ascii?Q?p+pD+B5rcxCWzVoPQ7+AOEz5OjctyHIYcbY3IsLmZUhRTxKpvpvVHDpPfFM9?=
 =?us-ascii?Q?/DjwThPbCry/kaIGAdMqOsZRalYizagkoUI8p9S7bZpyyg5tcz6t/F9jhQro?=
 =?us-ascii?Q?1cg+jDIDdw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: faafc8f3-0ff4-404a-41f8-08df55d97890
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:47:43.0387
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sXw72ti86DGPsTWfblCBTQ9zsAP54LgEslfOhU5Zfe6r5WjdFJYP9hLSVsU8zwVnkNH+6ewRjSzofqCjZXcY7B4xqAgSdw8BA0Kd6C1iP/s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP189MB1258
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:47:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252354
Content-Type: text/plain; charset="utf-8"

Allow individual test executables to be skipped with a reason.
Replace the executable with a small script that prints the reason and exits=
 with 77,
so the test is reported as SKIP rather than removed.

Fail the build if the requested executable is not found.

The skipped test prints, e.g.:
  run-stackprof-system.sh: skipped by PTEST_SKIP_EXECUTABLE: Unreliable und=
er qemu (PR34544)

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
Changes in v2:
- Move logic to separate class as per review comments=20
- Add skipped test prints with reason
 .../ptest-skip-executable.bbclass             | 93 +++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 meta/classes-recipe/ptest-skip-executable.bbclass

diff --git a/meta/classes-recipe/ptest-skip-executable.bbclass b/meta/class=
es-recipe/ptest-skip-executable.bbclass
new file mode 100644
index 0000000000..de7de1b90f
--- /dev/null
+++ b/meta/classes-recipe/ptest-skip-executable.bbclass
@@ -0,0 +1,93 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+# Skip individual ptest executables by replacing them with scripts that
+# exit 77, which automake-style and GNOME installed-tests harnesses report
+# as SKIP.
+#
+# This only works for tests that are standalone executable files; it is no=
t
+# meant for frameworks where tests are not individual executables. Those
+# have their own mechanisms, e.g. RUST_TEST_ARGS =3D "--skip <name>" with
+# ptest-cargo, "runtest --ignore <file>.exp" for DejaGnu, and pytest
+# -k/--deselect in run-ptest.
+#
+# PTEST_SKIP_EXECUTABLE varflags name tests (files or directories) relativ=
e
+# to PTEST_SKIP_EXECUTABLE_BASEDIR, with the skip reason as value. Empty v=
alues
+# mean no skip, so ptest_skip_executable_if() can be used to skip a test
+# only for a given override:
+#
+#   inherit ptest-skip-executable
+#   PTEST_SKIP_EXECUTABLE_BASEDIR =3D "${PTEST_PATH}/tests"
+#   PTEST_SKIP_EXECUTABLE[foo.test] =3D "Not reliable under load"
+#   PTEST_SKIP_EXECUTABLE[bar.test] =3D "${@ptest_skip_executable_if('qemu=
all', 'Too slow under qemu', d)}"
+#
+# Each entry is either an executable file or a directory; for a directory,
+# every executable inside it is skipped. If an entry doesn't exist, isn't
+# executable or is a symlink, the build fails. That way, when an upgrade
+# renames a test, you find out rather than the old test quietly running
+# again.
+#
+# Exit status 77 is only reported as SKIP if the harness used by run-ptest
+# understands it (e.g. the automake test driver or gnome-desktop-testing);
+# a run-ptest that treats any non-zero status as failure will report FAIL.
+#
+# The recipe must also inherit ptest (or a class that does, e.g. ptest-gno=
me).
+
+PTEST_SKIP_EXECUTABLE_BASEDIR ?=3D "${PTEST_PATH}"
+
+PACKAGE_PREPROCESS_FUNCS:append =3D "${@bb.utils.contains('PTEST_ENABLED',=
 '1', ' ptest_skip_executable_apply', '', d)}"
+
+def ptest_skip_executable_if(override, reason, d):
+    return reason if override in d.getVar('OVERRIDES').split(':') else ''
+
+def ptest_skip_executable_entries(d):
+    flags =3D d.getVarFlags('PTEST_SKIP_EXECUTABLE') or {}
+    return [(t, d.getVarFlag('PTEST_SKIP_EXECUTABLE', t)) for t in sorted(=
flags) if d.getVarFlag('PTEST_SKIP_EXECUTABLE', t)]
+
+def ptest_skip_executable_is_exec(path):
+    import stat
+    st =3D os.lstat(path)
+    return stat.S_ISREG(st.st_mode) and bool(st.st_mode & 0o111)
+
+# Entries are dynamic varflags, so hash them via PTEST_SKIP_EXECUTABLE_SIG=
NATURE (set below)
+ptest_skip_executable_apply[vardeps] +=3D "PTEST_SKIP_EXECUTABLE_SIGNATURE=
 PTEST_SKIP_EXECUTABLE_BASEDIR"
+
+python ptest_skip_executable_apply() {
+    import shlex, stat
+    basedir =3D d.getVar('PTEST_SKIP_EXECUTABLE_BASEDIR')
+    base_dir =3D d.getVar('PKGD') + basedir
+    for test, reason in ptest_skip_executable_entries(d):
+        path =3D os.path.join(base_dir, test)
+        if os.path.islink(path):
+            bb.fatal("PTEST_SKIP_EXECUTABLE: %s in %s is a symlink, name i=
ts target instead" % (test, basedir))
+        elif os.path.isdir(path):
+            files =3D [os.path.join(root, f) for root, _, names in os.walk=
(path) for f in names
+                     if ptest_skip_executable_is_exec(os.path.join(root, f=
))]
+            if not files:
+                bb.fatal("PTEST_SKIP_EXECUTABLE: directory %s in %s contai=
ns no executable files" % (test, basedir))
+            bb.note("PTEST_SKIP_EXECUTABLE: %s is a directory, skipping al=
l %d executables in it" % (test, len(files)))
+        elif os.path.isfile(path):
+            if not ptest_skip_executable_is_exec(path):
+                bb.fatal("PTEST_SKIP_EXECUTABLE: %s in %s is not executabl=
e" % (test, basedir))
+            files =3D [path]
+        else:
+            bb.fatal("PTEST_SKIP_EXECUTABLE: %s not found in %s" % (test, =
basedir))
+        for file in files:
+            name =3D os.path.relpath(file, base_dir)
+            # Replace rather than truncate, so hardlinked copies are left =
untouched
+            mode =3D stat.S_IMODE(os.lstat(file).st_mode)
+            os.unlink(file)
+            with open(file, 'w') as f:
+                f.write('#!/bin/sh\necho %s >&2\nexit 77\n' % shlex.quote(=
"%s: skipped by PTEST_SKIP_EXECUTABLE: %s" % (name, reason)))
+            os.chmod(file, mode)
+            bb.note("PTEST_SKIP_EXECUTABLE: skipping %s (%s)" % (name, rea=
son))
+}
+
+python () {
+    if not bb.data.inherits_class('ptest', d):
+        bb.fatal("ptest-skip-executable requires ptest (or a class inherit=
ing it) to be inherited")
+    d.setVar('PTEST_SKIP_EXECUTABLE_SIGNATURE', ' '.join('%s=3D%s' % e for=
 e in ptest_skip_executable_entries(d)))
+}
