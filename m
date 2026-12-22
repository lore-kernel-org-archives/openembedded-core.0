Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.9])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70074.1797922742265703458
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 22:59:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@leica-geosystems.com header.s=selector1 header.b=a5LxkJab;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: leica-geosystems.com, ip: 52.101.72.9, mailfrom: johannes.schneider@leica-geosystems.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z8dcHesmwTOduOhV/3BuKn37ke62/jXGCr0bBFtTzsVJ+3fGEyGOdcs2hZvEUs1ZNTfy6m8H4eK/7Eu41drHQ6t6HYZ+PS6qqBDHaBX1aaaonxwYfahMYzU/jKTXbq+68u28R+Z90tuW0sko6wbCF5N+aDGhySvYZ04chgsHuKr+FE1r8nfnKj1F9bVvzbqVFIuXnQlj7gMiKF1WdszN/DXVUdgd2c/o+fs1raz81Q7pAgcrF0l4DDy5QzgPXsyWRkr7LJIsCaQSDyOB1SnFUEvtAgIh09LXyz+KW4dikbao7rTeqJkJzPcVtosLfDir6Fbfd+Tt9STCvlRE/KIV2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NJcxm9bBhN7X9RYBjpVM0b+LPGFr17AS5j6awZD0L94=;
 b=Zx1CP+862q/zNTCpY5ppTDzLsgWTRZ1hzqQdjH0Pd5W8ApvK8e37jmYbNTOBG3W+JXXkskwrRlfyC7VqPWDhzvcaoVDKadYGhH63WbUhgKxysLTD96F21sI8Hi+nRBm6z0f/xAb7ahGuDtWTs7LCkOHajV+7FEdgliLgee1eRGRhJFXJmExzMX0yLX+MgJaAKIJWv7DIHeDRFz0N1sEUphwMlMlhZVHvuOraSGeRa4U/+wR55uVjQ0mUvIFmM3ZKhkGItoTUc3EiKePKIjhN2Vryn6MXwoQLlqhoEK834VlxmRU1tsOXKdV4T6jdBogLlBZOnEL4zcf2dgGyE4NHUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NJcxm9bBhN7X9RYBjpVM0b+LPGFr17AS5j6awZD0L94=;
 b=a5LxkJab4CB97r1Vcko8SV8NJqA1A0X6yOqSMSNEfnZlbwjf/JjO+JSbCxxlqFc6eDybY081LLBTUT2y6SQO/Qpc5Z7fMXpOVk5gAB5B1t8ZENM7YEldiZPMDpamOr/FmNnSgW+eRlkdalX5fv824vyDcebfv3p36ddBv0opNvU=
Received: from PR1P264CA0186.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:344::15)
 by VI0PR06MB9675.eurprd06.prod.outlook.com (2603:10a6:800:217::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:58:58 +0000
Received: from ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
 (2603:10a6:102:344:cafe::87) by PR1P264CA0186.outlook.office365.com
 (2603:10a6:102:344::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 06:58:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 ZR1PEPF0000E6AD.mail.protection.outlook.com (10.167.241.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 06:58:56 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Tue, 22 Dec 2026 07:58:56 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: openembedded-core@lists.openembedded.org
CC: Andrej Valek <andrej.v@skyrain.eu>,
	Johannes Schneider <johannes.schneider@leica-geosystems.com>
Subject: [PATCH] busybox: restore the sh link before the package manager removes it
Date: Tue, 22 Dec 2026 06:58:55 +0000
Message-ID: <20261222065856.381779-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: johannes.schneider@leica-geosystems.com
X-OriginalArrivalTime: 22 Dec 2026 06:58:56.0107 (UTC) FILETIME=[E96FCBB0:01DD91E1]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6AD:EE_|VI0PR06MB9675:EE_
X-MS-Office365-Filtering-Correlation-Id: 797eb2c5-820f-41ee-531f-08df5ff90bfa
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|18002099003|261021121427099003|261028144727099003|261009223027099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|261022115727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: /qOGta4ict1oTr9e9OeYJhKqoWjMq+FEQG9ZuUbaV9kwobGh7mrvYxJ8dovOpdx9+x6c1darb6e0VJSNXtxeREMN5bToKVPKPSWKjJd/mDX2+Si43IA1af4TSWZGsbtzoWUAFMTQv8wAC83CVNRgyUpN0i4S2k3hEkTCxb6BkUSqz9b/0SMbTR9dBoMnbmAlS/nYA2t/k4/eatDuyqMImASJz/GCNUPW3h9agSGqQWf7pe5jT5p9c+6ELQDkBGw+hPHlhiUO/E+hx7dI94ZudMcvJ7W2uA8KHZx+sEti6rXINhuXrC0jdxAP2ltxhYJtJV+iwmEriVHO4pGJAYtM1/Bck6v7dUGiUPjqS6Q6MgKpvuvXBvWV1WHlAME0he2YqFy36voiTrGA8iAAyeKawwFw5IJs4T1C0OqV8ob6EyVGwuvaXCbKTSczFJOP/7eAcmEjHeNKlSGM6BOHPzReVYsy4lWM0RXFyacfs0gQZnfMrRrQPF+1HWUoY817VeH1twRf+6VcWKtKyjuhBurcp0vH0ZT9Sf+m9rXWcayXWb3RMTmsPIIHnUhggQWHetwtIArPInqF9cvIhoEchFwSQlxH5JVh5W3xsvc3dp05ZTGuG3So+YZ8AVXM7DfJBtDMq2jCvP9L+4pp5td1+Vo7wzr3PMq/TrU5R5UfoSW3arnfBkQER/LKUq2bcnz+z0bP5kQqGcJiY5gMGsezztvu1w==
X-Forefront-Antispam-Report: CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(261021121427099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Fb2uMIWfzINpd1jGuhjEXEXHOMbA4Pqj9hr/QYRPHH/5aOd+7P3FjzK5BbtV87+jgwv0RgPtbzdPVEk3A7bQlkxhtHgOSpVCUHLR4J97gDUXspMj+lqEeP2rl7mHM2AoKXZhrq/xRvnWMAuX8cQdOiR2eKtqCGUeJ1J8R6I23kRtQ20bkoMTmWdfIg95uyMmT8VCDzUMQpZ6WuO+WHI7Kprv/UW9A0QNiO7RpGQH/RNZvqdYJBS6Tstws0hQuujgeSKKNpaHv7YF30kdMvHyJRr99fpMzdYM/5DZdadU7pWaLyGH1dZi+yErmbO9Z75+Cnlw8eA8lEa1hB6j7GXa0sZNxFTEkMK6gVzuoNkc2bWsj8PG8VnoYYln5JUmCr6Ajmqb6PZkS9tak2pfno8E2DocqtZONugQJCHIDWBeW1pvEzIQOf/LZ4RS3iCJ6j27
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:58:56.2236
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 797eb2c5-820f-41ee-531f-08df5ff90bfa
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR06MB9675
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 06:59:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253547
Content-Type: text/plain; charset="utf-8"

busybox ships ${base_bindir}/sh and also registers it with
update-alternatives. When busybox is the last sh provider, the
"update-alternatives --remove sh" in its prerm deletes that link, and the
package manager then removes a file that is already gone. opkg and dpkg
skip it silently; rpm warns, and log_check reports it for any image that
removes busybox, e.g. through ROOTFS_RO_UNNEEDED with FORCE_RO_REMOVE:

  warning: file /usr/bin/sh: remove failed: No such file or directory

Put the link back at the end of the prerm when it is missing, so the
package manager removes the file it owns.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
 meta/recipes-core/busybox/busybox.inc | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox.inc b/meta/recipes-core/busy=
box/busybox.inc
index 2ded1af74f..9da49cfa6b 100644
--- a/meta/recipes-core/busybox/busybox.inc
+++ b/meta/recipes-core/busybox/busybox.inc
@@ -453,6 +453,16 @@ fi
=20
 """
     d.prependVar('pkg_postinst:%s' % pkg, postinst)
+
+    # update-alternatives --remove deletes the packaged sh link; restore i=
t for the package manager
+    sh =3D d.expand('${PKGD}${base_bindir}/sh')
+    if os.path.islink(sh):
+        prerm =3D """
+if test ! -e $D${base_bindir}/sh -a ! -h $D${base_bindir}/sh; then
+    ln -s %s $D${base_bindir}/sh
+fi
+""" % os.readlink(sh)
+        d.appendVar('pkg_prerm:%s' % d.getVar('PN'), prerm)
 }
=20
 pkg_postinst:${PN}:prepend () {

base-commit: def7a72e6c33688619f567049194f6808b5849c8
--=20
2.43.0

