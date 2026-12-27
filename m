Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14817.1798386541469201901
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 07:49:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=nFUS8Nun;
 spf=pass (domain: axis.com, ip: 52.101.69.39, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D6nRrvSImCT8vx9HYoXCIk6zgFUR2JUf4j4PhqmlVLEjmPcFjutbYcVb5t3t6nLM3KLlQi1MAUUbhc8Br2/qkX2SKQP2aO7yxkjCb7U4v4XkIk/wBtG5Vr73jAZQujbBzKMwpgGTvn2tnw5TqyzCrtN56aksehYfK4CO5c2odaQsFs0ytpcG8TL3IBXHQB96IGOX46toMJ/vC2dMIZRbN2rWPTm+FoErOmyAZ8rd5PRLlArH6fG4urUy7gvco01fzc28TfM2Sm7sRft8giuWn/J7kzuc9/ic3VHo+YEGbitw3TpyVCpLe/4urzhBDZaG7eNCIc8mxxFeEbH1KviW0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NmKIF7AfbMqAOjysf9x9V+zp28gt9YC1VKMIZZ7U04c=;
 b=uZCLAtsF44n75+A8QztKizqbviG22CRhuADvOHjixZSSAcR3LLrbxN/HgBvBdljpAsK2FozPFrXdRP+dTcnitUxPBAlxNFPEFQBneW/n5fvAU5qPV0VCo+/Up6t4KPcQqmy6sz35BG+PX0RHJ5vPXhtaP6ga8g/YOhTgYHbOydhwp2jphRd3ia8V/IXZgcJH9LeyWkmoQJrNakujXH6sFsxSykf4fVvqfhPWCxNWz4i2fk/eUlpXklsfylNhXtwU051qrRVrlC6vl5tYBaiIvaLV1e5mOaEYRc/iI6dX2iAdGakIyuWk/fb6VprKLdRAfsbcc78IEbkiuhRrXMBvDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NmKIF7AfbMqAOjysf9x9V+zp28gt9YC1VKMIZZ7U04c=;
 b=nFUS8NunE11EaPP2cGeqhx/Xp9fXydCbOaLiahS90acKXmrDlTiCsF8rFUUdCaDh5ZA1mthesYk/uQtxX2h8rhvjtLfFCjWh1LAyMcOP0bdFdrqckydOjX4Jw4cS+pfSEiCUSutxz0d4ob6TwXIMHGDYtoHVPvDdyLbrt48lbxg=
Received: from PA7P264CA0263.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:375::14)
 by WA4PR02MB036877.eurprd02.prod.outlook.com (2603:10a6:1d0:107::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 15:48:55 +0000
Received: from MI3PEPF00008496.eurprd03.prod.outlook.com
 (2603:10a6:102:375:cafe::6b) by PA7P264CA0263.outlook.office365.com
 (2603:10a6:102:375::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sun,
 27 Dec 2026 15:48:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF00008496.mail.protection.outlook.com (10.167.240.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sun, 27 Dec 2026 15:48:55 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Sun, 27 Dec
 2026 16:48:54 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Sun, 27 Dec
 2026 16:48:54 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Sun, 27 Dec 2026 16:48:54 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 0F8F92B65
	for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 16:48:54 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 091E812B2F9; Sun, 27 Dec 2026 16:48:54 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <openembedded-core@lists.openembedded.org>
Subject: [PATCH 2/2] AGENTS.md: Drop a reference to BitBake
Date: Sun, 27 Dec 2026 16:48:30 +0100
Message-ID: <20261227154844.3379488-2-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227154844.3379488-1-pkj@axis.com>
References: <20261227154844.3379488-1-pkj@axis.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008496:EE_|WA4PR02MB036877:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f8cfa31-2f06-4790-4fac-08df6430e9f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003|261026140227099003|261028144727099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 48SDKUsHp0FKBGCMEB/dT06LvjJqcxABkkxWCEOPPioYTFjMrWhLxZHohLxg2DZeL0U82og7c4X+e2tCPQMnGo9XmARKNDrP8xQwZQmK4/+xdg45i5gyEUYbgpGSJnMRSvW1MUuFwgdvCHmqHvtD/yGTwZAx/0HhKXjd2g04WCGxMEfRd0a4Lr7rhEfcAanxH4V2EeV6L3liBheS1EMP0PhESulWwxUde8G1xoSlc0KQWy2KTrA/X5RqO17Kq20KHe2h1TLzE2Ewi+oQAL5O1ky45ZX3K6sCvbYAGecqDDv6UKE0Anslh7vrC/CvvbiDm7TQrc4bu9moqPx4kz+EfRK3Aot7xAL61BaD4x5WEFWXXfZia6B6QdahWUG/n6005N6GrlWqsXKG3r2DIlGpMxFgIM4y7Zsn57EVB9EEvLDSXvOcbaoPwx1B6HFJYjVq1+cVuWOm9lA10FfL1Wzoq1D75l7RpmZQFdhslQfqu8fVPrD4uuNcznBx0TTRrq643BqhTdc4sVRHRV4F9wjXqHQxYL0YxkMaxNyTTcQupraHcb0BrgC7aQe25uDZJtRW0+1b8XcChtMDlJ7JmDsnOO1cFdO7Z3/INigQrM5ST4D4Fp9I4ha3vCpMpUJNj/WrN9CE9l0RhYSa60rHOr7BoeJMX1aMh2LoF9AfDXoGqy8RFPcyONxML3co9p/nkQ/62rOBYjpMH/Hj2WPmtQ+ReA==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: We1/NeuEpnJga6fOkAhipMsMJRe1fT1gaAs7TsYPKcVauDaeGn+tdFb4NPAmdZ4+B8wpSuMOWJ3ivMY1vhL1RJUlazMeT+Mu6jd74IBfOflbQsv+l5dwqoaVr5g4bdR4iEP4swxW6+eX0pWgu2QztHXo1TM4wizivKCvZZU/E3aZXrzGwWn1fSI6gIbi5BoDgPO5zfykPwaAisGLmGGpqIobzkXZj1EmtjZaHjOhA/4gWloxAx+/Zni8RDxV8zIHLXudt2bGHpyPdf/iHJ18Uqu0e2UKDLZlzkUj/wJ8qbB/mH140rKo0Tv9ldli77c7ORjz4vkrC5FOojA1UEW8Xw24ISPF8IwewlWRODxdFn1QWJphdPtTADoRVIkd5VBRsPN7/1NJ+GdbXa77NyRviQWW9WnNpxxSDWFNUHROrWANBMOReTPgZf1pCydM5X4z
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 15:48:55.5933
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f8cfa31-2f06-4790-4fac-08df6430e9f9
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008496.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR02MB036877
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 15:49:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253725
Content-Type: text/plain; charset="utf-8"

These are the AI instructions for OE-Core. BitBake has its own
corresponding set of instructions.

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 AGENTS.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/AGENTS.md b/AGENTS.md
index be9bee6107..80ca831b23 100644
--- a/AGENTS.md
+++ b/AGENTS.md
@@ -1,4 +1,4 @@
-# AGENTS.md — OpenEmbedded-Core & BitBake
+# AGENTS.md — OpenEmbedded-Core
 
 Guidance for AI agents working in the `openembedded-core` repository.
 
