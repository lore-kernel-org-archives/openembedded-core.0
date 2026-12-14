Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75416.1797256185661581826
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 05:49:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=odZSn+PP;
 spf=pass (domain: est.tech, ip: 40.107.130.54, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K44wmU+fQm030UJaSZRXVP1UgLkUhzUMwXAAWbcBlyQiJ+MQQabGz0D1ZMeFYAg+lcjoqFKmoRlXmrnjICNo/EgxiDxEIacgyQZSw5OMO/Mq9bJvswrGflCHp97N7KvunpXkzdX+vvtrM/H2ZiDjnDULf97eRLpRg3vzmlBfc7rOYNg+M1BusYvK/x0CX7mmWmU8E0A5V7Ni8hgnkSJXMh10A7PQUxb+/mCogYMy3HTKrl0USPbMY1Q6yb7N4x49VF9VpUXQ4A2tPgns66s4RFxEB89hO5BxdvlJXN2/JTw3loDHYFXzK9sNAAcmR4MYY22whMt4DaCTwJZ76AFu+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ioa043IOW7o32KAhiPzHY3ml/eCxlJHq38AN2vt7maw=;
 b=JNbFX1FTk6YcTl+i3SoB8eP0u1Ys0j7Z3VuqBNbyGPKSjaYz+00/O/ZPYFGmkvE0VfL62FO0J7tg/Mw9pRWyt0Sb+qk6uHpIJtDMwY3ULy953E3oc1McgmIaIkoYw8lW0JfCsHisKA6Clm10dN5TnBzPMw1Nx7mP4s+v2lsMrLaO3vN8Wz0jqazTsPFBcR3nytT6aIa30z+ZgCOc0AccE9d0wRSLLa7CKTzkMEH84Hd+rtJPPmVyndwzKQv819+9dBvjZ/yYKXTxo5tL21z9IHY6g5XsmOqa2/yTLkXMZloSDMIxJ971efCiaIK5OzxFRgNPqYF55OdjTUxUNCFvIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ioa043IOW7o32KAhiPzHY3ml/eCxlJHq38AN2vt7maw=;
 b=odZSn+PPNSA3gaB2Ckg1ECHkStnBwswDplsyOt9QvvBkWKMa9hIivmEtZOaLrkUFceDk8eibhrVgKSryXwB+qtwhhakQ9mY04rCwqExAdZwaDzZ2lwOOmClF5ucnHDjp/HqtAQsm9ckM3lhlNCBGi5M7TIPKtrXB+Mdk43xOxYccjbuyrl3nMmPe9nxW648lHwd478LMRkID4Ph4D7bUxIdpbTpxWI8hApgYMUTfRqL6zESPtl4iu6heuZj7pCnCgEKGuO04G0MBsRwutXPQEm2ABaYuhyyFmp3oBG5KzmndDU5AhtysqTsCTkDY5zDCUHjVWI1uvNrL7M2iUA5EBg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by VI2P189MB2653.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 13:49:40 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:49:40 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Mon, 14 Dec 2026 14:48:42 +0100
Subject: [PATCH 6/6] kea: package kea-shell in kea-python
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261214-harden_kea-v1-6-a58c9f20f03e@est.tech>
References: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
In-Reply-To: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797256147; l=1597;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=EAknpo9RnaFWDdcv+AbUfIxPKI/1Adu9sp/zrN1zwhM=;
 b=anOjDUGw7RNCnKafAwHC0zhPuqgU5bX9FXuAQqRMFQnS1iBVmo2DEoXZyeciekWQcmGjMx9ni
 nPFvSQxyi0qDw9mCRqm0SFVOnFmvGBugBuchNWQmqtoPULiABqxtXxP
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO4P123CA0520.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::16) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|VI2P189MB2653:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2a4a2d51-3125-493e-93f6-c79eb7d91719
request-id: 1ac7791b-5978-48e8-4794-08df59e919ea
X-MS-Office365-Filtering-Correlation-Id: 1ac7791b-5978-48e8-4794-08df59e919ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10070799003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: gSpNaq5i3nrHpAZzfWkef6pXBgOB6lmE3M4tkw6WnWvSwdV+ssDSe5L6G2Ery8HSjJMEY1oSUxh/KAzgT/AFsNw78tu5wo/U7laWXj8k+Rn623bW4COgHnY3Cj+Ckkq0PkQfQh5CxaidsoRGPw9TAaHZ7Cc0HLlEkr0Pyw1xdlb3qDL+i8EF0e3v3NeUD3Wxz3tWvx3EI5jAv14UP14AXm/FiM7OVb+3m4q4hOHq/Q45dMjsQhzE+E1036bmfruHpvWo0/OIIucdT+v57sA+1EUmW45GExieykwDwezHBouwMd+Ph8yVk5JODZ1s7i/Q4cuofwtUWvlr8b53DdQcpGslIrp0gbl2BA3iXqFg1CBAOWnEDCN0l0gLuXGXdWjP2eaOwutfONmziLFtWapOtymP4ie26otnaj2ccDifcmbH7d3B5agAbjfpBvvqUdUKuWdHF7ks+SBALUpNAutZjcNQi37sJsWvtWyhy+K3TApXckNApy1GyE4mfJqBoarhUO6s+e/Rh48KJeGmaRflDSld5fV8vmp82zm1bZ2b8/6Ko9HZN/lwr7kkscW7gu24evmAShZa7DwBJixeMBIxA+zGsOBSImdQqDEpTInyjNhdZN/cE/52SqjOOosnvWX3iLUBbnB9S8wKVnxMIzO7nbryH/vWQdd4V0wK4hq9MBY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10070799003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ae4PcnQMpZ0f9zn09qifSsgaqzeHydd9jswInGDq/2i04f/qbAxN14GUBEwA?=
 =?us-ascii?Q?VVM6imHpui0rb9xrQufjgCjnm/sAZMJnXglE5I5WDglPDEStYYVvzfnblIVZ?=
 =?us-ascii?Q?PQYzoOjRnp93tO2wRNhkQ0ZKkLoricPZelWJPHYNUigqwA+IzCs76cly5ga/?=
 =?us-ascii?Q?bC/4H+YZnKbc6cUoT6Luzq01VQLO9wjikXrDHqaZi1De9Mzgh6Jn1MBLKzwK?=
 =?us-ascii?Q?3KeeLJfwkQrHI5UlUlMp4nA3uxGRS4wM1alSPAO+fQLcpKfkhGuDNl7Prztk?=
 =?us-ascii?Q?yWrwvDpLrOWnxeUpfzKfF+sx/KORScH7gmggaTVLqnk3thF2l1uX3y77ByWm?=
 =?us-ascii?Q?ZMo1Dla4KvjY+EfiggPxe3WWauQRZjkMys3rdpuvx2GvY/9cVJdMR8xy9RG5?=
 =?us-ascii?Q?rhRCuYis3TKb2xt7uZ+/HqP8dCYOU0cGiKN2cnQ9kcTX70iuOLbngJZ0woiT?=
 =?us-ascii?Q?yWgROeM3rl62YycMOMI0BC1tt4oGpvan3f5rloK/ktGKnWntfuhH8ZXCzAWJ?=
 =?us-ascii?Q?Yl27xltpLQvlXBw68gR0GgrFYrCjnweu4CjnsbylzzWUNukH9A8YVGsycfpB?=
 =?us-ascii?Q?/APwUPaYwhOyWfp0gv3qxt3cDCqqPRty2E5vfd4V4j0l5pYkPyJQXm5zeOel?=
 =?us-ascii?Q?9swFwdmsAQF6LIQTg2wkLSga25yJBcTIMsm54H9tZxvMeFhvx9HOA2t8UqLZ?=
 =?us-ascii?Q?3tM3+okDCA3mi0B6/U0ae78mv9esKfhtCUX53bK0Eh1h4E+YTzcusiMZGEki?=
 =?us-ascii?Q?Kwe1k7gPBrXmwLMtLWhWjxUiPJaafWSvghBbTtLWUGi1R75LKKDl1TFu2xNd?=
 =?us-ascii?Q?PXgvRwxXa3qAUbZY4yZayzlX1TxGCqijOA42Mx765ob6iJoRWFaCju0Qpq7b?=
 =?us-ascii?Q?W4tbyL/7syezFQpBtJe4QpNh5P3arA+AESXVP5zsQgGkHldPbCeHXJFf79s3?=
 =?us-ascii?Q?TE6PFX91UmEBLvcABTGEt8NUsWaH8WuEKWe0cQhF1rJG6yIYr17VtwoG2TY7?=
 =?us-ascii?Q?0xlH3HDpN3O7npncY99t+FEhI0Oo4gbxzRszBZd4c18TGzr9z5zR4+edHUyI?=
 =?us-ascii?Q?Ro7i1HTQ4t+X3Z4hSRjAANzWtvee1qbAYoJUObPk2/LlVg0bhsu/lf6efFVj?=
 =?us-ascii?Q?TDCuMQSxbXQL5D71qxxTmFffyDgvLHI6eNVzV1yT02Gm53VbTZFuyAhjsi+N?=
 =?us-ascii?Q?tz3DrawZFgse+shDaOcxE3kQuR9NTuTeuyaisVkIQfRh1uqMahbFt3MVx6wY?=
 =?us-ascii?Q?VZ1S0dmZLFp9bkWH5JPpwKAIeumoXja0LfbKY4LCUJI7qWKPUELewFyOZuOg?=
 =?us-ascii?Q?5Bj2Guu69x17mr8iIuHC2YDnmTKLfkEOuyUezn+uMQ1DnJuGtzf9z/jqA4mv?=
 =?us-ascii?Q?cKb0Z46cJ//tf6lx2lbzcSVD+wHgOW7gN3+pXjq1529ZbKKYnXV2Dptk5Rus?=
 =?us-ascii?Q?/hM2TWcqmPpwTZ/7S0avoEgoV5u6J7SVMIgMOrS0DyhbDsROr+BRzittZ7Dd?=
 =?us-ascii?Q?6f1rtkWUpZA5YLjzaenu06DNmJs3n+Y3o1L4zgPvz0CVvZBPOLuUz0O2fTmN?=
 =?us-ascii?Q?TvNzyt319CyYGFmfgI2e9yJ3verVW36IqhSg4IJbeqCoR4RG62o50OzMyhZu?=
 =?us-ascii?Q?t2q/MusF+eHBR5UJJXrYHbYyr2rGrtQAGNtAXZO9c1bJnS0Zia+wzfNu0Q1o?=
 =?us-ascii?Q?dHBPV4nfOMLXciuxnvMZodi6aZpk0+M+PHJVx0ivVuWOahNxhtugF1pBw0Pp?=
 =?us-ascii?Q?pAcTwYFUsSuG+6/WTHVJS9dVRl0T8S4UxIPRySruYOebA4FInda3py056079?=
X-MS-Exchange-AntiSpam-MessageData-1: l9Li7aWGdY1DPA==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ac7791b-5978-48e8-4794-08df59e919ea
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:49:40.7707
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Po2/MLyvxy9y0uOynOX7Ix2RgT7UmjaEUwOsSmE1/XM1WAfQ9mFTRYD/20jpTYYEx989RfwrHt/9NfIaWqSv1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2P189MB2653
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 13:49:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252799

kea-shell is a Python script which imports the kea_conn and
kea_connector3 modules, so it cannot run without them. The modules are
packaged in kea-python, but kea-shell itself ended up in kea, which has
no runtime dependency on kea-python or on Python at all, leaving
kea-shell broken unless kea-python happens to be installed as well.

Package kea-shell in kea-python, which already depends on python3, so
that it comes with everything it needs and kea stays free of the Python
dependency. As PACKAGES prepends kea-python, it gets the script before
the kea package does.

AI-Generated: Uses Kiro CLI (Claude Opus 5.5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 meta/recipes-connectivity/kea/kea_3.2.1.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-connectivity/kea/kea_3.2.1.bb b/meta/recipes-conn=
ectivity/kea/kea_3.2.1.bb
index 98a4447817..fad240d9f0 100644
--- a/meta/recipes-connectivity/kea/kea_3.2.1.bb
+++ b/meta/recipes-connectivity/kea/kea_3.2.1.bb
@@ -109,8 +109,9 @@ CONFFILES:${PN} =3D "${sysconfdir}/kea/kea-ctrl-agent.c=
onf \
 # The sysvinit scripts use setpriv to drop privileges
 RDEPENDS:${PN} +=3D "${@bb.utils.contains('DISTRO_FEATURES', 'sysvinit', '=
util-linux-setpriv', '', d)}"
=20
+# kea-shell is a Python script importing the modules in this package
 PACKAGES =3D+ "${PN}-python"
-FILES:${PN}-python =3D "${PYTHON_SITEPACKAGES_DIR}"
+FILES:${PN}-python =3D "${PYTHON_SITEPACKAGES_DIR} ${sbindir}/kea-shell"
 RDEPENDS:${PN}-python =3D "python3"
=20
 FILES:${PN} +=3D "${libdir}/hooks/*.so"

--=20
2.53.0

