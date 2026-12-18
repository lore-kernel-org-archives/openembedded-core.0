Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7615.1797587553073233829
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 01:52:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=tHxxqiNN;
 spf=pass (domain: est.tech, ip: 52.101.66.48, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kk6gZuZgYRMCSbUqYbnqXpChqpg7O+EAIZKyp3g5G+RTn638YUtJlKWu/EbXKrOnPjpIBvzJWAxMFKFSvU6dBC6tKGDBG3ZwOzPC43OYcsefTqs/HdNVytu7GyMAI7py1OS3fCQGfCaggo+OekYhQmU4Hyent/rlg30NMWh5ZHRI6UfPuijEyB9H34iU2OOMlepHRlE801PfywMlN6VI10+kItQczOkAqEFLDCk14zMxtmgxFJ557wpr1cfSjSfUyy6J7MMr8ENYdOwWHluV95oKTcCtn7NNjnexLh3RLAkCdnj+YZih7EwS3el1z7HVVOskeKWpoqBJhWz1LgwI9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4JjY5ZFklWbSL/hX4odX02MgP+yQN+jpZpMVQZtprUc=;
 b=YfMQHwY2YEg0YAIAjRX5FfUYCrT/0dbeIT3f5GZ2nkGhAN99MlmUGLl24h/hhcFEyXV2/mai3RuMYNEiJLAKh9ngs/NJlSYktrUHb0XXVwU28NSME+bPuRj+LondZBKaI0x7U8jXsSU0C8eMiI+/2Zsg0aWUAvUVh2+hmVGR9E2eWL8vK83rfl54oRE8pGPW9JQEe4sFgoK7tWOjGZnguhlc9jjs1rOSjPqQwugp/JTkWNfFlAXPeeFh3XFXeBT1evcDZi3dMdsJYLkmxY5N/FH2k65gXXF/AAgZl257Nzd1NgXhYZWb8Ld/Vv+YTOJQIYRawutXfMDCXwYST3cn+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4JjY5ZFklWbSL/hX4odX02MgP+yQN+jpZpMVQZtprUc=;
 b=tHxxqiNNXaSIIHt5c7nIlysoxCKruvuTahGs0CnD8sTMB/8ttvdHmNHRmLC6VHD+NX8gv1J9q/oIIULbkE8R8syLMalUH/B/zK5xhFjE2VbokhcEBt/PTm+tTfTXgum4226O/EuTWmjS0OXbpvGSsO/8RyDNdyQD0U9PtNHiiRmq6tWoTbmU68Kv1tmxCXJooYd/6TEaNkhAGUQRqNEAsrpCyp8OfbXq10MLjhYHRwcWXDPaupH+ZuJxIUTSltu+xnYvHSoWREKYx6sOwhSGkwLVrYjtDIrFqzlXnb8dQrJj9p2ka47uj4J00ZYHKS0/GNxtw6XcmMpg/WGnUHHo3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI0P189MB3475.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 09:52:24 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 09:52:24 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] curl: drop libhostname from ptest install
Date: Fri, 18 Dec 2026 10:52:22 +0100
Message-ID: <20261218095222.52185-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO2P123CA0086.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:138::19) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI0P189MB3475:EE_
X-MS-PublicTrafficType: Email
client-request-id: 29a14398-898a-4188-96c8-54d20ec7e278
request-id: 8c23a438-bfa4-490e-3003-08df5cec9dea
X-MS-Office365-Filtering-Correlation-Id: 8c23a438-bfa4-490e-3003-08df5cec9dea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261026130827099003|261028144727099003|261026135527099003|261021133027099003|261009223027099003|261022075727099003|261021130227099003|261021121427099003|261021135927099003|261022105027099003|261022113327099003|261021123027099003|11063799006|261022115727099003;
X-Microsoft-Antispam-Message-Info: MCBX9xvp+x8aSZdMoy7727MKxkdBImxVnyPp67YEyu2Au+spWKqXvt1wEUBt7OIh/1A0truSKmjWnikOIg5tgA9yowR00EcOqiujy8ScRLoinADbiI+ul8SzEmeDa+/6REG37LhUyi453lMIoK++GgmTiY8uA7uyQZ9TT6Pi9E9FERXXNOId9ylIQBEx7mX4uEPRhUbmFnF19sLVc/yFhNf0A5nCJkjk6iajf0pjPafUFtns7RB2gFTM1UZKjSv5mVYuEktt132xqR6asw8BAH+fmdCBSzlSX0UWNm703qCVUZoKSzFwrRyh0cos1/nefzsDhLTa3KtnU8rmM8j6QX5MU87j49K/eHLDVmckKEjwwwdmD/TSUxxpRKADTaCSlOuqjLPX4Oj5sL0fbleruUudHyL2Bu1bNefK4BrG929voS5T/QZF0N7YFZWvwN+SSL8p9NK4qnFwUM2FE/xib9BnoMiCpRgORU2a8kPYd3LE5CTjCrAMt9DiiZ4u+aQ4WKUDhTQn/mLHgQGcpGCfi2BnP+GKqCz9Wa0h1kuRILkiZZk8S95G9RT/IFcodXEmON2eBuPK3Hk2lynPzgNRmBO2aKkkD5Sp6pFGgSdxhOZE4x5UTeu8QWbhbXEV83/z/ePEbGsJ7X1/JA/HNAN9ayv+/PqtwjQByDvm7ooapkQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261026130827099003)(261028144727099003)(261026135527099003)(261021133027099003)(261009223027099003)(261022075727099003)(261021130227099003)(261021121427099003)(261021135927099003)(261022105027099003)(261022113327099003)(261021123027099003)(11063799006)(261022115727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kg8/tpTPIUvWuu0nddVJaVoR0DC7bXi6FXACGaLuej3igSac9f6EJUNi9onR?=
 =?us-ascii?Q?uFrQod36/gLYtqMxd5c41xX6vg5pYF/pUpk3mZgUVPJOEAOzoeKgMr/2/3UK?=
 =?us-ascii?Q?UlXfrLETcSvoojm0jYxHpKeciXbEWWpgamwzh+U3fMhqz20p1rtANKf5ExuW?=
 =?us-ascii?Q?hiy10egTCSm9kttwJ2Uf7avi8nMGoST4Ii0f41zhr4EB1OP7Zhkw10KUPvPb?=
 =?us-ascii?Q?tmWrbhmp+AtffF38R7oa62IieV516dlJwTI9erSQCXRkePhBdLGIDzZ5tuuO?=
 =?us-ascii?Q?4HDdwngpKnJUM2PdKx65f0DErZvwZGC8VynhSW/pcOsvknD6lxDwxFahcP/P?=
 =?us-ascii?Q?1RpcffTv1I+5Xd7rvCTSUX8c2WH/W20qu8sL1t/SFqhlmwmzYLQX6B6yHmbe?=
 =?us-ascii?Q?qybihYXXR5jRm/oN0ub+/4wpJ1/8s1ZaUuPyZ1lsHvjd4K7UZ8lbiZX1X/fM?=
 =?us-ascii?Q?p4XylHESTmWtQqGV+Y8TR6nDE/g2NsQdxctPNet3IB6OYSbfvAJpoi0BDIwU?=
 =?us-ascii?Q?bM38rESRgM2NRL2LwenBrFC2T/K3nYzRdIaRrcvmmTf1NjUzIyWSuZ3QI8/N?=
 =?us-ascii?Q?aEeT8Y+ehy0Fck7+Ae3No3jLp0KtdyNgjU9bcyg4sQzq5LdNcIQMRqkdCkiN?=
 =?us-ascii?Q?79QCrKcQlwyo7TIKzKyZXLW06WgaKG/nb04Nesatdd15NCn/794ePW9yjmfm?=
 =?us-ascii?Q?ejekm4zGAW7AeRTld0qmn2jrfOE1260z2Pu2AQLkLuFKkXpVpchvRrX2onsH?=
 =?us-ascii?Q?PwTSu1b9yq5GiTevj64djjDi/tHqYBOcap+pEPoM/njRclZYJ764AwwhRB/3?=
 =?us-ascii?Q?nREzL0JGuEd3HCv09Im32Cmj9DLPjZTlQcpsHCp6BzXj5vdypEToxobgMyoh?=
 =?us-ascii?Q?4DkMGC8otyK9gS9akKvscDQtinjgu7bbtWUpe3Gqyp00ac4RQQNTpopM1/tZ?=
 =?us-ascii?Q?WqU5cFNZyqSS1fd4NM+MQquVWfS1N2TZfAtWcF4YsZPWM+VHpQr7kQwRBRVA?=
 =?us-ascii?Q?LfV+5JG6VBbJxJOVZvtVHtsCSg5XZW436EYdB4QF0IqoPqdLWSswsunc+MWz?=
 =?us-ascii?Q?h3sxxNB4uYsoRVMtRwzwGUBgn+7Vto1vNM2U5l86mKVajaPiKFYrG3c5MqeH?=
 =?us-ascii?Q?DtkbkzQdnPmMlMqGFmXA5Rwm+YFQU72XWYOWI0Nta+bbB/Ry/9Ck4OJe4XFh?=
 =?us-ascii?Q?9Ua6FMrBjq8w5wmIA3YDAfa5sE6UxaN8e6HAwWJVn78vTMs9Flhbx4VqLtnv?=
 =?us-ascii?Q?2mTYMWjI2fPRGCNPylgl037tVuLOOu2osNdUeyZP+UYhtakhgVeCJ95SwKsS?=
 =?us-ascii?Q?Q/5p+9SMPy20KO08jdkVuNhmN7oKfaRXL3B7OJmgexbs0bkczWqZUXYT++pW?=
 =?us-ascii?Q?7GO8VUZPtUC22RAXq616kPhPrF46VeMYsCAU6kq9m+FrbC0NRLWY3arAWHPj?=
 =?us-ascii?Q?PSL8ttr+edopt+9nQS2FMyslZlMxoniixV0Yrj8+rnk4n7TwTgw0Wxm8JiTC?=
 =?us-ascii?Q?MDOc2DAi6OhAU+5pLri1SOveK9bfDZI7+9TOjff233fb945beH+y5XPxu36G?=
 =?us-ascii?Q?LUEvBV1yG97IrV7D6jxjqUVVeqLzIhoj3yAljj6HVt4mqK90h/OIqPM/tcxh?=
 =?us-ascii?Q?vAqYF3e80ajlIiM4ld57Bqor7YNAWhU9RGtNL1+9S+E3FI5bobEPk5NRRCc6?=
 =?us-ascii?Q?NJHiNvpWMOQryV9WSZEGKVxMBdaLtqLrfsVPQKatZDjB2qvyg52g+EEoVzjk?=
 =?us-ascii?Q?XvrdIy0Vy68yilKY8kqH08oe6y8AcAw=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c23a438-bfa4-490e-3003-08df5cec9dea
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:52:24.3056
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ry43LG2jPLX3luObZ4DSxDoi2jC2u/C8jB2AJ0QitauS4z7Cm5bvnWi8bH2cI+vtDHPYCOkYaxhZd3CU7ev2+neXSbYH3MNb7GkTzb/jXlw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3475
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 09:52:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253272
Content-Type: text/plain; charset="utf-8"

curl 8.10.0 removed libhostname [1], so tests/libtest has no
noinst_LTLIBRARIES.

core-image-ptest-curl: 1123 passed, 0 skipped, 0 failed, before and after.

[1] https://github.com/curl/curl/commit/09437d8cd46ebc5fefbb578bc11d0ffc522=
de2f0

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/curl/curl_8.24.0.bb | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/meta/recipes-support/curl/curl_8.24.0.bb b/meta/recipes-suppor=
t/curl/curl_8.24.0.bb
index 7e8ebbb9e57..ff6958c45ff 100644
--- a/meta/recipes-support/curl/curl_8.24.0.bb
+++ b/meta/recipes-support/curl/curl_8.24.0.bb
@@ -122,10 +122,9 @@ do_install_ptest() {
 	cp ${S}/tests/*.p[lmy] ${D}${PTEST_PATH}/tests/
=20
 	install -d ${D}${PTEST_PATH}/tests/libtest
-	for name in $(makefile-getvar ${B}/tests/libtest/Makefile noinst_PROGRAMS=
 noinst_LTLIBRARIES); do
+	for name in $(makefile-getvar ${B}/tests/libtest/Makefile noinst_PROGRAMS=
); do
 		${B}/libtool --mode=3Dinstall install ${B}/tests/libtest/$name ${D}${PTE=
ST_PATH}/tests/libtest
 	done
-	rm -f ${D}${PTEST_PATH}/tests/libtest/libhostname.la
=20
 	install -d ${D}${PTEST_PATH}/tests/server
 	for name in $(makefile-getvar ${B}/tests/server/Makefile noinst_PROGRAMS)=
; do
