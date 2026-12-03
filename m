Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.10])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10660.1796291501228501311
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 01:51:41 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=jWL+9kPg;
 spf=pass (domain: axis.com, ip: 52.101.84.10, mailfrom: ola.x.nilsson@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=beiiVwrKLl/JKdRIlgC3TjeS8hAD2gl1qY0tGeHxwWDKW60roxMttayxFChQByfUD5VsFlHy8kclzXeS0yubfoYmL1HviJ9svv+W7p8zZ5MLmuLE+yjPKl97JjrxyLgw43Cz2CZphSseK1SfHKqFeTbx5F5dYxZgRdcRYaDyd8DWYwCq98fqS7Kgqg13IcWlaAhkZuVNrQAmfLYYf/4sYeRrlfv1cMIPQBOvHoOMBu9e9laIbtR34PS9pUMECP8X8BQ70glYjW9ChcObA3av831K8BoMUJeyXf5iaW/eZOAJQuvi87uIoncBKhpFqCl7boTpqvQIxX0jxqSQ4QmLRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ry3YSxiqnJSDSJKfuk9YaVozBrD2q5lfs9IArfcIDRA=;
 b=lnn/DWo8+52/r6cZsdCoYnh43//UygshiooYnA7ueGQ9AIgMQz6CpoQYog2U/ZltInoaj1ezTrtzRZASAdeUX9BR53OwIBGoy8zjeWPLTh4MSN2S7qrY66ccAXntcBz/xGC+GmVialdmfxD5FWHlxDSewzoHhMiiqIbUSQwfI6lsqG0jnkMGd+gK+6moH9DMAXlpTe058a4pRfrs17Fo0yw5/o77T8bwGcVIwTUFswJOweHdhYq9wFDiiMtihL8m0zcWnlr5zdHfdgWyYak7hyREB/XqslZd8vlo9wL52I/fZelNxKdByG+wQGYOFlfD7HiuJou42+AtC2XnPSABeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ry3YSxiqnJSDSJKfuk9YaVozBrD2q5lfs9IArfcIDRA=;
 b=jWL+9kPgtVlIklBlbwNIxcposbg1pebl6SPZfpuwANyDJJE6KOlhcHfb5eSxh3+TqChKk3IKsU7RtljryF9rgO9GztQLFDb0ZHmCFy55Ym9B/5ibDM7srRdivRQWHRglArt1flmzF4nllSY44MIr5HIaDpQ4Gr7VxumJa+KDRFs=
Received: from AM2PEPF0007808E.eurprd02.prod.outlook.com
 (2603:10a6:20f:fff1::577) by AS8PR02MB8591.eurprd02.prod.outlook.com
 (2603:10a6:20b:54c::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:51:33 +0000
Received: from AM7PEPF00000053.EURPRD83.prod.outlook.com
 (2603:10a6:20f:fff8::217) by AM2PEPF0007808E.outlook.office365.com
 (2603:10a6:20f:fff1::577) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 09:51:33 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 195.60.68.100)
 smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 AM7PEPF00000053.mail.protection.outlook.com (10.167.242.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Thu, 3 Dec 2026 09:51:32 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 3 Dec
 2026 10:51:32 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 3 Dec 2026 10:51:32 +0100
Received: from pc58073-2410.se.axis.com (pc58073-2410.se.axis.com [10.88.67.1])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 28C521699
	for <openembedded-core@lists.openembedded.org>; Thu,  3 Dec 2026 10:51:32 +0100 (CET)
From: <olani@axis.com>
To: <openembedded-core@lists.openembedded.org>
Subject: [PATCH] gstreamer1.0-plugins-base: Set explicit OpenGL Meson selectors
Date: Thu, 3 Dec 2026 10:51:32 +0100
Message-ID: <20261203095132.1758043-1-olani@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: Ola.x.Nilsson@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000053:EE_|AS8PR02MB8591:EE_
X-MS-Office365-Filtering-Correlation-Id: 22738c69-cabc-4e87-dda6-08df51230322
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: VqwI5MZ2CVesutHlMqMehB2AY9SmG3PrALozOYCTXhYXtSoxz9JpWmHEZFCOOgZl3z1m1bFal8tirBazpwiNc7RfWqUK7ZogBNa8tqBugovIQCwrMx7ZJ9PqxORX1REa/9PwElBzZCSeR6pSA+AxlYHO/0HkLD3Aa3hMcBMSyncR+FSJ5m/nEeIc8NtwWxaKt2cgAeYZ7cv3uikKcSxFHlOWRq7bENWNuLb4WNreBDjFid+RJq0pOkzsjmkhBmy4/51/0urLy5l4Yz+FPL6BjCL8muuHDMwbqr1IYKQetUYq+1MUuW6HXRG9bJ6NX195zr4O1lp5WY8XyDFDgTZpKc4M4GKWWG+vaV0iShrYpXfdZOq1rhN+gvCSbjMDB15VL860BNd6TRC/ihGYqXeV90fLS0DpABaOJ8iU8D/DhwJ7DlrvIZYVUucKBkAnl9CTlJQISJCxuNaiPH967/z2IB5Cq4EUZ2oMfi9x9K6yQCaQaPOOozXzva5pEaynqyoxAVZuup7lP35qSmyp/aQBG82jzq/bbovp1IVuEu6+9SOt+fu14mxjTR/rr/Dg/0lZr7TV2g6FX7ihibqJC7ZWFd7hPcR/8ToslwF+o2EDKpoNhQsC2b0bDFZ+tYYENNZJs/AXXLsixswt++CnWVEZsWhpyt/jcvuPCCLDdOeKKxuuGgCQNzc0bdpGKlgNjAPkrATFWVKui9cHP9E+USKOpg==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: duA5q77d7aEEJB610W+xPVkUAch9Ine7vbZ/JtzfrX4w5PklduIheb8cLAy9Ur+TQ2yF/hP7dlEEhYLApHRbusPJ6GtrWUkK4FwsJ1bBoE9K+1BYK3phZYpId6lCifrgGB7UuTOC6FK09+xhNOlG2gN8QHqvSuBgun8o4n0TIfT3GeLCrHsEtJKZ/420grvyJGxMPZ+0YUL5XdfnlFc/3jpPQxBKrm+5LUfLzbZPzf6/1jURquzUeLVgyNxZJ0uAJIBU4dfqkXohiZESTFKAZdOgSgnW5auRMOhQTX+LAF5dwv9S8UKwTB0Q+gH25TkMJZJPb6hEGgTPO9NaK3b3/gFfho8eAyiEkdbfAF0Ag5k9iIpdAFA71L3GvuLo1zd/siJQftXnPSym4P15aETDdww/wBlEiozHmEiZfenhA3z18WxObfZnB3LKBzgFIf+e
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:51:32.7816
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 22738c69-cabc-4e87-dda6-08df51230322
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: AM7PEPF00000053.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB8591
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 09:51:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251881
Content-Type: text/plain; charset="utf-8"

From: Ola x Nilsson <olani@axis.com>

The x11 and opengl PACKAGECONFIGs pulls more or less the same
dependencies.  When -Dgl_api, -Dgl_platform and -Dgl_winsys are left
unset, Meson may autodetect and enable OpenGL support even if only x11
PACKAGECONFIG is selected.

Pass explicit empty selector lists for GL API, platform and winsys
when none are configured, so Meson does not autodetect them.

This may disable GL integration in configurations where it was
previously enabled via autodetection.

AI-Generated: Uses GitHub Copilot
Signed-off-by: Ola x Nilsson <olani@axis.com>
---
 .../gstreamer/gstreamer1.0-plugins-base_1.28.9.bb            | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.=
28.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.=
9.bb
index 0f7044b7ad..66d1c0c0ca 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb
@@ -88,9 +88,6 @@ def get_opengl_cmdline_list(switch_name, options, d):
         for option in options.split():
             if bb.utils.contains('PACKAGECONFIG', option, True, False, d):
                 selected_options +=3D [option]
-    if selected_options:
-        return '-D' + switch_name + '=3D' + ','.join(selected_options)
-    else:
-        return ''
+    return '-D' + switch_name + '=3D' + ','.join(selected_options)
=20
 CVE_PRODUCT +=3D "gst-plugins-base"
