Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.12])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10240.1796729183330914749
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:23 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=X432x0L+;
 spf=pass (domain: est.tech, ip: 52.101.72.12, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ezu7oVbAGQSqI4835ypAxUlvKbWKFTTs5jg01W1i41zFtQE82rut86EF33A0ISuNN+E/83zNYJA0+GXjxoPJ1HOlLGZ18KLqPTWPHUKJ1UsSHpPmqCml26tZNBZ+wRlKPtfLDUP8GXEIRxUFBpvjM7Gku6SMX0WjYZYzSb2l5lOd0gdIYfLdyPAboxu9Azdoumxhvj0TAUf5pbgOd/5gJUHzwuiLnqFIY8EJyKcz9q2vF1AJw9jTscsPRH/9BXqjQ7TTyYaWKVP1PWvRiUtD9DY90GhSDC6kteyvuUtLUFDll/sISKdqMnRKMyiCdraHn3K6tkDRnlcn35F90c7nrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mxR4DDta1PQEzlC9NnJomCWy+enJk9od5MReiDWwX2o=;
 b=lPZjugwRMe0DpbQUHThj8QeLFV3InLZ4vB7ZlTj234ukrJo3JMHou7uu8GJZxjMOUaEKlpsAtDPAZP3EjDuJsvVEeqAysjFLMiV/exsRkQMPXN7ClvZyEzBFjMqGrrVDx6UWahSoWb1b6DwxK3docU9jNZvwgzE5WNHtExrXLCRSjxeEAiL7YgMbtAl6g4HVu1ImUm5Yo+zxrqEIhvodrjo3Wp8JX3uOuHM8cwzFXb6Awaxu1yjWwNPpJ/pfcGAarJ9kA3TD6V8vv2D+/dC8zPGQiTDmxAHuxzrV5MKxosVSctdT09vSBjoL5F9E7Dtessz1Rjhsge8c3YLf/lCUXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mxR4DDta1PQEzlC9NnJomCWy+enJk9od5MReiDWwX2o=;
 b=X432x0L+JYQsB3vDlD2m1K16mP/NUTeY46CT4LzEwiw7b6lMShieuXoIKXyweSC8MynjSrifIMJ4hRbTcYKZKq+yMsvAJPUAh2KXpAoi1HHGBSxZgsvKB7L8QVQ5/DaPTHKj8E7LfFXtJ1hq0uq1b9oSUPe01y6MW391Vt2xA12g3SjIk9u0thPguIBXaqATLxtrya01rR6ITTM72Nqay+GYExM2Hiw5eU3XjOvF16DaCUuy+9QfL+84pYA1Cus2pQyuZBKhxRAb+SRs2DscL5Y1elyi360r5zqm2MhLZos7pjBQGelEa7fKBC3bICjxQW70dwTULo+T/GiW9wlavQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV1P189MB2747.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:16 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:16 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 06/30] python3-hypothesis: upgrade 6.170.12 -> 6.170.33
Date: Tue,  8 Dec 2026 12:25:36 +0100
Message-ID: <20261208112600.18869-7-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU7PR01CA0045.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::18) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV1P189MB2747:EE_
X-MS-PublicTrafficType: Email
client-request-id: dfad94f5-ee7d-4411-8fbc-7de74d880974
request-id: 1a1b7a76-5a94-4ee0-596d-08df551e1270
X-MS-Office365-Filtering-Correlation-Id: 1a1b7a76-5a94-4ee0-596d-08df551e1270
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ZHsNJosFf+XGwQa/okghf7OWtOrcL4SPK6FtOuFIoyKjBxXIlU3nRxnKgvizTcCDJlnjoXjFAMznrC9FpELuajr2YFnjcSN9huY0nV6ZEmyorsoGM4Qg3s0URNwGPDTmuSXrt2SOodviSDH4JIGlUvQqoiSob4Yw/0FDlCiisJqO28feZChBsULzgtgcFY+LAtcDh7TqJ+n2Kyh2C5ItVZapcgcJZtjz9IJMOqKBfUh1Rn68aidtto9y9fjI75M3d/p0yKbzzYIlTlzCMtB6tyIZlxImKontyXI9tGQ8YislRrSJ2tpguOAp0psousXR75Y+2+uHaOcnOX+kj+f+ZrgVsAV299aqVVuJnea9t5CqdoQrzfFcOLxh0MonvaIxH/QM3+gvOHXMKRJCCFrSQ0A9sCm+ys0NnwXmaXZ3nL60m2Tv5xr8KVuuRz5k2NTbP0K5rKn+xlW5lTn5c18lBt7qrlVDXuuuFw9tYb34npwoUnw6tE1QWLcjZkHKmluWX/IK31LhfcAJB7a0YpF+4ubJDw30S350jiU7TmCJ84q2puMYLd8il6GhntNtJh/F7RGwFx242xAixjpZkNGL1AMIwqbWGO4nQRtGqksbVATI1NE1Qks9pU/ErJ0euvnTdnInO0Pw9ZVx6a+jvKCMXKL6i3Dr+UqC4NVg4Mv1UDE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5ovuXmktxkTEMz5nX4DEKdqV18uABuqwy3oa5xA2Oml7KqTlttvMNwQnIamD?=
 =?us-ascii?Q?9X3x2ty8W8+Lpm2uzuMiooM2e1zjBPeotVKxWMXTvBPDGdm7kh+tVSpo5unk?=
 =?us-ascii?Q?K6HKe74hTb2q/Q6memUn0oi6NP6sbK9adCXxwxunCspS/RE4j2+AyzVgoiLL?=
 =?us-ascii?Q?NJaOaTMa2d+4kC1hVH+CMig6LrGXu4cFoV9f0DchsH8mg+u2PRUOb+LJH/kj?=
 =?us-ascii?Q?NReHfQ8hEEtDmhxpGHa4k2+SxMIIOooZztvb2O9UOCG2gOAK3fwK0f/LBRw/?=
 =?us-ascii?Q?IBK6eyDtjHJ6IWXnZCHWX1zd3teaU4VRn0dL3mb9NNaunYmBdqYIElNQkaSi?=
 =?us-ascii?Q?i2vGkpiJ/u6WP2DEOn9P/LFrgBErYrxoVsHsBiA1rpEIfpmSKWz5Yv2J39I9?=
 =?us-ascii?Q?W+d5arfdSrz1fXq6UCNAHZ29NHzUOFRKhgc7b7rpWibhUv9yAWxGOmt9xvZu?=
 =?us-ascii?Q?185aJP1LVbmyhJHB/Z/xulQYTfYFQIm31daM9kAPk4ERn1gjykHj3xTRAPyd?=
 =?us-ascii?Q?XsZFozdaIEltvN7MaK5ulJj08yeaMdWAiZXnt18eS4PoX+9ynkgrx/E23JMW?=
 =?us-ascii?Q?+HaXcuuRgpN5RB7j0p+Ws/wliqr2/fJZiF2OLftay8R29DeFeXLZJL8nvhKJ?=
 =?us-ascii?Q?0N3EVGuEQg3q8ikYAlSk5LA+tlEq0qw+gbPquEUVMYfEXxGD/r2ZNHrLW3Fw?=
 =?us-ascii?Q?HG7N9f5CAlbQbLV2nf+SSeW0u6lE1BaTOTUBE2qn87hQxN/xmmyJcOHzya3B?=
 =?us-ascii?Q?Cvjt+GePM4FwhbBcgw+oSjjSbuT3LYBUgvwMTXfClXik8GKNlhuVOyohl0Xq?=
 =?us-ascii?Q?JDXpc9tDku627Njgs7Q5r1Mvk+OxCdjyd1QhyI/56D6878fsMwxTX8c6Ku1g?=
 =?us-ascii?Q?y/M+tzqw2cQeeC19ccSC90QT7H3ojFmQIfqlBJK+VELTGjD/kdS4+7YxkSBV?=
 =?us-ascii?Q?kOuUNn8fSfAIJnuzLx0egFBZ95TGdjjOPwZDIq4Z+PzU7QWUc1QpzRakVV4I?=
 =?us-ascii?Q?KLs+Y9ipzfbWgO7AzpG2imLiRLgUZFdt2BA/8qJVfjGzQIXS3o9eyCS9RsYP?=
 =?us-ascii?Q?o/pPM05q1WbZM4xKROn0BHEk6ANBke4sjewcxnlgD4tiTY+ipx6JdNe7YKny?=
 =?us-ascii?Q?TyWelGv4l3NHOmsM+tjEXhU0WhcfWWU6YapNc2Hs5Mlyl6EfJn12ZJY99nxZ?=
 =?us-ascii?Q?y7N8fhyKs3rgkkZ+eJf0Qu13lWsshMzgpghM5kBdVQdGAQxb19EKM7Oha3QD?=
 =?us-ascii?Q?+TAsrPMPntl90N275+VVRkGAFCV3FvbjVLcmFna9qLCC1zpD/kSDKlUpH+ad?=
 =?us-ascii?Q?DUnYeZdw0HV2OpZXfz/adnpPspVBGx3t5PfDtt76G4WHYXBDaecoy9zUC2O1?=
 =?us-ascii?Q?aP+SROkAOFZbo+7UEso0bCS3Iq5buaBPtD2ZBKeodemkAFVgmIt3EMZzMw3J?=
 =?us-ascii?Q?J6n00RvDEfv9jE3bFPUhONSw8hEQ3Jqsj3n2YKYdsCF1KGkJyE+VqvCn5wTp?=
 =?us-ascii?Q?I7Hb42Jj0nz6rLRML05lbYnbXV/QOwB/6kRfqlGFiJuN+WJqaczTw0XT8asT?=
 =?us-ascii?Q?fnyLZTCIBsyWQ6R83cFyit1rNcRqv0V/PXx+9Ys1FzuGpRvyFjqmt8xcyFa4?=
 =?us-ascii?Q?CLRbYSpsOIjVGq/8KNd3Nb0Vs1H6Tze2c/SNxfWPG5dDbcemqbdJ/ypnK0Hu?=
 =?us-ascii?Q?Mph6xDgkPQfU0u/TSlY0LJEjNFpJQ541MAuTIUJWI5rBcbNZCvgr5epEZHyy?=
 =?us-ascii?Q?zbbsfNXhyQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a1b7a76-5a94-4ee0-596d-08df551e1270
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:15.9615
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9Yr/mjUOUXnxXUoQlunv/IDivGdYGnhlo8YmzsTD8q1A5e2j4uyo3D7Q48sLZnr6wWy1n0XbNYseNnUbfi0rX3KAyalE2oaEE2HGaXsFgis=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2747
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252266
Content-Type: text/plain; charset="utf-8"

ChangeLog: https://github.com/HypothesisWorks/hypothesis/blob/v6.170.33/hyp=
othesis/docs/changelog.rst#617033---2026-12-07

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...n3-hypothesis_6.170.12.bb =3D> python3-hypothesis_6.170.33.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-hypothesis_6.170.12.bb =3D> p=
ython3-hypothesis_6.170.33.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-hypothesis_6.170.12.bb b/=
meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-hypothesis_6.170.12.bb
rename to meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb
index 564b1d18452..3c2a6ea508c 100644
--- a/meta/recipes-devtools/python/python3-hypothesis_6.170.12.bb
+++ b/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb
@@ -16,7 +16,7 @@ SRC_URI +=3D " \
     file://test_rle.py \
     "
=20
-SRC_URI[sha256sum] =3D "92b353d21a010b50b638c730ce67cb631ca78a369b146bcc28=
b3488f83136e35"
+SRC_URI[sha256sum] =3D "43c6d93ee12c52099c6399a23dae37be418994fd1dac4549dc=
53929924ec42da"
=20
 RDEPENDS:${PN} +=3D " \
     python3-attrs \
