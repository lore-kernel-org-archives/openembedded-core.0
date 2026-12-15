Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.101273.1797345677747773257
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 06:41:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nokia.com header.s=selector1 header.b=nywIV9Qq;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: nokia.com, ip: 52.101.84.47, mailfrom: jakub.szczudlo@nokia.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fATRhk0e0SF1VsyED4v3tNot/ekwvklv5I/QPER1MVEkv3t1oNP4WiQ6zpunK1Fll496EQbuqUvx+I+oFXkaEFJJ9O1C2k7HUJn2uSsEKCratAdZCgbwIO0tTt3lvcnJA+RerO5vI6cr2ZMDLJ0RAtD6kTypilafch/L07msxBZXyva7p+cYxSC9SPh4bhLop0C/fssF+w88mjzQgStVe9VbL9WT878YEASZC5y8LEPKHZcaqk/6qKthtKCukV6dSlEE04o+WD1m2M7dA3l6/4J06o46AHX9U9IEP1CCRqmyGLbHohJESdWoiWUB6mbnpWlWQLzwu04E3b0w1UBdPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TF5Y2GfU+zN1onr3alphepxC6lhkhxfutGHJol25kGs=;
 b=pT3F4zjovc2+S/dCTFF6f/xWDbwMNPTiswfbtPcfG6F8jN2b8JlqtmyL0P3dRskjVRAlj1Md/OKFOqf7qbYeW/d7bIU30btEz2Rr1xRmFYnYq4C050T7/8ysiP+Sik++w+m9eXuDBicr0pcg05E/4u9nZNe4aM3cWWCseTG+2Vwq7YZcsl5AQIDZvAxJGJxw1IMZQaXlCbS/HDlOOaqZC/7LiWuy2/Aci0eI6nqC3oNnL1cOgoj4ED8yRkzVMCGix5Izi4bDHkYkyvnU8e81JvKX3YwedKll3P+blQOYDboi9JKK6IGs8bw1XtOydZynQOJg8DWLVYRdofaaeRr/jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TF5Y2GfU+zN1onr3alphepxC6lhkhxfutGHJol25kGs=;
 b=nywIV9Qq2dNlhYntmBd3wlU0/MXfU+f6uiSB7qr7sMpCs0JOYOj5rrYRyCSRsER29golufy2ldxtzkqrx9lFL9cNCFaTUEicJ3yGYf3A+Y8FSZ9Arv8ehmb5PjtARVMc+THr1YZPjx6mwow38r4GxBmNn4iiDl0+BiTOYTR6HEDWmfjuzMF8j9Ie8TqISQg2+VN7JA+cbp2G4tig4xyMytyJuLHhHyWg+W+YJ6PyNIUiR+c7oSmOFPLcorKtczC8s2BWOI8GWkdQgrfrBGThnrCLNWQENpWTf8wHRg4eTaiPEyLCb1fatYCoXp3R40IbUVFl9AJhGVWTT4qA5sWiZg==
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 (2603:10a6:150:357::20) by AM7PR07MB6230.eurprd07.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 14:41:14 +0000
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680]) by GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 14:41:14 +0000
From: "Jakub Szczudlo (Nokia)" <jakub.szczudlo@nokia.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "yoann.congal@smile.fr" <yoann.congal@smile.fr>, "Jakub Szczudlo (Nokia)"
	<jakub.szczudlo@nokia.com>
Subject: [blacksail][PATCH 1/2] sqlite3: set status for CVE-2026-50812
Thread-Topic: [blacksail][PATCH 1/2] sqlite3: set status for CVE-2026-50812
Thread-Index: AQHdjKJV9tYUTMlcb0+OqxkzvR77VQ==
Date: Tue, 15 Dec 2026 14:41:13 +0000
Message-ID: <20261215144105.4632-1-jakub.szczudlo@nokia.com>
Accept-Language: en-US, en-150
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
x-ms-traffictypediagnostic: GV2PR07MB11919:EE_|AM7PR07MB6230:EE_
x-ms-publictraffictype: Email
client-request-id: 3d7f939a-adaf-4007-be6d-066bea6fc909
request-id: 3b3395f0-f124-4ec1-e213-08df5ab97808
x-ms-office365-filtering-correlation-id: 3b3395f0-f124-4ec1-e213-08df5ab97808
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|38070700021|10067099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|11063799006|56012099006|261009223027099003;
x-microsoft-antispam-message-info: 01rylEXgz9VFfIZyFFiJcp9+CfjRv8gukbMLDtddiImTcX4PSau/tFnMNCzhRfk8f2roL+fEzB709j0hvOYRRk6mWO4q2xTULNPM3Aewz9Re62VSI5BA3p4ojndGJM+/SOao3qSwgMJsp1gaVeorgPS8bfJfb3pdNeow5r7nHUyaCzuKljQVNbYfisGF0e1GCqJnvXG3pYBMKB6/thfNLOsDMvU90bu8r7vzyzyKqJOeACqJEif9QY9MzmgJjuwYsxjSrO4EGWJ610b79UsiqwApJuS9dppYiZX5ki/2LxmxS1aRHwiMrrnG/OpDGxlgZ4Twp5QgdCWCl3KXRH992CAHdBIOSQWGCyBjWPDuKJsbNyGBDWBugXhB6Kgm+cdc846l/qvFxp2NeCuGJPOmgt6qwjFQDsVBf439Ik2eNDdgdHn2aqk1sboB7aEjYf0vpFXRtfG2sLIY246p0NuZ89vMLAH0trR1vU2/O14ngKXG/sULI+3270nkO/yHJnOLVMyaX/o8nv3jc4hdwKioElJzlbQt1ndTd9RJ1D0lqtcc0PLhX00pARxIASwy5McaS8NoBnZjoL9pgCnf2RZaeb2Wf8d4VqGj5Q6rNBB0mgx6ccxWwP7s7cbLIMgJlexFaX5R2obkgD2cZkbebQi9ag0sydC925n/AQ4nvgSqz2P/l2xPAl0JoeOe4TuL5TOX82JtgNRUc71kxnwH5meY5bIUUvX2lmSmdg5wdx27t9M=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?0BfFCXPAlmeJX0xopF2FGavgG7j0L+RN6L+9rYKU4mSE18lfdtdsSxi1FJ?=
 =?iso-8859-1?Q?TK3RIyedL/7CnLVdyNXyZvY30L0wMytWnB5sKB7zxDkzBJTYX0gb2Oudwd?=
 =?iso-8859-1?Q?FF5jbPhwnss2dn3Z3aa4+reA5Laj+8AT0Gp9WzCr+04wVZFGzSTxuR571a?=
 =?iso-8859-1?Q?4C9eq/TI0nHpVzpGn6EoSvIblWAd47cOKSigOgFYuJkOD5W99uLglq9sA2?=
 =?iso-8859-1?Q?uP0turjWezutqShkxvHwXGlaNqEmfDGdMnMmyHM5AnbfyA45fu6HwAt0hv?=
 =?iso-8859-1?Q?3aG1oHXzs4oEfOx1bzThg138Hbvcsnyyl8fgP7kIcJSewm9Xmcoq0cD/q1?=
 =?iso-8859-1?Q?bX0lCIRaqCKiwwfABt7j0inGrZ4yVK9BTRKIITf557w/JyvqrldvkXoGM9?=
 =?iso-8859-1?Q?jNY9lJQjCrIwP3r9IcPgnjfUl6knw5sWwc9EkEWqrpLreXm7MLuJ1B6Vrk?=
 =?iso-8859-1?Q?ZaiVmNVT0VX14q5Ha6N3XCI1iYRlhYw9gPpmb/n/uSahvn0/oNf4yBdRw6?=
 =?iso-8859-1?Q?RnFy7l7R0VS1BFtZjaWIF1I/ZomsX7VVZMK4kRTIic+IPW2jgVUyNABbuI?=
 =?iso-8859-1?Q?ZUtHYfn6wpOcR5oXtn8+tyuR9+TDnEzGkGMDh6IfguVS6zmkCD+9xsGVMR?=
 =?iso-8859-1?Q?kiPs1M07NR+9UgtZTez686UwQtDCwfEaI7BNVAGBLsLTuf+zW6C6awzZSx?=
 =?iso-8859-1?Q?SvvbtlzIyra7gseGHO1oadYEyIpLYMrmSiBFbmdQsV/wmsMtjxaIyHGSq5?=
 =?iso-8859-1?Q?p1JE86xiDGRhvFEBKxLw2AiqUcB77mfWLtPhH3j6HK6ldTpLaTQIawlTj/?=
 =?iso-8859-1?Q?U8LbSpjywPIcsXFvXFgIaRw9CsqTJ+W19WSOTeeAPvGlwAGaXiJwHt7iCp?=
 =?iso-8859-1?Q?wFq6FC2rXwf6MGhmH6+4zNDN40femWyi8WbmsdnmdSTea9myEQwzz+8uCb?=
 =?iso-8859-1?Q?z7ckHY97Hg5SMFF5SQeofQ/eGIRm/FG1DXUWYmzUQ/dYmRKOkR6n3i9vrs?=
 =?iso-8859-1?Q?24S1kPs7h9DgHGRXr8JU/vYV2X6eZF2gzyQH1bijnKJYiCpNUYUJGaaa3p?=
 =?iso-8859-1?Q?w+IDlLfVI3rsFjvMqhsfg9h+NeM9Why57EKNM0ZeE/0zdCaBoEZh3qA1rO?=
 =?iso-8859-1?Q?Fhxlin0XTqmQSe4SlhQ0LJOcXYc9kdfisgUnXGDTFV1EX3cVsfwooar8q4?=
 =?iso-8859-1?Q?NQwv4lI1GMNVFpfZ7KmoAX/GjXFZlmyFCzjibiMK278haf/r04sqlpO30N?=
 =?iso-8859-1?Q?ya5vWq8VJ4vBVD+a9DVmWWNWTF81n/yocYVv/4mTHCU3rIvuKnM9MRssho?=
 =?iso-8859-1?Q?QAUgzESka6icdazlcItKOvseuiRLjHoGu9eOr6IHxfyJ8mNrWtGlO8f3UB?=
 =?iso-8859-1?Q?enrkkQQ9DLq6fbodZ23PgMHmvCCdm2XtQTFHEcTTL/oZdiqLu8ZbKWJs8I?=
 =?iso-8859-1?Q?m45ahAFVpxXU6/j+H0lE5WdB58FWrG3VMJ5X9UsLam0Ne07mF8WICSgtuK?=
 =?iso-8859-1?Q?z3K7owSR2Ii/4h6UZqNUXKj+zesP9NR/JVAZHlbTd5IFlUb4YUoLM/pGKE?=
 =?iso-8859-1?Q?Wi8SVC54jVCpfogMgAGUpFXmZ1uM90CamTqJUWbkDPhKHtqDHhx8HlufF2?=
 =?iso-8859-1?Q?4WLbx0MGtvChYC+FrE10cNsH2cbtoVd7ZnMQ3skD7BxiDixYQwdUqbm2Ug?=
 =?iso-8859-1?Q?F79sKYy8K0xvSgPOfdHRHEx0y8sRg2ExuLt7tRQrdoH6IwjzzEVy4D2jDa?=
 =?iso-8859-1?Q?R+ZF7odwbtOIi0qg2vomg9ncT1dYQ78iLpbDNEf6reid+lFNYvu3wzv7i7?=
 =?iso-8859-1?Q?srXhHTLRyQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR07MB11919.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b3395f0-f124-4ec1-e213-08df5ab97808
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 14:41:13.8594
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3zIytatUmbKOxhZaw6ODsEt5bZF7TH0KgmQqBO/a9I+D9fSXf1SKMhI8thIf2Cvi0F0fmPK2943/oY0h/1kjsKAeJZtdW5nb++sXx5c6lVM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR07MB6230
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 14:41:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252901

Set status for CVE-2026-50812 as it is already fixed in 3.52.2

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-50812

Upstream fix:
  https://github.com/sqlite/sqlite/commit/b869ed6b067d623cb1383549f2a18aa35=
508385d

Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
---
 meta/recipes-support/sqlite/sqlite3_3.53.4.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-support/sqlite/sqlite3_3.53.4.bb b/meta/recipes-s=
upport/sqlite/sqlite3_3.53.4.bb
index f616c70073..ea5d690c74 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.53.4.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.53.4.bb
@@ -109,3 +109,5 @@ do_install() {
 }
=20
 BBCLASSEXTEND =3D "native nativesdk"
+
+CVE_STATUS[CVE-2026-50812] =3D "fixed-version: fixed in version 3.53.2"
--=20
2.45.0

