Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10421.1796729197800547403
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:38 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=rG6f/hAM;
 spf=pass (domain: est.tech, ip: 40.107.159.4, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gigGcZNosuTOgCqKgyuL915NXDQDCgRyRETJSRw1tT/PtZSAS6SGmQJORfrO+ZmAWvizgmzz8mvVMl7kdewVuz8WsEOH85PFBhoW+pYvDX8WmN3sDfK/IGwaNNJCq1lPwwL1exD5os6HhWJPUkmh0IcGGG+WHFALaWdX8eyhCoFRj30pDU3DNO6U1r3B7fU5CWBkhK7NXfcS5C7BwEms8aqffq+lZ/N1Hm/dgupLZatljn2RLajwCSK8eGfrWlQRgDHuKsxdnfZpqjcUGE5s+ruS3jXGi5NDfpJ/7rI3mD755jvgWNm5+3aIhc1BOevZe7BIZwX6U+v3byZ75RshGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qolMAlHN3PURb6vwgs1L1VFWseni5ZN1hKgcRucx6zA=;
 b=hc+rAKQgCXiCDmP5ACt4wRQLR0Qj+D577QKS/p2PO7F+4CaqUAp77PxNaNFMOsCMB8KRNgwurlLA6HCwl4XS2e3Ko8jIY2Inpg7cld1mWx8TGLGgc6j+PftxVIGyHvd8wKzMvSNUnuHLr91Qd+qd8CgQB0ieeJu44wEFarDH6+FMExrCj/z0/yX4vIBW6CweE9eXThxG6Xl7uN8pe/RHAlvqCcSK1/ACqjBM+Kcyjfod35/gughFWNHWa9vK5IEsE5FZD9iFIqlV14vyktSvJm/sEChVC5vFve+SEj3MtaOI3Kqm08TcdHlwPi7ZjLxLY7YTuEasjVG/rgYQuWtZ4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qolMAlHN3PURb6vwgs1L1VFWseni5ZN1hKgcRucx6zA=;
 b=rG6f/hAMwmYAnhUxZiBKG3Hn0566VqLdw9G0hF71V41YYLYcqCL0hH/SLdEmboYPjE0/MvXcOyC+iZKVHL/26T9EbiQoSleZMD3ap8BOj3i44Hk9NdFVEicm1rAI3dbHJnOdITVIU7Qn+BQUyE3jWZ+VnJecss2zyn0Uh+UdqqMG7K9KYoT9VVXBWBsm9BR5skqo3hoEHb5XbS9+cylMEYVk/flC/Z6EnbY5vP7HLxT6eB0W7Am4iFkFro45cRNM2f3UHOwFA7mnPhcFHsi5uQasc/BruipG/uY1UNl+6//CxNZyZ8Km/V2cfgrzNbW6c9e2fLoV9H13k3P+lflAjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VE1P189MB1040.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:32 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:32 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 15/30] python3-hatchling: upgrade 1.32.4 -> 1.33.0
Date: Tue,  8 Dec 2026 12:25:45 +0100
Message-ID: <20261208112600.18869-16-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0146.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::9) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VE1P189MB1040:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4d1a77a7-44e5-44f4-863a-d8309ff74af2
request-id: ed2d9c5a-a8cb-4b9e-f397-08df551e1c6b
X-MS-Office365-Filtering-Correlation-Id: ed2d9c5a-a8cb-4b9e-f397-08df551e1c6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|261009223027099003|6133799003|18002099003|22082099003|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 2gwzbjyHseOKPX8i3w/BYe8YU1k7oEWfkOB1p5Xjz8dBEpEKoEcT5hn8/fSx9M2Et0dZePXMEAFkflSNd3EGHg8lIfOFQMJX7vDaEL4rkvzb25LH8IdcJj2BThE1LtKZZW4jxjwwmSAgQaSmlbt+LgCLP5aTW7qPoC9/3JPgPvLKNRBRY1W6J2sKRqMU8fYHpZn4jNNNEfC++Sn1CqXUqZXor4cwaGyTSD+1YatpzwXc4i/OK+CzAVVZo/1xj4EFHiDtpb6iSzVqR5uwUKpNq5HOudwqLyWUau1jN5kar12Gcwd8hufe2peIgEQP+u7WggoQ++QCc2g/fwHHVv0qeGg2+X60aMOFfLfT1sdIK4/HzB1teOx42mpuowtH4EQzOlqGSkitvvOzWtz2+pbe0rRPZWr5BbQQCX0t0ScbJYzL4PhybgGHzjdyUwDGtZEGVnKPOAKfGXUcSqLzhJCzYdQnykyMMV16p613A7IMgoiQgoFI1maXq7RNOn/oFSrTr6DLIjYTMpqWH1cCtT7fOflcLRjNx4fUYZmaTqywMp5lY4pdOM4atlSt2QJweJERDgygbyIgd2qOZ8peK+5/wmAtkiNoGEx62QVky2R/b7zv2pBLzaLoSFEFGbVJtd8KINVPEWCfOI7ZduHuyZPxMvRQWeYAX3eefB+iu6zvt1A=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+UNVde0jtnczi9YrDNRB5GfbJRhLvPYh4d2te2NOsu2Eq/83sKrlPZaeukpj?=
 =?us-ascii?Q?zKQP5S/wwq6LIXGYR7AwxpObHCAQYRXab38eJXP1waQWmXMBBBDetB9KOFze?=
 =?us-ascii?Q?LdzzEqKe4rjb3vjAUQcmCZXM5hhPxHvGbm0Ane5dkWwVST/2a7aNn45ixawY?=
 =?us-ascii?Q?3VDTy8cJOwnu5ru5uf24/bZ6GC3nM7buZVSJjAVqCnkbQW6zRBdYP/amNg2B?=
 =?us-ascii?Q?Nk2lWHmskMKxftAQakT28OXulh1W6V7dINJfiI/QJSuxIvGVcUVoSVG/STQl?=
 =?us-ascii?Q?psRXVgzlLxlZx6NXkaa8V+OHhvyU4AaGDjm2blwtViObxRRN2Yjkba0FMzFk?=
 =?us-ascii?Q?HaThcTWs7sDs6mesG5y9juvJh/phor0PlTDrXVVlAZ8RLaiWbS1K7FdkqBaT?=
 =?us-ascii?Q?KMyPsdHD4HIVDrfkJrfZUr2KmpM5JdeKzw2N0MSb/Yid3p4/kEvyFr46THYS?=
 =?us-ascii?Q?UvW2RMTGu+9Ttnowl783pJrUebrrcXZox0mXuu84Rvfn9mKZ4KfMy5gd0VH8?=
 =?us-ascii?Q?dR9YFH7rwVI+NJD+J7ABIzaU92OaYfqS0p0nsJMPJInQZBBRCe8Xpo9V0hJm?=
 =?us-ascii?Q?h6BJ0ITh0sEpaZ0skD1DyxcVttj+lihLy8JF4rxrIlyHQXjo0dC6O+QIuHeR?=
 =?us-ascii?Q?CKGKzcwqPnNGZCKWadIsk7AYkC8UoYfE/HOAWTDD2xZ5nOeHdPXSeunuW+sE?=
 =?us-ascii?Q?4T750TvA52275dgPyjbN1igTeuEuywuyoCZ7FsenbLCA4yxSzx2KYui79kEb?=
 =?us-ascii?Q?f7+5XO23xn+x4HSCJ7yABsMEqEgVe0yUz5g0rfaRSEavrW+sE3k2rtR9uKe8?=
 =?us-ascii?Q?x7ERro/qdDEyoNQ/ItX+dy7sNQH+eMWujhnFLqcrSxO5MFxPFGqHDLG6UscB?=
 =?us-ascii?Q?xPbSle0oV+lTcU+bguPOm5PfuLiPbMT6QEXEJnE/Sx/b+TWHzkL7mkXQ8xFy?=
 =?us-ascii?Q?8JzQ4J2LQXYyrF9t6k2Yi1w4Mwbp6NBO/MIvB8m3TB/7e491qMcR7GSm2cfP?=
 =?us-ascii?Q?3N2MWbAS4Ofz8uz3sohZGms+lT+1wR6tVFyiHwZW/ZxwDPq/pOhVqnZUGO6U?=
 =?us-ascii?Q?GhkStxmOpyKAFwNV3eOiiWQcIncdNM3oa75wChc+YO/R4Mk4MP8kPpbNl4ZJ?=
 =?us-ascii?Q?IVq6DhlsVMB8Lmv/R4KEAcpdjRlnH/FCxAQ+ihiSZgS5Uy3/BrBCTeGKijFG?=
 =?us-ascii?Q?4a6zPuQ6qRyoyeHNupWiDagRV4cs3WhNkJ3Pxr5OP9hDx4fnyRLIgJBqKXTg?=
 =?us-ascii?Q?MiUwQ7ZbMhk+6Xrt1psUf5PymuqNkrSuKN5+q/VdjKVUkMpKD9ye7Y6DfnTt?=
 =?us-ascii?Q?b7oTkel8aASsE0bKyRM4ThEHAG4PVAKZ1kGEim0NE1xpKHY77Q7H38bD4lkH?=
 =?us-ascii?Q?bpQ4BKygB0V/wsni7RIt9CmxtECGmgqB5lIKbARjXqq6de7fk9Yoqe85K8iQ?=
 =?us-ascii?Q?dDzRJNqODXtLqGtQ54ldH9lgPLevH3uvoYU6nm//QWk09QZThujV8DchuofQ?=
 =?us-ascii?Q?xyYosbgHoggEGop76F5dAjiC20xUnkYbV0HJfpKv45cy9qPYuO5zZ4pkSwSx?=
 =?us-ascii?Q?RQoM62KOSjy+ffvjLO6W2NxCUmwPuCFGO25Azn0+0EuU0PtGwHcXtsRVryEv?=
 =?us-ascii?Q?P7UkHtCohUFrnH4T+fh7CynDr7PmCRg+5eqIioDAaGeai/qrkwIQFbe9MehH?=
 =?us-ascii?Q?LDmzsjGWeP/RYoJKs8yh/lkmGGBB9oDOSCw941NMwKgmEstdCMS9T3lvLoUq?=
 =?us-ascii?Q?nYWK1/6/Rw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ed2d9c5a-a8cb-4b9e-f397-08df551e1c6b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:32.5437
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fii11ieyxVq3AJpe/g1SApwyX28uj/DjOJ110a1k38XE0J9RC7iE9HU1zzHFtLNvkPirA5Ve6vKI24/0xoy6mMTSVgEXzlqO1ol8SuvYN6k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1P189MB1040
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252274
Content-Type: text/plain; charset="utf-8"

ReleaseInfo: https://github.com/pypa/hatch/releases/tag/hatchling-v1.33.0

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...{python3-hatchling_1.32.4.bb =3D> python3-hatchling_1.33.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-hatchling_1.32.4.bb =3D> pyth=
on3-hatchling_1.33.0.bb} (82%)

diff --git a/meta/recipes-devtools/python/python3-hatchling_1.32.4.bb b/met=
a/recipes-devtools/python/python3-hatchling_1.33.0.bb
similarity index 82%
rename from meta/recipes-devtools/python/python3-hatchling_1.32.4.bb
rename to meta/recipes-devtools/python/python3-hatchling_1.33.0.bb
index 1420625d9e6..04a27e67508 100644
--- a/meta/recipes-devtools/python/python3-hatchling_1.32.4.bb
+++ b/meta/recipes-devtools/python/python3-hatchling_1.33.0.bb
@@ -7,6 +7,6 @@ inherit pypi python_hatchling
=20
 DEPENDS +=3D "python3-packaging-native python3-pathspec-native python3-plu=
ggy-native python3-tomlkit-native python3-trove-classifiers-native"
=20
-SRC_URI[sha256sum] =3D "c4468f73144c054d2aab4ef0f0378c43b9878bf07f8ffd6b79=
690e970d375f07"
+SRC_URI[sha256sum] =3D "4c422bd4d554fcff5de5b73e9596f85e41e9f97f7e553d8f75=
95ecb31a627bef"
=20
 BBCLASSEXTEND =3D "native nativesdk"
