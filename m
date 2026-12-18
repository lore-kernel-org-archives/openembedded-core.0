Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.71])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8893.1797593624764349365
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 03:33:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=yRWGK8hL;
 spf=pass (domain: est.tech, ip: 52.101.84.71, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bSXle5Vf4GyZuICIwe6DQL0jjtN7M6LL+UVGZR2vbv/DMEKZV9HCPno/gYWjVdgZpoW7hqyq3BMYiXpK3X68LedpsJgH92L8UQ4j4te8jJa5TkoTWuZejbJ4GMx8bAghcxusD2ONHXjjXd8swOwHz1SY2uv56p5pXsFzMtARU0a6G91Ul5MIbN7WtLQdRMAOGM5eQKa/gNVvkeiKvcBQNPUs7CfLs803Own23cfGOsnuqALDca0hOZQfmkuqjQdJbOI8UZCAZbvgmND2FKiB2rJbMMPKqWZkSJTVIu2EkT1dzsY4xCIbzrrR0l0O6ZYveUoaIi8zahCq0IhMrGjj+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2kD2a0+y36wtY4Enr6CfVjzdVxkqRrWX1zCQ/e7EX3s=;
 b=LqFUvQG9Ig24cBUrUzm+cR6g8XIoeqRJZqdopRTTSES8ND2iiZrPmKBvHVwUALAOyutcDdTEj4JuDxjhMQp4ZNRC0VVnynpGS599ub+28YeQ7rh6gGDCK40AZu/qW1JcYeQBHeNZ0kSpmsiXTJf9bYAzAnyXIPP40YQUfoRCTAnvePUASQjzqoAzR5usiqrDtxDOFFyXWGBDtYaX3Y0NSJvzmT2ctWu/ftazjx3NLVnjAMeAe9mrOiCN5kXLDjKo8n7T4I8OS/Xo13rBDQ8xnQArFJXdGetUKeHW9fcXU6fMrm2uvn/1HsXTQc0a6Tzq+fCKhknpD116/2TSBIYDvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2kD2a0+y36wtY4Enr6CfVjzdVxkqRrWX1zCQ/e7EX3s=;
 b=yRWGK8hL6dS3sWHbV5JhePDbvufbJJ1nU51VfTYbmQQ98YPPoAklu3nyW4869Dvn0Gb1Z0AiVU+afxtr91d8gNt5gvUUWR5iXVEH7cDDm9KA3Jc9FdTMMM9YjMD0nP7biqetW8CANQ9o218Xpkl3IVXraNap9RszW2+BFPMOdjJf00bJfNeY+dd0qMb2LplY7WzK2qSPDjIm7hfEkQni8/PBkc6hbgr5A+wypbjUgulegSFUZT7S4DZPOeyJJph6jtgg6TLh0UZolIkRuNpNNh1DxYku2ujl5nBs4gz0D3njrWA7sf4th2W6D7qaVO4lAqjHOGc0QXjRf//ioxwDHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS4P189MB2206.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 11:33:40 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:33:40 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] openssl: drop unused PTEST_BUILD_HOST_PATTERN
Date: Fri, 18 Dec 2026 12:33:38 +0100
Message-ID: <20261218113338.53762-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0244.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::15) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS4P189MB2206:EE_
X-MS-PublicTrafficType: Email
client-request-id: 490facf5-9a98-4a19-8c4f-43fc6b4ac5bc
request-id: 886d5e46-bb1c-4461-11ac-08df5cfac346
X-MS-Office365-Filtering-Correlation-Id: 886d5e46-bb1c-4461-11ac-08df5cfac346
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261021123027099003|261009223027099003|6133799003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: 0oJC6Rld3wt+mw2n4jvKxfSYwsp1fEl1P5WKFMF4G4zeQtnjV+5XSjeoQ3hqIOJSpdS9kyxrLww2FfPy0zMrYewOEiMcIZHtpFM2PFn0lTElfSIlxesi0WbpOuib/WFk/6YQVHOiQ8GmVDn48g5IHBiyiymw7267vXOtAl/nEDxTSylDhxHwZGy7bfrFDv+5+3D4bei7+4kJFe8/9rUHjdobBYVg3wJWEfgLltIRabmoIND+Zb61WaGyajnqNOHmjevJcKtGg2OqjudEgwbYE0Ob3yWBYV1B4Hj6KQ0gNCA5T4bSipI3LOsNe1i5P6WKCTAGagbyvkN/Eqsp9Np+YhXNNnJ/ZbOnvBIDN3o94bSkuSAasIvfnX0AfcaXg4/rPg6tji1kN7Jl40K1bNGeWpbCoqT/rEWMtyGWxdktZdW4djPlW0tLfCm4GwUhenPc+G4stlL4PzyQ1+EDTBwiG+OpeAkaWfZ197UN4I1ZDawlIqAuTUd6YpBxikuO3dCBjfN9d6hqWZB7V6PJP/hfjilqaC8sDSMVjuMucQzyTJnOGR/tdDjylD1zKRkZbEiejLMavU+NHOkIXIN4L5zi5Bl0axJT3EA9nqsm67+zZggNoAOApsosBm8xrz5pTPKN
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5GIBxLg5VWLgSCPWoyjZTMT5JUiG357XVMM/UtElzgxJbV+uI/lVxeHapj+/?=
 =?us-ascii?Q?raVNYzvjBsGQ+di6g1XuLUNxgedz8fCH2jPUBsoL6fhZA7kl5K3a0El26A3A?=
 =?us-ascii?Q?jvKuvKr1dfLo2+Ammm73nrg0GwAzzgVFtFFVb4AF5Wle4xFiJeFGYNKCpKOC?=
 =?us-ascii?Q?gP86dLR1KB+1+As8LEthlr+WwYHhmx3BajfRFdEBPyzpomEBidvUYRHln4Q2?=
 =?us-ascii?Q?Nbc3OYm1kIsb3UW8uzsuJ+QU4PDPMS4lmBm//jNoTQMAVUpMfE/Vz9mEHxTK?=
 =?us-ascii?Q?gL+Qczu54K2QEZLwqAC+keFtjqHuw/4rrWNwuj+YVq/JXkMCnYpihR31IcJh?=
 =?us-ascii?Q?qVbCbA3rNOJ7I+7+phNDQisrqimN7L3dEJ74nqBPPSCBAZ7570fyLJjJbw2N?=
 =?us-ascii?Q?iFtI5pkFinhnnAEyrptgaL2X80n8l+eBvGyS5YcJ+0aUEGUsmYMX+HRVM5XA?=
 =?us-ascii?Q?sdytwo9sq7P4BbqUA+8agTJI3RE9HkOR46Z2Vp0tc1zWKBuLfbobHu/gWLXH?=
 =?us-ascii?Q?3sJMQYBinE/tSTLZkpFONse7CEcQXXBgx/x62QJ/KwsJVYilJxcQrq1aK9Dh?=
 =?us-ascii?Q?p4ohN3z+Or1T/5tLW7m40lV7aWsa/CwOSQnEIJXiWso+sQWgKYNhLG8+imFf?=
 =?us-ascii?Q?BwgZD3JM3FO2EOfx88hvrY5sYXD4IZLmj9TJoc9pxqGMPEgwvdjawQygMF7m?=
 =?us-ascii?Q?VQAwdmrH8rEjCLuU1cK2QiPcQF7bV/CDc5v7x8QubjSRNEOJ4Hfyq/NWRwBV?=
 =?us-ascii?Q?5zeVUHJh/kBmqxyPXD82BgLFNhS3u33bOFwQHsABJ1Yh/Q/PkWzXJjYbWFu8?=
 =?us-ascii?Q?ji2gsckUrjAXi4EQetKzoI6lW/q+34zzQAuJtXE+cF0qVV/Kkg52kaoMCUZK?=
 =?us-ascii?Q?UfK+8QIXDexWtKArisqr0N80Jw/xkB4QGn6kmTLsXhN++cqL3l14dioDvw8N?=
 =?us-ascii?Q?gFBSxBPNluD7N8s9+kr6eRggLi0yLJLIUhWZUZACpokyjhYPWATIdkWj9p70?=
 =?us-ascii?Q?jfkN7dT4rcEKlA/Gs/kqQ3rHqp2IsS9dg5W8e3C+vQ4icJXRCUmPLUslzf7q?=
 =?us-ascii?Q?TfH2OenhlU5uANDpBnjIXNg5Bxw1lU1q6PiUAYfs4ZoYmsF176JmDvuTvf/p?=
 =?us-ascii?Q?ERly2SyJ5I3UBfccENtU3af4y6srsZojrrN/gShGOD1r+Fpk1jTzCv6wb6WU?=
 =?us-ascii?Q?ljha8WMnh6tMSFdosurTcbWnERz+VRSDmDJ9vHvvOwU9Wd43EkI85QeOru1X?=
 =?us-ascii?Q?h3h2dQP/C0WqWeVVYCDL6RI3eAPzjY2hF4W0uCzrK5yQlZ3wxzymVHY0nD5m?=
 =?us-ascii?Q?FiVwCiej8+Jvdef2DlRqbOEqdDwxN3rl+SSLwq/3V8iKAnvF1+kBiq0MGztR?=
 =?us-ascii?Q?pvnngEbAGm+D/BMjn+s3z6ZP0CST/siBWVfMqP1Gg+SDMt7N0TV0hwCPLNmN?=
 =?us-ascii?Q?OQCeOBUDNd1v2G6WbJNxUZ4oBq1r9T9RkjB3uRybqFcWChtUydzO/69NmD0k?=
 =?us-ascii?Q?sz2PTc+jCR34vfoZGCoOuVsmZ5Lyn/DLbiU4KO97xt0K+7qVFyj3c+Hn2eDN?=
 =?us-ascii?Q?JhpovjsAeqtVh34JaD3/xmC2kqCDlMieQ7InmcM/IuG00qNIkJs6SFAq4/Nb?=
 =?us-ascii?Q?7FJ2Gs9q+b6HitYohfnYi34bwTCRF+mblxuVyw8M4XFyWn/QsT9x0qF5exZ1?=
 =?us-ascii?Q?mdQQuf5YIHFZlb1OiI+byOHYz27yNaH604dwscudu3SaiaDStH80/iWk9w+B?=
 =?us-ascii?Q?y9T1ZL4q+g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 886d5e46-bb1c-4461-11ac-08df5cfac346
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:33:39.9514
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4VouR6oNZGBwSic4snUzV8M+plr0mfYaV4Ub4D6Jr4S0W4+Vev1Jv1nW9GRvakyAdsvHSp8u8kp5SgxHpZgrrRC7LQ+rQ2Jzi+6+S7+/jGQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4P189MB2206
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 11:33:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253287
Content-Type: text/plain; charset="utf-8"

It stripped the host perl version from configdata.pm [1]. Since 3.0.0,
openssl uses perl-native and configdata.pm quotes the key, so the
pattern no longer matches and is not needed.

[1] https://git.openembedded.org/openembedded-core/commit/?id=3Dfab0f5162b9=
30f87798be61359a5c287fb13a76c

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-connectivity/openssl/openssl_4.1.1.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-connectivity/openssl/openssl_4.1.1.bb b/meta/reci=
pes-connectivity/openssl/openssl_4.1.1.bb
index fb5a26fcc89..08af32dd54b 100644
--- a/meta/recipes-connectivity/openssl/openssl_4.1.1.bb
+++ b/meta/recipes-connectivity/openssl/openssl_4.1.1.bb
@@ -213,7 +213,6 @@ do_install:append:class-nativesdk () {
 }
=20
 PTEST_BUILD_HOST_FILES +=3D "configdata.pm"
-PTEST_BUILD_HOST_PATTERN =3D "perl_version =3D"
 do_install_ptest() {
 	install -m644 ${S}/Configure ${B}/configdata.pm ${D}${PTEST_PATH}
 	cp -rf ${S}/Configurations ${S}/external ${D}${PTEST_PATH}/
