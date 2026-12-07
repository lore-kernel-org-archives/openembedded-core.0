Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10949.1796625158127287581
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:32:38 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=jfS5/Ifd;
 spf=pass (domain: est.tech, ip: 52.101.69.29, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oEFOssJm6gP5Kz2FDfdHZEsbhhVnxMbgcMpw00PsoYdDxoH4hf3ynEbvEBayEssU61h/VxyGprtD/OYVmQCqc7BfaMDksyUVWoKCfu1PRFuHzuw1T0RV1wAZTSSf/hM48p7Jpy6xgcF6FoQ4CQuvJxt45r6UczlsZ3SSHbZblSwS4PPt+Xf9T0LLroaMJi2isRoXmN6WPvUIm7mwbjirF4Ma1kCrzAWH5z7giwgP1Oiecwv3HEbi6KPWWkgIW4DCOEuXQSexc8al8JJGSwcH3+g0E0EAXholBaCLyaFzkb0ysGjy/5exHmne9LtLPXL/00jvhoM49iRf5+vwE2tXHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J3ViJW4VYnL4OzoyEqt8UJtC2eIkCFakyPU2WH7IeIA=;
 b=od02JdZJ6sXXdcV57yv6kJu8TVfO61gBcoM4n8A2we3ugH5q1/w9tpcY60B7DOiwBn7Ztnv4UeGAEQnSFuSWWQH9u6LfHGPJjreVReugC2uir5ueiYrtsTWDDPidOnT3DiZPmw9XjKfbDNqv1sfjMW5PomFYi73sxWmVzMB1HTxnXxAzoI7zQogGd97o0HFPX9NCeW/yBr3lxNOD1564dQ55zB2VmFgLT5kvHCF8HSKblgJgAiBnCcZ/LyYEhSzfsXU5qdczudVy8cjysOG/UnrT6MAI5ivev6d8Tk2BloNudDzBEO8bQWyURJQE6ihqll/M8uKfcY9vx5pzMJF3fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J3ViJW4VYnL4OzoyEqt8UJtC2eIkCFakyPU2WH7IeIA=;
 b=jfS5/Ifd/w3zlKo4xxg5nZ/yrCMJt/QLVoHSUOtvghsuQkaL5KNfArCRJ0LpJu2cKAh79scwryXoUqNc/FsHokpu0qJd8wPsMs/wTDflLXOADrIIZYWKJA7MlDE6gOskNKmXtNfpM34kmjtbCJyXcZUURDVTIVnnbU9iyzp3Hx5G69HqQgM0tapOoo6TIL2X/Hdufgtoz6RF8R4vD7RJwVZwdjqKAkQvsEFX8+kB59zZVRcVoM71cFq9tcYeAkHZ7kfOaoODFDjsRZQ21SFnFNy2+grjsFAAvupOzPCDUL3QVt634NYmfVUAzyex6NZDMKzBFkuX0YPWzNachLWbEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB1937.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 06:32:32 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:32:32 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 8/9] libffi: upgrade 3.8.2 -> 3.8.3
Date: Mon,  7 Dec 2026 07:32:13 +0100
Message-ID: <20261207063214.5535-9-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
References: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0034.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:151::21) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB1937:EE_
X-MS-PublicTrafficType: Email
client-request-id: d3b06e1c-fee2-49e4-a05a-ce75f1f23285
request-id: 55b47821-c449-466d-4f05-08df542bdfa5
X-MS-Office365-Filtering-Correlation-Id: 55b47821-c449-466d-4f05-08df542bdfa5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|22082099003|18002099003|261009223027099003|261028144727099003|56012099006|261021123027099003|261102123227099003|261022105027099003|10067099003|261026121527099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: +q4DQ8AccuJ/X9mkNJ/PWvnWCTfFRO1jLb2iOt/UOuQ5gP7Mo0aO+l7+ND0HTkRwJSZt9nrENNXh41kjVFtrTHw8YenxLBYyi1AXm48MlDJyyxenwxdFZG4c/RgVYE3T/FpkNmif0j6O1nvAqwxSHV6xpuWvgC/nltGfu5fjoAlrx5KWiEGV2g3XiRiiMjus5dd3qrzmRy2JKpZ9DqMarTRvHEFQDQmpCWKU416VmkYnopx8ipQILPboGpN+gfBXED5kBMOcYW6acOfFn5+5M9fclYv5R0q9LOJEjSgO5IrbwEhbXiOPRV4m6WLWfuPt8NwDkaW1fUYF+hoELCnl8ptSH4VIBAaLUt5exj9bZBzl6OvtjhZjya0sXSmbO1/RtwoJNkHC+6+OJhCTK/FvK3MNAreqNoOHYnUQnUQ6XI6dM39ZuqDuvIrC/v48BaawbevaBtCoj55dfV/hzhO4sPoLwzq7H/n7hdK2mXTpRZWG8Owl6fkJpdU95tXFOCpELnLaqeFlzJw4i3eCLVbpVb77JDI3yPEJI9qDtZSid6RJMT+fQs+5yn0TzxhvgQbI3khviDjpEoaBXle9gtOfDkj5CAil8OSz0/yszPwQ3eZZFOHa7Q1gh2mH9J9D2kiIEZS1qZhx39PzhCBx9TUvKCZYf9C77LRmQnutUoDoPcA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(22082099003)(18002099003)(261009223027099003)(261028144727099003)(56012099006)(261021123027099003)(261102123227099003)(261022105027099003)(10067099003)(261026121527099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4kszSEwXh53y7AOwY5VCvjbFoVXMiVaua2X5+UyvYKn1QmNMN417zVgn6XYC?=
 =?us-ascii?Q?4ZJryA/wmxXyJVHXAhbpKR2hW1UT+6+gg1qaqxqz6/x4z7ywrVhZ7YxMo9PX?=
 =?us-ascii?Q?xBfSZ5BcAV+RC1sW6SaG5VEhsDM/WL/M97BmDOGsbavDwqMfY0sm/DC6SHth?=
 =?us-ascii?Q?4pUozVJXD0qvVy63D5kPUnmlc7A7GMO1N0H4SzaJ/TnF0WmXpayNQQRFIUJp?=
 =?us-ascii?Q?BsE7ydDqsgb/90HCpFXRYE1vCPFvfhlW1fnyldW4ROiN0X9KEWKEr/rRPTTQ?=
 =?us-ascii?Q?nu3BNTWk8prnYBI+j5jFlvXczhaK7hhzOF59hIJ9GVnqwCk+1LFlDj8MDuos?=
 =?us-ascii?Q?3m4f6fzLxMqe+jtg4FYGdGQAJ5tdrb82NUsU9Z+DJKlp/RjFGMcfxeeLl/7V?=
 =?us-ascii?Q?CoJwnXTs2jBiQDInNTzX+kDfi6xE2YGXxpRaxaYXg2xPUWds2DGEu9vlgtIr?=
 =?us-ascii?Q?C2OmdKy7zoxh/cz1+0hEbeyudNCjUGD/SDIYYrhNLLykC0gcRdOfWjx2AohT?=
 =?us-ascii?Q?DZXHLF26eIlEaXySx+IGUmqH3S9a2VBf2sM3hS3z/Zx0JUE3wwW1ToRfjeUr?=
 =?us-ascii?Q?+3PLOrJbzewt1wWU2swpP/v3Vp4gP1WOOoVyUQJ9eg/HXd3oFPacFpJ0+rT3?=
 =?us-ascii?Q?s2stFMvC0fh+Q/nar8BpAG+Qk6qz2gZEv0jw2RyhXdIdnFx6+RMi4bHRtffD?=
 =?us-ascii?Q?BhxbpP9CqIkU9mvoy/kSrWrifX03zHTyaUjJ+jCGvzsZk1UkSdMW+AvonpV/?=
 =?us-ascii?Q?ZFR/fS14/sdZpKZokTM7BLU6thbs+4+5SnBCObI1RX/KookoK/0YpDnP6iUI?=
 =?us-ascii?Q?qrrDK7wbzruR7C0mBZNy+9fptRfe3UibpVx/RasFj5SiegdoSHTEQHjwyXrX?=
 =?us-ascii?Q?UiFUTszfKoWVm5WlHzGGw1zyV6NTls5FQNJrB4oNejdbI9nRi6KkM7W3jWQZ?=
 =?us-ascii?Q?JNER98N7hUEXBm15sSiavOmsOCPB34O4aWVu3r2q0D4CsO0EJv/aowUOmxoz?=
 =?us-ascii?Q?C3OYNjGH5lg34Cf5QGo/K/wSmdXEIXgp3YyhOMRs4UAerpe0xzkz0S/sT8xJ?=
 =?us-ascii?Q?cSw+yWi5mUM48FaFfNK5bzEB0HjDGZcTR86Xw1u9cTIqVWOMN204jjBXis3t?=
 =?us-ascii?Q?Ay25sw7nS5zLQ4I1bz+T0ji0U3sM3NL5GH9lu0RTmvPkuZ/9XpUIWgMf8QQC?=
 =?us-ascii?Q?NrajmQbD9UxcvskUfnLCWFcuACUYyDmh06O5+J12mf3nC4f7SqHIO/oV3Ktx?=
 =?us-ascii?Q?/OpxTGZduf3tSv3q0MKocc2SIV0rxXvkRKDP4l9o9wprVDUU2319uUJfQaP5?=
 =?us-ascii?Q?RhgTTrHSp8m1LOlm2QBAl/2yCUIjF6BTCkh92lZq8Qh0H05yXcQe3a5m4Kwy?=
 =?us-ascii?Q?C6G2faVlI14EgSj9DnI30wx98GH7Eh1+j0EQtdb3l/WloyF/OUL4jCscybPB?=
 =?us-ascii?Q?Pfs/EWdAviSbWTE0/cPupOrLaEIRgG6TYMJAX9szb1EZ+cBadW8wnm2IxfYW?=
 =?us-ascii?Q?OO2VUYI2L7G1oAi7K7rTloiS+FYvCY/EXUABUm1xuBcOwooPpYCl3p12YUMK?=
 =?us-ascii?Q?o38d3CyVG27ynQsRU9oCQfKuZu3ddPvoMRQ4U7fkipYBZockbgqbl4gaCU++?=
 =?us-ascii?Q?SjGTw/O6ZxHU2G/2Dqn9dTLiC+xOWILNHzujTcZoVkuKL9xrXVR8w/xAY0lD?=
 =?us-ascii?Q?8u9Ny4/VCiYdYPWG3icxRnUPdDJ8iAqX3zy6PtK3jx5SRzCSiyMAaBkBl2gM?=
 =?us-ascii?Q?+ysKhGyhpQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 55b47821-c449-466d-4f05-08df542bdfa5
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:32:32.5076
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PKNfT+OTvFYauhYxtNxpZw6B4CL7PSYZg5t5+pp4FumLyAGXWvuZfMqqew7rV4+UuqFNsYuG/u0LuKujYjMpJh1UHCdM9fH65h0VKfdCnhA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB1937
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 06:32:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252173
Content-Type: text/plain; charset="utf-8"

ReleaseInfo: https://github.com/libffi/libffi/releases/tag/v3.8.3

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../recipes-support/libffi/{libffi_3.8.2.bb =3D> libffi_3.8.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libffi/{libffi_3.8.2.bb =3D> libffi_3.8.3.bb} =
(93%)

diff --git a/meta/recipes-support/libffi/libffi_3.8.2.bb b/meta/recipes-sup=
port/libffi/libffi_3.8.3.bb
similarity index 93%
rename from meta/recipes-support/libffi/libffi_3.8.2.bb
rename to meta/recipes-support/libffi/libffi_3.8.3.bb
index 38856266cc..b39f8e3c1b 100644
--- a/meta/recipes-support/libffi/libffi_3.8.2.bb
+++ b/meta/recipes-support/libffi/libffi_3.8.3.bb
@@ -11,7 +11,7 @@ LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D5e9a8df556846bb3d1edec0d968a231=
1"
=20
 SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/${BPN}-${PV}.tar.gz"
-SRC_URI[sha256sum] =3D "a699fda2b090c4b46cb79cf60c4dacfce480eb05742c0de66a=
cf3af174a47f92"
+SRC_URI[sha256sum] =3D "ec4eced49619165c5a18a66b00a0a501250e74eb1b0e7b6547=
c8beabf95a98e2"
=20
 EXTRA_OECONF =3D "--disable-builddir"
 EXTRA_OECONF:class-native +=3D "--with-gcc-arch=3Dgeneric"
