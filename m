Received: from PNZPR01CU001.outbound.protection.outlook.com (PNZPR01CU001.outbound.protection.outlook.com [40.107.51.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3866.1796375028402004045
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:03:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=lGA7q4Uu;
 spf=pass (domain: bmwtechworks.in, ip: 40.107.51.39, mailfrom: upstream_ip-sh@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OiauIGAEgO5r8x2cbxuNjFvmOMibDRPSSQxb4Bb52CPwEVJUuM74YBaQIQ9vpwptPTADoG77Po7i1vJeQrwi180j6KfVuRXcLvOA86UULrEeY01EU855XVrevz6bf04cdGPxy8xVcmKatTd7xcfpV7b0TGX2pKeqRvfxwvMG058PjPRBpWphy8APniI+sGXnO6qAVu85FuVz4/T76Pq0kDLBT1ZVZcvWABntdXLTesjuAn8g+/NbbXFnIb6J6a/vTbokCzhTijE3MjIy99v6ZFL7A4Ty/PTMdOZVyy0WSbwoZrhHv1+DLAjCYzQln4Dw9woeLN8+7fA7tAG41iNgTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qNcbsXVjqwI8jI/tIczz42OhElcyPKg35q6G0HD6f9Q=;
 b=r5LjJcXl3G5F4BDUorBg+xy3evHHHwUxI/ISuxOHKVOG5I9oNdgDpiar9mmi/nq3DswAGJkEi4YI7f8LIYFDA4/8Hzci87vSO3zCa/ak6eaaEd6+ECWek3qvmxoBw7mncTw6Gh7yGXi9gMlIOntmH7AjOFGCtiEe6ec3hsG4Un2KXww5WcvJHJbz7/hbXoxfrKH0wN3EjQTTz2JzSAu0qf+t6ScgtTnWvU1CceO3Xcn6RKnJOJz2vrs/OWgAE0FrEcMYf7WYh5uNg9kb5cPK12JBBcHjxdpKixbu6fcdWQwL99ko2+1uXITUWQUwzY5nXAn7IIeco2avGo6Wl5OKHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qNcbsXVjqwI8jI/tIczz42OhElcyPKg35q6G0HD6f9Q=;
 b=lGA7q4UuDsS89SucRnW5QaWOwtwTEx8ASfmc93AVCiIQDOIHTvmZnzwAkpeJau1HeN93JjyNd8Se8NVUa2UctmZoFzjIzAsTnjPp81QuxWtc8sjXcjujI0IiqorrIcIvS4+F3kYtsKJePqjggCR1qBs4gDp/s7eETGf4QcD5Z5KA+RsdLYYca2tv3JWvgN8jXoYDyZ7gqWwi8qC7oFED8Lp5I6m4WkN86C90e3YsmsqJuN4cw5YtnBFW+z6Tet5Ml9hXk+/eTdUKtBJ015rXfvB4hHHOS0MIja53AdarwQK0j7xsDUaBkAkZoUP37S0w3SLTk/X9hYC/JhW21ARSiA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from MAUP287MB4780.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:1a3::20)
 by PN4P287MB4688.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:2c6::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 08:49:21 +0000
Received: from MAUP287MB4780.INDP287.PROD.OUTLOOK.COM
 ([fe80::bfdd:13d0:6cd2:f14]) by MAUP287MB4780.INDP287.PROD.OUTLOOK.COM
 ([fe80::bfdd:13d0:6cd2:f14%2]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 08:49:21 +0000
From: Suresh H A <UpStream_IP-SH@bmwtechworks.in>
To: openembedded-core@lists.openembedded.org
CC: Suresh H A <UpStream_IP-SH@bmwtechworks.in>
Subject: [OE-Core][scarthgap][PATCH] curl: mark CVE-2026-80231 as not applicable
Date: Fri,  4 Dec 2026 14:19:14 +0530
Message-ID: <20261204084914.500120-1-UpStream_IP-SH@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: MA5P287CA0230.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b1::14) To MAUP287MB4780.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1a3::20)
Return-Path: UpStream_IP-SH@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAUP287MB4780:EE_|PN4P287MB4688:EE_
X-MS-Office365-Filtering-Correlation-Id: 75df4b6e-674e-4bed-bc6b-08df51e37d5b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|1800799024|23010399003|366016|11063799006|6133799003|18002099003|261009223027099003|55112099003|10067099003|56012099006|261026130827099003|261022105027099003|261022075727099003|261022115727099003|261102123227099003|261026135527099003|261028144727099003|261021130227099003|261022113327099003|261021133027099003|261021121427099003|261021135927099003|261021123027099003|261026121527099003|261026140227099003|38350700014;
X-Microsoft-Antispam-Message-Info: HTajkuW7cKb3OuyBUP60n4oOHRJ2GNSXV/EB5aLGSMURbnvWcA82TyiXyjeVU0QNyA59qg2f4MjQVoUplDs8sJwB1aBaeSJVABSvl+Z5uORCHjTG85iztArBmJVThR6J1TSi9FtBdYBKz7G78dk1jIK9dPMlbXSRkLslsDIsEOOTRtOE4eq4oxb3xFUQOw8B7jIetcAzQ708JerJDYe1FrAFiHoKvu1pLdP9587H1aehOdgRcPixD1+R4arHMhAzsYkIexV8C/2/se/mdWRglVLLR1ZWosYWH8t7RPB2Ay+dN99Q9USFptNj2SJphV9UkGAhTDTrKVVZTDpfYDZOQnPUJQxcp0qrrQdChzsEgrSEIAU/54ZAczn0SVruDOJa2EKtFbYBo1KiiPLvrGnx14ncrrrxdaOfwJ41Sax6NYuzpsGTqXsUCgwn+LFOMvw9ZmODNFvy1zyfqGGHetlS3P/oTnaWaL9SZV8CxA2t1l8DNqm8dSnvQpnnFLThpQ53fQWtEKBbRMNhkJYsByJ4DddqfQwCYhit2NuVrK6EAr/mXM8LyB9oD5O/VH6suZDcIh+T71Lm3EDStRFbMUTNqqhrl08WPD/X+0YmWWMOYgPm4jB238OW1kLQmyrLAY7OKmQNepCFTp654fthWlaZSo135yAJwr3N5kwYodApR3MXKgVmmhbKv4yvOftV/9MpOaG3cuHq9NtxDzw4//nVvioJUHNF19PipNcnkgFBWmQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MAUP287MB4780.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(1800799024)(23010399003)(366016)(11063799006)(6133799003)(18002099003)(261009223027099003)(55112099003)(10067099003)(56012099006)(261026130827099003)(261022105027099003)(261022075727099003)(261022115727099003)(261102123227099003)(261026135527099003)(261028144727099003)(261021130227099003)(261022113327099003)(261021133027099003)(261021121427099003)(261021135927099003)(261021123027099003)(261026121527099003)(261026140227099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?S80qeyBQKTLhpexCd0t4CQJxKJSX/j4P1q7mA89IgIyfaNpTMTyXMfZz4jSS?=
 =?us-ascii?Q?WdMaMtUiIGeTYZgmDJivU+FQN50SFLRNW//QEUDBuB+efQFe6wewzgg2aZHU?=
 =?us-ascii?Q?1Ur+BRAhBPuSlMlbQ2PIJYhIiFWulfHfmDjO7ByGZ56+FtkgMW7jB3nk/aPU?=
 =?us-ascii?Q?5ouHyA2BBiPwpqUSwivjjj5+tLmvIOroQ62xbQBLLPVZGVz1oZtyC44p4fQS?=
 =?us-ascii?Q?MPf3BrtBDIsXSR4j24FoFHj89koYGdyWFIvsb2U4AsPm09HmjUe2hp3jr5Zv?=
 =?us-ascii?Q?RBLcVbpyPvTTh5/Lpl7X7CtzHND6xFCBZC6SWq6Mca+FjW9XQgKE4T80DICJ?=
 =?us-ascii?Q?J8EnRJ8A7q4eTfoCxhXFELaMJXKR/WnMloLK94Aw53sED1/4V0mwKdyDBOwM?=
 =?us-ascii?Q?PekirSPg8uBXCseHZzwkodE3UoLlRpi6hkvPx2F+qWcqyEKjQaBl+rQhqM0d?=
 =?us-ascii?Q?UGVeFPvFmt4HwTJxp2pt5VL+c9S5MSHzUftNv9fmnJwylnXjz2xWlSUSQoO6?=
 =?us-ascii?Q?qTBNMPCo2YaRPGXRUoT3b9WILsUv0+u9UzSi2qKkJ0J/H8UoqTi2mRYO1vMi?=
 =?us-ascii?Q?fovzBzJwamk+9gftFjrBL2KybxMrFlOq4WwrwazFP930rjUNvun//22c5qlz?=
 =?us-ascii?Q?EgVizAYVqjRiBUoltzI0oc5UC+wDG53hdUqimYqKg5/qpmYDIEe2rnYyhjlc?=
 =?us-ascii?Q?yeIf6WgU4ub62+J1njKMRSoQfK4xhDGnIjOe3kc3whuRIyNEKv6Bqasbbx7f?=
 =?us-ascii?Q?wCs8J2hVDelTBsbnuHW4lFqpnyRA7C7n2h3uRLOo9HaeHkwezqsHHgYbZqEe?=
 =?us-ascii?Q?4Uq/uiq1oIx9znBk8Pk8E/+jsebskzUNZyQLsycRK8RapnGEPQGrOHzipJRG?=
 =?us-ascii?Q?xxhRQRU1KeG26dBP0Yfq2snRK7jyrxO/6IJHeHUP8wVFO9Bo9NWV8r62fZyL?=
 =?us-ascii?Q?d1JRNKYkLJxpwsqia+RNxEFYLHZwd4Az/LTsMfxQDdHcREgQnpNwfyty+DC7?=
 =?us-ascii?Q?53mADUlflwmmyE9ysoNifQG8t1JW9YvsqWGhKGiStc1uhSyPPdNxS7ocG1QW?=
 =?us-ascii?Q?QNWSX6y/XZbSUTzF1RwpjjQBmDeXtAi0mVmM9nReQUlvt9NsdBNQVZNgq08R?=
 =?us-ascii?Q?e0DHPHFDe3/a73mflDrn/5T6MiE+qFifX8xFryxt64ju8WUuYsjvVEC8htiy?=
 =?us-ascii?Q?3mJgl8AHoMh92OTvT6r2x6GoaH0bjGGdROjefgCQc4n0objc8YDIQL08V7+/?=
 =?us-ascii?Q?509attuaHC5rgSiiFVtSxuQDtYNWxuzE17Td5pIFRa68U9BtuRYNCN8xLZXR?=
 =?us-ascii?Q?6Iwh2KWWk0C0Rdgf7UXA/MJ715RTIVE2PUCAam7zu+Ph22699Bk8d4s5r9ZH?=
 =?us-ascii?Q?V2iI+p6lwqvbhigi9VxQuaEFG8JABp/6rOnmy4IgvNEXbClrOLNcttzZVqsK?=
 =?us-ascii?Q?PWgHzjCCljl3B9G31hNkIyOorLt2VgVzhW+JT8EmxkZ7MXZJuhzwmQ3txMnH?=
 =?us-ascii?Q?DRzrW5rBVmlFqrTrNmiBkr60BquQpKudKch44kSU1OtVgx4eeZg3KQobkQbq?=
 =?us-ascii?Q?swgOo217wZ7netufUXVJFvFyWFIRtrxOiwEg5lwjfcg51t1iToAjS7ssTew0?=
 =?us-ascii?Q?laKycyIQ0+dmtnl8CuVRKUbnZIdDdjWjRX6h2jjb9zII62LQEPGoNcdQ5ET+?=
 =?us-ascii?Q?0E+FHMBQp+Ej/RxWF/fT12biM3t+46c4sMFciSnu2BXghflwesuPfiGetSrC?=
 =?us-ascii?Q?N62mkziFZY+9q+kBBqvMtUr/p+Ak6Cw=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: 75df4b6e-674e-4bed-bc6b-08df51e37d5b
X-MS-Exchange-CrossTenant-AuthSource: MAUP287MB4780.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:49:21.3294
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SBlKwX9ylvScVCo0tvRuVIHC1DTVyEkKReHQL52SGL/MkhD/XdR2oxPkmyKSh022rWn1FmcvkJ0DHHKZUWNVEcODTc4ZBTwTTudeSkogQcY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN4P287MB4688
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 10:24:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251952
Content-Type: text/plain; charset="utf-8"

CVE-2026-80231 describes an issue in libcurl where HTTPS
connections may be incorrectly reused when different Native CA
Store settings (CURLSSLOPT_NATIVE_CA) are used.

The vulnerability is specific to Windows and macOS platforms that
utilize the native certificate store. Linux-based Yocto targets use
OpenSSL/GnuTLS certificate stores and do not exercise the affected
code path.

Signed-off-by: Suresh H A <UpStream_IP-SH@bmwtechworks.in>
---
 meta/recipes-support/curl/curl_8.7.1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-support/curl/curl_8.7.1.bb b/meta/recipes-support=
/curl/curl_8.7.1.bb
index 4f6ffbbed5..945588c25f 100644
--- a/meta/recipes-support/curl/curl_8.7.1.bb
+++ b/meta/recipes-support/curl/curl_8.7.1.bb
@@ -72,6 +72,7 @@ CVE_STATUS[CVE-2026-9547] =3D "not-applicable-config: vul=
nerable libssh backend is
 CVE_STATUS[CVE-2026-82209] =3D "not-applicable-config: public suffix list =
support is disabled by the recipe with --without-libpsl"
 CVE_STATUS[CVE-2026-12064] =3D "${@bb.utils.contains('PACKAGECONFIG', 'lib=
ssh2', 'unpatched', 'not-applicable-config: SCP/SFTP support is not enabled=
 in PACKAGECONFIG', d)}"
 CVE_STATUS[CVE-2026-19931] =3D "${@bb.utils.contains('PACKAGECONFIG', 'krb=
5 negotiate-auth', 'unpatched', 'not-applicable-config: GSS-API Negotiate i=
s disabled', d)}"
+CVE_STATUS[CVE-2026-80231] =3D "not-applicable-platform: Affects only Wind=
ows and macOS systems using libcurl Native CA Store (CURLSSLOPT_NATIVE_CA).=
 Linux/Yocto targets use OpenSSL/GnuTLS certificate stores and do not exerc=
ise the vulnerable code path"
=20
 inherit autotools pkgconfig binconfig multilib_header ptest
=20
--=20
2.43.0

