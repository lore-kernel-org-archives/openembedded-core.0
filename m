Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.37])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10432.1796729212256946896
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=m0ERHUVT;
 spf=pass (domain: est.tech, ip: 52.101.65.37, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cj9c3diOh8xFG0t7Y2PFL4N4p0drW0QgnX7tnS6ARlmLp38MLOxke3+1MrgQUhviXsrJhctzknymjZMgQZKJWs29ebSMPOetgPAz8ogivpEWerEmukrd02P5X7AikrKpRnYBgsl/uwhMDmbjV3gFAiMlKlCxG84VlPxGGUmcYgmuWHEacb0onb/MBA99kIkCfROwKz3lDmgVhMBEpTg8r2vfBt6er2LyX53gUP2gppXCmHJnuAc+ocJRmACNcGB+SVDFACKVIctw3Hxo5P8IKFXagBq2KYdYOitxT5fo/coVGDXbK4su9hs1tKp78jGq0E6hUIgUa4GMNo8ff3rqnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y1eTCNQamlPDr+C9A03Pd7n/DV7yI8Kj7k7vxjougrQ=;
 b=hj7v9RRhh/UlcP1l8b5O3+0k1ubcivqzLAt3c5R0o7kNxeytD4TUKpaHmw3GjRnbZdctpYFFxMKwZS4mObLXywfT1o3i9lfKHejtRwwMUxWvfjILLZGLQf44Gj7+Ns02b9ZZZPRDweX6BwdsuXDuDIabT0IMM6HHjZQJ9A03pFArsFF4U7KsI1SJHi7bpIx2ft9qT6QQujylXafDLJhhisLfc7AnEElxGJ/h2Ajm2SS1kNfAYgHDizF5IYEZg9ApNWPhvzd6YmDzyc+MC5EHUEyay/5PL3z41ygtBahWehv3B2JRSj+YqzHuH3TUggsF5HPa00QyLPz99m6yq7hYFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y1eTCNQamlPDr+C9A03Pd7n/DV7yI8Kj7k7vxjougrQ=;
 b=m0ERHUVT97bJTwY7QBoidu/r9Ts+bUXHgqnB/2p9K3/05rPX1p3AFXYFnkGX4wzCS4d4zBF8m5G8iYW0w0oYxdKSwB8eWbTMCWZruXPYmSZMgxt4ui/uDu0TEuZGSj4elYpj1dsIH81HK2rdxNU8WAAQLGvoL9Pvk6DV6zXywAQe8QmhtJfoHN4ndD1SBxqRxlvYpI00JgOBQHfgY5wMJTyeYGqeQZx+aYBjCd7XA3EKWhEXEw2lgbRfEUrtvTlux7kDw4BsXDeFQxgEq1p6x94zRncduxVyIzN6CF8q+DZZtWKDTO4Y4WrM9zyB9KXm8UWclnWTB8QFZt4iEuhVmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2227.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:47 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:47 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 23/30] fastfloat: upgrade 8.4.0 -> 9.0.0
Date: Tue,  8 Dec 2026 12:25:53 +0100
Message-ID: <20261208112600.18869-24-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB8PR06CA0042.eurprd06.prod.outlook.com
 (2603:10a6:10:120::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2227:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5050e7ca-a9b0-4b6b-ae60-2150229c4006
request-id: ccff8c83-7d42-4190-dee7-08df551e250b
X-MS-Office365-Filtering-Correlation-Id: ccff8c83-7d42-4190-dee7-08df551e250b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|261028144727099003|10067099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 9EM/k9HZQYF5/JWGtpKbf+kQ12PRDWONkVaf90xVEXKWFHChb2h2SHZFRMDLVvRKSUlh9IrPJCthwHBIiW48Q6GQqZ7/bdzzMz2pXk8yX759FtINSUGxjEk9t8c7HVQWsSAJRhnL8i6qroSO49ZE61eMLmDe72OocWmQuIBCjWNWnYlwl8pMqt5F2evBBaI/pCIqKrMSov1WShKVeSLUJIHFws0vvp3r0Z7XzFIDVWDrOksmHGqmUSNeI+FLQQVCDbisrOp+t3AATsMJsKgnEbzuyZ9yNKELlUImSqnRoPnIYghA1o2zyxGuVRrCdkQnD9nRDGmp54VdPeGeH/SQ9CDlfEkMylqgtpCAr7i+cYrn9PJd9vBUhvlwbagEjj9sQtgYafh5H4mYWwfeRGo0iPk8LNNrLbs+3UlDvwn/VysNeaXTHhv9aGBAfYOP1E++mWsLSTmrGGUf4pmiBmhviNQ4AMwA/UPFGE2CglTn89lnfIgmsbZxqXiLiMhf9lqezP8cEp9X8xMiE1bLHFqCApUrfrOHAXdbp5UEM94Jj23EMVqbZ3+jtWypPtfnAXQ71AqNIrI8kPcroGvYNagD4mmNWhkpr3kY2uAiBvRGh+Q5oFFEJKnwEcgsv/si5e1szoaL2v1GuSuef5hRd45bvO+RZw+rHzdqofJUFiNkrRI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZLZEgbyZzxf98gIc++mDpum5NJoV1aZ6fywL0+CLbHKtDM7cEpEAkwaPbx8z?=
 =?us-ascii?Q?C+flDzpaijQSYz2OlUOa7FfU1qGXi8Unxn7slQmdAkTA0QiMrPFycanlKp8R?=
 =?us-ascii?Q?zH1VDlsMNGtCT4sX5LvgM3CwLlwkyQdIxdNdP9zMrGPo79j0zfsrRD1Ftpu3?=
 =?us-ascii?Q?rq/br8FCtOaMdPhCMzazDgWmHswGEJqY2P/OhynP8/QSKzANTfxJCMbxbS4J?=
 =?us-ascii?Q?kZugRJRVCUnaf3iJbuq7WUFvYUodff3iTb0aGthESZqxNUe2yN4xHK86g7+0?=
 =?us-ascii?Q?F+6oF/bz6gtJ9YK83R1AnrTMs2mI3lJGYIRErEfMEcoYyNw7tdylpmYUEQT7?=
 =?us-ascii?Q?BhDO6n38ohkrqmAM27gFlsXyZ59fPMbjxDPfiXJyw16vOXmU4h52ve9LBzto?=
 =?us-ascii?Q?lY4xAKsVmab95+ghTuy47YI5mUMHnhGPlhe9c/c1hPAHukIhia0SXmWd7hZo?=
 =?us-ascii?Q?9cziHNGqhgJYwE3uRm1XBMQoo4rmo4J42i+kuMHDr8PaKZnBOUSZvEopjj2q?=
 =?us-ascii?Q?FMoVN1sLxdMcHVtQ6U7+DAagB9lWF3Q4qi1G75MEZbS1TlM5r+aIS/Xg0ZeH?=
 =?us-ascii?Q?rcZam9GhVIH1Ve9DB9AC9zWCvMMzK8oim6UyFHWAOJAUdgzkzrY7cL09TE3j?=
 =?us-ascii?Q?iXwxERkB7KWcSZpZTDtDRCgcpp02iIxaYVP/vJOtUvS3bV97tnC1rgHKBd1G?=
 =?us-ascii?Q?2SuLHgAmqJBnfN0gUpodWhm1rlqNXs3F4k7TjFvhc5d4cIYEYl4/X1ptSFUz?=
 =?us-ascii?Q?cEi/J+NqNNHv1U0K5Tw4P1j9hmrAy+Itfr9Qd4fXaCRD4SiuaAoq63qAdpCt?=
 =?us-ascii?Q?HF5iBK2Fsh4QMMDANXIcsyLdOoaTq9lJ9LkmIK20USoYz/HoUyu3WN/fTa0G?=
 =?us-ascii?Q?JX4lYNT6IJCJmqVuy/7QyOryouNDPJCmheDaXAWXraciDNU5o1BI1pPzKzCc?=
 =?us-ascii?Q?MWoIaZ6hca0RoJySjRILYwAsEwNiWL6D3shtHcXlnPWSjhRWGBAAjXYt4ZDS?=
 =?us-ascii?Q?SW8kGCbMBnsmM4eKACnW0XHSebmucYHA/LGS7LeG+RO07rnoKeWlRENq/+Ky?=
 =?us-ascii?Q?sIj61QJzVz0uEo/Pj6F5/i6H/w/mrFAKXOiZzHHLvvUmBRCObfhYeFW7/nvj?=
 =?us-ascii?Q?yj9Oic15eMQLSQdteuK0ra/1T5Ehl9I1UZzZtsPtlu/2/xTz+fQue92JSJpr?=
 =?us-ascii?Q?M29aOsLny/MvOCEvHIvRS04EB0IhWWXDJXT86enuakdOTKDCUcWnTPKSp3h6?=
 =?us-ascii?Q?f1rra3uA3akCs4v2lnEyGXSMMY11PYZthmtSfg/HBhPEr5S0ej5LyCO1taKR?=
 =?us-ascii?Q?07cNUJnvozNb4G3vbJsTaXZVLcFP8qJcrUbfH8NUxvINieZHldzrDXmtcKyb?=
 =?us-ascii?Q?JCfHtwtbST3luu/HaqXXXDkQ3YTHPHuSinXiezmaAFfqQPolAENG64hcRXny?=
 =?us-ascii?Q?umtTC9vhBHSZ8A59mwFbCu9cbCCzy4U4DkZ29AWNlfNiR7BqJazMW+fknTzx?=
 =?us-ascii?Q?bQgJF1f/Tgag2CfiHyohw57XS28nDetz9i/vB+rLC8+w8W4mr/fLbrNiknFp?=
 =?us-ascii?Q?caLlNFKgi8aZb4tdeF5xlkO5lv4gQ+N9kWCnv/4kBL1lw1J1bEbgDTRqO5NO?=
 =?us-ascii?Q?5hnGKAWrT7TIILh6Tmaf4GuNIeUIU4TDXngYbaX3URGpj7WElcZUOXm1zJMr?=
 =?us-ascii?Q?dAoY/4/mBjWWGc7QCdhTBf8kFpetNYtaEGViG6qITjK8aWXc3RSuOJbMUHSD?=
 =?us-ascii?Q?YDOifbkP5A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ccff8c83-7d42-4190-dee7-08df551e250b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:47.0944
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VPRpeRS188PYbWIlWiSKzLq1qgXHYiqZBKLsNwW3WorkzKWI9pwRr1kq9M1RrnhpJl+haRb8b9lkGW0mCM32pXJg2+3cbZlAfBo+CrJvnt0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2227
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:27:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252282
Content-Type: text/plain; charset="utf-8"

Version 9.0.0
Merge pull request #434 from fastfloat/performance-hints
Fix narrowing conversions in performance_hints_test on 32-bit targets
Add performance hints: unpredictable_sign, assume_round_to_nearest,
short_numbers
Merge pull request #441 from fastfloat/hex-float-parsing
Parse hexadecimal floating-point numbers with chars_format::hex
Merge pull request #438 from fastfloat/swar-short-ints
Merge pull request #442 from fastfloat/decimal-exponent-cutoff
Apply clang-format to the long exponent test
Read large decimal exponents in full
Merge branch 'main' into swar-short-ints
Parse integers of up to 7 digits with a single SWAR step

short_numbers: leave hexadecimal input to the hex parser
short_numbers: do not take the short path when the decimal point is a digit
short_numbers: reject inputs that cannot start a number at once
hex_float_test: avoid a false GCC 12 -Wrestrict error on string insert
hex_float_test: use an exact reference instead of strtod

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../fastfloat/{fastfloat_8.4.0.bb =3D> fastfloat_9.0.0.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/fastfloat/{fastfloat_8.4.0.bb =3D> fastfloat_=
9.0.0.bb} (90%)

diff --git a/meta/recipes-devtools/fastfloat/fastfloat_8.4.0.bb b/meta/reci=
pes-devtools/fastfloat/fastfloat_9.0.0.bb
similarity index 90%
rename from meta/recipes-devtools/fastfloat/fastfloat_8.4.0.bb
rename to meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb
index 11fc4889e03..669a3b454fe 100644
--- a/meta/recipes-devtools/fastfloat/fastfloat_8.4.0.bb
+++ b/meta/recipes-devtools/fastfloat/fastfloat_9.0.0.bb
@@ -9,6 +9,6 @@ LIC_FILES_CHKSUM =3D " \
=20
 SRC_URI =3D "git://github.com/fastfloat/fast_float.git;protocol=3Dhttps;br=
anch=3Dmain;tag=3Dv${PV}"
=20
-SRCREV =3D "517e6b8e008341fc4ebf80cc709d8b51610a888e"
+SRCREV =3D "7b546290044a3ad1f44ca7a36f42356048cc4f57"
=20
 inherit cmake
