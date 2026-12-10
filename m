Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.741.1796925093570792818
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 09:51:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=FUv217o+;
 spf=pass (domain: axis.com, ip: 52.101.72.47, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j+qSl5xJ4WIjqUu3HisNtp1JXSIXhIV5/mToCsyMn5bRuPIsrT52zxdW2cpQWAUU+q4KFbYEfnFYXOtEDocImqShQQ6vesshkow+L5XRXHIw203avNUbhbm835hJ7I3BtOI+WoXKbSqLV72/iL+eRX2JpfDxjLBOCk9H7Yg/8M4Pe3He0ZG6HjUnSc0kKxbJwrtFAoO9R1X/pUcTuh/F+3P+2tsVQIUK4kfVuMBAKdTsSNfmyuhbmFHegSZG4mR8McR6W+iQiURgxMmi7vh3JShjneQBEzOJuwIIsvFfbUDL/yQqT77RWYtyXS61ez5TCDWLYXooHMtITQAuUTSgKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c2zVW8SZwUqkEgJt6Sjgfb+zhUo9MEZnX905fwulMvM=;
 b=GClRmCbth6X7IcCA5qSTj5wuxyctQjcx3sdQDquAXN7xhx+d2ct4gNaGPMZvuV51kwnc5vY/ODCR9JD+SSC88zE/oX+4gd5K+GGRR1iHc/clF2CQKbAfZkrzXAbN/b4W2dyNokiG3BgH+UAbsKONxtaw60d21XQhLngDuOsdQyLUHa2yBYkfYNTwKTURz8CkwhICwSkFUs7kJ1cgdSvuVMO6lulmnnxK9AgmShM1TzTPqQxMOj7ZpdAHRmdnmrXspe1qM97rnhDD70Zil9wv3AlkrHTZBUtlmgqBd9NdOG/bDr5qWxAhVpp53iCnWReyMgroGEEWtjWFHDxG45DGIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c2zVW8SZwUqkEgJt6Sjgfb+zhUo9MEZnX905fwulMvM=;
 b=FUv217o+WcZMx354XVDte1aav4uC4XYGUvAuWTgwtpg68djBDOXx4gq8NkilYKdlv5FjRfjeWJSd67kqZKwxUBgrwEO7Tj24XBBKMlBbzHwLqKxDZ6i95T1GivZE95t3TyZEcGqpOowaf7lx/NG9nG9gh9766tneZeJdUOb7dKc=
Received: from DUZPR01CA0155.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::11) by AMBPR02MB11813.eurprd02.prod.outlook.com
 (2603:10a6:20b:728::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 17:51:29 +0000
Received: from DB1PEPF000509ED.eurprd03.prod.outlook.com
 (2603:10a6:10:4bd:cafe::44) by DUZPR01CA0155.outlook.office365.com
 (2603:10a6:10:4bd::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 17:51:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB1PEPF000509ED.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 17:51:29 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 10 Dec
 2026 18:51:28 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 10 Dec 2026 18:51:28 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id AB68E19A5
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 18:51:28 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id A71BB12A9FC; Thu, 10 Dec 2026 18:51:28 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <openembedded-core@lists.openembedded.org>
Subject: [PATCH] pipewire: Don't do dynamic package splitting for native
Date: Thu, 10 Dec 2026 18:51:26 +0100
Message-ID: <20261210175126.2917055-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509ED:EE_|AMBPR02MB11813:EE_
X-MS-Office365-Filtering-Correlation-Id: 289b492c-075d-4f71-71db-08df56e637f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021121427099003|18002099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: WwbrTr5CXOqBdg6KKSyvAqsiZW/V5ss9KFlT6zK271dXcv21BLlpEaQ/LDCd0kVPfXjtAhIagdwZDmsvlyWBkD7vrWHI8voR7QyWi9ZfrNQP4QeOK5unUPT2bVM1zxmLjPiiamKtgqN35m/h5Deb7/pkJ/KBR8cKZ6BRTeV46F/y4nf3OVmlA4+dN02wSykeBEnfMn9wfWDATxYzsb5XjH1+HLxvTOAocc+6p4RQ8yq7SBIobdVSb1z/QJKMJMzXLsJCkfjqnnmPuJgzZrNVxL8UkDWD5OqKROsbeicfKFftn86L6k1icEXYl+rK7+wXKTPa9ziZEWJSx+f+HqMmULrWj9V2Asdj3N3XFNXYEhhurHch6i2K7kDP/87z+Q04NJ2jcdu5ZG3EvwIPyICTB9+EZob3U4VdBCJ/EVcWstfQ3+RtOnNKIRDfP0q0YpoAT0pHv/pgshu8lqUbox80iD2+kBvH2JbSDkA+cTZUlnerm8Esrm4uJoQZiibE4RkaTD8q+jlI0GJ+Gtm2p+SYTZ7F9Hs8WFGlXVJ8FdFXnYNI37Y6i86OaOnStrdUlnM50DbnNGa3KwC3sNC4o9awIry69SOWd4UTthIZwC9wppbhP0uChh04d5w2UVzr3HGOQisEvRhvfPB4ovjjC8OQcRNIDFGJgBDtrDO3LYC3/aYUP6NQ8w/zJuUoEpOtzTlq5hqbUf/YyI0QmNwR9/Pwig==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /svI/M+kLwt2s3JpH/j9vhZPaOYrTy9MZ6+ALqAKHUM0mJct52ayAd558yOXjWq733j+Iwg4BNwDsI0Hye0yQQc11k4ajmo2pXXMva9RewsR5VJQDk+/163y8JbFXcWnWk9Z4rRepWjc2KeOmiAyT7RaQHXXmii9pyg1nNNauYXviLsZNjlb1yh7g+PQ03F4qfV+ZPKU28pDl63TH6jQcBCdDEbK8UjDIbZeAKlO5hI7ZQlUrPLQI6Zful9oFTHHOWPhkZX8s05yEC9ItjXFzRocqGUZyggnxnnOT5KR7XtigBUDHcu4kcGVfwqDzoc53IQX0lfevdvwpVedV5GDs1+uz3PnPzhvl0x25qWuaBZ64igLLy355xHMjBxDmeM4wDJ/ZiqnBnK+GEe20mr0fPRE5w53k6avt8UkVTZQABd6Jljl0LTSWxfjcRtLmXOb
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:51:29.0447
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 289b492c-075d-4f71-71db-08df56e637f1
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509ED.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR02MB11813
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 17:51:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252553
Content-Type: text/plain; charset="utf-8"

It results in a lot of errors for various non-existent native recipes.

This restores the behavior from when this recipe was in meta-oe.

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb b/meta/rec=
ipes-multimedia/pipewire/pipewire_1.6.12.bb
index e31f2e2443..0361e813fd 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
@@ -206,6 +206,7 @@ PACKAGES =3D+ "\
 "
=20
 PACKAGES_DYNAMIC =3D "^${PN}-spa-plugins-.* ^${PN}-modules-.*"
+PACKAGES_DYNAMIC:class-native =3D ""
=20
 SYSTEMD_SERVICE:${PN} =3D "${@bb.utils.contains('PACKAGECONFIG', 'systemd-=
system-service', 'pipewire.service', '', d)}"
 CONFFILES:${PN} +=3D "${datadir}/pipewire/pipewire.conf"
