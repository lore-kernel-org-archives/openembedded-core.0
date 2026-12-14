Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.75370.1797256249758210122
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 05:50:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=GoJh+HRs;
 spf=pass (domain: est.tech, ip: 52.101.70.23, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WdgAG/SLirtDOOSnItmo686RZ6c+jG5aWnK+3+ejux7F7qTnoVUJ6XesabwWyqTEVmk8hcZsp5p9TkArWu11DxS1A5y6Gf0PdD0b3azScrIE8HFISLrSI4M4kr0pZV2XD+Yr23LaTk+W86SIxPUk4bzNo68poMHgTdcG1NB3oGCP072mV4a0yBPCjU0oh2Y+63eAyCf35wpSaZN+svjxajtqLVYArATHf6fYGuZpUVWydmy3PaW1JXqI5nVPGTzUuRTWVGzbNrAkf3R450tM8j0s3sgbmU9wHp0/JK0bwBlp1mpXxuzPYb+lyhxmlfHz54FGHYeblVOsQ6BUlC0gzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fuH82svWNij2T/jqW2bh4EYlnlpjLe3nupePnWlXQbo=;
 b=QLIjbm1UwibuTn2sF6mlsfp0MyVWgAXcUQatM8bXrXtgbS4pmBqKw5uO4ILomt1B96IqBqno6eq5xANX3pIZLtKua2EnxUdhsC+otmd83GbgM/90MmqXCDkBgjrbfYVp+9V78OSy+FdVUXBEjsn8LeWQUr8H8UspIhWGqu1S4u459G+gHjFt3USi2RRwEvnSmpd7qDsvTzUzB69nne1ivC0iB/p4tw4Go4RbePfllubdHWYLtypFMXwipdsmJ0KLObjWG4M0F1SFT6h0tH5hcX1tGncb/ln+TvOsR/vIgufkDnHBSpr0VuURvjSiBI4u+DHmVv88IYZ+vwuTb8Fe9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fuH82svWNij2T/jqW2bh4EYlnlpjLe3nupePnWlXQbo=;
 b=GoJh+HRsNfP29DNAXP15ZLZ5dDr+jbdkZwEGBL7k0gBnxvmTmxaunJHQbTjzmF9KSLvB2KD3vwE8TlKUM0Qnwn3SQh0MYgrjzB5ImzRp9k7Ezhufjvpombnz6BK7v8TVqwYYQ+1Dn2xwTd58PXZZpUgGC+mxJvVxffC1CIcwF39BjZ727ywHXajk4gvgCijNbWfG5RuKYkwodyVMOov7Hxevs5N/QVpcFDcGHmPVArIf7LWnMIHwZU5z3juNErmB0Fz3Ih9ZSZsSloPnHINq2/PQlOnnsH3DClepGHy7mHY8yxvTadwwnwVHf0BxeAtHDjRaDXwP0RGC6ulU+u+ENg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by PA1P189MB3413.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 13:49:37 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:49:37 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Mon, 14 Dec 2026 14:48:41 +0100
Subject: [PATCH 5/6] kea: run the sysvinit daemons unprivileged
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261214-harden_kea-v1-5-a58c9f20f03e@est.tech>
References: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
In-Reply-To: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797256147; l=6782;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=h0QmdvuO+cMs5kkJunrcey6v/5q90EI5WWXtI7X10QY=;
 b=Jz9TaBUvVZZoeIYDMfT9fYiXgKRyxeKEwcRKZ8K5hTgydZpoOroqOqDbdmmNHrpJ2Y4te3VMU
 EbaWZdfOp7XBUo7VZlxGzlydcQHzFGV79cFRNqH1E5+dxx+H5Z7R3pj
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO4P265CA0256.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:37c::16) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|PA1P189MB3413:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4c5ccb25-a56c-4ae3-95cd-4dd7f1d8fcb2
request-id: 3b611d56-394c-4a56-5e25-08df59e917b8
X-MS-Office365-Filtering-Correlation-Id: 3b611d56-394c-4a56-5e25-08df59e917b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|10070799003|11063799006|6133799003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: CjtSoxJ3p3kBte5nVjfF7oaqTLQsXkJyLoc0mkAtp6j/w1WuJUEV0fARaVlOs8sDffRWvC0D7kmaVvIWs2V6gC+1o1P4fzhtFRhjCx/YuoAD0CpO+lgNuPKCwRMbr+nvxm9IXPgFN4TaiyKBMuUTcJ3mHEnbjW/Un5cVp7IP75RWD/dZ/N0jWp6waAcITZPpodPfu9nOnq3D6vXOe38cjYDp05ErBcyMAZdbQyasBoTxdNQ1OGa4uW6tkE8bxgofaO7Jl0NhU0bsz8xU7qmzjBPrYIoU7M4/hKR+NAV/tgvHDXVHz0FkZ3W9LmszE2e1v3RpRy88S+9EgPyURC/2VtYlap05zOZeCW63KIGsA2QT+2IfMoiE3R2S1a+yYaYpA7V8YsIUQ3Cm0oA9cpUw29XObVTTImSS/WrA7k+92/gSElNZ8izzSw/soOwPfeS3MNrjoWRvbOYsdeFMRyGOie0EumW3tZd9YMIi+KDFyrxQ3Lwx6TOPloaS2Ajf8PwbTcAIGW8yplPygMXYYJr9xkWvvBahni9WlAforXkw0vSIlT3Hy3as3O5IhAa/SYmGrTBKknGs16DNdEBXc/ECKqcsG3whpiAd2P47+SbmMEBMO+nrFjdWhv7fP10WZJ0HF43+EhAhkXzejRnBoqY1qATTX4EN9zh1Ti1aSzGcBWg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10070799003)(11063799006)(6133799003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IUwSGYufStDV6pjQrwgY9ZbJfqwlw/Tnx2ilg0xWGoVbQF30gbpzGTRxioEp?=
 =?us-ascii?Q?iKuJmlYbjtb0dbjfV1+qzL6RKhcwRLwkiQdSeYDparEgVhN2shi/pVHKuf/w?=
 =?us-ascii?Q?c5rB/9AUw5pYE/pua/WBk49BCuKn0Eq2OgWCA+E6XCZLx7J7nLToVtr9nkkv?=
 =?us-ascii?Q?JQEhKXtRNfHOG5wBmQnKGaYJKsWJDtZ5PzLmpyzvBDm9A7MRwwdUcldO1Krx?=
 =?us-ascii?Q?5dHNQvIPmDt6pCI+aBjMM+vcKL5X4BXayGpaFnqdjT/ngHlUiLO3T0fYOcWI?=
 =?us-ascii?Q?2Txu7Esqqc3s1VkQ7IRT6zDOadaM4U2xUAV8/SGDXRHFeTOKWMkGIa9Iv8lO?=
 =?us-ascii?Q?LBbp3HZMpHfcLVZdrIfyWEydI1f37KIj8XS4Eq70s5Ev50IpIhiw9Cq1X34R?=
 =?us-ascii?Q?iiYkzoAM1NzsaFU4SsTgt23ewnzYuzPs2tkrpIKnJBFlBJfaohusEzuGS9nV?=
 =?us-ascii?Q?pcn59RYCC6+7TSEPD/3ZTw0IL6Z5WH51JAtc9h5x9YR0CY69zG47t6KRDHZh?=
 =?us-ascii?Q?Qsbsbq5xLHXR40hHTDF//ygzBBKsK54j3eVLFUF6B1kq3ENLBv2GrZ7bGItN?=
 =?us-ascii?Q?JZ8qUf1nFbUNQE8Wza4eBcNg8dja6VRGosxb5ZaP6ZssFPqfgWWxl5iJbEB1?=
 =?us-ascii?Q?AdOZBl7QxOPtHu95FI8QSPYdZCiAsvxo956ucUY3D2a/p17BoGxA4qxTOGKc?=
 =?us-ascii?Q?AaZ7AGF00oBU6nY75Tbjg2nygJjX3ZiXjXH6ZFJjL93uDCamkAe2T9LbRY+L?=
 =?us-ascii?Q?Pm03HzFljhYbanSqCbmyLySsY9K4nrg1hHlPMkBdy9pdLjUm3Vua+tmOvcH5?=
 =?us-ascii?Q?fl/I6dyv/v3O9idwHlSj83SBScD7tKWhi+kgEe+fyUO8+ZStoUD6wlnpS1g7?=
 =?us-ascii?Q?PqEmOCn7fJ5Hki8HuLU1uF6Zzph0/+0+ND5yJ4LqlBi6zT+7KKwkwpIZKbEw?=
 =?us-ascii?Q?FtJkLxSI4oSdk0hGpF4h3dmriyfvkrS7qFY2g95msne/IXAxm1hQq30qbqJX?=
 =?us-ascii?Q?Jei+/sfBg4Pwp0lyB1BJiUdqug1gj2Osb5s2eZsQK/3NPpnHdcZqZCWtYZZ+?=
 =?us-ascii?Q?EhFljeuuUFpUo80UHbm9hNR2b32q1xUBN8ijFFNKs+DRVX4Vo9F66aCE3OdD?=
 =?us-ascii?Q?9lwhaPhdc1T4x8dE5TYEI79sO8sy8eCLn274DPT/IZUHtdyoZfvTYmM3EVOT?=
 =?us-ascii?Q?KbhG9GeVknTdaapJ1f1C5foj6oTOzPkgRj0319YWY/N5ykNHo/eiFlwWrJUq?=
 =?us-ascii?Q?hrqALvkoTv8k9v1szjL+nB3gmSdHIO8cqOZff6fSKrxgUjKqaUEb2FKttFOE?=
 =?us-ascii?Q?BxKS2eM6wlbVUUHGfGPQQg+QVi/TKWl3cwzjtkIZV9K4kCoWB8b2VqWtICNq?=
 =?us-ascii?Q?bVwy/igR28PBSX0wz5G4GszhK9PUiZkFG9QwRMejt//xckKiF9L6iWIoOYJc?=
 =?us-ascii?Q?K38lm/ZP2eTjZh4Ca1QV5Btvhj4ZYZDza2/ojim7M/qVjcSCvCZqLNJ/lwpZ?=
 =?us-ascii?Q?h//QRDQOblXiWUDwOErjnx7fMw9JveZdIfTfURMhSubs2jYIVh4K2C3ZN1yR?=
 =?us-ascii?Q?ghrQwTV8h70APqdcTmmfb6p4IyZQw3AxILybmmEvOV3R5ozLnTzpKHlyhkn/?=
 =?us-ascii?Q?JPFLCjgqwq4Slk5GniDkZUmLmOwkmL7qPQTD7vjp0eUFlytOF0/W4piq6glW?=
 =?us-ascii?Q?w54J5YphGpxxXmyZAaS4oQQthEHUHSdRZLIzynean0XEceWrz6VRdmpEmA10?=
 =?us-ascii?Q?UccgKy743QpLDgftMlUnXBID2fKScQLoQrJ3PsAe5Dw+EL6G6FKl2MWhj3WK?=
X-MS-Exchange-AntiSpam-MessageData-1: 5MhHimo01zXJmQ==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b611d56-394c-4a56-5e25-08df59e917b8
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:49:37.1161
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +OZ1D/I+vcaUi2sEAw2apZWkj/C/CneF7EFo9eYCVfj7LKnlKAzSN4p4hVaYnCEgguqAguCiq9fuySjSPM69IA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P189MB3413
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 13:50:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252802

Run the daemons from the sysvinit scripts as the kea user too, like the
systemd services do. setpriv from util-linux switches to kea and keeps
only CAP_NET_BIND_SERVICE, plus CAP_NET_RAW for kea-dhcp4, as
inheritable, ambient and bounding capabilities, with no_new_privs set.
Kea cannot drop privileges by itself, and start-stop-daemon cannot
retain capabilities across the user switch, so the scripts run setpriv
through start-stop-daemon. As start-stop-daemon now matches setpriv
rather than the daemon, the already running check uses the daemon's pid
file instead. The volatile directories are now owned by kea.

AI-Generated: Uses Kiro CLI (Claude Opus 5.5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 meta/recipes-connectivity/kea/files/kea-dhcp-ddns-server | 15 ++++++++++++=
++-
 meta/recipes-connectivity/kea/files/kea-dhcp4-server     | 15 ++++++++++++=
++-
 meta/recipes-connectivity/kea/files/kea-dhcp6-server     | 15 ++++++++++++=
++-
 meta/recipes-connectivity/kea/files/kea.volatiles        |  6 +++---
 meta/recipes-connectivity/kea/kea_3.2.1.bb               |  6 +++++-
 5 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/meta/recipes-connectivity/kea/files/kea-dhcp-ddns-server b/met=
a/recipes-connectivity/kea/files/kea-dhcp-ddns-server
index ebdf6f4dd6..9498bdf7eb 100644
--- a/meta/recipes-connectivity/kea/files/kea-dhcp-ddns-server
+++ b/meta/recipes-connectivity/kea/files/kea-dhcp-ddns-server
@@ -14,6 +14,9 @@ NAME=3Dkea-dhcp-ddns
 DAEMON=3D/usr/sbin/kea-dhcp-ddns
 DAEMON_ARGS=3D"-c /etc/kea/kea-dhcp-ddns.conf"
 PIDFILE=3D/var/run/kea/kea-dhcp-ddns.kea-dhcp-ddns.pid
+SETPRIV=3D/usr/bin/setpriv
+# Capability needed to bind privileged ports
+CAPS=3D"+net_bind_service"
=20
 set -e
=20
@@ -26,7 +29,17 @@ set -e
 case "$1" in
   start)
         echo -n "Starting $DESC: "
-        start-stop-daemon -S -b -n $NAME -p $PIDFILE -x $DAEMON -- $DAEMON=
_ARGS
+        if start-stop-daemon -K -t -p $PIDFILE -x $DAEMON >/dev/null 2>&1;=
 then
+            echo "already running."
+            exit 0
+        fi
+        # Run unprivileged, like the systemd service, keeping only the
+        # capabilities in $CAPS
+        start-stop-daemon -S -b -x $SETPRIV -- \
+            --reuid=3Dkea --regid=3Dkea --init-groups --no-new-privs \
+            --inh-caps=3D-all,$CAPS --ambient-caps=3D-all,$CAPS \
+            --bounding-set=3D-all,$CAPS \
+            $DAEMON $DAEMON_ARGS
         echo "done."
         ;;
   stop)
diff --git a/meta/recipes-connectivity/kea/files/kea-dhcp4-server b/meta/re=
cipes-connectivity/kea/files/kea-dhcp4-server
index 247f15d7fb..45fe3d4178 100644
--- a/meta/recipes-connectivity/kea/files/kea-dhcp4-server
+++ b/meta/recipes-connectivity/kea/files/kea-dhcp4-server
@@ -14,6 +14,9 @@ NAME=3Dkea-dhcp4
 DAEMON=3D/usr/sbin/kea-dhcp4
 DAEMON_ARGS=3D"-c /etc/kea/kea-dhcp4.conf"
 PIDFILE=3D/var/run/kea/kea-dhcp4.kea-dhcp4.pid
+SETPRIV=3D/usr/bin/setpriv
+# Capabilities needed to bind the DHCP port and open raw sockets
+CAPS=3D"+net_bind_service,+net_raw"
=20
 set -e
=20
@@ -26,7 +29,17 @@ set -e
 case "$1" in
   start)
         echo -n "Starting $DESC: "
-        start-stop-daemon -S -b -n $NAME -p $PIDFILE -x $DAEMON -- $DAEMON=
_ARGS
+        if start-stop-daemon -K -t -p $PIDFILE -x $DAEMON >/dev/null 2>&1;=
 then
+            echo "already running."
+            exit 0
+        fi
+        # Run unprivileged, like the systemd service, keeping only the
+        # capabilities in $CAPS
+        start-stop-daemon -S -b -x $SETPRIV -- \
+            --reuid=3Dkea --regid=3Dkea --init-groups --no-new-privs \
+            --inh-caps=3D-all,$CAPS --ambient-caps=3D-all,$CAPS \
+            --bounding-set=3D-all,$CAPS \
+            $DAEMON $DAEMON_ARGS
         echo "done."
         ;;
   stop)
diff --git a/meta/recipes-connectivity/kea/files/kea-dhcp6-server b/meta/re=
cipes-connectivity/kea/files/kea-dhcp6-server
index c04393ddb8..925dc1d5db 100644
--- a/meta/recipes-connectivity/kea/files/kea-dhcp6-server
+++ b/meta/recipes-connectivity/kea/files/kea-dhcp6-server
@@ -15,6 +15,9 @@ NAME=3Dkea-dhcp6
 DAEMON=3D/usr/sbin/kea-dhcp6
 DAEMON_ARGS=3D"-c /etc/kea/kea-dhcp6.conf"
 PIDFILE=3D/var/run/kea/kea-dhcp6.kea-dhcp6.pid
+SETPRIV=3D/usr/bin/setpriv
+# Capability needed to bind the DHCP port
+CAPS=3D"+net_bind_service"
=20
 set -e
=20
@@ -27,7 +30,17 @@ set -e
 case "$1" in
   start)
         echo -n "Starting $DESC: "
-        start-stop-daemon -S -b -n $NAME -p $PIDFILE -x $DAEMON -- $DAEMON=
_ARGS
+        if start-stop-daemon -K -t -p $PIDFILE -x $DAEMON >/dev/null 2>&1;=
 then
+            echo "already running."
+            exit 0
+        fi
+        # Run unprivileged, like the systemd service, keeping only the
+        # capabilities in $CAPS
+        start-stop-daemon -S -b -x $SETPRIV -- \
+            --reuid=3Dkea --regid=3Dkea --init-groups --no-new-privs \
+            --inh-caps=3D-all,$CAPS --ambient-caps=3D-all,$CAPS \
+            --bounding-set=3D-all,$CAPS \
+            $DAEMON $DAEMON_ARGS
         echo "done."
         ;;
   stop)
diff --git a/meta/recipes-connectivity/kea/files/kea.volatiles b/meta/recip=
es-connectivity/kea/files/kea.volatiles
index 3d8126234b..e4bb9ac5b7 100644
--- a/meta/recipes-connectivity/kea/files/kea.volatiles
+++ b/meta/recipes-connectivity/kea/files/kea.volatiles
@@ -1,3 +1,3 @@
-d root root 0750 /var/run/kea none
-d root root 0750 /var/lib/kea none
-d root root 0750 /var/log/kea none
+d kea kea 0750 /var/run/kea none
+d kea kea 0750 /var/lib/kea none
+d kea kea 0750 /var/log/kea none
diff --git a/meta/recipes-connectivity/kea/kea_3.2.1.bb b/meta/recipes-conn=
ectivity/kea/kea_3.2.1.bb
index b5d84508d9..98a4447817 100644
--- a/meta/recipes-connectivity/kea/kea_3.2.1.bb
+++ b/meta/recipes-connectivity/kea/kea_3.2.1.bb
@@ -32,7 +32,8 @@ INITSCRIPT_PARAMS =3D "defaults 30"
 SYSTEMD_SERVICE:${PN} =3D "kea-dhcp4.service kea-dhcp6.service kea-dhcp-dd=
ns.service"
 SYSTEMD_AUTO_ENABLE =3D "disable"
=20
-# The systemd services run the daemons as this unprivileged user
+# The systemd services and sysvinit scripts run the daemons as this
+# unprivileged user
 USERADD_PACKAGES =3D "${PN}"
 USERADD_PARAM:${PN} =3D "--system --home-dir ${localstatedir}/lib/kea --no=
-create-home --shell /bin/false --user-group kea"
=20
@@ -105,6 +106,9 @@ CONFFILES:${PN} =3D "${sysconfdir}/kea/kea-ctrl-agent.c=
onf \
                    ${sysconfdir}/kea/kea-dhcp6.conf \
                   "
=20
+# The sysvinit scripts use setpriv to drop privileges
+RDEPENDS:${PN} +=3D "${@bb.utils.contains('DISTRO_FEATURES', 'sysvinit', '=
util-linux-setpriv', '', d)}"
+
 PACKAGES =3D+ "${PN}-python"
 FILES:${PN}-python =3D "${PYTHON_SITEPACKAGES_DIR}"
 RDEPENDS:${PN}-python =3D "python3"

--=20
2.53.0

