Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.67])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14796.1798386542453825123
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 07:49:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=KxLZ5NqB;
 spf=pass (domain: axis.com, ip: 52.101.83.67, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vRTqkFfjxoihxZKJmO1C9WeCMMW1WWgajq8+1nLMAui5wSoegxmosVhShGeB7bbdN0lkFKdtyAJHB+wZoFASgDR4IvDq7iantf3rBta+XmfKf5LYnrWWo1Z/QVN2fuXNOQUfIWBMyND1uO3/5x+WyToKTmWLTkX5fNx6hpB9WmDFmIY+a1pbaqjhNfspf+ly07UJhZdzTwPG5w03ksWbbX9/Yv9bGAFgHWO3GN4Yrn6wIc6FwrXxbNA3NnYUo5Xath2tQ3uUKo9BKVpfntGv3ZkCWAP3QDWf7TdyFrYljh+5zGzbL0j3ujV1VkbpcS5n3p07ArFH+iW294ngSoLGkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7uUfWeCZvCeK3u2VPvNolq3RYJWGMZIvkKyXWb3cKwM=;
 b=CG8TDU1Gn1RRZkRDzBeavLi5yUEwCcCYkJNGOaqxCMC40Xw0U97FnY8GoEfrljCJpp6/mwOIZp85rB2xFwW+qB/bGyH4MiOJ32x1dMADvNTjx7DYjwin6W+xf0s/t7NCsG4CPjE7y1AuH1t/GGToH1xIUA9sgZ9OZMJ45iZd0ds/1861dPIwbu8gI7SKSjeyT2MbK7P5gpk3Dz7v9qYQLFZougGE+OiVEnHxwvwVzaOKktZxSWSpnwzyVa/a6EaP2Q6hEJvBTbyGbE/TjLQJNmqw6nq1F58i5diQ3yLWZ0Of/9foBJ57C3TZxu3jJV+2sXNRiMzevcfIEZ/jEXg4dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7uUfWeCZvCeK3u2VPvNolq3RYJWGMZIvkKyXWb3cKwM=;
 b=KxLZ5NqBH4hSb5WO8rz0EC+4h9ziwCprMFwdt+1O7H5/B8aGtW0afEp/ekKdd0Abe03FG7FjNjhLT/+ciFUml+z2HACiOdXvzB2f/id+MbLBB8exNg65atdN7iXXovJfgPA1BK2jp2vp50pK8A4VokXQUX8+T5xvW9sDA0I3/rQ=
Received: from PA7P264CA0258.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:375::7)
 by GVXPR02MB10548.eurprd02.prod.outlook.com (2603:10a6:150:14f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 15:48:55 +0000
Received: from MI3PEPF00008496.eurprd03.prod.outlook.com
 (2603:10a6:102:375:cafe::6c) by PA7P264CA0258.outlook.office365.com
 (2603:10a6:102:375::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sun,
 27 Dec 2026 15:48:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF00008496.mail.protection.outlook.com (10.167.240.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sun, 27 Dec 2026 15:48:54 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Sun, 27 Dec
 2026 16:48:54 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Sun, 27 Dec 2026 16:48:54 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id ED2B11B4A
	for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 16:48:53 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 03FFC12B2F9; Sun, 27 Dec 2026 16:48:53 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <openembedded-core@lists.openembedded.org>
Subject: [PATCH 1/2] AGENTS.md: Make the AI-Generated example follow the documentation
Date: Sun, 27 Dec 2026 16:48:29 +0100
Message-ID: <20261227154844.3379488-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008496:EE_|GVXPR02MB10548:EE_
X-MS-Office365-Filtering-Correlation-Id: a17200f6-f6be-4398-9c9a-08df6430e94c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|18002099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261009223027099003|261026140227099003|261102123227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: XVsYfynbEOfpNEUe3mMPFL8Z5NKFlyUlEmwQmRE+P0mAmErAfKHmqrI+v+20hqVXINQhKpsn4EV7nn6Ucr6Sf1DdaWOpDzrkTkqfwqDyiwax51bcRs5cd42zlM6MerF9/uKbRZJHcbTIEb3SnygHMKs3cNEzvUXgGIY097skGcCV6aa+gAYfnA5haNHbADeyBBRi3EOGFMJoHAET6wxHufjPT3gH84ABPLpQEpHUObU9uNfR2gBhCV3R/y7MyWCSt+5G6MSQ6u/Q/UqL8I60FDY1ZWYEx9c8ypVtpYZgWMF+5FAekM2I1qfJwJBwOjEDGZ5mo0LGI/hCOtZ5x6pruyKTRVAZqqL2Igb/7lnj4CcepfX4tajRDF8YURE8q9C5xNdlV/8B85I21TzQhbFtd5Fn9FOyH5/gah82Cg7l4zUKnMi/kN022bzwQoeUHIh7peE5Q7YNuVNWF6qFwcn+/CQoeu3eYHQLkQBONqCHzwOtJ3iN03puV9lerik4EevLIEwSh9pC/iKJbZrz9GM1fWCkyZrMUC4gLkIak1GZJb0JtqYc4WPPfp9DWeHh/YH+P4+/YyKqLNJmtY7Os32RzDMQeHtGR5PMsBPUeH6EhyBzqPVIgSQcVzRi/7Uh3zlu/UK/wif92W8+djD8Y7hccg==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261009223027099003)(261026140227099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Hj2l3orHqMNlXjLLMeO6pZbfAXijD1B3QOQrzq1AHXkXtsUOEN5g789gwXraL28hxLIV3hDgjhUiKfe+1+C8di46dxte0zGwInZdwcw9hCgQK4xFAPvzFR9xgBgGdtWCArmkWaO0qjY0BFOm00KLDE2XCxnPDp/ynsVVEjJWQAWKKAMATVeLkDw+AeN1ckR+6Hfx8wq2FeVjUha60cYvs3pEeqt71mWavngUd9n+PXdqSrHafZE2RaXYiznZO0WSQLiJP0m/+QTDWsZBvEomwnjeD9NzW6WatGsPHJlXBbZJdT507xfar1LAya7xN6YeEfl/SHZrayXgQHtjvJDCgBe0Ef61U3/a7lgtFOn6DWBVLAhw/IPS7eS75NAwfcm5Pph+NPk8/uk2Ea8NO7Ws7ln/2mZBIW7PmVW0ebW9CCK9/vhP1RveAKkWTgJJmgPu
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 15:48:54.4613
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a17200f6-f6be-4398-9c9a-08df6430e94c
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008496.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR02MB10548
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 15:49:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253726
Content-Type: text/plain; charset="utf-8"

The documentation for the AI-Generated tag [1] specifies that is shall
"identifying the AI tool or framework and the specific AI model used".
Update the example to match the documentation so that AI agents include
the expected information.

[1] https://docs.yoctoproject.org/dev/contributor-guide/ai-assisted-contribution-policy.html#in-patches-and-commits

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 AGENTS.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/AGENTS.md b/AGENTS.md
index bbc140ae30..be9bee6107 100644
--- a/AGENTS.md
+++ b/AGENTS.md
@@ -4,7 +4,7 @@ Guidance for AI agents working in the `openembedded-core` repository.
 
 ## Making changes
 
-- No web PR workflow. The project use **patches on mailing lists**
+- No web PR workflow. The project uses **patches on mailing lists**
   (openembedded-core@lists.openembedded.org) tracked via patchwork. Don't
   assume GitHub PR conventions apply.
 - One Git commit per logical change (e.g., one commit per recipe added/upgraded).
@@ -31,12 +31,12 @@ Guidance for AI agents working in the `openembedded-core` repository.
 
 - **Mandatory**: any AI-generated code/commit must add an `AI-Generated:`
   tag line in the commit message, placed *before* `Signed-off-by` (if present),
-  naming the tool used, e.g.:
+  naming the AI tool or framework and the specific AI model used, e.g.:
 
   ```
   component: Add the ability to ...
 
-  AI-Generated: Uses GitHub Copilot
+  AI-Generated: Copilot, GPT-5.5
   ```
 
 - Also add a code comment or other in-patch indication that the code is
