Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.62])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4667.1796509217022856589
 for <openembedded-core@lists.openembedded.org>;
 Sat, 05 Dec 2026 14:20:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=m/Wb1Kw0;
 spf=pass (domain: siemens.com, ip: 52.101.66.62, mailfrom: peter.marko@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m753HtpiSWsf2Wg2nO2jMBNjM6aOTG29BFr1HpX2g/hKqmhjnC3psrnFkmryU6dspAGO24tUWg0C2iApEngLQZhzjTw61qGErK5o8ENC9HZPq45Yr4ZpVkMu+0ALZaXLrzJrVe80TIQxnsx0VtHWqy2RobD+OSHnkuLb6pJnGqeXjm8+12fzjEs2f9d56zGXGLOg2J/VBMx5jo26IzcHmA/vWm7nrIrO/wfEaarfXVP0EZk096xGUKl8wnfMrDSwWhtUCFClZjPGtbJwsY1tjtoFH1rj5K/16QItAf9dOU+r2dLbKZZUMLDZuwuYmzdwECKgzshUkDFdfy+tUocYjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cXWFL/rp/KlxCBCOE6mTy1w5+D77r81E+YGXt6YqHSg=;
 b=BESwGumZf0jfKbHrODojHVj17F4kSs1KlkoCPRYbaxok1EQ8gD8HsKxlr8+jWjkSWpFp8DbWN4anahWqkFUJEfyoxM4vqZSVUcPxpQC0D2pdlihvOH5vkZy23tQz1bF1bjiHaYncOFV/bzzTnfOE3lpDxglGMGOOHT8rffAGFdADoWlEeZq0pDdHQQX2U7Cf/MifOgXDR2ecNUrzND0SMApSvsVfU16yj9LobL2PaB3a80kbD3pHB21P6h4Ioe4C2UxZ+Zts0h3jfqUDaGbYooDVGJhKjj+XK3mpvTSttS3vHwJcOlNcLV50X40zcOlsO7S2wow3dKJb9DpfBdW9pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cXWFL/rp/KlxCBCOE6mTy1w5+D77r81E+YGXt6YqHSg=;
 b=m/Wb1Kw0exvwqujnfwnGt6nJ069thEuwP1r3vsJYtfRK14tpra6oXnC9bmiMgIMSj5deEc2s32f1AfIWLbq21bUkk+SP1bpD7sV81OM36NFY/myQwm/8ZtDMKA+fXxLNI/ODPAe5DFqly7jxBmEI8vHMvIqk00dDJj8bAqrqBoS6+byygeieJ128vLyIrvW9FvxVg9fHdhKBCdrLVyQDBtO9WBopE1ac9KY3UZ4Bsi7/IhojzCLPm6hrh1K/0E/Vgd8Ent3U1sLwHnpToNE48h8pV9/yBo6nQWMRunonLtY2Hz6WlNrK+3EJKJ+WCL1qxRhmKit+4vGeRrp1VrcbGA==
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:420::16)
 by VI1PR10MB3246.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:803:139::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.8; Sat, 5 Dec 2026
 22:20:12 +0000
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008]) by AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008%6]) with mapi id 15.21.0709.005; Sat, 5 Dec 2026
 22:20:12 +0000
From: "Marko, Peter" <Peter.Marko@siemens.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: RE: [OE-core] [scarthgap][PATCH] glibc: stable 2.39 branch updates to
 34688bd97e
Thread-Topic: [OE-core] [scarthgap][PATCH] glibc: stable 2.39 branch updates
 to 34688bd97e
Thread-Index: AQHdhQaG1+/9408V50uaDrKL3ECjU7dPA3ow
Date: Sat, 5 Dec 2026 22:20:12 +0000
Message-ID: <AS8PR10MB50731F4673026E585BE4F3E5FD492@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
References: <18EE7B7CDD8476D2.145848@lists.openembedded.org>
In-Reply-To: <18EE7B7CDD8476D2.145848@lists.openembedded.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=3bbc3526-9320-4408-b28e-173e4b7264bc;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-05T22:19:59Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8PR10MB5073:EE_|VI1PR10MB3246:EE_
x-ms-office365-filtering-correlation-id: 2c146887-cfa7-4ff4-e8ac-08df531dee1e
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|3023799007|22082099003|18002099003|55112099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: Y2jhw2RZtUE/W7BTgUbSWC6an6xlA6XBE6YkIqxm5XtRUGc4IT/fXY/784YBtEg1CPHkaMqD6wDKIR17kRk0SRqphnqUqt8cwI7dObW85SzgyYqLIXgC587YUNdTCYuzt7goxGzXUs4sP6mUrOk119phTPDNhEAB2paHDCsUXpNlL/6Ab+Nq98q5ArAMBp80RJNUwWu9Xx1fxWeECeupNhYLbMhHb19IRCee4L7yJq8yKx5uTVrk2sztzyYG18ZQjEB+INIbF0yWiArUSUPmggGypKnYcA6e2ONqzg+G3uuOvaAFvhfRDyTljpdu6KbOsBRPDxWM1wtF/Ts3ge7fE6xalrfQGvw57MipAYfRkDFYihXbgSUWUfbj+BXHoykvqngrJIPlDSxKsPUhSsT69Hj8sZscSwYEdpnRW8YHaxb38/dKfUvZ/8SSILa0ofdH7760eRgbhwEc5QdqRC3BZq+eTRmKysn2pK0KnV7BXlbMJoIRoVe+KPsbt3TNwnaZP1Jc8CqCmHVPooPsDff1ofeihHzMhY+muZyKB+czaxVtKt+EpB1xWTnePpLZmcnsOWScbWrDWSCYmIOQgAoIH9hXJtxNCZz6vbAQmuO2vY02aXUYId/k8DZ+ePdmUKEkX7urooXf+17eLXsvf+CYH+T8mJen0zx812iT8QKRoDg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(55112099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?MTOQsw5ZngADwD2G4tq/vVCzzMm4QyhYTaA5j2t7aqIVT9nMHYVILcLVD/5t?=
 =?us-ascii?Q?mwqE/yOnPuN7qwShfonW6MBV2SxZEOTBzgfmAnmDbQLwb2MmhMsTiLigFipf?=
 =?us-ascii?Q?O7cwBPyV+5mu/2bUrkgMT7vjaImBAVLLUEhYh3vs/TdUBXYQdXiIy2VrllQM?=
 =?us-ascii?Q?zsAeqhbakbXXnLWwqxY2guDxbNP+EeG7WSlEYwf3zertDgptrvRbK+8inYtt?=
 =?us-ascii?Q?qmYAWgzwOt+URL/vC0uRT0+Fq5p2Z+9gtvIRvgw9oyEHy8FwoDhnGlz3/jHf?=
 =?us-ascii?Q?6oiucgASb7TNiLPqFabz7YWaA7dU7lGTD4cymnyXIGfnH9AJ1jPj10a1+eel?=
 =?us-ascii?Q?GKA10TTxlt+eJCIwj4kuassptrj8EYC57vvkW0Y0Azw/XGsHc/mq2tkWCRaW?=
 =?us-ascii?Q?cFut/VC9jHIH2nXzqneUPcecTK/kofRUYhMSK23zdi/PKOh6NV57iAnj4rNY?=
 =?us-ascii?Q?e+TsY1hsUhcIAKsxbmweA7jIBVlXSnGGzMh2Mwz+gREOusooXmJwQxfDE90/?=
 =?us-ascii?Q?u5Ly6KKvxp9Vzinqv5nvMmROsXyqUIhGjQ8J/KyBk6SeIIiiUewBjlpDoSPX?=
 =?us-ascii?Q?Ho/xiZdu/MJli0hW3hgNlsYOsG5oTMQ5MSbXs0MY909mbfO6nHJ19Mazk0mb?=
 =?us-ascii?Q?Sxcbhm6Bt0i5uagkXGySDenMRgCN1pyiT7VDMNFzvPOqff/LSw+Y1KhgXxt5?=
 =?us-ascii?Q?ZTSmV+OQKO5WdL+DqjNru9WwCa3tHmGwUpqZncv6tEXY4gxejCIweWFpaiu5?=
 =?us-ascii?Q?7bfrbS9ziKJK3jyMfoqor65geU4N8oL5gAI9m4x2GeETs2FrpKdkLVYycO5o?=
 =?us-ascii?Q?jdO9cG65JXGe1wgN/Xe3SbSgNNB9QI9dtwM/v4n4l+Jn2d4S+9b7SJShjDfl?=
 =?us-ascii?Q?ie/h+FWMKphuztBPC1fiLthKepk6lrGxaH3/vy4HZBBDguubp7Bq3dleK3ev?=
 =?us-ascii?Q?M4UUFWmRlmMMNmRbtSOFsPfoF+hEetDnbG3fT6b2ayADl87mXlUvGx8hBwbL?=
 =?us-ascii?Q?/X9qde4l4nthhgBSNqzUvDhnahgez9rVOgEkjwp7EiWxhpVnDrblY8y9a4Ai?=
 =?us-ascii?Q?U4Ef44RmbJjuVwmo3iXMeyegeDEJCSLbcvqcd/z+dJayIO020XZZWewKb7zx?=
 =?us-ascii?Q?55BX77sWXjd/J7DK1B8TVAuDi/sccsqGaa/LgBl4UvPjfRvol4RtwjUyYZBy?=
 =?us-ascii?Q?owTXDHalO2Z4AE1pOesjieC7sCNt4Et0rF7h2/MoPhbe1mhg3bxjzI3u+g3+?=
 =?us-ascii?Q?2d9iAbrXFihkG50I3DcOGHtQJ1sUmFbBPzuKu+Uu3MsVMAu0HcWftxdAkMVi?=
 =?us-ascii?Q?0vcK3/Mdb9GNmt07bhyiMpO3eyCx0yO7m+LIf6kwB1ZDVECqYFgLpju0SXF3?=
 =?us-ascii?Q?Qqm/fj8vY4N9wvVvWaq0ZO+YMjbdegDQXe99X+Opl5eDs/mb2y9MzcGcTAc4?=
 =?us-ascii?Q?ooxQ11V017xmszDf3knOTcnPV47oGYSztLqjMbsR0hALLSw5Q7TFquKWFwh3?=
 =?us-ascii?Q?R2avVMQvF190PvjHma7Nl+Ix66rXrLlmPmHZ3qKZ0T3Dx1qF/w/QT/1ZH+5+?=
 =?us-ascii?Q?FEAB4XTKdkIKTrlEsMEdVPgjA265EMd1aXomXnBoe9qQ2VhQJgSvHY5pOuY5?=
 =?us-ascii?Q?Zhc3BN/GD3VtmG9oxpiKGSxlZ95m01hKyqt1+Ql2DxZWyJC3kvFLdhXj+UEC?=
 =?us-ascii?Q?ADISy6y84j/XGUgb/FDBCac2QPc9JK0ZX2mSYIeZ7RemgKi7eJn7YiIswT/8?=
 =?us-ascii?Q?7shq6NPkbQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c146887-cfa7-4ff4-e8ac-08df531dee1e
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 22:20:12.3557
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tJD+ucLPzMW8RIgsYdpL2cFJ207g2nYUPrarsNDhI0bsCj7tWrDHaSBBdZIMqaFYbzHNy1ja7wpeJFpklWmEYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3246
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 05 Dec 2026 22:20:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252119

Ignore this one, I'll send a v2 as this is missing one commit.

> -----Original Message-----
> From: Peter Marko via openembedded-core
> <peter.marko=3Dsiemens.com@lists.openembedded.org>
> Sent: Saturday, December 5, 2026 11:18 PM
> To: openembedded-core@lists.openembedded.org
> Cc: Marko, Peter (FT D EU SK BFS1) <Peter.Marko@siemens.com>
> Subject: [OE-core] [scarthgap][PATCH] glibc: stable 2.39 branch updates t=
o
> 34688bd97e
>=20
> From: Peter Marko <peter.marko@siemens.com>
>=20
> Update SRCREV to pull the latest fixes from the upstream
> release/2.39/master branch, including fixes for the following CVEs:
> * CVE-2026-115819 CVE marked in commit message in commit list below
> * CVE-2026-121758 (https://sourceware.org/bugzilla/show_bug.cgi?id=3D3477=
4)
> * CVE-2026-124024 (https://sourceware.org/bugzilla/show_bug.cgi?id=3D3491=
4)
> * CVE-2026-126765 (https://sourceware.org/bugzilla/show_bug.cgi?id=3D3499=
3)
>   per
> https://sourceware.org/git/?p=3Dglibc.git;a=3Dcommitdiff;h=3Db42be3d484e0=
593a96215dd31
> 5b2c8a4eff1a356
>=20
> Refresh patch with a minor conflict in test makefile.
>=20
> Commits between the old SRCREV (b7a0de2c8f) and the new SRCREV
> (34688bd97e):
>=20
> 34688bd97e posix: Fix double free after allocation failure in glob (BZ 34=
993)
> 386a4a93af powerpc: Fix stack buffer overflow in loader error messages (b=
ug 34541)
> 1614eaca96 elf: Consume hex arguments in _dl_exception_create_format leng=
th
> pass
> d542541863 iconv: ISO-2022-CN-EXT: fix SO handling without a designation =
(bug
> 34774)
> c0ebe959a3 stdio-common: Fix double null terminator in wide scanf %s and =
%[ (BZ
> 34989, CVE-2026-115819)
> 462704f624 aarch64: Fix SVE tanf mixed-lane results [BZ #34922]
> 2351f67353 linux: Add C++ and multiple inclusion guards to sys/pidfd.h (B=
Z 34752)
>=20
> Testing Results:
> +--------------+--------+--------+------+
> | Result       | Before | After  | Diff |
> +--------------+--------+--------+------+
> | FAIL         | 222    | 222    |  0   |
> | PASS         | 4939   | 4941   | +2   |
> | XFAIL        | 16     | 16     |  0   |
> | XPASS        | 4      | 4      |  0   |
> | UNSUPPORTED  |        | 227    |  0   |
> +--------------+--------+--------+------+
>=20
> Changes in testcases:                Before  After
> posix/tst-glob-nospace                  ---  PASS
> stdio-common/tst-wscanf-nul             ---  PASS
>=20
> Signed-off-by: Peter Marko <peter.marko@siemens.com>
> ---
>  meta/recipes-core/glibc/glibc-version.inc              | 2 +-
>  meta/recipes-core/glibc/glibc/0032-CVE-2026-5450.patch | 4 ++--
>  meta/recipes-core/glibc/glibc_2.39.bb                  | 2 +-
>  3 files changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/meta/recipes-core/glibc/glibc-version.inc b/meta/recipes-cor=
e/glibc/glibc-
> version.inc
> index 1f4f372c13b..3dd74e40a70 100644
> --- a/meta/recipes-core/glibc/glibc-version.inc
> +++ b/meta/recipes-core/glibc/glibc-version.inc
> @@ -1,6 +1,6 @@
>  SRCBRANCH ?=3D "release/2.39/master"
>  PV =3D "2.39+git"
> -SRCREV_glibc ?=3D "b7a0de2c8f68722cfdfc735b8358a3a6559ec0eb"
> +SRCREV_glibc ?=3D "34688bd97ea6c6fb101ae553cebe03378cbe9fe0"
>  SRCREV_localedef ?=3D "cba02c503d7c853a38ccfb83c57e343ca5ecd7e5"
>=20
>  GLIBC_GIT_URI ?=3D "git://sourceware.org/git/glibc.git;protocol=3Dhttps"
> diff --git a/meta/recipes-core/glibc/glibc/0032-CVE-2026-5450.patch b/met=
a/recipes-
> core/glibc/glibc/0032-CVE-2026-5450.patch
> index 631b63f4654..bdddb1c18d7 100644
> --- a/meta/recipes-core/glibc/glibc/0032-CVE-2026-5450.patch
> +++ b/meta/recipes-core/glibc/glibc/0032-CVE-2026-5450.patch
> @@ -33,9 +33,9 @@ index ac098dcd8a..72c18e5dc1 100644
>     tst-vfprintf-width-prec-alloc \
>  +  tst-vfscanf-bz34008 \
>     tst-wc-printf \
> +   tst-wscanf-nul \
>     tstdiomisc \
> -   tstgetln \
> -@@ -401,6 +402,9 @@ tst-printf-bz18872-ENV =3D MALLOC_TRACE=3D$(objpfx)t=
st-
> printf-bz18872.mtrace \
> +@@ -403,6 +404,9 @@ tst-printf-bz18872-ENV =3D MALLOC_TRACE=3D$(objpfx)t=
st-
> printf-bz18872.mtrace \
>   tst-vfprintf-width-prec-ENV =3D \
>     MALLOC_TRACE=3D$(objpfx)tst-vfprintf-width-prec.mtrace \
>     LD_PRELOAD=3D$(common-objpfx)/malloc/libc_malloc_debug.so
> diff --git a/meta/recipes-core/glibc/glibc_2.39.bb b/meta/recipes-
> core/glibc/glibc_2.39.bb
> index 0aed7240c2c..28c517c0763 100644
> --- a/meta/recipes-core/glibc/glibc_2.39.bb
> +++ b/meta/recipes-core/glibc/glibc_2.39.bb
> @@ -19,7 +19,7 @@ easier access for another. 'ASLR bypass itself is not a
> vulnerability.'"
>  CVE_STATUS_GROUPS +=3D "CVE_STATUS_STABLE_BACKPORTS"
>  CVE_STATUS_STABLE_BACKPORTS =3D "CVE-2024-2961 CVE-2024-33599 CVE-
> 2024-33600 CVE-2024-33601 CVE-2024-33602 CVE-2025-0395 \
>      CVE-2025-4802 CVE-2025-5702 CVE-2025-8058 CVE-2025-15281 CVE-2026-
> 0861 CVE-2026-0915 \
> -    CVE-2026-4046 CVE-2026-4437 CVE-2026-4438"
> +    CVE-2026-4046 CVE-2026-4437 CVE-2026-4438 CVE-2026-115819 CVE-2026-
> 121758 CVE-2026-124024 CVE-2026-126765"
>  CVE_STATUS_STABLE_BACKPORTS[status] =3D "cpe-stable-backport: fix availa=
ble
> in used git hash"
>=20
>  DEPENDS +=3D "gperf-native bison-native"
