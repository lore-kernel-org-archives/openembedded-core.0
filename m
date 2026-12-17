Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16440.1797497682933608037
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 00:54:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=hXp1P3CU;
 spf=pass (domain: est.tech, ip: 40.107.130.42, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yV8boAfbXDy3ZlTzRhzxIfJUS5kS6JjQnaGixfXcOtNSgEAV5G1ETIl1RQMIAkwBuyml5WM9X9Mf9tLEiKeYuDx5fc3eKbSsVtjWlZTbED86znMT5IOpm20/K7VtnTDKLnGWCazYWMSHpTCdo0Ovtun+YGyj/lgi1Tc18xnjk0SB6HUnmFZT0qy804Gwge2rAyNXaArfJ34qiKlQGrX5N0av/V9jRpVoXdQ+eAQjqF8aPHYSbS6pRM91up5Of+l1yR9DYPMXq0/P92c3idnYGajqeOtv/e5N+wyH+6Kn6mVZZrrcIZW864pKkAxaxL0pDBONlWo7bdQ6kGV85vzR7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8SyjA3fxoSy0T4wLyp//sQiAUfOVz/utNHBBxVT74qs=;
 b=NZxi8FY62lfi0VPFiXD1yES2AD7FXaAPb3C0U66zCbLNQnWi9xnQ1t2b+BiuohkJL5ERnRMiv2gW70hfeLKaHT3DI75ciOH89JnlT6ntmupIK+IKzOTjbUXvTb2tvkeNpPOiBiia9KjEGtsLxwpaF66YH9jP1h2cpJaZqet70tSiCZiCD1yIGgEFRsAgTEsjIXTAdBi+7JsKjL6PFygq3uLn/u33FxbFIXtnGPnKNrshChi2UVevn5u0TjssyHkpeGVvXzJggbakmkNwSwRTZNoXeiX83yMthfvVPNINvJlRBeOfPXygrQevrOBlsbZ9O2TzI4ziWJA1ZqzOhjzU/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8SyjA3fxoSy0T4wLyp//sQiAUfOVz/utNHBBxVT74qs=;
 b=hXp1P3CUxDtNZkDTkPEfWS/R36WVSGlO3L6HfAHq6hIgoOxcXP4pE/L6HMs3oMsk66vhG545bF6qK08/HE0bcT66zwTQFJA1p3JEtJ7SKBTS9k7J5BiYZj+q5Wwt+29vNCHxADlDeDzP1IcLtKcq4foS/rq12HFcG4wiA9502/Pn5KyaY+YJkpUutv1GrrUcnPiwm1kFtcHEETF8fzF68IpwdHAZh4Kakv1yW1CEMoUrU4OuWzMNvgH/R+siI+7imPAAlgOlHexuU0ykzI1BHGYbL8Q70o5L0KhgNE638udwewagstgTKoMZmkDGHndbjlxUjEJGg2msbfUOtbXgTA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by VI0P189MB3152.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 08:54:37 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 08:54:37 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Thu, 17 Dec 2026 09:52:46 +0100
Subject: [PATCH v2 5/7] kea: run the sysvinit daemons unprivileged
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261217-harden_kea-v2-5-fbce61f52134@est.tech>
References: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
In-Reply-To: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797497604; l=6782;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=s3yb7oETjpeyI/+v8lojALohAtsH9Ym8jzHBY4HokC8=;
 b=DGLFr8czHIuOwqhwCYNIPPCcqreCaXYQHltxWEA19hd1wNF/DuFGfCplIluyiY4xppQFf5r1u
 ZS3WPD2PwB2BXYE++py87chgwgEWj6ta7H6XeWU6PoFge+mMMypsqS+
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO2P265CA0512.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:13b::19) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|VI0P189MB3152:EE_
X-MS-PublicTrafficType: Email
client-request-id: d4f43d2f-df1a-4b29-b48c-89114602f71d
request-id: 1b021b94-a5a4-490c-fe79-08df5c1b4dd7
X-MS-Office365-Filtering-Correlation-Id: 1b021b94-a5a4-490c-fe79-08df5c1b4dd7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261026121527099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261026140227099003|6133799003|56012099006|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: OUVNd/vtEZ0nCqfSaCFDN/qbl+xh4oPwBJxiMoB1MjnqHhI3NsHUe8sMHyutTrB+vW+tVcH3SdsfbVaXa9SNAizkJlm40zgpM9odSyXv9526tGmkLuwk/QIziE9jwvznuf67oihwJ9mZ/8sLBTSqt+whZpCQY7jTGOMRr134bUAOcfAJ9biFS/pwAamBGuS7802D2T5xZrpVFaS6K1Mu1s6oCfTFIX8MlVOcC/r9sJL6JFB7Zq1dSBrLNq7Y7uXFNYHa2PwKbT5vvjKxNqHgO83MHuaPf8nDABRhrIvCM9i3sbGuCwvX4A++DY+RzebHsPVyBv4l859yc98waYE7NIZ64gc3XpmrzVRDce5RsvWJ5KcHjP+M7dlsBIjsUD7nwZ0lkb9eX1O7uSCtZQ17lxQz0ifQZOCbG7T5Zy/IQO4MALeSYAtCBcedh9v/wkTUK0hB54zH2qR73bKQIWRb4RieZL+Bi7UsJvEf1ruWUbbOunXjb5HlCUp0jwi0w9F0tMTUwlocMWfnBbY55biml85cnOZsg5CLIhJRNrjTiOwy/uRUoOKwOCKqTImP1NFcXHZENWXDhjV6T2gsXW3TYxL6JWzS2l40qIJQtfQlp9jE5Ishl9WNlSE1pd8v8FG7chB/Dwyy8+QAlHn9ZnLfC2kWMPeEChD7h8lfToZkntA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+5mXltlzQHXD2FEtcAgtZv4xTJwJxFZfWRqA6z8rbjLlhnlhTkVrywd9YvlW?=
 =?us-ascii?Q?wu5TeAayj0ln+KWS7ZTmHxyUhxbBixs/R90rhxY/845w5XXlQFblEQhfGqsQ?=
 =?us-ascii?Q?ff7/qwSoavkvKmMNjShzueDBu5Ux2IbSHPdR2mP40yniVnbo/Eg+6X0x7nn5?=
 =?us-ascii?Q?GrwC3lA/vz3oUTXJGyk2fYUg3WMHN3wYYzl+oxnpjpmrYQqRLngKU1mlnPwE?=
 =?us-ascii?Q?QGHm0nuOxqK7RiKNmC8A6EPb9JqsfVXLQTZPVdwPUv1gfj2ucdC5rRgtPKEb?=
 =?us-ascii?Q?4kRbDH+5yndWdtiLRf7boDS6VY+VdIqt8KRlvp6OMzCblpLrB59zB5o7hAWV?=
 =?us-ascii?Q?I7L45XJGaEQFp+LHZxwEXaFVNldQyZoGnrDIHQmpUCRZfByPL/4H2JZUeorx?=
 =?us-ascii?Q?+RoLS7CmSV6JhwoOs2/W1WHqvB91alNLGJQ/jjFKQHuL2v4ECB558w2BG6V3?=
 =?us-ascii?Q?0mBAO66opzZUEFZHkFb17NxLpdM+hwTxc/aIKLd+vRkL30BelBipiGTlNL8R?=
 =?us-ascii?Q?C8ryXUyinAWx344zhB7To0ScJ5lUA8+NxOI4jhQxQlb9ZishZ2xjwOOSfYpb?=
 =?us-ascii?Q?JteTcRK+TuP2Kos4ydYeC7g5UiEFGow9OWXjBI/5cYYY91+yRxgetYXgwHvS?=
 =?us-ascii?Q?tX3kxC9eGrURPe0I7b/AawbBQEtuapIEQgqgR1C9cN7YpnKIp8hmqNAFCuZk?=
 =?us-ascii?Q?ZlAhqyaoyeulYqp9FZ3lq3IhRUjDNxLeEg+u3Yle98itX1jduz8erg4zYeRm?=
 =?us-ascii?Q?IyyxyM38FwgfKjxG/LSafx+G65qXbcvtkjFeMw00EaFPDmfEeOBcYaNZcyyw?=
 =?us-ascii?Q?0PRZnsuuSBuKfh0nj6YkaMiSID6gncCRY7y6242xNZUjspGmypUP9+fopOlb?=
 =?us-ascii?Q?2su0z5BEPkKGkXFLriSq5gsJyBtrbYFv49yh60wmaRqWoNNvb9lOWFca5126?=
 =?us-ascii?Q?Xvwk+v7UIbdc5FjdO1xIcZ/PSeOqWlClAGUJwcQLhWk7KcWnh3GXPDxBi7WX?=
 =?us-ascii?Q?QAhjxhmVe+b3PW1TNS0lFUlc/f9K17c/N7VnYhXUvQxool7e3ytv/Ia0a/zH?=
 =?us-ascii?Q?Sssg/wjBwf9P1OTqOtyvfFxD11+5BsJWK7auWepbF5F1B8/a97bSg6dOsOnD?=
 =?us-ascii?Q?mNwoUJ9DHlTPgGT6uRQ/L1GxCzYiybFKCUR3FWFaBU39UaBSPmNdzKJ+PDBa?=
 =?us-ascii?Q?OvRtuFTLAWjxbvT/gEmy1nG1YvgEyNmMwGi3P0j5NE8YUwNgxGBKee7B8TfF?=
 =?us-ascii?Q?yB8SQPZUicgFUuhJynZRai1Z1uLv2cxUO5v739b/lVGeU1ysKFna8rhNDYpL?=
 =?us-ascii?Q?1Jy4hP1OKrcV9Hj5LQ/Bx8k1eCi9VMrFn0JZMQJLH9yU/LgZtK3/32CAtKhe?=
 =?us-ascii?Q?mZeSYqZkx2hNIUKL57jfxXQjA/uv4wJPFkraXhH0C+tOJcW72Zf/baXaILS+?=
 =?us-ascii?Q?fCw3CUiMfsRfhLmUCVYUTnkt3i2lBymZHxaUKFFaLwZNd/yLm45s1Vwo9yjy?=
 =?us-ascii?Q?sAS64C9+xLC2CnyBLTwiNpGnHWSxIMxex7Sab4YJPIHHzkG8wm9I3l0tuXwk?=
 =?us-ascii?Q?wdo5/ks7OEfq1J6Dp31euUacH0QYSFZ8+Aj5HG5bSX7oogUck6AojKfPn2/T?=
 =?us-ascii?Q?f55kkgQ+IlEE+sXiGXJLsodPGieuXFjkWhN9psOZXMvpdUjYWRXRuBVIeQ5l?=
 =?us-ascii?Q?Cjr7qulKuG8rNUubHURyJaFQ+R5jRbs1I6xH8j9H3OMHl2QoirLhxpw8EZGk?=
 =?us-ascii?Q?QBEqMjUwrA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b021b94-a5a4-490c-fe79-08df5c1b4dd7
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:54:05.0894
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1+za8SQ44B5Z54/Tau0aHK9x7sttqWawS3tAvEijEwfhaG1WOa7VgSrEmQc/JKM18qvoD5Te8TJFEw4Ar03FJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3152
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 08:54:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253162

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
index 3d92b6525b..7039dd6069 100644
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
2.55.0

