Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3107.1797967192076742131
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 11:19:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=C8Y/U6gJ;
 spf=pass (domain: axis.com, ip: 40.107.162.43, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aGt5fWXR/SZA2KI/ADMCx9Pqfsa8PpbVkYrvBd9h518VZ1HS4Y47ML9g6UDGrAt8gs7puzv4H8/KN2twtdfaHEP8WyF85NdWbuIxGvO8M6sI6MvMRfgmdrB5ojWlFQHH45nwGF1tnBgzubrZLWkxTyd8ns9uHtai4rk16p/+l4F/syB0ITFJE8nEuPXMpCzNEhEfRDmNb25NQ0H/WlSoeUSgpzc7f7fNq/BmF354umOzaUmWmKvMotCPaFK0tEilTaayl9MQAyIfRT5enHWY5qx+NZgN7V9f/AHaQcAKmoMLlxUtqUGYzZNSrKLyDhXBTcbZ9+U8BPvxLqxknJ/f0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yK7B/utMkZLbnkFNQZsOxp8BoA+87ipTPBT4HQJC2tU=;
 b=rW/h94k65PsYAF6YJ18oDepppYg1KA/EmcYb+QsONCUbAOUhMcePhgjOi5fBOTFDmZXFrLlkbDHUwpAEovaYE61Ez69JBy1olAHJQqf2tPXHLlTJ/qL3AhsbORuJm1q8JAz9tu2jNBwHjHuGHYborYVBNYHSE36UZ1AmDn+c6D6zYAG6Pb2RZqKJIlPIDCPJ7M7utXSjnd45HxXUDISwP0qQPooqjhjmFCVxA6U7YU4wN1gF7yxyEfEUMjfJwW8/9mDlfGkyMrx1W/vfSyV+6fuaWVxNZzxLhjHHjL2nu9DMkNMuNVQaSiNbXOTfaRHVUE8rD5EsUlMIJmIOwIFINA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yK7B/utMkZLbnkFNQZsOxp8BoA+87ipTPBT4HQJC2tU=;
 b=C8Y/U6gJcSJNE+fI9pr8so3fPrTAck5V9QvGZas8wI8PZSf1Oxt4b/WsOhY4z7H7uhYWdxZnVx2Wscsjkiwh0VmcqBB7nV4Jdz2Jhje/VxaE2pKDzDPFDmClUrlFmAavhhPRrPrvCxp7W/iORjjvTyCeMniSfK/WYFRRtI6jrfA=
Received: from DU2PR04CA0348.eurprd04.prod.outlook.com (2603:10a6:10:2b4::9)
 by PA3PPF4843D8DFE.eurprd02.prod.outlook.com (2603:10a6:108:1::6c) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 19:19:47 +0000
Received: from DU2PEPF00028D10.eurprd03.prod.outlook.com
 (2603:10a6:10:2b4:cafe::27) by DU2PR04CA0348.outlook.office365.com
 (2603:10a6:10:2b4::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 19:19:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DU2PEPF00028D10.mail.protection.outlook.com (10.167.242.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 19:19:46 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Tue, 22 Dec
 2026 20:19:46 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Tue, 22 Dec 2026 20:19:46 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 860822AC3
	for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 20:19:46 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 7E75312AFE1; Tue, 22 Dec 2026 20:19:46 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <openembedded-core@lists.openembedded.org>
Subject: [PATCH] configfragments.py: Add an --enabled parameter for list-fragments
Date: Tue, 22 Dec 2026 20:19:42 +0100
Message-ID: <20261222191942.1296824-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D10:EE_|PA3PPF4843D8DFE:EE_
X-MS-Office365-Filtering-Correlation-Id: f6a3624a-023e-49e3-7363-08df60608ab8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|11063799006|56012099006|6133799003|3023799007|18002099003|261028144727099003|261009223027099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: /eOeNSnAEB8dUMDMj7LuTo0NmcJVz7vlb/VrLU+oL0ZphCkgJV1LuJ01dy5olEr6jhXvqxQMXDnUlFLJuqhsyx61G6nRZeVZhJZVflHvFvQS/mDx0Wgy4rq8OzV2yuugxSOeO961PehJBd06P/7kJZThBywctuKZkNUsP1vkgBvP3v7Iup/ELeo+ThV5gktmbEqy89b2/vnwnTtkMb8vYfg25fpjUjCWITo08vB2aAnV8m8Kjh/v2UjI5H7ts1xrYdipRpUq3jNTARY0IEJVwUir/qqgW6Q793uGIk7Cc5ctST1cFkFxFhh0Bdw9ugDl20gvD1qkwEQECRoTFVJ1cWifgM2w1c+PcFuB3w7Zuhzi1excaBcYF0YQpX4T/NIdx5k7LLUWBtjd4mig9H7JiBwlJ9DxJy84FmVwLpyyRRVZ7ljZmILCy6vJ8du4zBZPv0b7wKrVuvc0Rhu2Jaro0RGPCpXtQlkKx51uLwn1481vBMUgnWgWAiZHyI3i06KFv5T0qzID94jou1fUXrEc+qQKgX6PXeLuU+X4VBuJX91eMlD6xp0TXcDHHYbcyhM1ustOANO4LNdFsB3bs3vWMHJf9Y1HJZwxzYkMSTr+clTYyHQTsptP7lpnl+FmMsvWKTut1kJheEgz2kZ+4IESd3BLYhgdfwAdt6z0VzsXWm/bmRGDxsOpJ4m4Ta81c/NhQAB0mKnXMH8J8z29kwsRHA==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(261028144727099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AZP5lsbQmW09o9/47+3fWMxzEilYrdcLLQTJiJquLFJQybjD7eAITdqM0Kt6EqyxBHatHxAd4SvhnrDHlN6HllcNkJI0OjJuY8p5o6mAThKrM5vIIb9Up7M9c7ZsVTgS+Zj/ZACEGe66QJ+vKGezvwnbH6PuxOdvLi/nTwbhgDH0iIMQqvkFnxne8Lgg6P+XkPLj4ybhohWpXfhDmUI3RZv5VGoKzvobun/0zmUXg3xfzaL8anHDLT8UyTkzOiu4HBcqkEutESKj+8oyy74oqvQwyImY02ML1IzC+pR2VvVgu/MhD9+ZmzpR+1bUfl4cEU1dtCqHQfZ2FD1KmlQbUEgDspvbxJtSDuTOlgQEjfsF3usHaSXhhxWAEue/CN2AgVXmFFNO0eBg0vXTwQrWbuByxSe09zh9OchYsIagk+NJik2kzZUl0nZytZMhKhDV
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 19:19:46.9855
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f6a3624a-023e-49e3-7363-08df60608ab8
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D10.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PPF4843D8DFE
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 19:19:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253573
Content-Type: text/plain; charset="utf-8"

With `bitbake-config-build --quiet list-fragments --enabled`, only the
names of the enabled fragments are listed. This allows for getting the
active fragments without having to write a parser for the otherwise very
wordy output.

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 meta/lib/bbconfigbuild/configfragments.py | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/meta/lib/bbconfigbuild/configfragments.py b/meta/lib/bbconfigb=
uild/configfragments.py
index 46fe3588d6..f70aea9fad 100644
--- a/meta/lib/bbconfigbuild/configfragments.py
+++ b/meta/lib/bbconfigbuild/configfragments.py
@@ -79,6 +79,12 @@ class ConfigFragmentsPlugin(LayerPlugin):
         allfragments =3D self.discover_fragments()
=20
         all_enabled_fragments =3D (self.tinfoil.config_data.getVar('OE_FRA=
GMENTS') or "").split()
+
+        if args.enabled:
+            for fragment in sorted(all_enabled_fragments):
+                print(fragment)
+            return
+
         all_builtin_fragments =3D (self.tinfoil.config_data.getVar('OE_FRA=
GMENTS_BUILTIN') or "").split()
         print_builtin_fragments(all_builtin_fragments, all_enabled_fragmen=
ts)
=20
@@ -200,6 +206,7 @@ class ConfigFragmentsPlugin(LayerPlugin):
=20
         parser_list_fragments =3D self.add_command(sp, 'list-fragments', s=
elf.do_list_fragments, parserecipes=3DFalse)
         parser_list_fragments.add_argument("--confpath", default=3Ddefault=
_confpath, help=3D'Configuration file which contains a list of enabled frag=
ments (default is {}).'.format(default_confpath))
+        parser_list_fragments.add_argument('--enabled', action=3D'store_tr=
ue', help=3D'Only print the names of the enabled fragments')
         parser_list_fragments.add_argument('--verbose', '-v', action=3D'st=
ore_true', help=3D'Print extended descriptions of the fragments')
=20
         parser_enable_fragment =3D self.add_command(sp, 'enable-fragment',=
 self.do_enable_fragment, parserecipes=3DFalse)
