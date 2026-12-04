Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8185.1796390985280311916
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:29:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=PT7emBv3;
 spf=pass (domain: est.tech, ip: 52.101.66.42, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v7Yu5RVkyB1uAvZRlgJzjjzu/r7Y/R8GnylQWkerZ+4pk/BXCtor6ggdvMTN0fxspXa6xtuf98rwf95CuVkyjyV25cDLZ6s98nbAaVzYrQwz5D7UnUtxhz9oUZYbMNgXgX4rawJ6s/7wSvKkofiJe/F0eIUpUFg+PGjEC/L/2XLKtfxtSnceJLt8kCf+NgkHg5IPtgE6mswFYyf9+ENJIc52YZfsHIAADJaryLZn3H4tg0vOnSiunk7bRnj86Ic1fHE9fqnqhp8F5Q9uOwzbCabFVxWGJozHqzO9P2k/kpfuVIdEv7riAWO2VkSy9GHTHV5N/SQoyVg+ehKxypkfGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8O585YsB5GlY7Un0UylYRkhp8S98qXdg8qVPt3Jvy7g=;
 b=mhVTdvc2pb6GM7Axd1ldBO37uiNqrwAWWQ352+QbT1uRIp39ZiaivXRuCVI6j5JRv7SnzDmWsutegEH2OEIkxkWSnBW/DVSd73Uv5AwlFdQX90N1wbMNTgqreXKAFxykNVdR+CW4+BlEP5pYaeKNGhJfsXI1d1aGQbH1RVSlLmOlSkEqkcuIsePP88itY76PHri+kU6qSA4PzciX/Bp04UgDpXojTGJMA6eVTYK6HX9cXBXZusAJW5MkJPJW6/zxOYEnf4kAi7/wMVXEbblacse2dCas/7YoDo3c1rXwaodrmu8xXGR31Qc6jPRjVFrtjMDYYcaPnLZPFn1UXmeCFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8O585YsB5GlY7Un0UylYRkhp8S98qXdg8qVPt3Jvy7g=;
 b=PT7emBv3xsNFG5uUGzsmdEut8gBaccOfn2CB7da1F9Pdb15t7wOyPDwINFHzo/rakudYzji7wPy+Kf7Fw+0UDRLaSgfvrJY9CfTWFeSvO+r0FNsnfqKQKijFXmMgBhL2uSb/Guv26PCCrVZCy/OIWVVprlU1ONc/A3OXdgkUNrSQXoeSJAseJ5JovPYUKYYcbyvb79aOg20HkuLsEg0dpEhWgEXBPcqGSv2BxIQts986NzoQZvUZnp9wvTTGim9jPaurROMVZSVzgYOk5FfEfMeVkpB+VxcCb5Ob4jedBVx/GeMefZCvEUgCF1TdVFn6oL/Za72jvaqkVw0lOLoKBg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2529.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:637::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 13:29:41 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 13:29:40 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/3] updates for libssh2, openssh, ethtool
Date: Fri,  4 Dec 2026 14:29:35 +0100
Message-ID: <20261204132938.89486-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0054.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ac::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2529:EE_
X-MS-Office365-Filtering-Correlation-Id: 536dd3ff-85b6-4c4a-a1d4-08df520aa67d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|3023799007|18002099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: q4/ZW+wH7AtAg3JqQJE+GL+AkVAjHTnhhugBy8O3dOfLzuYxjswQA87dnrj38CRg8n5aqC+tzhAZVcFBZoAhzfC8P5LWrDX/qVTbGumuSuCa5OMX4nhyGvgYIBzN67Jf1ZJc9IBSgs5uKEXyVsY2V0DENhdqPNfJnoOw4R9PzWScw9/jPQJGs41GKqTZcWJXaQ3Sr2ELQfUA3axbkbw90+RjcENj66DgHpUxkiMcYlcEsNl/P6zGrQESlIJN305nd4fX74OyaRYGDP+V8JJ/QkXSxyssAKl1RRWjLUdD5UbTU8xppY5OoKf8jxTvMZv1S4L78Yb8PNbDF5REMKnH6IeaJM5MVxiqu1x2sB9mvlX6dUfKZ90p7MwTS9IHhjOsbS35Wx2Odonlwo8EFDgu+uY+QMLgoxhkfRgXLGgwdzN4fy3BM7iBEu9mS8TxryOhFgcPuzTUK+1GemEMtltt4u7DQsEgzNCVZ5a2BNPBLGvAbcWzRoirpBZuMG3CKDdaB+uLcge8NtuaZL/wqvkRkh2y3s06htK1w0M5L9GQVspMy9mzk+7LN6yv7sPuG08JakMniPUa7jLRzg3dY2PYvyQQ+dSkSp6WRXoklLLRa9wuVvgLgpdMm3eS27THpGnOri//ICQ6Go0xFVz/SNeuFh5FWexXUVmc7z32K3JZ7qI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(3023799007)(18002099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?a/mvc/uFXCrpbnEPBTTk3Y77WAVVt2KJFve6/qPL6x8sBdFpYgejc7xsQsya?=
 =?us-ascii?Q?FR1JccDgaPw7MCBlsVBpOUOkU6DpaSWUWJKagJ+i20ShXpan7tK55dCLz467?=
 =?us-ascii?Q?o3qNkF8LoK3dhaLAggoItdJuT0X/F8M2WIGuspq0ldHP7EseRQ8DLPIC9T3B?=
 =?us-ascii?Q?WUwJFRc5jEYEFUSAwyGOsHIk+1nqIUURdHLfLFtYqJgktorCD3oj1/3/yjI9?=
 =?us-ascii?Q?L4whUfh21MxmgpHlHVJFWNQaBynuA5gXy5kyUdQy8J6WaIAHkr/XdSsi3Jhy?=
 =?us-ascii?Q?sqNV/0eTJswIhnixmdxb7T8KIXkbLej4uoZPHiAP3D/RKm9wvlZqHpMbiqIh?=
 =?us-ascii?Q?Fx3+rLL0/CXnhvH5e5FRPH3YakodAtZWrMDg8xv2JGcR4MuYjBMfS1Yojfy5?=
 =?us-ascii?Q?/246CwFPlUcKTtInDV40iTIdXDPCBxgaJsZ/hWYv1euf0fZ5yraHXkGoE2tx?=
 =?us-ascii?Q?gWVz0v7flbgx9k9D5gQgZOU0D5R556FuOezhD3jP/hD5zQ4YOcTZ7Z3Qpok7?=
 =?us-ascii?Q?eZrt/cLP4b+HOppno2xMs+P/NJDxK9b8Hv2HxH5eHh0XrX37f6a2KozA4sXW?=
 =?us-ascii?Q?0bhyY7e4vdiGBGx1iMfUvXYKTGllaGJcgplAoXRFMzWvR8weHq08NTW/OYTM?=
 =?us-ascii?Q?0sRbk6LCQ3G1AzCH/Vwx2M92nsKENcOrJ+Lq+bhV+VAjTNRAbnh9WcKtA4nj?=
 =?us-ascii?Q?DMBBwbYQPmhZ38dNWvPMgKCz9mG6rUPQMDEIrECaqxJT8uDpRfcls6VhbO4j?=
 =?us-ascii?Q?Epl/jJA4HnGvT67DQrGmrZlCRaiz/G2+xPeBqNHDgu5YuLqeNxoRU3WbmxVs?=
 =?us-ascii?Q?LOyCOF8FdLuiAI11GlFpjsNLn1ZZryVX1cGsbafsT9QPUPSmpt9wgt7BOtuU?=
 =?us-ascii?Q?NN9BsaBtNcmBAbrDHiKSRQIeUS6sCjwiHO/sZMvNjpWOyon5S2rXx8fR1os2?=
 =?us-ascii?Q?Y3KaYcOJzsgmJ4knLmvkygRAQ7tLlB+NQKN5fIv5p25NotensqBEPTDOv5TV?=
 =?us-ascii?Q?HVV9JEFAbZ3Fau3O/NacyO/lmN7BB2vvL7dLU5q0BfNeWkqpZQzTNEai+QGa?=
 =?us-ascii?Q?OyCRsLt0hz1dn2mHgMYru5lfFRXXE0C6Jq5c4C/nJP7GaINILIV6sHD3DiyS?=
 =?us-ascii?Q?jjq/HgNpu5XW3rsP0IXrgUI5OrSEAH+cJILUUeF4mYRfGHqCw0zl/51ai1mm?=
 =?us-ascii?Q?cV6EmDMwHBJo1oyQJI3j63RRkzUzg67QalV2WJBghDI0c42KB5kDlhEoORDI?=
 =?us-ascii?Q?PO89kYRmCRo5hoVmA8n3LH6JrAq0DuDzyWhTtivRVwoawu4HdV+qYzlKz0/5?=
 =?us-ascii?Q?Q8r2bATkwKYlj2G540F6z4zmDh24qFickASTNcUCZdg9mZlJoGTFg9GtoRQy?=
 =?us-ascii?Q?Xk7deNeM8jlynmU13NX4fUCLb3r++A6NNS/qSKmh8j19XD9ZFBs0TwoE0EP0?=
 =?us-ascii?Q?nquFHJk7gab4fCP5x5ybhXcOO10CW9ne38XqRY74i5hP27e6BojCksiQiCI/?=
 =?us-ascii?Q?1/Yyk0JRgrIHe5pwvcvu2b4yZs2+B8slHeQOlvKx/j2FfqIoiesIEbV6FHNU?=
 =?us-ascii?Q?X+13J4/rdAI+lCU72De7h9hJLZkHz3spnoHH/MsU48CHSCaV5IvZhnWt9GJs?=
 =?us-ascii?Q?KtJyXkcvCjLCPgi7O4h5HdlQlV1vb+PtIaKv3ai0cNMgE/ewodAiY/jRZ2CJ?=
 =?us-ascii?Q?cdfUati71+NPOsNquQNDameuG4AkgaG2isph2qRQIcrc0W7evXo8K93PK52T?=
 =?us-ascii?Q?WTZOkTfCH0hp5/o6VQsbXihgu5Iwvis=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 536dd3ff-85b6-4c4a-a1d4-08df520aa67d
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:29:40.8456
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WkH907VJ6ODYtStqI/u3RJtyV9BXoyCW2P/FY+40tNouLs4Nl/YtVryJ12qvUH7rof/r6Cq+0efxA79P5fXZvu1aiZs/X29aLISNWRc+0F4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2529
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:29:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251979
Content-Type: text/plain; charset="utf-8"

Jaipaul Cheernam (3):
  libssh2: fix commit hash in CVE-2026-66034.patch Upstream-Status
  openssh: drop banner.sh debug logging patch
  ethtool: drop Automake test target dependencies

 ...h-log-input-and-output-files-on-erro.patch | 59 -------------------
 .../openssh/openssh_10.6p2.bb                 |  1 -
 .../ethtool/avoid_parallel_tests.patch        | 28 ---------
 .../ethtool/ethtool/run-ptest                 | 12 +++-
 meta/recipes-extended/ethtool/ethtool_7.2.bb  |  8 +--
 .../libssh2/libssh2/CVE-2026-66034.patch      |  2 +-
 6 files changed, 15 insertions(+), 95 deletions(-)
 delete mode 100644 meta/recipes-connectivity/openssh/openssh/0001-regress-=
banner.sh-log-input-and-output-files-on-erro.patch
 delete mode 100644 meta/recipes-extended/ethtool/ethtool/avoid_parallel_te=
sts.patch

