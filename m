Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.68])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74316.1797252651825780883
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:50:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=VsVpQoW3;
 spf=pass (domain: est.tech, ip: 52.101.83.68, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gmKTwq9RxCudqoAS0gFvKSesesyhnbb5+e9yYIVns1/8Dv+2MqXQSd0DnhoPtxBfn2I0O0IV/dE70lWCqUqFswJQwobL3AG5Q/L0tLMZNzJz2hkkbUyFqZDK5EyYDA6Uqum6+6zJcWgORXPb9ifeFrjM5Gy7X53va3JJ3ZPXflKLgw3VsuA5r2zKpnaMl2JXGoNe6uPlBVS8U0wAohFNYHwKHmjsttfAl1mncIlV+xJ4y/Urw/VXZ2dYMQjmn+boKMmylRR5aHYuAxPyTlqOFQZodHKm3iBf6RHrkCd8YRNCeAujHN35K+w2V7zEXGuhqG6uageUaQqM+6LVPPoUww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IMRFFzZ540dTOhbbov8lcpf8mlLzw4OsHELHiR567yo=;
 b=AmxA0hS3QPjhJoinHbhC4R350vKBEYpGT6T6JPebnuXuWtv6WtpKi/JyyT2IEHsgM7+RWbt4EwM2T7BuLkX0G8Mv/Wt4UKW66RgmdcNEbDoyPYHLTtsCyRpB4YLWXOi+fj1SfYUbuk52vV0RZJKxKBZpJp+h2zYzkUxUOZc0L3PYb0BKs9pLSg8y5vP+IkA+AFkzepZLdlfNlfzl2djslfk2r2DUTt5SyLx/Z/qC7TxvVO7nLUJE0tAmBVEYSezoUg0xSuTb/y3CXXrKtu3xHC5b4DjApws1BG1GANgRg2kjsCdcs7MAeJQsA+AYZcj27hA6Qdxz1k/P4gI+iN1dNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IMRFFzZ540dTOhbbov8lcpf8mlLzw4OsHELHiR567yo=;
 b=VsVpQoW3eb7wgoMK07CsotOEMpunRS5gVtrpVCYLzxIzUUjnJ5+kZKZ0JYTPipDv9Cm+unT9rFljXVXT0h4oZcYEhqaGMMvW8v5vTuxugWniP0OTpSHT3uyztlUE8Eb+eJ++X3VrIfxUAHUGxnV80Axf621rOk0k1AGWgA3QFWPaSdv4BiWnN0G3CZQife8OXfd8zlc+7bkONvgZebehyJFkfJTSMWCmiLX5AMQzKRye/V+aWjDZt4fl76T7oIEGzQMrTIRnv/TmnoN5hE/q/iimjRzrdI6ike09TxXrpFgA26MRcMLlGJFm9QKVbLL++epfxMpjAWnkw4rnteKNZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU4P189MB2789.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:46 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:46 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 13/29] docbook-xsl-stylesheets: drop no-bashism patch
Date: Mon, 14 Dec 2026 13:49:03 +0100
Message-ID: <20261214124919.96271-14-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0078.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2bd::7) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU4P189MB2789:EE_
X-MS-PublicTrafficType: Email
client-request-id: 04ee5c64-2648-4fb5-9c08-652b419234ea
request-id: 19e05a7a-2be8-4577-f179-08df59e0c024
X-MS-Office365-Filtering-Correlation-Id: 19e05a7a-2be8-4577-f179-08df59e0c024
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|261009221227099003|261009220027099003|261009221727099003|261009223027099003|261009223327099003|6133799003|18002099003|22082099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: n0fhBhDXRh5DLrh1owZn0XgraRMfo8DiUae0a71aJsp49dWN8M7MrGbZTcoqxfUcvaDbmzTRjJgfEFa5ZQMwCAezGpbbz0ZV3RAUaui+lQwT+oL1DvsIe0kmdUbAmKAqfQHkfRK/1Q2MxOp5+8WtypJWno/y2o0R1j1NhtQx84pCMddU2oUinizGUI221OJtcSXv7eR2zcy5JqRvdBMsjiPgElZl7t7lxB/DOvC7/SqQ3hspF5Ee2gA6BMJF4ZzVfaVLygmhAtil5az55YfKRzImcmMf811aybX/uzvZIRw8zcFOHPF+XuTz8CnhI9PKTyV7s99AJIW79mT1SGuF3ZK7I78liAmG51a9DGICPa2CRGHPFTMK8K3atPsxdx6C8aiwVDvcgxuTANZAL9EDnPFreANS0CshFpI7SBPKzsMmw5x8riXG6f4Q9QcT4B1E0iWq4nsj5mq5KdjpX4On2aO31dTs8ZIBRAbRLInv+C3zl7cZMaLVOQLdgAE9opA2M6zmasW087xZeRC7hhasUukVXkdCd6b2JbLwQn3NuR4AiyoxLWyQXIEqi/KHVaGdHLzEpe48NfA3fSjgUCO0DF7L0AqKornvsF29t7rXNXzc6RrguCTBB0oR1nztxcmK
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(261009221227099003)(261009220027099003)(261009221727099003)(261009223027099003)(261009223327099003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Lp6dEZxNCQEc1MyWnW4s6OqC3+8roloQxnYxSRpiNLZT7Z3/0PCw2hVQhwoq?=
 =?us-ascii?Q?dauNUI+aTa010cM8eOewQk7xUhuWXjUX/usblhUaHGYcr2HB21i1IBPvDUOn?=
 =?us-ascii?Q?boSOHtTqN7qTIZGN7MjmizACwPgT+QQoaNpT68eu6yGQ/EBypayoG6Li2vCx?=
 =?us-ascii?Q?aOXzteFOpdK8fkjfJaPYYJrfr1CLIVWBlo5rfQwUewGWKvC4ArmXSf+mmLO6?=
 =?us-ascii?Q?DHaD3DAg2ca/nrwADQWJ4qnbnM1DebnaIiFFPhL7xgovu5GIxzt5HwUady6A?=
 =?us-ascii?Q?ljUI9/JO1OWXiVhkJHtOuRsWV9e9PnplQvhnAwEA/H7/YPRG03HrFry8DS5J?=
 =?us-ascii?Q?Fn1Ld60KrBCqlLD5lK4Ri7HrOnqjMhNIt6eqsvwWqEmnogXzaupXEdxwnrPN?=
 =?us-ascii?Q?tjmlwh8ek/d88ZTeIBc53LtMuKCu+/9nnqyjFfK+umc+Dl4QVNeZ6gjPxaim?=
 =?us-ascii?Q?kr608C+pq+MjTh9e2gX6+HKid2hVP+MO86QnobHnTfPLMiBC292vUUuO/iCS?=
 =?us-ascii?Q?rEjtqWKgiKOdtmSYHT+F1dv3/TilcdPvKXlRPvdszbFQDEdCalUDx/bhGFvJ?=
 =?us-ascii?Q?W4nJObyG7rN0T1kavxiwIVJDeUB0G57bQKPVmxFpaKy6vL2NTBqft8/KP8AF?=
 =?us-ascii?Q?i0+zfyGMEsWwlqDwuDD17QovxGDU4GOCGq4pHG3oCqa6I9doRc5i9Cht1WLq?=
 =?us-ascii?Q?gC6W/yUpDUPYR3kBscJTmqP25/laofHbhsGLCZt7jqtzBPhgdabFgonsUTQc?=
 =?us-ascii?Q?3GveW7aUl8XEuyTlU5bhLUEp1XGjIeFFNO0rJycFxk4y3ZrQfbrI5bNfz/tU?=
 =?us-ascii?Q?nfZ08LbW4TfKSb3cS8tZxp8Dtv7AFVCWsXmzZTL5+N2jTZ86RRhuZdP5V96N?=
 =?us-ascii?Q?mqy5H7mewZKadGVNR4gDXkkvQliodKgHhEv0aXFVCfy+trxPfsyeqppRyQTS?=
 =?us-ascii?Q?HgX2CNW4JTyrVE8LgNc/W2wbIojC4hyohTRdyeBCMlpilF9kbnYEvVqf6KZu?=
 =?us-ascii?Q?aKDYynW3y+DlgZtPDvkGBUijbmCMocA9Nuw2Psnm+LNJ9T8OkUS0W7f0jMtV?=
 =?us-ascii?Q?xQc9mpsskDU5fkU+hYyNvIs192GiLuXlaNwU4/8VNKOvrK/dS7GK56C1e2w/?=
 =?us-ascii?Q?WV5a6RjYaygJfVCxwDJXn76aeORppTbtqz/1Y1/B3FKsxE6TkBoLAuNPXQ5T?=
 =?us-ascii?Q?Gxj9FpACfIhHiqSOz+kBe9qXOlclUqxq2B2GK8qF6Z1dTM2h9jP+efyUjbkH?=
 =?us-ascii?Q?X/P/FuQ8Vg6sdkriitNkALrg+w+sA+OUk35FUUv6PTktcwngX2TSZPX4HmqG?=
 =?us-ascii?Q?Lw0prsDBlRa5pnuSAZBd75a9QhM+tRcVG0asU4Sit5/o/UTajiuExcmRwG9B?=
 =?us-ascii?Q?FGrFM0rDA3eja3am4A37QAHrCmdkhtMtchauUvyk7H9av/+f/wh7SqFJw7re?=
 =?us-ascii?Q?C4VoO+r+F5Dxu9P63U/wcEtH3opB7yPWismQqh73aPKdMw6LzfsTfiPvANcq?=
 =?us-ascii?Q?C2ehRiLjmeS+L4xSKUqn9J76YyfFwXRhX5whj2vZ1iEJmMoOrs51CjYG777b?=
 =?us-ascii?Q?eUvI0sVgQ32ah8fa70F62bJI413Ju0BcdxPw8adf6LfJdoombkK4dLPyNvZy?=
 =?us-ascii?Q?Z2l9a2b5ggNHfZXJ6fzYytkCUjnvJiVNnzRcrbR2VPPxsZ33Dui0eRfn1Iax?=
 =?us-ascii?Q?TLcCm2JSCNgwZyPDb46PPqCPypZCbU9hU07py3zim8SB5iE3yEzKOZY5mGtw?=
 =?us-ascii?Q?ATmDWrIW/w=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 19e05a7a-2be8-4577-f179-08df59e0c024
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:54.3087
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JDzYENxjRsscZMAnQFkEunai93uMIUllAuHJLSh5CfM1hMWtZ9aNY0XEIUR/h4HyZu7SKhp/PN3gLIjCpxmasYbJbp9bvtSMO7NcKoKdaKg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4P189MB2789
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:50:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252778
Content-Type: text/plain; charset="utf-8"

It fixes the shebang of tools/bin/docbook-xsl-update, but tools/ (mostly
Java jars) has not been installed since the 1.79.1 upgrade [1],
so the patch has no effect.

[1] https://git.openembedded.org/openembedded-core/commit/?id=3D1384ccd920f=
302d75bfb99fb5557203f8bc02af4

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...esheets-no-bashism-in-docbook-xsl-up.patch | 19 -------------------
 .../docbook-xsl-stylesheets_1.79.1.bb         |  1 -
 2 files changed, 20 deletions(-)
 delete mode 100644 meta/recipes-devtools/docbook-xml/docbook-xsl-styleshee=
ts/docbook-xsl-stylesheets-no-bashism-in-docbook-xsl-up.patch

diff --git a/meta/recipes-devtools/docbook-xml/docbook-xsl-stylesheets/docb=
ook-xsl-stylesheets-no-bashism-in-docbook-xsl-up.patch b/meta/recipes-devto=
ols/docbook-xml/docbook-xsl-stylesheets/docbook-xsl-stylesheets-no-bashism-=
in-docbook-xsl-up.patch
deleted file mode 100644
index a1bcfa61515..00000000000
--- a/meta/recipes-devtools/docbook-xml/docbook-xsl-stylesheets/docbook-xsl=
-stylesheets-no-bashism-in-docbook-xsl-up.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-docbook-xsl-stylesheets: no bashism in docbook-xsl-update
-
-The checkbashisms shows there is no bashism, so use /bin/sh.
-
-Upstream-Status: Pending
-
-Signed-off-by: Chong Lu <Chong.Lu@windriver.com>
----
- tools/bin/docbook-xsl-update | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
---- a/tools/bin/docbook-xsl-update
-+++ b/tools/bin/docbook-xsl-update
-@@ -1,4 +1,4 @@
--#!/bin/bash
-+#!/bin/sh
- # vim: number
-=20
- # docbook-xsl-update - Update environment to latest docbook-xsl snapshot
diff --git a/meta/recipes-devtools/docbook-xml/docbook-xsl-stylesheets_1.79=
.1.bb b/meta/recipes-devtools/docbook-xml/docbook-xsl-stylesheets_1.79.1.bb
index 8e9a7c90915..108bff52e06 100644
--- a/meta/recipes-devtools/docbook-xml/docbook-xsl-stylesheets_1.79.1.bb
+++ b/meta/recipes-devtools/docbook-xml/docbook-xsl-stylesheets_1.79.1.bb
@@ -4,7 +4,6 @@ LICENSE =3D "DocBook-XML"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D6beadd98f9c54ab0c387e14211ee4d0=
e"
=20
 SRC_URI =3D "${SOURCEFORGE_MIRROR}/docbook/docbook-xsl-${PV}.tar.bz2 \
-           file://docbook-xsl-stylesheets-no-bashism-in-docbook-xsl-up.pat=
ch \
            file://1c41ae5ae3d4816687467712580d5f05957b3b88.patch \
 "
=20
