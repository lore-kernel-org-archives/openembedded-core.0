Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.15])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10556.1797600616024142490
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:30:16 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=LRLtJoMy;
 spf=pass (domain: est.tech, ip: 52.101.70.15, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LMTqehVP+XvqX/pEIMp/Q6YHB6mkoAExGUsECiPX+zEAF72+C2oP3EZjDU2vl4Nb+h28rKKXY29slBvJq1RMi8No0IrQ2fMx93MaiyRawktU5q0uaTB6xDECGq8DSejGEHC6s3dcDZcR7A0gkvgfTyUmOQlC1jEKzDtAh1FW0UQJXjvLm0zkLP2d8DOue650a/YPU5UeiP9FUYVWf3wpvalVgXrg+Hob30iGaB1qFEfqCN37NXUyqk5gZoGBLOiSjU2SwllpfJ78JPgXjYTHMJoDtvpx93kdpzdxnwmD8KmxslqSdEVlckOEXf8JY0N9g45efzsPhcFN9WxJFe0G5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UwOVDBVpGrYA2MLD6VUJtqhL1TzMEcY4Sp1FPIpk1S0=;
 b=bW/ax5GDa7L2zVnoKoiOlCKyMWI3bIlLwDEutUdRGdivGHbu5a/9kVp1P4fhdi0EbWrjIKTiNzX4IjgCJ5Cb2hPdyxaAilkiQ3jF0mJQsvUzCQ8gR7T91QMytBtLDFCcAT2kV/v2EmJigKnDSeISw1Xn9DUWzthjKPB9UsqWmx3djzIEMx64Tub1aPARie5Vs4eNuD9g+kPPVRVvER49kcwx4aePi3GNxWg63gOltqW8UgYh2c2aWKRxzsiz0kv+2hmvF84+ZklEaq+JPB1fhO4+aqHclpMe6bge2C5YRemgYZ8My3NOTWhsvn9SYV4wYHoCn5fEXkI30ur60XAumA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UwOVDBVpGrYA2MLD6VUJtqhL1TzMEcY4Sp1FPIpk1S0=;
 b=LRLtJoMyIWyqGy0i99wm6wCs+Cb6LNvOfu8EMwoNGtFOVP2CXWZTrLi5Fkj+T4veNT2ThaPcvXr2iywrOH22Xhs6lBPRHmXrVT1m24wtf4MTqTf0NucvnTP+pwYsiZ3VXZfehmeipbsse/5EtRC+aZ78lP2Giz8D6IVhR+BQArvTUm7lh84e0bfAlTdZyh8Zrm+No3TdGzCu3axqsjUfZNC1xGzFrBwmlyasUjvlHswDq1IU+NMPyHgqnT5i/QWpKxBhrz75L0sC0ybVqK44PtpSt+Ue9yS+xuoBgniJHzqIJ5EqDDCDA7G0T1zKmSmMHzhZEl7fmxTxRdoCm+mudw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by FRZP189MB2828.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 13:30:12 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 13:30:12 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [wrynose][PATCH 2/2] apr-util: upgrade 1.6.5 -> 1.6.6
Date: Fri, 18 Dec 2026 14:30:06 +0100
Message-ID: <20261218133006.56253-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218133006.56253-1-jaipaul.cheernam@est.tech>
References: <20261218133006.56253-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0365.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18e::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|FRZP189MB2828:EE_
X-MS-PublicTrafficType: Email
client-request-id: 590f3fb7-26db-4560-a341-fd289ebf1195
request-id: 65c94277-706d-4e9b-3013-08df5d0b0afa
X-MS-Office365-Filtering-Correlation-Id: 65c94277-706d-4e9b-3013-08df5d0b0afa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261022115727099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: HXTyBiToG6s3Op3j+tmFozOcK68K7ZnzyVhkP3aplkw0y9xfAvJFJayfwGPgbdpEiFy6DafBdB8c/jnyi769ANhMOxgqXvRZE/RUw8n5cmjyVWUMEnby8YCR+FwnrgbenwkImP8oGq9BwZigmT57N5WvOrM8DBqrDwAehD+6BC97ItLexVsm3pbYNZkEGmuKaxGhGXDV7u6ddf/qb6IQYGlc6zQmXDZk6zBuo/rq1sXtVUuki2FjLklMNgXYZaEwqu+SLVk/vAjlTWZBSXMjJTT+MCu6VRGXjJ2xT4x13Mab1RhlbxKblRKQ6oD04NPXC6r7hW4zW40MAhU0BE+NXpzbgzpf1kq2sys4s0fjFLrlmUDXbAq1tslrDkwC4jXGVab5sWfIxXslTqQ7qUptm9NNYTy7uCexJ7oS2WdXaWgLlOiF1ZHT6sfIBFQFM34K/MgNSukYqzJq00mt9i6EuoVYcEuG6sgol0Bd2m5ts/nS8AH4XOFSsGIMgmlxzENz9By49C2sT1LSIzxmheQC3VpdANisXFaIBAIpeie6sMtSegs/ZsKOqIK6S8X4R9FbcXQGDptApWqamqFlOu35Xk8L7/0hA3VfX0qLSQ9NOsDH0rQbuh6sQj0n6eWr3FTC4AI3L/w85VXnATXBVnEdbwQ9MzrVqIN8HW7bTgsaHXY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pTbvMZQf10OZUzMswpAQ0ydTGyLhPHJ0tQ7dfsiHGWcfJiJi+w9ILHC3iWPW?=
 =?us-ascii?Q?MxfJ42MvjUAplqd8xaiRZNN6C8h7yF6uRf0F2iavyTP+S/WOailTTCznLIeX?=
 =?us-ascii?Q?dTodFrLyaLeuJS28tGCJpJs4hTGVw/GPcwFVvdFMIv5Cj66E7R+Xw9CrRlzj?=
 =?us-ascii?Q?yKT9ETT/0aKQAj6o6KXpHfi9GxJnR/dRDSOL8kYu8Ig3H38cwcvcWm2kztgH?=
 =?us-ascii?Q?KQ9j6TrDa8p55OcEAAU1afQs+y1banVgpn8atlGyk6Paa10fqtaIg1gEL4mN?=
 =?us-ascii?Q?pfAp9qrRAZTp6okdUBit0oV1kh8tV80xg2F0t5oJZ1k1QcJjwbkUpyp/0+fO?=
 =?us-ascii?Q?hoU8nKwMS5NqMl1dXNf8e8PlIY/0Eg5ev6OqeqetQUoa/krVJBR+X42rm0O3?=
 =?us-ascii?Q?rsEGUoQByV5qspFaBAjGRYvdoKsl2ds7/lOFDWtBYQLMH8bryxf9uWk36l3U?=
 =?us-ascii?Q?XqVdxYJfo53n3/ABR9d3ljbOzSmB2xZtSkCKh6sak90ZjbGdVKiqCxwqGcxQ?=
 =?us-ascii?Q?/VJIde1oS5r1PrVDExSUndnSyVH+Dm7eaq9FPmW+ea40NLLItrfs4G28tvMW?=
 =?us-ascii?Q?Mmf5DI6hWTwnz6KzCEf+e5m9S2I67cerI+1qT9g55Lbj5dnTO2blyLIxEhyA?=
 =?us-ascii?Q?antmPA7bsQRDSNmfiPAgLjJe3xOnC1zau35ZDyMVj/uUKBo/l0fiuxhLZYG5?=
 =?us-ascii?Q?3yTq7jdDO+Jlb+lvs5JqB3rml1FUB+AMCpdGoAxvPVCk365XujiwpQjsOAjD?=
 =?us-ascii?Q?SKh1JfXUn7isFzR4jfX59S7Ir8t37rY74VU0hJ0lnwt4yCt/ahUOR/2tVnIx?=
 =?us-ascii?Q?wrwE0WpA7XUaxMOnW/Z2kw9TimfwFxuOlrJgO+b78Rx/AAZEbst+eFo105pN?=
 =?us-ascii?Q?j297UD02lasXIRbGfCwxt5+I3E4x+hJuDzrHu0hIm88cC2d5DOrmqLfvmfV+?=
 =?us-ascii?Q?K3Jmqsvhd/fwzn4kqYdP4g6d0m+/9obm1+QfgTHftwkP1PazZfP8BL5Wntsy?=
 =?us-ascii?Q?wfBc8q4yvqDlksqMUCHQAerxJs6D34xUgJv9uv8h4iYqgwJHUNlTLPI1oVlZ?=
 =?us-ascii?Q?9sIJ+WYuShr+2yfHdcvHX2nwAGhX5kdF6XC1ePxKAHBkNW+T94K9a7C/qDII?=
 =?us-ascii?Q?y6mA9Vwh17PPGYJ5uSui4o/jjnr4M8yuzVN9nIXvhiJrhLmUMw7kfd1nKITf?=
 =?us-ascii?Q?9GPtHh4N9D62FsFshRcn7JUpummy3QXGKgFs2RUUwZ7FZIPQVAMZzDAHF0rC?=
 =?us-ascii?Q?O2hEF9XQ7W5ldepvfujbxM+HHuj0S9UuLJcDQFOrhl0Ycy/VcwVbZc/CIhi/?=
 =?us-ascii?Q?WB9mibrKE0xClFu91Y/2Dt1uCjhPGGONnYGCpVTfS5nKBGkzYSCClKcWcecZ?=
 =?us-ascii?Q?tn5EC3ptdiQ8nBM8j+Wwfpp78sFBneex62Pp6SZls86qqjExan3X/xO12dW+?=
 =?us-ascii?Q?6AETZxuMixw4DDkw3RLtUKXZbmy9y/yJcRxY2VPB12+QU8tu3K4Z2Fk1vPtg?=
 =?us-ascii?Q?q31vQtZ9+/5JzGJjG333oESemp6S5qAiA1c1mPn9uQysnUMgFMswpK13jaFQ?=
 =?us-ascii?Q?D8OM20qYsEM1DgLkNENmp4Fo/wT8XLn7OIrKOG41IZt3024DbHmHoOkRnuAN?=
 =?us-ascii?Q?aFjs5EqMxQej4PdvwRPh5P8NwS9d4vmtWODRrWnwCg5MIrhvMO9WWuIqSV4c?=
 =?us-ascii?Q?stBm+WLJGO2YjLbu7IsKcygToLqR0/nj8lb7fpnhzYPUGSpcWmnWs3y0E9ST?=
 =?us-ascii?Q?rkpHm7DTmA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 65c94277-706d-4e9b-3013-08df5d0b0afa
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:30:12.1375
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SalQ1sf3gl3AtJ/WqTSvaydOiugH4wywEHJWYbS6Qf8ySxOaFnl7ao2Xex49ekPEG/SI1yyDOXnwFFeZCKIwo7+rxEPgKVOEL9NB68u03ig=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRZP189MB2828
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 13:30:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253305
Content-Type: text/plain; charset="utf-8"

Release information: [1]

Changes with APR-util 1.6.6

  *) Fix crypto/apr_passwd.c compilation errors on older systems. PR 70283.

  *) Fix crashes in apr_crypto_get_block_key_types() with default cmake bui=
lds on
     Windows. PR 70260.

core-image-ptest-apr-util: 19 passed, 0 skipped, 0 failed, before and after=
.

[1] https://github.com/apache/apr-util/blob/1.6.x/CHANGES

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../apr/{apr-util_1.6.5.bb =3D> apr-util_1.6.6.bb}                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/apr/{apr-util_1.6.5.bb =3D> apr-util_1.6.6.bb}=
 (97%)

diff --git a/meta/recipes-support/apr/apr-util_1.6.5.bb b/meta/recipes-supp=
ort/apr/apr-util_1.6.6.bb
similarity index 97%
rename from meta/recipes-support/apr/apr-util_1.6.5.bb
rename to meta/recipes-support/apr/apr-util_1.6.6.bb
index b3692b4db4..ecd8e0cd9d 100644
--- a/meta/recipes-support/apr/apr-util_1.6.5.bb
+++ b/meta/recipes-support/apr/apr-util_1.6.6.bb
@@ -14,7 +14,7 @@ SRC_URI =3D "${APACHE_MIRROR}/apr/${BPN}-${PV}.tar.gz \
            file://run-ptest \
            "
=20
-SRC_URI[sha256sum] =3D "f43a1c8c79eef497a022ec6c99dddbdf57e42001da6ccbfae2=
59631ed5aa2805"
+SRC_URI[sha256sum] =3D "acd5f38440eda830e40c4fe35c2a6b8119493cfdba9c9d73d9=
85c317beb4e4f8"
=20
 EXTRA_OECONF =3D "--with-apr=3D${STAGING_BINDIR_CROSS}/apr-1-config \
 		--without-odbc \
