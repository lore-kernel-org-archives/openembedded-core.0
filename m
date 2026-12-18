Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7461.1797587734134800670
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 01:55:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=lhF41he2;
 spf=pass (domain: est.tech, ip: 40.107.162.29, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RQ+aFt32hH7U3OBfwfv+ZQa/wtQAiOcIWg0ps7p4qzuloP2jghr+dl9bx6JW/TZIatnQwnlO5M0VssP7IeEoxenN2STPJz9y4UZOoTBZ6scCbzNYtQint9AOBSkkKvXFRy7TAQoe3KZ94ehJdPHBEeCi7Kp6T64P5RPTYrGR01kwAOISHxcObCiJ9i4JzWQEsGLAdc7J45ggQcW0ZpSpJ9Scg5sTgh4K7rqmwSShhLwSTjEpIWZay46ZCfV1zbvYoIw1Izr8SZGToZPe9cr2asuj9l8wKfRAudi8oatYYzegwCLJmD5uGfWQWLuWon5SS65au/VZVT0frBJVXCL5fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RG0nBTqv3jYdi00pUSwJBtcQhmJ9+fZ5QA/H+6OPGYg=;
 b=fwcZY3qfqIm9wjRSpkqkkqNcAuoGPpzU3HcEmoJIWV5W6uLVcY22dq2B3EYQToZCqAe5vtGGl44N36wA9YhEISvauDVo6hJ/rpOT8suHxbNx7ey1mt0uiPNsuIZg49y2t6F0AA7AmiDHvkRpEug+iP15qG9AheySUqlVgoSzXyrpqhfucG8G/mlX2x1qzTXsta6NGL0qY0WLpoQlgrJZ3R5xqpNu32A7tbMR5BrkN6x6ZXOP0ROrkTnZiffJeytYyfW54PYoo4biuRHoS9493PqbohDxWYdwL6Z1TY5229PIUulvxWFasT3qRewx6mPTpLfesgBqytnNG7cME34brw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RG0nBTqv3jYdi00pUSwJBtcQhmJ9+fZ5QA/H+6OPGYg=;
 b=lhF41he2lZzKksrb8BTq4MnKHK85fipusqKAAfTyya3kfJ3nkwCi40F07vKO6uQi+TmUCdTqK0ZkIJwIW5SnH8xwkKkS/0e0vyMBDVpVF9WbHE76DqTNWvX4da+yUTSwKPcuodCpwCr0Vfy4OsdOou7IbZedJrIxcndjx+WwGf0sX3iVBd1Pz1Xp1egmf1jy2U0tQjloExKUos+BE9JMeH6LLck+9KexBs5HUxrJnRGUFjhJaIeO0Lj0xBQmeIsQfXVjnVeVGg1QXx8JOzmMbTbvPL6tLegaMvsVZfbSDXz6Wz7vaG8yLU/HmsZa+0H5KwbfdR3Yst+GoGb9UPfjcQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB8P189MB0903.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 09:55:30 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 09:55:30 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/2] findutils: drop the oldfind workaround from run-ptest
Date: Fri, 18 Dec 2026 10:55:25 +0100
Message-ID: <20261218095526.52237-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218095526.52237-1-jaipaul.cheernam@est.tech>
References: <20261218095526.52237-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0348.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::7) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB8P189MB0903:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4c3d78fd-cbd2-4612-b64f-f2e30e5d1be2
request-id: 2e418300-d366-4baa-154f-08df5ced0ca5
X-MS-Office365-Filtering-Correlation-Id: 2e418300-d366-4baa-154f-08df5ced0ca5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|11063799006|56012099006|18002099003|22082099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261022115727099003|261102123227099003|261102130727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 0wtkKfDsVFpMEuqaMptQR5zEasHVEU7/ddGsIb3N+izxsvtC7yefweNMJ2bNs1FKTbka4uz1F08C1LwbFg7NQVJnDQ7lBPyiXb8dIAUCSQ+ekpcKJmVZQ7kakfvD8nDJqpKII4Ctvy6zu3UKC9sPR+cGa7W44n6KC6+7kXYiuFCMOugAALvlXjbiqQoF6PekJPErZNejwQJosbdddm0pP6NPMxE8IEJ8zuW5gEEo6Rhg/8LvoYarxCXyHSnbWnGrbkb/7AOWE4gIqqYrhJJ5bp6hSyoIgnZDtBpyXPRM726emNTI49P4MWFor5YSp7yLcb9d1atsTZrfZ7isxnfGQGvIMTMlkGp8jJCn/ipsgkVxj0Xi8u6EZ8oFNrtvFryQiKfk6t/U9kwDwkxe5SrGqhpO7n1/3xbs3Undc4G8cdAmRlaVrnGDayWG9RCQkYl1z3rtpSsw2vUh/rXW22SAZzTIjNOhR3vlkK/AxxcRn7lZD2jVW8xZaEr+3gW6SC3El72ruPVTFG4jGFHRnCBpoUdnn0UiKylSwYo0gqR45tC1E/d4X3A4X7aaPnslN5YQNpqAp1zagL6u8+cIKYP3EQ6H0a6d1roI2FW9riSwy78hcsYIDsXXRPl+7I0d7b/tjJ9jS/xsqjdmbZFnEov88dpMu6gi0Sw+IjS5eDcSsAk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(11063799006)(56012099006)(18002099003)(22082099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261102123227099003)(261102130727099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cSIae1yADVv0ru67cb2f6aD4jb5mJx9er2+hQsrgxmaqM3FpzmdxitFt9ebL?=
 =?us-ascii?Q?OjhOmQ1EtXYnHrEPtsFQj3dyojgD6qfKz0W3HtDVuQhWx5e8IdsS4NJvej5q?=
 =?us-ascii?Q?JXDF0ZnUfrvMUKNREgDJMOWR8EoLXr5J8/54MrPNr52+sW1m8B4Y6mqRK+N4?=
 =?us-ascii?Q?W2WR9EQuoZjHwMXNMYxSpvg/GPYOELhWkYvTcLK9U7qHz5d4dgn9f7D2iES4?=
 =?us-ascii?Q?Jj6czC1ADXYxSPwKylCWH4aSAsl3EUkgpG/gu0LLpzN9L/6NW9QJI/6nbrK7?=
 =?us-ascii?Q?9GfPPwft/0EvLkVruRc8nGIcJKGrbklNRDIs48VPxrFHIEec58TbnhPrpybT?=
 =?us-ascii?Q?NpljQrWP5IgsMZ211W9BO9K+nBzmXyAqkLb1ZjOrZMcgfPCuhWCX4xomkGvv?=
 =?us-ascii?Q?kJI/OO94vv6m6R3WmvmUIkHBFJyUIXdGeMkkoB0Anf3igXsD1oM7h2urmcRR?=
 =?us-ascii?Q?xl54gwgimjKScURaXot0KvVQ8sP/lHu2vZ+qJ8epKgikvvHIZDXQ07JPUjaJ?=
 =?us-ascii?Q?ARYvPD5FNtLvYMcYJr4a47FPMS3qmg5YOKWbq1ST+3bV9GyZEr8L9c4GLMf2?=
 =?us-ascii?Q?V0rbQp75QciuniRSUomw+FRra8hWNv/JBV/EaN+heELLbH5j84VANu0xBc7U?=
 =?us-ascii?Q?vPWAkxCUH4aAmj85+UwRuzdeY1cp8K83M/8rvu/Zw0NnafUzP0QAka32UaDN?=
 =?us-ascii?Q?jH4SvfMU7KEEzG4sXCsylQZxpRbPVUhBc4w3dbPtfE9Kl9GPi9lBE0Gtqv2s?=
 =?us-ascii?Q?CePkO+X04XEAljUbf2pmhlLJcxDyc1pqVC794dkkZoG5mJKjm5dzA7Z6H931?=
 =?us-ascii?Q?kinoMtzqgiR+u4Q7WYG0bfhGywn1W90LHqL/5JpDq5AVLt1ORMrLSCCcjx97?=
 =?us-ascii?Q?JxMi0Q9mdFJXeWiHzHy4CraLFD2TelfmCR/4y2aTZn/ZdDfe03n9wZix02p6?=
 =?us-ascii?Q?w7lkiLHx2kMFJCVKLCCO5VEclvuQLahegf7qdLu0KXWKz7zONTR4pbHkrPqo?=
 =?us-ascii?Q?AHDr5es4+AxDycYL+EquLuf+GcS/RmArEb8+oklIc1DZeH2f/W5A5FgUP5Ye?=
 =?us-ascii?Q?tSroHAzDeZoO4JkJpL6btK+O65RCwUC5esluOa20oKB//B2pCMpaEvtjpsF8?=
 =?us-ascii?Q?vXgXm/Efx3kXBXd3Z0die836bUR8yrtSiRL/58qARb7as4kXTwseaOK5Qyb1?=
 =?us-ascii?Q?H06m0jslECWrC39z8scl2sXoWaZRk8N65gTjsWR4OaMjuMS2/L+oRIcUIj2Q?=
 =?us-ascii?Q?KjHMUTb533T3xWsYyv7E3bTSLCMN/71OdFBVT1FnHkSZCZWSU0zSGudJuPoT?=
 =?us-ascii?Q?pPFV9S849+iXCkT9Ql2nKeKSpco7mBFnAIDIVn7TsHO9Du7oSzZPFI4XBh6R?=
 =?us-ascii?Q?YhMszCqd4ZLCy0I/nCQxw0MYSgHTTtnSgT5Ibx9OHNoqFUIZLCcQuL0vEaPD?=
 =?us-ascii?Q?b7CYZ+C3ZkFuMLfdqIMhvwZirgOXnLjAbpWSMGJWbHRpjphz5lbDT7y/ytQz?=
 =?us-ascii?Q?+pWbLjvmmsWkVgNwA1NFqrry4UuaYhhvoq3AWj01HS/ZInW3+p4RWpLBBd3V?=
 =?us-ascii?Q?Hg9usGKJKIJJJUf/LU39z62NU8rAYlMSuiOdgRic6dSe0UF2/KOrP+fHjDN5?=
 =?us-ascii?Q?Z/1M/UnUTz7XGrOEKP/wCYoXsLVLr1fWq35eFbTQsxwTPGNDbUEVzLJCZvR7?=
 =?us-ascii?Q?PReQcSxKgFH46DvDTjlSjCCNIYj/08dRGuDs5Ih9XodlujUcxNewmrVRtHSc?=
 =?us-ascii?Q?dlGlJesLHA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e418300-d366-4baa-154f-08df5ced0ca5
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:55:30.0153
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 60cgnSAkMWy7MZm0n9PTHLkZH5u9y+Gq3quZqkmjrpJn+P+6v5Pha7szPyYqk3pGW6QEXG1+H14gcwYbkTCCMnNTJOSnX5s4dmqU3qmUXHs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0903
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 09:55:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253274
Content-Type: text/plain; charset="utf-8"

oldfind was removed upstream and no test uses it.

core-image-ptest-findutils: 24 passed, 4 skipped, before and after.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-extended/findutils/findutils/run-ptest | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/meta/recipes-extended/findutils/findutils/run-ptest b/meta/rec=
ipes-extended/findutils/findutils/run-ptest
index afe004b01a9..ea95ab4f4fc 100644
--- a/meta/recipes-extended/findutils/findutils/run-ptest
+++ b/meta/recipes-extended/findutils/findutils/run-ptest
@@ -1,10 +1,5 @@
 #!/bin/bash
=20
-# create temporary symlink to workaround missing oldfind
-ln -s /usr/bin/find /tmp/oldfind
-# make oldfind visible
-export PATH=3D"/tmp:${PATH}"
-
 # Add findutils ptest directory to PATH for getlimits
 export PATH=3D"/usr/lib/findutils/ptest:${PATH}"
=20
@@ -29,7 +24,4 @@ for f in tests/*/*.sh; do
 	echo ": $f"
 done
=20
-#remove symlink
-rm -f /tmp/oldfind
-
 echo
