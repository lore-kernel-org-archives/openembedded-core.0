Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9252.1796821003484450129
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 04:56:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=IJ8GpRT6;
 spf=pass (domain: est.tech, ip: 52.101.65.31, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Niuv5JIT9tqybX2YV5ITTQ1Hu2/UBVGnAAgwjQZYofiYIcteAXaOmefVV9MzVEpHulUifsumQ3lhwqO89F6Yn9TYXXRXoBUXplyl77ruLvaKQe0878rA6uQXxkb3txgXhz4oPaNsZNoEt4t/oy/H41pVPoYToP4OZ8BVhNEWpdbQQYt15OepcZLiyPnCSsyaDQz4mpAJZVbYZFuPRQalnYigYjT02mcUl3wSkNEbmgBhK1JLwCATVJf9jvCIChL/jVJG2BhuCxY9I2TPuS27utgEDDz9Rf9XNWODBz2dYfvTcABk4DrTreQHr+Iz4mz0yI8k9isIMducRIPhD0dvAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fukRIoFbPaPTbqwjVl6xmkGDtOqGfke8xzzL7lcg/wg=;
 b=A7ER0NaGmOFsa2QwvDMc67XdpQm+9tTf2vTu27474MMh2XlFzE08+deASNyPBylZmBzFCYhYH1YUHoAr8AssU/sWfygbILk3JEKvYhQVIw8Oi7Tldjyxg6YAQKrd34dvR+zzoDzFOsAbpS8WRp0bUSxOX+HaqVFsvlX/s77F10JYAQCMTuxpwjS2eB18HACNmUZBbVBpFkxrdkYxF1xNhvN2jiWWkoMWoRe6b1jUH/Tx9drBzgcQReb3nmYNyhvaejje9ecPIAZRoGQG21G3UAPdyxtcej1uE0MrAhTstemjEowWkqsob9TgdeQknNp68i4rxwcV3KuHVA5Ql90iUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fukRIoFbPaPTbqwjVl6xmkGDtOqGfke8xzzL7lcg/wg=;
 b=IJ8GpRT67w25afpoorpUpfa2Jfbee9z8mwLZX5W95Tt4DCkFKN58XB/PqV9JuTIOaC9vz4q9CxjCjMUwxePm0+39UgsTEGcGEocGUatOi2lB3pB8TiO56rgwCq+k89/VeYh/Le7NOcgVT77LIf9IAkzaduL16MDl3Ns2/Wr5W03mOG64aWFcjy+OnMYdwV00Opg2s7v7TBA2QQzJTDlrPDPah+Vok56FZXkBFa/vLoUgCcAROF0bHGQPrU62xylXvPlCFrYCsFkmz2md/Nmx+eFueAVYdD3R21u+X63xCVrjjeQK22vZ0fDzk5aHmZrjeKArCtQ0YGy+GP/jc79EPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DBBP189MB1243.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 12:56:39 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 12:56:39 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/2] grub: anchor default UPSTREAM_CHECK_REGEX
Date: Wed,  9 Dec 2026 13:56:36 +0100
Message-ID: <20261209125636.39528-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209125636.39528-1-jaipaul.cheernam@est.tech>
References: <20261209125636.39528-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU7P250CA0030.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:54f::34) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DBBP189MB1243:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1efd6888-f9e7-44bb-8b12-393e93a3e897
request-id: 839b2a00-dd19-406e-5c2e-08df55f3ddc1
X-MS-Office365-Filtering-Correlation-Id: 839b2a00-dd19-406e-5c2e-08df55f3ddc1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|261028144727099003|261026121527099003|261026140227099003|261102123227099003|11063799006|56012099006|261009223027099003|10067099003|18002099003|22082099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 0O1yN3NKh8znxABLtJojKPXMjSSuGE407sdYEU2trjyzAmOI+oIfNQS64N+LnzCSobAA8tFm29pLkd7svunte99e7lYVnq9vYOR2E1hyEckReNouhcgN6OyQFHSvnMm2hU9wPTkAJc0Z0ldzvDROXSS6h+5sy75nSh5SYP/Lw7/iXSmyxB9MKTyMhRyluBvMZNu1dOQd4tDKLoxSnV/dNx6M0OSZkuEZ7LJLr8Zttd2j922ueOixqhsct5HjlxZQE/CXT3RuC4j78XD7rfVuwIMpzZSTZRUJeWEvWZk4jy4l6zIWXBkfzPrZTRM+IcyU6rSqVoPdABN55VAOFaWWoIQ3lM7MLiDYFI8gIUjcijYDiTG9zx6LOZWBYkN+eDGaZQebGMV99KPdyVjGeeM/qsdqvwUy5NzxVCuG5Wx++wZQWiaBdbamh0jB4Bo9az854sqJo3BvtFbiGQ3a/rhww7CbKnIFfffLvUY+mtPOhNlvf2Y3ME4nHnnalXloON63sfkYtgJXyA7y58mOcYZVp5mf2ive+1D5IEjfTkk1Inp7Cpx4fRSLQoGDr8gT1XnmPr8kGN7s1yEv7PLZCbeMTAOFDZdDY/qbYERDhvccmcc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006)(261009223027099003)(10067099003)(18002099003)(22082099003)(261022105027099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rH01j8Tp0DrpF2BqHVoyHw5VUjx8+JUdze1Ik21ewFBmTDtanUw8TcwoYZHC?=
 =?us-ascii?Q?3H4nDTQHibFS653VkhD8qSh3SBcfSocSXbs3VInus58/ncKRq73w8+Muo6KU?=
 =?us-ascii?Q?ptQejR7sSab/q802oGfUheFgoNrdVRk0DW/AXXwHRbWQyeFHmrCiurl4H5c6?=
 =?us-ascii?Q?cJxh41mezKZX4h1ZLjj4hTUam/jJT3r6smnSMSKmlmMtSgTZ57+NRKiHZgld?=
 =?us-ascii?Q?4YTgACXAEXi0EDgg1pMoj7nJuZi4Z+Q2xNas0o6hVsnMKUPnod6b82/ZW0OT?=
 =?us-ascii?Q?Y4G9G+A8JiRM7TMQShCgIXbA5tTEYaXX5rM/BkAZPR94aOivKrH6AI+8LbqB?=
 =?us-ascii?Q?3zSV2YrqfvB7N+D+Z7JOPCCNbxWnuhG66T4Z07WerAUUg+IXuDP6oDJawm+k?=
 =?us-ascii?Q?8yE3fl6rvqE61CG9hjitnDYCEbIKSuqtdpt3Nd5j0BmFXeuWEjgLCi8FcfgO?=
 =?us-ascii?Q?TmJHEVFy35+f6J2gWHPq+N75ld83EgDZRXlyK3R2LOX8Yz2VUFZZ8awMtMcc?=
 =?us-ascii?Q?kG4ntVQawEctgq2T7JJNAgEGvKq6Rz7JtOL4JHLrAPlvbcv9Xjhw0JSC6RIr?=
 =?us-ascii?Q?QdnN+e5QtFxdvX7G6oWv7Vcoe1P9vvMX/wIVcqyGn7ukHgqrJOnyAUE6Frc9?=
 =?us-ascii?Q?zIrzjCzvjfRw0smnnGmUMpoghRzOp7HsqFKknCQ0UfY7UJ2CyWNpna1wVpUL?=
 =?us-ascii?Q?O0wgf7X18w6Xfvfl2v09qG0kHjLG0/Ouc2/tsZXev73IahPOgAS4zvsd6TxL?=
 =?us-ascii?Q?JDzOn9tjnPXN6lH0pIhisxGpcUqHE06KxcwCrW02rBKRCcPw9QNlT5Wd09Ga?=
 =?us-ascii?Q?JoC9IdbzM7MhvhoL4mOXGiaAPhsxnLHGEl4DW5wDi5b8e9f1Qjhu8wZUv9/T?=
 =?us-ascii?Q?iChyYBVt6oHifpf2uGYn8WJNrGjWgG0mPZxDQ9SZ2/VMJlZaK4Iji9/I7s9h?=
 =?us-ascii?Q?mEPqTwKwm9YegN2zD49LQgn9vSByb6CcijEtRUJPXEOSn0e03h0VcACSpd7v?=
 =?us-ascii?Q?OcfgIKQlePlWmSb6fiZRsPTf9KHCvA+ErfeNqMc1zUAL11vA8O0V+ZiVrcHd?=
 =?us-ascii?Q?aAyaYu4aDhkfy6R/jrANiu4q25ihi6K7O4uuU+VLFvCMgg69TsUnJdAm5SD1?=
 =?us-ascii?Q?BCjDF3EAXTJnjHeTxPMo+/gjmNoXdl3ZPmOjba+YGbXjFDANGMBwSFJR+0Hi?=
 =?us-ascii?Q?cm7xBfMz+ChQ8dWEd4j5UH99QjHbWgQOeU2YHsdeJBIB5NuFNmsB2HEhq2qL?=
 =?us-ascii?Q?+mEvyfT3J9wnr8EziVWv4q8d9wPnrMZNwcZ7WhKAmqFKrWnqZs8xXxGqt/Xj?=
 =?us-ascii?Q?o9wFr3F0eIjOs4QtY4oGyXzTj1vTSM6Z/ZpStTK7sqSONn5eJEUTHSzNw5D/?=
 =?us-ascii?Q?o3TaNECYAhXfSEEC549FqYq2vUDeAOYeOrkQ7pTaGwpcESkCfqWWJ6lmz5uj?=
 =?us-ascii?Q?DNnVYZJc++zcuCVbpajSszGY5EeMHXCeyP0sdvB8cyqcjGiRdJ80ZKQg/AtX?=
 =?us-ascii?Q?NZEdmhpqxM2sXtmWS2l7t4mjm3sNlIolPnjK8KcJ9sVz7z5ukjZQ2r4molAe?=
 =?us-ascii?Q?U1+adjB+UUEZmgtdAr+7zPCGWxkGIZ11i15vJcZexJ5ri+cVvC2P5c006gpI?=
 =?us-ascii?Q?LswtPd0vtBAyLyRFOm+z1YURSQUD6BXI2uiXl3O4tue7jVXVgRzKVts6mzWB?=
 =?us-ascii?Q?bbBLGrU4lctp81/Bx2dt/Leygxds0I5nCjBCMZn9jkYpJQ36rVVatlMX96Pj?=
 =?us-ascii?Q?HmmXpdTHlw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 839b2a00-dd19-406e-5c2e-08df55f3ddc1
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:56:39.7426
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7yS98D3aM3zAST82F51O6fE/STMSVfpMx/PKwJ2+d6RF1UgGZmilM7LP29eUsY/6qQw7w7k6j1GqIyE0OyxQrwPeuhzqFG5hWcZHM0HU9Jc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP189MB1243
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 12:56:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252381
Content-Type: text/plain; charset="utf-8"

Upstream released only 2.18-rc1 and current regex matches that

without change:
devtool check-upgrade-status -a grub
....
grub                      2.16            2.18           Unassigned <unassi=
gned@yoctoproject.org>

with change:

devtool check-upgrade-status -a grub
....
grub                      2.16            MATCH           Unassigned <unass=
igned@yoctoproject.org>

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-bsp/grub/grub2.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-bsp/grub/grub2.inc b/meta/recipes-bsp/grub/grub2.=
inc
index ad5708d582a..962596689c1 100644
--- a/meta/recipes-bsp/grub/grub2.inc
+++ b/meta/recipes-bsp/grub/grub2.inc
@@ -23,7 +23,7 @@ SRC_URI =3D "https://gitlab.freedesktop.org/api/v4/projec=
ts/26558/packages/generic
 SRC_URI[sha256sum] =3D "f0db0104927df0b9a48bc41b735c702936190d17eb2d73d301=
8fa77474a0cabe"
=20
 UPSTREAM_CHECK_URI =3D "https://gitlab.freedesktop.org/gnu-grub/grub/-/tag=
s"
-UPSTREAM_CHECK_REGEX =3D "grub-(?P<pver>\d+(\.\d+)+)"
+UPSTREAM_CHECK_REGEX =3D "grub-(?P<pver>\d+(\.\d+)+)$"
=20
 CVE_STATUS[CVE-2019-14865] =3D "not-applicable-platform: applies only to R=
HEL"
 CVE_STATUS[CVE-2023-4001]  =3D "not-applicable-platform: Applies only to R=
HEL/Fedora"
