Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8185.1796390985280311916
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:29:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=kFazyc0p;
 spf=pass (domain: est.tech, ip: 52.101.66.42, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c3q3B1l6RQJGeOVynfTBopN0XEcoafdkYOXt+jtQolDD9ZVg4tdVw6T1h6JOwf/FFjzeds34fs4U7XvBlxjJpO70D2V6EqWCN7HmJpPtwYGskhcnYZWY/W+2M4uOYhbu+XD0ZUjfUTOYwcdK83nm/RZ+qt6Djgk5erbBgJ8i+wMU4SXxRkAeP6AfTLMUFetZZpbr5w4TvMXwcjlYAw7exWyNFUXK04ae+vrVH9rLzXvZeLjNhU9YRWyWqDhMrjk6ZucLvyxdah+qSs49K9lD6laWG6xfQ1I65Ggez31x1GLTXcMEHF7DT8XIezEna52vjcRWAQYDAIyWmIcXQDmwBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uEJLerao4yv0M1d75jI3t3jexs4DUGeanpYTFVuX7Q4=;
 b=pBqy0+Rg4Xrmk+50DatG8BhZNNrn8WJdhrfDXV5LMM4oOmIT504P8EM8Z8ZQv3L/fwW9u6f7a8tO+ExaYvDgHBOPFn26KA4AJK1fwvNrDV3MwTzkOLVxKdvtxa/uQjykGVvMk2FVMJia4kfHZEZg7i0B0vGQj4Tkz2IUWwrfkKnMbVexkBJbpfrKqSNBiu8wjwl0sGHbH1LDHivc3pDg+Nq+J2/x20GHhcmxWeeqkxBgrK9VKE4qmAsox5VZ5UwjQpCFcs8L1xzuHK0WI80A4uEfdHwEDIynf8IHWdrYafHWYIneB5X4SlPy+9ED4mVVgZMWPqsUj3wYaJLZd9+iQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uEJLerao4yv0M1d75jI3t3jexs4DUGeanpYTFVuX7Q4=;
 b=kFazyc0pM2dEpd4vPEaG6vtEP2HIGo5YrATgw/NPl0Bx8I3gSPDRgRo7a/ngQJEKAA7dyN1rfUeQso/zAaHd+0D9uMInTdvvKmOKz3w0LKnwsXfG+ImULOZSeupCoi9fyBNpQjvNPPqHLPwtroUBHdJNcNJ/kR9fATZ8Dg3qoDEhSagH3Es321sKEdHkN6QmHxiAxgdqMigbL7E5wNzXaad4r2MBJayTR+z9GsqJgtBxslDCSPDN0TxwmLuF73n/aNpPBjQbMz2Brje31/cpN3+MgCisP9X6YXLKwZ64W0I8k5PBvTJhAqY+aw5gxhe237nRyb8f1G4MY7qKrXnOaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2529.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:637::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 13:29:42 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 13:29:42 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/3] libssh2: fix commit hash in CVE-2026-66034.patch Upstream-Status
Date: Fri,  4 Dec 2026 14:29:36 +0100
Message-ID: <20261204132938.89486-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261204132938.89486-1-jaipaul.cheernam@est.tech>
References: <20261204132938.89486-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0591.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:295::13) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2529:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b3888a3-2de7-48b8-695e-08df520aa79a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: l4jYl1n+aj8l0NQsDXv2+FkuBJ8LJSBbrBMeiOzLJdk/Fo1Qac5vTmP8L8PqOfq4sZz7x67HEoOQzXbclbbhWr1AB5mPVbtqlprBfvvUuijseaLHsXG/lElSH3YxfZvvb4yGAhhI2244KC4POVA6yHnmsBRJX0r8/bCOdzQuy5bsuevMxok3d9msrAh/6shd+ZJX3UvYYSOKqiYa/8ErUPnZunGpb+ZbhWKslPVzvSdpo3yWfiE4+MsrknzD8k50QooWOh2lKsP5zjsNTTyvbR9VwxhKmZ/q+XE94tDNdTnCoVJpnXGnoUQdFb7IeS2JWbH9zYHL5bws9z29t+pAac0Eyn+J+UE2qjymhWHATogxJppPawG7peNjRLW5qVaI+1BsxbWdyTOckIl3GApP2nwK4150urLwAjTr7xRfwLDH4zVtgWKgDv+oVhBwe7SHvciVygdffNW+WX9XOmOvrHCEtV6JadPASQdtO06I7uXjeqUP1lsGlqT8E5ZztA+Ln20YjsC2cjaka6zX0WdiFqEy2sZSXTYW50xBwzj/8W+RbHyOciQgkqPtZueHBLO5M0dhX/solcmZ2xpOYyd6f6M/g6Kemhp3rMDY5jwEumU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?K0B7h9bJu/DGOB8iIx2HoJ5EmitGCBJ3Hf5qHF4Exvmv3h96iOY/3M++45SN?=
 =?us-ascii?Q?zRJE+HoK1K8JR96yVWfKjDh0xULg89kd/tv1TXgPIEZSeF+2KPsm/k0Ro75P?=
 =?us-ascii?Q?xFxJxHMyMm51Wv//eZtcFZJsdYM0ebsEgxjE/WVd3zjVeoM91lT7uYSGREZd?=
 =?us-ascii?Q?abwD2f8waGtQbk6BfNWswWzenMD7ulfRHX2p6YaIqSutE9Xx/6QfCHQzy8GG?=
 =?us-ascii?Q?Bkkbhaj0L491jrYcBbWQGypL7h0o4RmaqhmI0Kejn4xZ+3hvzWZ5qqNWez1J?=
 =?us-ascii?Q?GURQ4Od9LHLYhQZDs8XYGo53k9SpX1oluU5STOBcWk2HGQsk3ddg1AWBmHOw?=
 =?us-ascii?Q?uofYjbQi7qX/DrC+MjLstUVS4du4vWCqOAmfVkMFPCQnanOEluMMa0u7LA1N?=
 =?us-ascii?Q?te41Va8C/w6XKvwxk25sb43LoLS8blHUjveex+31GP3UzZ5G3Hz/TcMNnXqs?=
 =?us-ascii?Q?26leSuaovuY+YNpFvLkaOu5tW57txyA82A0Mo8JvRChnDJbZQz0DlBSP1jg0?=
 =?us-ascii?Q?y64k3UE0/Po+BDLXGQ2lVHsHHJPHIk/uORKNJUkB43lKwSlgBYcuwsCzYDBA?=
 =?us-ascii?Q?hVgW5LItW6EAzuc9ZXdpl3xKPBZvdNwMJEk+hv7U8cr2qJ02WCchAuhWJPnT?=
 =?us-ascii?Q?qDPzl4nshVcylP0xfNRV+qTBjzO8hE7JhrQDzjfRmoKdMy2mVwdBdqG6cLbb?=
 =?us-ascii?Q?Z4eVmNwMhMCjEI6llO55WBPLecFUjt3i/7IjKrEsbvUFD0W0PjXs3z5UzBlh?=
 =?us-ascii?Q?hb4rfZtBe0/7OxS15TBcudidfuPFiC3Al3G/uyN8oyzMPMz+iJsZH4hwBwFB?=
 =?us-ascii?Q?qP6Tpj5l9mahqPG5cz1Qg6UZMvRYzzb9pUoVt6ITrJSEEnXoEYKwk7nl7HNs?=
 =?us-ascii?Q?dAejnbFqk6xbSJEe1knc3Pio4oCXYoCri/D4TSX7slw/YzSG+y478zbcPjBO?=
 =?us-ascii?Q?BiVCrp2lRf8Vg5WyzKCPchFsLiojqD1c0zj5dDcleTq+DkpjigQRSpnY5KVC?=
 =?us-ascii?Q?JpHISzNmGajaPdaBNFe3gN5Hgaf7YLR1IC9ZomRVrhoXaW2J/ymhD76Go9Un?=
 =?us-ascii?Q?/oQbytL0zldfq5OG6hVCME2YYkqMtlIEZ+cFeFCTABSJ33HC7oSptqKRl9R+?=
 =?us-ascii?Q?rQXOOvLHnZBEem1fKShBvtqT4yOhgQih3g+d0RZ/eGdOACzBEpyDH9Lxl4ZV?=
 =?us-ascii?Q?e1/dqaXefmJSTatRSVfue4rHCaic/sSWxrAnWUnglv1lpeQIKuGDXUVQuaaM?=
 =?us-ascii?Q?tvu3dXL2+Uyj7sqU/57MbjwI3ag+vO3WV8jJGjIr9e6O2Nf33w9zWgOPu4KZ?=
 =?us-ascii?Q?QjgpKgXRNX63X+I5LhgulHf+Spv7CP1Vi0lB74Fn6ziGQs+y0rB3eGLj5y1j?=
 =?us-ascii?Q?jS4dQslbOnNoCFKn4jF6HOzQuYR2h/iaY+V1YKq3tuX/rnF1XT60i+k4NWTo?=
 =?us-ascii?Q?0Rq1SCqKZf/7IxUVKTgc5XcuTTLjD9U/n4XtQHoJLU9t5n3bh9jtZJbOkydm?=
 =?us-ascii?Q?CbuXhxfb0w7/e3sx728OcitX2453ErGB4eKpLlagByK2+JacBlCMdIZR4M6U?=
 =?us-ascii?Q?crDK9Wt/VM75otmea2DJs6yy8Wg7S0G4gPfBC15B4adrn9IMhPKcjtK1Wizk?=
 =?us-ascii?Q?idk2lRED5adXuqlkmTPndzWuFZq6NZER3Zv3DRliTK2/kfO5Klb34v1QoQZO?=
 =?us-ascii?Q?KbgoBt6x25vsA+xXGy+D2rW6mDdUDJMA4YBBSGWgzirIur/hmXxPaAJnqQVB?=
 =?us-ascii?Q?n52Zd3cjHQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b3888a3-2de7-48b8-695e-08df520aa79a
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:29:42.7217
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c41G8E9D9RxrwfdIF6irxEzHK9/LHSWmD4io7f2/vo0zu0N8x/stIRiiA4Ewr9edp7y0TSxDYZSUX+t4tVwkHloZkf4saucDrJJ3G4O6wFA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2529
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:29:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251980
Content-Type: text/plain; charset="utf-8"

Fix typo in commit sha

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch b/me=
ta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch
index 906356baf28..fc218e9296a 100644
--- a/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch
+++ b/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch
@@ -14,7 +14,7 @@ Backport adaptations:
   1.11.1. Replace with the equivalent _libssh2_error() call.
=20
 CVE: CVE-2026-66034
-Upstream-Status: Backport [https://github.com/libssh2/libssh2/commit/a13bb=
6c773f0d55ad1628cede57e99804cd898d9]
+Upstream-Status: Backport [https://github.com/libssh2/libssh2/commit/a13bb=
6c773f0d55ad1628cede57e99803cd898d9]
 Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
 ---
  src/publickey.c | 7 +++++++
