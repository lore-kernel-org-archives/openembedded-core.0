Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.68])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77537.1797261723321537503
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nokia.com header.s=selector1 header.b=X//RFL28;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: nokia.com, ip: 52.101.83.68, mailfrom: jakub.szczudlo@nokia.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iXtzL9fX5S0cfgqUUT3pBOJz+vI7zwvBWH8VWP2rPRkf0hgE3mxj7nPdJjjwn/eaH/Joz2FEs2mifHxSxsayHanNVOMKymzKxbp5EcVKpMFaWu7ef+ahFJi3aWlBl5bE2ybLzT+y8xKanHghLq1xX2dQ5ZxVwMJEqUiy6yek/jZLwFOvooxTFP26RKSlcTEYN0S7WToHqHV+Dr9ewGAUhkGNcp2w+zTRQQggLzyeiJGcfGzOIiJHnEUSW/TeywSZp/qF0ocM/8kr/C2KjiLiHW/+72AZkMKFNmWOH3jT7zUejJ9GoHRVeIApDqe1e9HTdOE1Lkf2upIgMlI913kj7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=naXYrHDWTIGwAdSU2Fv9n/fVxGCov3U2PfDY3j8Lt4E=;
 b=F3DLJYE+xmwOL7j4HZI8ybivyEYlnoICSz+5ZLnfUDCNi/75OkWlCrqloiwcKPqjutVUDlqDFgtZ0aGd6rw1+EVPI1m9gD90Gb9OfF7m+tj+Rr9gIxYlfL3m8+fmXnWTCEwfmKmZAhXZHsz9B7DGEHNhkA6hqL4O1zwC4YWnkNbf2DyiXyfptIXN963Eyaxz5ilgHo7USBssMIdKyD/6YC64gIqYWe8fgt0Rv+E3Lmb0IKMdcbTAvDfmFUXTXf+2S85zTrfPUg420MnQSKpVfRBjIB3Vd9PaR/7siqHclPstSDoBvILpxFPTzY/K1VFREYbMCXiyq7Mb20FRAlU1tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=naXYrHDWTIGwAdSU2Fv9n/fVxGCov3U2PfDY3j8Lt4E=;
 b=X//RFL28fpNi0q1+twewPpbY6rDWUJqP5VaNjVIsBfLmpiSgA3X/WcChBJqJekZ4nYbGEpVOaabyXdatzvQ+NbIXeCjvyHXP+2eV6VFcvW3d+bWB/Dep4dugUkEPCVCnJZp+tWSOdlbxaWqAeZOERUJDm8Fp2wBHsRp2Z7O5z2OiaDWlLmdy1UiacCzGgsOkA742PLMMza1JhgomsVVK5mU/mQswA/FxbdtdZ8Bdn2YXmylNsH9mJjcxFMNifNBTLF+hHxE8lY36K1FY9UuEFU9vSnVetQnfwH7URgnIQRcBxNzF22QlLDL4NT3RIIGKlYvva2cWmYxOY32xAhSy+g==
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 (2603:10a6:150:357::20) by GV2PR07MB11506.eurprd07.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 15:21:58 +0000
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680]) by GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 15:21:58 +0000
From: "Jakub Szczudlo (Nokia)" <jakub.szczudlo@nokia.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "yoann.congal@smile.fr" <yoann.congal@smile.fr>, "Jakub Szczudlo (Nokia)"
	<jakub.szczudlo@nokia.com>
Subject: [wrynose][PATCH 1/2] sqlite3: fix CVE-2026-50812
Thread-Topic: [wrynose][PATCH 1/2] sqlite3: fix CVE-2026-50812
Thread-Index: AQHdi97c6ZFGnbrTHEKvudv5b4l3ew==
Date: Mon, 14 Dec 2026 15:21:58 +0000
Message-ID: <20261214152154.26060-1-jakub.szczudlo@nokia.com>
Accept-Language: en-US, en-150
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
x-ms-traffictypediagnostic: GV2PR07MB11919:EE_|GV2PR07MB11506:EE_
x-ms-publictraffictype: Email
client-request-id: 129fbc36-928e-486c-ad62-935c1a0f81eb
request-id: 76a8b4bd-fbd6-4563-4a33-08df59f5fead
x-ms-office365-filtering-correlation-id: 76a8b4bd-fbd6-4563-4a33-08df59f5fead
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|38070700021|10067099003|260925021311599003|260925022911599003|260925021911599003|261009223027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|11063799006|56012099006|13003099007;
x-microsoft-antispam-message-info: +/jfovk9ciJkEzAcvefatWxZdguN8eF35EnHvV23GepzF7xR91h6MAFddH6T4WxSIpqAtrtiL77D1LqU8zFP9PNBLROj+8nzpvjm3qufMMuHb1kn0XJ5qEsoOi7KZFMwlm3bv+VhCw08uAtOibeY3BdtqwxrZMUDERu3znVoW1qs/EOkzL/WWydfsYMNoJws2PQYakyv55H7Pkgu6sHCPCNnAUtROoneXl6Wfz0MbpchUWaRnyEIGLFo4Jof12v5EDAQ+WP78fsukSVGKVlN3LOPponePl1We/3BoNqiTpkBapTQfREhWA1178Sgo1je4dRyN/z5Coz4koqh0hlKhpUWzJcs8m8IGPH9FlLu16dLuGlbHrFl95pzWOusyq2m9q3dIo6WCz7KujRF54o+lYjs08XAHLCUkFeEiP+DnVh9TXNgrFCKnpR5TIGrO19Js+YVc7M025CH7Nf65Sz/eTh5aRElhDsiJ0CzOBHvD57bZV9cJ9e5Zm1WIqvYiyjiDBvjxMW7mvVOtQSWjuNfTg8RZaZWuThtCefEGlGvLlYWyz2rYPiMRuFLIyiHpTqla776noB/iym6dIZ4GsYz2b7zyPXMxjg2N19EwR+nsKjpgkoTb7DZ7ISNJERZHqn3EpXpdtitE5kWph8bGMwA7+lb0eHGcUO2K3YHdWXV1VBU4b/UoMB3U2e/spBMoHY9+e1RGEnuFno1f0tCRIjEgVnDos8Xbora4kBbQ0+WQWE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(38070700021)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261009223027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(11063799006)(56012099006)(13003099007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?2L5EeB/KaKvqAwdj6J+2Tc4a1zLDwAQorNkiDnkoOddCU2uZqyCqeG0cqo?=
 =?iso-8859-1?Q?ObxGFDXOOwYzAdUKL1KqdoGbnv+6N5/czclIG/7eFaLy+/R5St0fpx1Tz9?=
 =?iso-8859-1?Q?x//g7u/sqbcl00/ZBI+1zLGDgiZKC4plp0ZbcOjDvenEbsh8nCoE/5D0OB?=
 =?iso-8859-1?Q?tDMi/9UQgX16lJBjWr+5LT1u86bVnpkkXAcdbhzRxTfIUm+gvNv9LlP+ki?=
 =?iso-8859-1?Q?eHh1Q3OOhx5/Cwtn6B7XbCyzMpWldMc5+f6l6u4E+mViCbtTX5SGxgwwaS?=
 =?iso-8859-1?Q?D+9SilF/bQ99T/Fw4HRUifoJHqF8DL767/sh8LSxm/+yi2Fm5dY0CAHekC?=
 =?iso-8859-1?Q?GTC57gSMRRppBmScSL0YufefCCZnZffbsdDM9AyFEiFC56eEK4DIyQD+O0?=
 =?iso-8859-1?Q?vUSHLJXPSsfQVDogahWiPCi8/4+j93yDZGY/4Pvy3upBPUlMamMch6cjPw?=
 =?iso-8859-1?Q?O6RHMK+Q2AUrHgBmBsyspkuH0mxsTXgBFnlV633cPO1JyZ/z0ohtJzJHo1?=
 =?iso-8859-1?Q?S42el49y0rnF3KxtvEB/TMlq/ERe31ehpJnp2enb6jffmHYT4hekO5m9RE?=
 =?iso-8859-1?Q?Y7aiAQxTaucqXfC7hQ0b1OWLGTh12LYv7sM9Stwo8P1vySOBwZO8GYYPQ3?=
 =?iso-8859-1?Q?idHFfHdytr3ZxKA76gqNEd3ICRUlOXCUb+N8PfK6rqhEX/T9u87g7/VVll?=
 =?iso-8859-1?Q?VPqKjw8YIbUlDikj36oz0NPaFuGRCxhOPRFWalMJASazzyt6YNJxmxXA4V?=
 =?iso-8859-1?Q?WlPIugF5nbDWrRD+3WVwHaBZ2MF4SI4EnOWPtKjeMd/y0HtyVfWFrFwGo3?=
 =?iso-8859-1?Q?5fqWJwLSTfR768BvzbEeo+9gMqGOXVeNx+uEZ/g9P1KctyeBfpzuP12O1J?=
 =?iso-8859-1?Q?GyvP0Kmw4/bXUH6QHxCXu9/Uvd0cpjjfTu+ftIhFsJUgCCOwZM4Kr1nEPh?=
 =?iso-8859-1?Q?PhBkanBiJTTuFamqLcuoiBFiPj4lF0x8pDHoz4PENaQwC/vK9BWh+Dl3Wx?=
 =?iso-8859-1?Q?9izUUXLFN0+SO6v3iM0N0cS89MULmWPVGxOV4m4kuK4fDD3rndtS4deaVP?=
 =?iso-8859-1?Q?kaAFqjwnPUpOcuCS4QA7ynBhWFr5QcRmC8STSxLzO3kDjqtKVYdTMleDH2?=
 =?iso-8859-1?Q?ONmmqbjIoZd2b8uAECyfFLHOqXoFE4lue5WU5FRs342QIcCrzV2T6ZgNeW?=
 =?iso-8859-1?Q?zJxkiy5rFIFeelNAf98Hhg1yaPjxboGFxu4f9LKg4dV51rlNHy7GUj0Mks?=
 =?iso-8859-1?Q?mkTfVHGYrBThqEVb17BFQ5W4eu4/9t6TDCPBIyENVEbKJSh3SCs8tpCasf?=
 =?iso-8859-1?Q?+WletiZbzY83865GX/pyBvcE/TQ5SSGeUPjWpG2QfHBpi0mbIQ/bO1WVOE?=
 =?iso-8859-1?Q?xTUQSzWJRr0JnRDtHALjw10udmUQIVd61KoYLIaE6Jiul/bc+AYCM+BEaM?=
 =?iso-8859-1?Q?7F5Ty6mni8qLuu0kUGiZdevrwsk2cudWm2vdSCc/Eb3xsLD/UI7bIwDbSG?=
 =?iso-8859-1?Q?0N4edCwtgxw6QReaC3kJ7EDKrAQTJJWGxdKpngju8LfKUQkR/wwWKQtn5V?=
 =?iso-8859-1?Q?jd2XZUHQ0NbPs9c4pboGwqyn2C3ZqyvdOhkPc2bXQ+zONuECAmZx2oZepE?=
 =?iso-8859-1?Q?NxFsP6HuWmW6u1sO1ud4474fqa1jfEjZRO+l1+wEw6hpU2Aa6Gl6ipeChn?=
 =?iso-8859-1?Q?CiLJXV1nKtfwq1Jfa9VuCJ6cRJUT92sbydKW9H8cd7B3VXnkl5OPOpTLP6?=
 =?iso-8859-1?Q?A1h//vbw0MHyTjDRiz0qnpqLJK6LoniL5Q6+MZOD54a6lqXR67MbQzEVul?=
 =?iso-8859-1?Q?2TJLmQDR9Q=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR07MB11919.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76a8b4bd-fbd6-4563-4a33-08df59f5fead
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 15:21:58.4140
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FjjF/4qlxBE1JhFixh5ldLhMW9YDtPoebOEfMXDPQu7km7PAyh6nRUr7q2YagNs3EwTTwaJlNjRPyYf6SWQW96tweQtPC8BQ93Mwbq9S82A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR07MB11506
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252813

Backport patch to fix CVE-2026-50812.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-50812

Upstream fix:
  https://github.com/sqlite/sqlite/commit/b869ed6b067d623cb1383549f2a18aa35=
508385d

Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
---
 .../sqlite/sqlite3/CVE-2026-50812.patch       | 33 +++++++++++++++++++
 meta/recipes-support/sqlite/sqlite3_3.51.3.bb |  1 +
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
diff --git a/meta/recipes-support/sqlite/sqlite3_3.51.3.bb b/meta/recipes-s=
upport/sqlite/sqlite3_3.51.3.bb
index 6347fcd8d5..68cee4033b 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.51.3.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.51.3.bb
@@ -23,4 +23,5 @@ SRC_URI +=3D "\
 	file://CVE-2026-119371-dependent.patch \
 	file://CVE-2026-119371.patch \
 	file://CVE-2026-119591.patch \
+	file://CVE-2026-50812.patch \
 "
--=20
2.45.0

