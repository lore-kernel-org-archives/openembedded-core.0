Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.0])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77587.1797261768254057345
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nokia.com header.s=selector1 header.b=BUs3aTZ1;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: nokia.com, ip: 52.101.70.0, mailfrom: jakub.szczudlo@nokia.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SO5dSKj/pgcIFVOR9rFEsXDKdygJWmNpsvBVsbC4Y3E2TRwT+TBpgAxAUpwm3X7f7USSKjJbmvN9z25RVPimPX/IkTseNaeiMh+DZ0J3gCDUoiCjMcf09DSUFarxaQGXu5jG2OBCFxwuT9sQMdlnkBFeBTVT8mxkMpvCvEJvKZ4PX2Nk9v3BHsioxMPUHehHL1YrHiukz+61gLExOqK1/uoMFWgQRx9DuyhDm/AKxB0L/8tAH65XQ7aDUWgah8oohGMoqXnYbI2YDyedSeJXipUqFb/AtbALqvFJ/kUPrA0DDd8Z4CFXKErzoViSoSCDF1F51PJ8g5Fjm/H9qF1IIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sOvp5Xdq2EKON+xIV+M2pdvYHKyLJ4MI16RiuArhres=;
 b=oXactLJrDp2S1gdYKcDWlk6jBOVnQ7iqwufFSbriPqQPbSC5PZfP2g2ccFl+On7UwGjBrq0VvL+sAkDV2RKIXQVUO/Q42rAf5rN3dutKfx9O3DkziKFUPP/zWhZcGMt+/KO9ngSi1+oWMBU5mJWtYjN/+TmGC3J/Ojv/CEDYQXNp8cGbm1lJjOTPnsWJHO617ZUGjxvYHC1g1eEpNCDjgKeh3IgiiEtx4SgXZdqi3ZkEkj6d53HTUDNemUTo7myX7TWvKajidvE9JfX6ps8nA1Wa63whW2lFWNnpppHw1bLfYCDu/BmsaLYNk3lyhEtcgguG80RmlQm+5TKIinakUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sOvp5Xdq2EKON+xIV+M2pdvYHKyLJ4MI16RiuArhres=;
 b=BUs3aTZ1J3YeYigbspiMoQhKKOyS1GGu0vNMNlJeDeZV11mVmd1SX4arCGAfokvzjQA9W6PUBoYtWMDjloSrNwn0RZrvlAAfp/6grkCiIkdZqoGe57NBNIofOTgFQ1K1ZCJfBq0/KWwGYGXO1DteM95DyQo2Tm9ei8jQ1r5LI7OSk2iL1q8ALiEDyert+WoZWzB2JCinMc4CqBlcGjW9nmItPtjIRRcx9Zgsgt1rV+YKnn4wJuVmuleulUffMT+/0CQbV5CYN2XwA7ALTcjeL2wjAKGwLeEN8XrND2ySX/lQar1qb9ZgyAkOArIIilUmJXvBNx8lvs9LIr9wJBGRJQ==
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 (2603:10a6:150:357::20) by GV2PR07MB11223.eurprd07.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 15:22:12 +0000
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680]) by GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 15:22:11 +0000
From: "Jakub Szczudlo (Nokia)" <jakub.szczudlo@nokia.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "yoann.congal@smile.fr" <yoann.congal@smile.fr>, "Jakub Szczudlo (Nokia)"
	<jakub.szczudlo@nokia.com>
Subject: [scarthgap][PATCH 1/2] sqlite3: fix CVE-2026-50812
Thread-Topic: [scarthgap][PATCH 1/2] sqlite3: fix CVE-2026-50812
Thread-Index: AQHdi97kd7UrqmMiXk6xAKClKbDZPA==
Date: Mon, 14 Dec 2026 15:22:11 +0000
Message-ID: <20261214152208.26233-1-jakub.szczudlo@nokia.com>
Accept-Language: en-US, en-150
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
x-ms-traffictypediagnostic: GV2PR07MB11919:EE_|GV2PR07MB11223:EE_
x-ms-publictraffictype: Email
client-request-id: a3306249-cb07-4cf1-a678-f468514bcb5d
request-id: b644cdae-1cae-47c3-bb3c-08df59f606b4
x-ms-office365-filtering-correlation-id: b644cdae-1cae-47c3-bb3c-08df59f606b4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|12006099003|13003099007|38070700021|18002099003|260925021911599003|260925022911599003|260925021311599003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: Hi7JzIfWXHNWQNJpWX1Ltx7uNILDF2V/7LCN7XL6AzAkmNQjVUxLsHLlAKU4jz7WiAux0jb/9BsZD8JDHYq3u3LK2PW3ps4svgHjd1D+HIfY1jvYg6PLgbstlghYwOkYjoM72HFk0ZydOaQto6gkO4s92Ih/7pVRcwBvyX28Josm3YmfPQQzd2XUE/ynW0erUQt1zbAd0CPusvSZp2NsEfx1nfnUMb6GE50wmYk1i0beHqz7K72sy52oSWDf48HzJoPhL21c4kiopj8nrd5F+hDIKEiPwwHN62wB7G1ne8aNm3sOLf6/LuYnqBLRj4x3acWVhhqrc3WSi2P9y7JYcHnPj19OSQdUnkWmf5f0XKSKUZoce1woAEcHwQz7hGElojjvBw+4prJ0uDztbbCZ+jlD2brprk1wbbrXB20WA6NKj8c2MeH7MSz6myNafxIGCHTcyNvw2yYA6hror1ANI/pAS0TOfWEjMz0y1C7uKOcy1G9aAA1t5gaCMxA9E4TaEmuSbx3MTZespzzsnruIbq0t+J8Y2nr5yNgrUDwroy/dfMzODGgzFMBzEQgI0p5zqbIiAZ67N7hVKEwV1+uzBATTuvGzAtdrP+Yuc8OU/JdBPGftXpgep+Z5OTkzu0/V1BOUj+RfEQJcFNoyTVHxainvTWn3s7N0Zdl3ijZJ/05ffVVsUojVdcyLFB1h6RkH
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(12006099003)(13003099007)(38070700021)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?ONsI2yXbAWKmnKTwU5CnGn5GKEPDs0VpvLUMfxI37lEL40H3HFAjhCzDHi?=
 =?iso-8859-1?Q?2mpdL3e0O8+JwGZ5c1B4zqppORYJ10+BMuyVuB5ukJRN899OqQrJm79KY9?=
 =?iso-8859-1?Q?HXzNKuQk8yktyU8A8xKl1feWTJOT5esEU0Y22JzPLz1gWfo3D/WVLB8776?=
 =?iso-8859-1?Q?jdMj4GT0b/gt4Ia2jddZISZjWloZIXVNXubVIVsUuSCVcosg6+djdcJ2B6?=
 =?iso-8859-1?Q?ESd9YnbsYlDbDiuEsghbujgE0DwJ0bvJY5TNM8woTzyIB+y64Klae/Kogs?=
 =?iso-8859-1?Q?pzfAmNjaIGFpnX1SaTocXpFN8f7IhKbqtB+lUPeb5X+goP67a9zLW0yXG3?=
 =?iso-8859-1?Q?f8F49yfBk/o1Q65LitEA1b0PheX81Cma0ASPaw+fmNmtyPFSQ+M1yTJNmq?=
 =?iso-8859-1?Q?qVqrNIfOujred2lkIbSZvJ/9HXIGFs0plageLuMDLysTxh2FHnVkT07msJ?=
 =?iso-8859-1?Q?WCFORW51LtgBKXWtZPsDj2HW1IH9finCs1BwM1TQ7H93KatJ2skdLewyYf?=
 =?iso-8859-1?Q?X3AqwhtKGaFkz1bZnNdtJZFvozR+gWwwWwYlLGg5hYG7IrMDfGLnJY1Ez8?=
 =?iso-8859-1?Q?rZib+cFp0CH7SoelVVwevLed33VMN2YXS2Rozo2f1szzknq6OikatK1Mvb?=
 =?iso-8859-1?Q?C7tJ4026lYZMbosiunpH+PGU4XQAf40Bb1svvV2uu4ClA5EzH7DpLX+QW1?=
 =?iso-8859-1?Q?TJhQMWR3TuN3b4oYYeRRj8rge/DCMDN5Vuut7PkLDLWn9DMNPbICpDpdvi?=
 =?iso-8859-1?Q?+I+PMFj5m52/3Ze6xgb50F3QAF0SjdfRUJRDeS6RUE3bNZMSZ8WYKZzhFh?=
 =?iso-8859-1?Q?6X+IVntvjkiTsD0025fifBzjXLKU3TAmP1srDVsbOSl6dfBRUwlzB5++UU?=
 =?iso-8859-1?Q?Ymb1pf8SDdiRwyf3O6NjabyLG7a0JbiCLqR3NaVwBR0zdyU7gUbrvoLMu1?=
 =?iso-8859-1?Q?XCodmFzeMVvYrVthoJeJpH83HLEHcwUaUbwNne5rU2WtrqjnHi4iEt6aUQ?=
 =?iso-8859-1?Q?TKLzUmaiJN9GjeUg4N5Yb9fGxplybuJs6pwBviWp/LKnpN1q87c75Hrb6z?=
 =?iso-8859-1?Q?9XwI7u6XsgwGtwbQHKiDOvUjxDwBNXZG0Beg/PQJlcQld1gzXR26U9phrH?=
 =?iso-8859-1?Q?Y60SoHmhTxMYV2bms9dEl+mkV0dz4Nll5TIm546xm8RiGUc6olTmkVQF21?=
 =?iso-8859-1?Q?eNpN16xoLCzntVL133spWCoIiJOnhThPHMyUdUw6Mura3ITwh6fz+0jLKn?=
 =?iso-8859-1?Q?j1FGu4uEqJ782TIJ7Cbb6eZ6zvfZfpAEbyCbIaO9hblirgKsPWerlxjmVh?=
 =?iso-8859-1?Q?prEQbSq5NH2o19u3oL0Y7yQkaEjRAlo3T0KfVvlhGeGqt7MVnSYeDRZAzk?=
 =?iso-8859-1?Q?LL50W37aWBS0foCNkxjWqTFEhBmnmOETd8Facy0X5MyOgVbn0jw9nYzwEW?=
 =?iso-8859-1?Q?6//XiZR1hQIR2Dq+K5e4sIazG7yrAeLlvMFb7F1xcwIsBGYNLNGFK0ZiYl?=
 =?iso-8859-1?Q?UPPJxUKGZsgilHsru88Lej6txOpkacQMliFWEj3Woo5gYx/eJUORnh4Twx?=
 =?iso-8859-1?Q?27z+i51SUkwu0LGbLmM0Z/xokZTTrcNp3VUlf25g045yMWDyXZqopfzpZn?=
 =?iso-8859-1?Q?r5ckthf5t0hTxAUV9wnS3Rxk/PAzptPNWTSr/pKPDdQgqzEitOn8Vrx/c0?=
 =?iso-8859-1?Q?bl3TzmmUEgrc2gsf/fnKpCv/a4cwvZaaQ280Ozu7HRnny3EeyZ4adO8RlV?=
 =?iso-8859-1?Q?IqHKVhNFtEFs5cHGEFVQKC9g6cfz7+GtJd323eghgA6xnb4eU6R5qqXkGP?=
 =?iso-8859-1?Q?w4xzyPY00A=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR07MB11919.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b644cdae-1cae-47c3-bb3c-08df59f606b4
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 15:22:11.9034
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jeFIwty7+SImrvS6chInwVE0OOeF4jfZcFNCuKKVt9NnBi4rx4G1WpkZa5jtuutqw3vzJyUH3uerxe0vPvboe5AmwBLEeCRAs4aQZM04cfI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR07MB11223
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252840

Backport patch to fix CVE-2026-50812.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-50812

Upstream fix:
  https://github.com/sqlite/sqlite/commit/b869ed6b067d623cb1383549f2a18aa35=
508385d

Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
---
 .../sqlite/sqlite3/CVE-2026-50812.patch       | 33 +++++++++++++++++++
 meta/recipes-support/sqlite/sqlite3_3.45.3.bb |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-50812.patc=
h

diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-50812.patch b/met=
a/recipes-support/sqlite/sqlite3/CVE-2026-50812.patch
new file mode 100644
index 0000000000..b0674b0359
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-50812.patch
@@ -0,0 +1,33 @@
+From b869ed6b067d623cb1383549f2a18aa35508385d Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Wed, 20 May 2026 15:06:34 +0000
+Subject: [PATCH] Fix a bug causing the session module to dereference a NUL=
L pointer
+ when applying a corrupt changeset.
+
+FossilOrigin-Name: e807d4e3798efd532b3d78d1dfe513ed4fbd3cb793dd0ae5c30cae6=
031422b10
+
+CVE: CVE-2026-50812
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/b869ed6=
b067d623cb1383549f2a18aa35508385d]
+
+Backport Changes:
+- Omitted ext/session/session9.test, manifest and manifest.uuid because
+  the autoconf tarball does not carry them
+
+Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
+---
+ sqlite3.c | 2 +-
+ 1 file changed, 1 insertions(+), 1 deletions(-)
+
+diff --git a/sqlite3.c b/sqlite3.c
+index 08c593e55..adaafeb7e 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -228158,7 +228158,7 @@
+     for(i=3D0; rc=3D=3DSQLITE_OK && i<nCol; i++){
+       sqlite3_value *pOld =3D sessionChangesetOld(pIter, i);
+       sqlite3_value *pNew =3D sessionChangesetNew(pIter, i);
+-      if( p->abPK[i] || (bPatchset=3D=3D0 && pOld) ){
++      if( pOld && (p->abPK[i] || bPatchset=3D=3D0) ){
+         rc =3D sessionBindValue(pUp, i*2+2, pOld);
+       }
+       if( rc=3D=3DSQLITE_OK && pNew ){
diff --git a/meta/recipes-support/sqlite/sqlite3_3.45.3.bb b/meta/recipes-s=
upport/sqlite/sqlite3_3.45.3.bb
index 3befa41c1c..30c872cee5 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.45.3.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.45.3.bb
@@ -24,6 +24,7 @@ SRC_URI =3D "http://www.sqlite.org/2024/sqlite-autoconf-$=
{SQLITE_PV}.tar.gz \
            file://CVE-2026-119371-dependent.patch \
            file://CVE-2026-119371.patch \
            file://CVE-2026-119591.patch \
+           file://CVE-2026-50812.patch \
           "
 SRC_URI[sha256sum] =3D "b2809ca53124c19c60f42bf627736eae011afdcc205bb48270=
a5ee9a38191531"
=20
--=20
2.45.0

