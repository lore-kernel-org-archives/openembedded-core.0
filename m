Received: from PNYPR01CU001.outbound.protection.outlook.com (PNYPR01CU001.outbound.protection.outlook.com [52.101.225.19])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5401.1796803512066243903
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 00:05:12 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=bl/1oaBs;
 spf=pass (domain: bmwtechworks.in, ip: 52.101.225.19, mailfrom: upstream_ip-am@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PgdRv9HuS8otrRp6gzNQRxAGHDyFqjxkzdsDtz64OpsAqxaGXdsO7nsAkvJ+STagh/oQjGLX0eBA6AJGVnyiRyj+MG8ajc+cw0G52Xgv4ZGRVV7htr5wq5MtKKMp5YyY+MMX2q1WYG3hMe3DvXHk0tCySeTBGnzJc+4/HUusLvZwqPqsKY1fQfuKFFxeLLAFKzxUCtgWISMt7Ml24QYr1Wy7GDN3gR3WgF9jj+rXRquQivVhr+Dp/FSCQLy9Gzbs9QGc5cQb3IsJ5sMLtLNDCHXMJ4UUxi6hIoT7/unB9vi/Vlg2lA0yj02GeNZt27dhRYFd1ObF9WZHwnFrxGRCBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2EzFniN6iYz5dHuNe3/t1Txo4aZCVIUekWyFHpU+L44=;
 b=DI54btVTuwt/5I+cgIfMpzWdqfgcIDNBJYeiGxfLWmpryTrNeL8p7rcwSIcv98HTr71dqmN2PRWB7OYJKkvRX/PgIEJPP0/1lQqxMo4SN9cIb+dQNwybwv/n6OMdYsI9/B7K3zP7ZLaxtozgZahdJq3i/wh3lsXbdfiI7mYfrqckdeojoCyD/SwtBlRz/IZClof2MOuLFLSgLtUKsynfX1FAGbZXgihqU2tzovSNx3qr6LNsqcCDUOaKEAJRDUgxSMpWb63TPtnDBpybg1XnAfLzkJrxXabtWVqSKvmpxVR12BqRl8tY605MoTtCADQuTbDVLvv1it57V9nDsfDdEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2EzFniN6iYz5dHuNe3/t1Txo4aZCVIUekWyFHpU+L44=;
 b=bl/1oaBsHeYPbmc1Fm1yEHmiT7iVHiRWOc9PrUhU3cuV4chef3BYST7QKYlGqLIdM77DywxBFZ62nHJDdctuIWLGT17d6G/WdzH3WwtktfEQWcTF3/v24UMMUyhw3WmkfVz7skOeMgOPilFtQvU5DpE77Zwc9VffTFWIbpcCNM5yIgr4wVDRON23tRujYfCHnz5h+r9GlIQoyBQG5zSCJQ5u/ZxeSej+Rpn2FkCiUtEfFGwE6nMSE0Sy24G/42/trRmWNoHGG14FIGhN0OLMtOYmoCJNao/a8zoRZ/CAEtufuPgVkkXNon2aXYGy/14TsMVZtyTP8qYotAmK1mY/UQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM (2603:1096:c04:1::e1)
 by MA5P287MB5527.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:1fb::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 08:02:48 +0000
Received: from PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM
 ([fe80::7b16:4091:d0cd:58ea]) by PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM
 ([fe80::7b16:4091:d0cd:58ea%8]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 08:02:48 +0000
From: AshishKumar Mishra <UpStream_IP-AM@bmwtechworks.in>
To: openembedded-core@lists.openembedded.org
CC: AshishKumar Mishra <ashishkumar.mishra@bti.bmwgroup.com>
Subject: [scarthgap][PATCH] systemd: add detailed debug logging to fdset_new_fill()
Date: Wed,  9 Dec 2026 08:02:40 +0000
Message-ID: <20261209080240.3024368-1-UpStream_IP-AM@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: MA5P287CA0052.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d3::13) To PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c04:1::e1)
Return-Path: UpStream_IP-AM@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN3PPFF42E67540:EE_|MA5P287MB5527:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ae91386-600d-492c-4b21-08df55cad0c9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|52116014|1800799024|11063799006|261009223027099003|55112099003|18002099003|10067099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|38350700014;
X-Microsoft-Antispam-Message-Info: 9JxtKMhzSZfr+UNwDfSEfqRNnzk6sszWTYGd8KQ9MeHZtC2A0x3t54U6cCLMNYB/PNmz3Qax0hvG3bYVSqpNxPbq5N7lkdRCcJarjRzqBx17+w5OPjdPs2zeeKCDwjzelaSPO+8DgXQX87XfeL2Gpi/oKU2TooN+oJYsGbB0UaPIrJTSpty3eaMCvCUqN+aIJpDQEVKGJoQFU7o905uQc0q1uB6OWdwqh51TVKYZiwzCgAhwi9JqjgsEfk5o7zmULqGOQR6FDcs3D+x3RsHXqj7fyEWaZap2MMnv2/mYg3kVHm+nW95lmdV/Dp5ZMVr6lnqpP3MDjlIXY5eHToSu+3TP84E5uC1nJxqurqh2OarEeq1xC040Nr0mRy30BHZPyPi0OrTXHMVyZwChV16j3ylLiqDP5MSJq3hIJpjXIivAZSMw0ZrxRhZ2GUeh1CDLXD9eputu/DWQOrC07wfgDYEvD1l55V4ZJVz7K6gm4y+OfZ4P115jZpmrDQlG+gN6pkQlyCWMOhY0mY4JCKwziNmH4swuJXuSaXPomVoN3RjP6AraevyxDi1FC3FbqPiOscFTvvgIf24u1YD9JUXEKBn9I7Wnyg40pZszL6xJ/lLVo1UA+aIabxIBxEJzCfNl2w3oiW2xOmPuTe0xUz4x6tjMDj9XpL60LlerLM34bw5dEb1gDSa7+JUYm8+lwUe0x7o2a73OBwqQ9anN5k1SpL6ULnD1B9h3c9eAPVvcPBU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(52116014)(1800799024)(11063799006)(261009223027099003)(55112099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QCj35YxYdu+Hzy1n89edtIc5fSSUC2XR/CIK5sgo1HJlowfYHkT1FxhfB77s?=
 =?us-ascii?Q?mOFLLBEO2UNx0mOxR/BrVdMB5zBLpfGq0ImiuEqFLgfVf4KDuMhbysDUj/nP?=
 =?us-ascii?Q?7DOo4aRDt9jhIoBcIX9qu1OXA76aARMqFXDrgl59ZC9ViG8tvBReaYKK8DMW?=
 =?us-ascii?Q?LO1S1oovx21Tgat2Yhsi7BcMqg3e5wY6grkUE13sB/vOfDnAhv5+bdnDm1G/?=
 =?us-ascii?Q?hx3Wpsog6J1Wrgf8ZXBn2YlebuPZvOtm/uzgpXIcpbjRtbibv4TQX1+YLtjj?=
 =?us-ascii?Q?0oJd5h5lYIHLORgNxmQkUmvyLKWtnApkRc7D/hI2IblAZxkVtNJ9WY8vx6do?=
 =?us-ascii?Q?PLzWef/SzlxMvuzL1qunnVK1cfghK3v2Im3A1wwgoZaUKNTrQRbKqI6vUa7b?=
 =?us-ascii?Q?yLvZKFzObbvsDI7565u29XBiTShw7udIdFWnt5D2DC9dWzLtxCrCoFXjii+k?=
 =?us-ascii?Q?Q8+10NKrXaXxe4gWHkA+Yr1DUsSm98caAgBlLa89XLihtWIq3GNC1xEaiiWC?=
 =?us-ascii?Q?XLIW3zEnqsds7EnV04T9S/SAjc2fa7NEZ5XpMYJfz0GWc0/f9RBl3TnQbYMX?=
 =?us-ascii?Q?MrMyE2uhldbBKnQyCLkwyW/yyiP9cWCDszST3I4oXuXrsnPPnLbKzw9Cg8Dy?=
 =?us-ascii?Q?uxvyUty+SgM7vCxaFXvlfuJqTQN9DlLrTRqQvA1wqKOO7x5NfdlBvoMcxNl9?=
 =?us-ascii?Q?MQ7lW2iGofLz3AZG751M67xxyMoW4vy3YRhEZ8n3vbab2EYVncUYZige27Dg?=
 =?us-ascii?Q?VHMxNyotXBUo0Rni62sVPuVVOgPvgHskxvaLxzCj5AUytvF0k1DZKUTVpWy0?=
 =?us-ascii?Q?ftFnjeWBp5PBj8CooEJL231GIaHAbSxjp9FuM18miTBvzk5/NHPzHDHQLpVO?=
 =?us-ascii?Q?qteWtKnwNztetUxvekgyU7DmSLDPCOBWvE6yXKPZLSvMkskUPA36TK13ZIH4?=
 =?us-ascii?Q?L1tVxnLGI32D3ViOJ2XxJc9NJ45NmsdRqxXQWESgk5eLZ4qU4i32FqVVB6C/?=
 =?us-ascii?Q?3HgL0XzSkByRfIaerGEnqUtSPaW/u2q+DVrolSfg5NdNlXUrc4OWORwJ1aeS?=
 =?us-ascii?Q?mOdmm7mit1tpEB1R3ly81h4ovtrFG1DAE4BubJfFsVtvrEaSjUJ43ze1wUKJ?=
 =?us-ascii?Q?sFqXSVEszSyiTArOKEnP9bgl4Za0kKHw4SOnevzHrn1KFM3rFXkDXeavuKua?=
 =?us-ascii?Q?Z4bNQY9Mh9yb7ss2I3zlHwjj2mo+tUyBq25drd3Kl/9kZywnKupDCOYrj01B?=
 =?us-ascii?Q?poaNmNi3zlIiuA6xjEdHXfggQmDGSUNo6yryqNUdRo7whfCnvRWHLlmFg+2F?=
 =?us-ascii?Q?E+bhnwFXqH8AwaSinO9Erx2aE+jU5dGvhv45BXlVMPHCBgFFhyWzrhmq0JH6?=
 =?us-ascii?Q?08VOiYAu43x1xpPxBuxA2EnK78yRPAXKY3IjdIxkuNvhYzMdmVqCtEGXgoPB?=
 =?us-ascii?Q?mUEvzMLIYr81mSDyAyB3CkQdtlAppgyywmXuE1gQ+FU82JUeiyD4ST1QcKYH?=
 =?us-ascii?Q?6rMzl6ud4BpY1EtIOoKs930qQ6AkzBrZDciSDftoD1lOibOu/S2Kf5omp/rq?=
 =?us-ascii?Q?o+LSYoOEIJI/RrPvB8T3BzEmOD1+KFFgzboWCsURJsNUo+ElUq19o1s5RE2Y?=
 =?us-ascii?Q?QLYYP9Ps317UVdhwqDTCzJWgZ+1PeEQa0XgZoGW5xtmEUrzsj/myQng2+f7T?=
 =?us-ascii?Q?NPXMJ8Abur7l7W1U69posSC/HrY=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ae91386-600d-492c-4b21-08df55cad0c9
X-MS-Exchange-CrossTenant-AuthSource: PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:02:48.6388
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vFj41VRIE+QQWMY8ymXRk93ne7iEwCt9hRo1przeFjAYze+qIt2l2ZLmiDYh/3Jo1rIsfqVYZqNAecKWg+EJ/Ud7peEWuF2/WeahHQ/ML0c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA5P287MB5527
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 08:50:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252346
Content-Type: text/plain; charset="utf-8"

From: AshishKumar Mishra <ashishkumar.mishra@bti.bmwgroup.com>

Currently, when fdset_new_fill() fails to open /proc/self/fd or
encounters an error while processing individual file descriptors
(such as fcntl or fstat failures), it returns a silent error code.

For debugging rarely reproducible failures it becomes difficult to
know the exact cause of failure
This commit updates the function to use log_debug_errno() for all
error paths and hence  provides better visibility into why FD collection
failed, including the path of the problematic FD (via fd_get_path)
and its inode type.

Backported from OE-Core commit 3b417d97ff6

Signed-off-by: AshishKumar Mishra <ashishkumar.mishra@bti.bmwgroup.com>
---
 ...-detailed-debug-logging-to-fdset_new.patch | 99 +++++++++++++++++++
 meta/recipes-core/systemd/systemd_255.22.bb   |  1 +
 2 files changed, 100 insertions(+)
 create mode 100644 meta/recipes-core/systemd/systemd/0025-shared-fdset-add=
-detailed-debug-logging-to-fdset_new.patch

diff --git a/meta/recipes-core/systemd/systemd/0025-shared-fdset-add-detail=
ed-debug-logging-to-fdset_new.patch b/meta/recipes-core/systemd/systemd/002=
5-shared-fdset-add-detailed-debug-logging-to-fdset_new.patch
new file mode 100644
index 00000000000..0f50e62f86c
--- /dev/null
+++ b/meta/recipes-core/systemd/systemd/0025-shared-fdset-add-detailed-debu=
g-logging-to-fdset_new.patch
@@ -0,0 +1,99 @@
+From 821dbccf625e32c7535dce7b2d2f9219c3b0a578 Mon Sep 17 00:00:00 2001
+From: AshishKumar Mishra <ashishkumar.mishra@bti.bmwgroup.com>
+Date: Mon, 7 Dec 2026 08:40:12 +0000
+Subject: [PATCH] shared/fdset: add detailed debug logging to fdset_new_fil=
l()
+
+Currently, when fdset_new_fill() fails to open /proc/self/fd or
+encounters an error while processing individual file descriptors
+(such as fcntl or fstat failures), it returns a silent error code.
+
+For debugging rarely reproducible failures it becomes difficult to
+know the exact cause of failure
+This commit updates the function to use log_debug_errno() for all
+error paths and hence  provides better visibility into why FD collection
+failed, including the path of the problematic FD (via fd_get_path)
+and its inode type.
+
+Upstream-Status: Backport [https://github.com/systemd/systemd/pull/40385]
+
+Backported from OE-Core commit 3b417d97ff6
+
+Signed-off-by: AshishKumar Mishra <ashishkumar.mishra@bti.bmwgroup.com>
+---
+ src/shared/fdset.c | 35 ++++++++++++++++++++++++++---------
+ 1 file changed, 26 insertions(+), 9 deletions(-)
+
+diff --git a/src/shared/fdset.c b/src/shared/fdset.c
+index e5b8e92..6dadaab 100644
+--- a/src/shared/fdset.c
++++ b/src/shared/fdset.c
+@@ -8,6 +8,7 @@
+=20
+ #include "alloc-util.h"
+ #include "dirent-util.h"
++#include "errno-util.h"
+ #include "fd-util.h"
+ #include "fdset.h"
+ #include "log.h"
+@@ -163,9 +164,10 @@ int fdset_new_fill(
+         d =3D opendir("/proc/self/fd");
+         if (!d) {
+                 if (errno =3D=3D ENOENT && proc_mounted() =3D=3D 0)
+-                        return -ENOSYS;
++                        return log_debug_errno(SYNTHETIC_ERRNO(ENOSYS),
++                                               "Failed to open /proc/self=
/fd/, /proc/ is not mounted.");
+=20
+-                return -errno;
++                return log_debug_errno(errno, "Failed to open /proc/self/=
fd/: %m ");
+         }
+=20
+         s =3D fdset_new();
+@@ -194,9 +196,14 @@ int fdset_new_fill(
+                          * been passed in can be collected and fds which =
have been created locally can be
+                          * ignored, under the assumption that only the la=
tter have O_CLOEXEC set. */
+=20
+-                        fl =3D fcntl(fd, F_GETFD);
+-                        if (fl < 0)
+-                                return -errno;
++                        fl =3D RET_NERRNO(fcntl(fd, F_GETFD));
++                        if (fl < 0) {
++                                _cleanup_free_ char *path =3D NULL;
++                                (void) fd_get_path(fd, &path);
++                                return log_debug_errno(fl,
++                                                       "Failed to get fla=
g of fd=3D%d (%s): %m ",
++                                                       fd, strna(path));
++                        }
+=20
+                         if (FLAGS_SET(fl, FD_CLOEXEC) !=3D !!filter_cloex=
ec)
+                                 continue;
+@@ -205,13 +212,23 @@ int fdset_new_fill(
+                 /* We need to set CLOEXEC manually only if we're collecti=
ng non-CLOEXEC fds. */
+                 if (filter_cloexec <=3D 0) {
+                         r =3D fd_cloexec(fd, true);
+-                        if (r < 0)
+-                                return r;
++                        if (r < 0) {
++                                _cleanup_free_ char *path =3D NULL;
++                                (void) fd_get_path(fd, &path);
++                                return log_debug_errno(r,
++                                                       "Failed to set CLO=
EXEC flag fd=3D%d (%s): %m ",
++                                                       fd, strna(path));
++                        }
+                 }
+=20
+                 r =3D fdset_put(s, fd);
+-                if (r < 0)
+-                        return r;
++                if (r < 0) {
++                        _cleanup_free_ char *path =3D NULL;
++                        (void) fd_get_path(fd, &path);
++                        return log_debug_errno(r,
++                                               "Failed to put fd=3D%d (%s=
) into fdset: %m ",
++                                               fd, strna(path));
++                }
+         }
+=20
+         *ret =3D TAKE_PTR(s);
+--=20
+2.43.0
+
diff --git a/meta/recipes-core/systemd/systemd_255.22.bb b/meta/recipes-cor=
e/systemd/systemd_255.22.bb
index 1bdeb551fd8..52478df537e 100644
--- a/meta/recipes-core/systemd/systemd_255.22.bb
+++ b/meta/recipes-core/systemd/systemd_255.22.bb
@@ -40,6 +40,7 @@ SRC_URI +=3D " \
            file://CVE-2026-4105.patch \
            file://0023-journal-replace-a-bunch-of-assert-with-friendlier-c=
h.patch \
            file://0024-fs-util-try-AT_EMPTY_PATH-for-access_fd-first.patch=
 \
+           file://0025-shared-fdset-add-detailed-debug-logging-to-fdset_ne=
w.patch \
            "
=20
 # patches needed by musl
--=20
2.43.0

