Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.101276.1797345682949723357
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 06:41:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nokia.com header.s=selector1 header.b=hBSQvbBL;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: nokia.com, ip: 52.101.65.46, mailfrom: jakub.szczudlo@nokia.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ibBHvqfYuJlWNW/BB7CZmyyCbveA07JVW/F23QpTw1A/zsFLuwpB23jxw6eVWzy3l8XDbk6ips8w+h8yXqa9pwv8/rAs07fYoxIctRDSQzujEb8Qk4q6eJz8IyVwSSgSO3Ftt5GTmnjWM5Ez2qQSPs2crj0GJdjcXtZsbWezl07YbW0t9rdB9yzWeV6h8X5y5iTUyoL12/6VXR1YBxE+aDmH6ol4GD2InENsaer740czVPid//RLfaAaupNNRziXUrJS+7zPwZ30/cJVVKoiMlmNeu1TITDCCOe05Pm/KVnEbWqL0VMtg7bTIJxPyGHQYLfpnAHJltSYyesdO2Cg5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D6PRdiFwA04c1lL8otAxoMIe736B8qMviT0dBGYmaK4=;
 b=sNY0mj9PV9Ff8YWVDUypzAjOb/HsYy19LxoJZYBZ/bwLZurSD5L42Qf+NsEmEnXGls4vjQy72odSs7Rv5FvRLrfVdu1x02880tbRDi0mavU/oagjAH0p4l+Pdy7mB+7pAH9FhKFa8rjiZNIr6FM0/5E9YIt1RHLNiqj2QUr8puAmF/VpOB63H7RFVNfJRr5BE9JjmzvqvgU2xvDww8jABjuT3w34wTnsl3SFkJfnUhH8QWe2RBeUBKTnmihov4+97f5A+yW7BqqqhfnV3L1jIKNK5xfTKrgQ8FLlase5gKtjjfHC8AMJL8AtO53kwr9V0qax2JkoNKRxMN9tQ8SB3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D6PRdiFwA04c1lL8otAxoMIe736B8qMviT0dBGYmaK4=;
 b=hBSQvbBL3teXZzA+kp3Tg9ITg17OOqKsE0PC0JCEwmmPGPKcOc3C9LYdDQULLNdcOp4gqTo9SvppuypYtxpmAtvaVOhntx6vwvLKuKXAmfpqpF5h8uHRGgWzlOfy1V3tFf8dDZiVwDd1pFFZiy/YZ18uSmxVWWPozu4qFxVSOgyM4lzrkFSmk+rNEurDJs5Nku0TSkbFBFTxGy4VOMKWVsz+fFLwBDshEAxbt+wMuoGAZUcn8XStu57v5WltItP8fjq6GU6UDOKcxhEEmzG2DXylNP4m/6fSPEKvj/qawUiZL7f/oMbNWXiJhEu/QFbgYWi/S1OdWpvmmCYkDt45Tw==
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 (2603:10a6:150:357::20) by AMBPR07MB11786.eurprd07.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 14:41:19 +0000
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680]) by GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 14:41:19 +0000
From: "Jakub Szczudlo (Nokia)" <jakub.szczudlo@nokia.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "yoann.congal@smile.fr" <yoann.congal@smile.fr>, "Jakub Szczudlo (Nokia)"
	<jakub.szczudlo@nokia.com>
Subject: [blacksail][PATCH 2/2] sqlite3: fix CVE-2026-50813
Thread-Topic: [blacksail][PATCH 2/2] sqlite3: fix CVE-2026-50813
Thread-Index: AQHdjKJYUCpNNu5A0kOOJFiyOvbz7w==
Date: Tue, 15 Dec 2026 14:41:19 +0000
Message-ID: <20261215144105.4632-2-jakub.szczudlo@nokia.com>
References: <20261215144105.4632-1-jakub.szczudlo@nokia.com>
In-Reply-To: <20261215144105.4632-1-jakub.szczudlo@nokia.com>
Accept-Language: en-US, en-150
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
x-ms-traffictypediagnostic: GV2PR07MB11919:EE_|AMBPR07MB11786:EE_
x-ms-publictraffictype: Email
client-request-id: e2b35682-4923-487c-80ff-250268538ca0
request-id: c57c6b9f-5554-460b-dcd8-08df5ab97b76
x-ms-office365-filtering-correlation-id: c57c6b9f-5554-460b-dcd8-08df5ab97b76
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|38070700021|261102123227099003|10067099003|260925021911599003|56012099006|260925022911599003|260925021311599003|261028144727099003|261009223027099003|261022075727099003|261021135927099003|261021130227099003|261021133027099003|261021123027099003|261022115727099003|261026121527099003|261021121427099003|261026140227099003|261026135527099003|261022113327099003|261026130827099003|11063799006|13003099007|261022105027099003;
x-microsoft-antispam-message-info: CD9Y4KjTTJRnLq31Filmv1VYT7PopOuUlI+TUwJNBQ3upmT8R6xy6k9m6SuGUaJFxp/3rx5SfekJUfxi3qkVZPVWJVtL7crwdrIuzSpCRylN8mBNJzOAWpmGAQepVEdS41GXnO8lxg87aBaQuXwKDtqTWMZ5Ii2myxs8TecHVzQdIN2v93kWRjZHH1Dwgyj/6svS/h3bqg/gz8ja7bQXUrhTrzFr/NtwK9BFriQ3mViSA+NAR840DyGn/DK2A2Tepgfx5dYMk7cB1vhmKWvngNy8fHGDc3znn885+8ifRoyJpvjXWm8f2vbCimLBthNP6J89+A25T6gdjIYAYa0YNiovLX+I6b6sSWgTjGT1ZnJ9L5w7oYG8EQkMpOW/adUQfxeuexAsRO1L2xu8fKR9E3sv2/eyOxlVa8iTJGlZQ90QaWNOqxqUAD84ouocx/rQnsUWIs0J2pEeRK1YYDRmzgmAK2OWARmC/ZtCUTKC+KAt4HvF/pSA0gmB2U1LzeFRDZWpGYJCjpIfBoWkVLlCXzzqmAcyKAXky7FOZITZgYhUNpy9qs28Lwv3e+xyLWWBZ6zVZJRs8iQHyxtLlzfe/RZ29+FoYnq3mGdsPjIq0LfUBOyKokGTMiKKWaIoiWEB9pvPNlJ+7U8Gb7H63AoF2mVW2uqEgBzqimJzAWO2XVIEFXs3O8NUHESW1DJFo9ojrx8A842vh4sZFHDidbNTeNGebEMqlOXEsYHpogURL3w=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(261102123227099003)(10067099003)(260925021911599003)(56012099006)(260925022911599003)(260925021311599003)(261028144727099003)(261009223027099003)(261022075727099003)(261021135927099003)(261021130227099003)(261021133027099003)(261021123027099003)(261022115727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261026135527099003)(261022113327099003)(261026130827099003)(11063799006)(13003099007)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?dyDwHQVc0ceKUpZZSL4Pfe/sSRQqaMd9K3eZRjLtcQQpWvCm026CcRyY/m?=
 =?iso-8859-1?Q?S4iv5ixE8Y0evqsywaLoCrsvZ+8MXkyqcxayhY0dCHt0cbF/RRSMHF7Bpy?=
 =?iso-8859-1?Q?ciZ20GtBMGK04t1QzWb/hSHPwMGqZubVfdcDUOIL3br6IXQTQg9HB2moqz?=
 =?iso-8859-1?Q?2cJXWmVROI45pXMBmGOeFI0WCkFNZqtykF5cm1Lk8qjVSzT37fH4aZNTbP?=
 =?iso-8859-1?Q?LJz4XYIx/Xyf9kWRsETaYxSW+tUz8WOJhMXjVOp+XuIYntUYVoFb5W5W04?=
 =?iso-8859-1?Q?DOoe2cOvxe+Np76WGjuQDxl3dj+WlHypiiCia2FKd2SDqlVQhiZnl5AP9F?=
 =?iso-8859-1?Q?9NXfR8AKH+vC6eDPIiHvXVZ485VQZupeOS+E2allrVldRD1kh2fSGGKCS3?=
 =?iso-8859-1?Q?3uwp8z0+gIDY+upAiyNeW3SBIMju+jPS6Q5YgN4ObK4yuBoknAA/m5W448?=
 =?iso-8859-1?Q?xoQGARTSLxWYmYxFStRMTpmWhilUwCASo6Ddm9Bhh6mCTxQ3ytIsFnTw6p?=
 =?iso-8859-1?Q?fV1GEEVaZ6MZJwkPDDnea23DngFFFARHFYbW7LHNoPEVx9Z+MSWCml4hdw?=
 =?iso-8859-1?Q?l+xeQLiq4gQgeVOYyoAV5fwBfRWVhDBZq+dD14y4xuTDqsI2AISZbo3Fxj?=
 =?iso-8859-1?Q?qY0EFrv0Wryix5Y4hsYSZKfZHzpbFC3NTwk0LO96PBMTe6g8gBzBkvgTc3?=
 =?iso-8859-1?Q?PVN8d7P3lXUREGP1ljso3Epu3UcHp3/lWYhoGihxu3sLrOtMr4k8KKaxre?=
 =?iso-8859-1?Q?Yfv/NlfOGLC71Szuy8avK1zvSATnn1W2Sg8xDvVX8hEil0DDDspFscnoEy?=
 =?iso-8859-1?Q?w7R51BrFAVSmND9daAZvzbI6o4PDq1YX6A5Tp96b/IXZmOmb6YVurzS19m?=
 =?iso-8859-1?Q?+Lk0vlx2R+NOX6YncoYWlM9Oc8vePeL4vrcWVs7rL8jiEViYSvOgb2bPLR?=
 =?iso-8859-1?Q?guT6oC/vujR3Fk1HM1XyU81Oypz1mLyRfXufIR5h34Ud9VKKKrBsoxwCeU?=
 =?iso-8859-1?Q?5R0CW8dwIQnwGsZbCdZV+TyORgq8U5TtIbIhnAQwGMET1525x3YFSfKkKN?=
 =?iso-8859-1?Q?l7Zg/Y4GR7KUluYx7qdzol0ZYLsZOf/T9XIJykzjFOMn+Y+rhasPSFaFaL?=
 =?iso-8859-1?Q?hqAFb4+zND8XU+PPulSXL2Euh5g/f+5MpVN32/IziDM0c2tZCuzO/I9Msq?=
 =?iso-8859-1?Q?F5Ik/ptD4YBCo877AmLWtPB7HJXVWg376KjAJoaYMyUaUqYPjyL+fARJcl?=
 =?iso-8859-1?Q?Td5Wf9abmgf9IhqGZWNtsrOv4LxmCIwO/IiF+lJz5zRg+nZPUwHtjukX9T?=
 =?iso-8859-1?Q?Z3nMC+g1qG5iQ4j7BzRiav9UQTLYlZaU93HBpN8QIWQDACbf1TjGngfzs4?=
 =?iso-8859-1?Q?Pbzs0uav+ucHqoAL195Td4SOBJJN8A62sTg9uzMWHEN8oncczqPAX6rmd/?=
 =?iso-8859-1?Q?PoGPOfqoXH9dgvd/szGqYOJLD6FT0jFWjg8ph86Ai9C/6g7w67dC6UvMEJ?=
 =?iso-8859-1?Q?KNVVzaUG33LGdArT4GhbDQo0jaTDz9bXVEAf/QlgCJjrl33Y+x63ulUm89?=
 =?iso-8859-1?Q?B2JOVhbiGQLU/IsCuTI0Nf5YrXhQzS1+YFSlRSewtWrERzLnYad1Wdv9Ba?=
 =?iso-8859-1?Q?+G8w897rlV6xMXNOW7wno2h7x+05E1Qj0uS931GPj4wKHYgsNiYCcbVnmK?=
 =?iso-8859-1?Q?8gXn4vDPHtneY/5DdaixEu3RJyFsjUzmYISdNeNXbQ8f6CfitM8V8kD90O?=
 =?iso-8859-1?Q?YQe0LIMFDEzuk6HRbwMtXXCgmeV2G2KYtnBNjA1RoYq3mNxMlMAk2L/r5E?=
 =?iso-8859-1?Q?CbXXpEZq9A=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR07MB11919.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c57c6b9f-5554-460b-dcd8-08df5ab97b76
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 14:41:19.6274
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cxQhnQlaPZ/GjN94IQyTK3ydbPy/ZaWIuUcbGRIhcqHHtxpULd316EKyjHS4BDUu2cBMw3xF/0UbU85oltzYz0phLSfnb1Aef/2CIORL+80=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR07MB11786
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 14:41:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252902

Backport patch to fix CVE-2026-50813.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-50813

Upstream fix:
  https://github.com/sqlite/sqlite/commit/c597ed79d1bd03f57198d10d1f431adda=
293cf2e

Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
---
 .../sqlite/sqlite3/CVE-2026-50813.patch       | 48 +++++++++++++++++++
 meta/recipes-support/sqlite/sqlite3_3.53.4.bb |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patc=
h

diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch b/met=
a/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch
new file mode 100644
index 0000000000..ec99bc7dd6
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch
@@ -0,0 +1,48 @@
+From c597ed79d1bd03f57198d10d1f431adda293cf2e Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Thu, 21 May 2026 14:58:36 +0000
+Subject: [PATCH] Fix a buffer overread in the session module that could oc=
cur when
+ processing a corrupt changeset.
+
+FossilOrigin-Name: 869a51ae84dfaaf824c872e4b3024f35eea7fa67bb584759a2d42eb=
f8404ef6e
+
+CVE: CVE-2026-50813
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/c597ed7=
9d1bd03f57198d10d1f431adda293cf2e]
+
+Backport Changes:
+- Regenerated the hunks against the sqlite3.c of the 3.53.4 autoconf
+  tarball; unlike 3.45.3/3.51.3, 3.53.4 already contains
+  sessionVarintGetSafe() (added in 3.52.0), so both hunks of the
+  upstream commit apply.
+- Omitted ext/session/sessionC.test, manifest and manifest.uuid because
+  the autoconf tarball does not carry them
+
+Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
+---
+ sqlite3.c | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/sqlite3.c b/sqlite3.c
+index 0644a39..79b517e 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -234100,7 +234100,9 @@ static int sessionVarintLen(int iVal){
+ ** bytes read.
+ */
+ static int sessionVarintGet(const u8 *aBuf, int *piVal){
+-  return getVarint32(aBuf, *piVal);
++  int ret =3D getVarint32(aBuf, *piVal);
++  *piVal =3D (*piVal & 0x7FFFFFFF);
++  return ret;
+ }
+=20
+ /*
+@@ -234115,7 +234117,7 @@ static int sessionVarintGetSafe(const u8 *aBuf, =
int nBuf, int *piVal){
+     memcpy(aCopy, aBuf, nBuf);
+     aRead =3D aCopy;
+   }
+-  return getVarint32(aRead, *piVal);
++  return sessionVarintGet(aRead, piVal);
+ }
+=20
+ /* Load an unaligned and unsigned 32-bit integer */
diff --git a/meta/recipes-support/sqlite/sqlite3_3.53.4.bb b/meta/recipes-s=
upport/sqlite/sqlite3_3.53.4.bb
index ea5d690c74..5df951aaaf 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.53.4.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.53.4.bb
@@ -34,6 +34,7 @@ SRC_URI +=3D "file://0001-Add-option-to-disable-zlib.patc=
h \
 	file://CVE-2026-119376.patch \
 	file://CVE-2026-119371.patch \
 	file://CVE-2026-119591.patch \
+	file://CVE-2026-50813.patch \
 "
 SRC_URI[sha256sum] =3D "0e9483900e92cd5de8fd48d16bf9200145a61f7fd5be542a5a=
c81d8a9516eb9c"
=20
--=20
2.45.0

