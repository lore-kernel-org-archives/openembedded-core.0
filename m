Received: from PH8PR06CU001.outbound.protection.outlook.com (PH8PR06CU001.outbound.protection.outlook.com [40.107.209.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.47625.1797850385263000464
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:53:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@einfochips.com header.s=selector1 header.b=gGXbslp8;
 spf=pass (domain: einfochips.com, ip: 40.107.209.13, mailfrom: parth.kansara@einfochips.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oPzh7Engkuso8Bx2skxMyxEfWhLtM4OQKLXTJprJnyGO87slXZQ/pB92WtXKcQBrApdkzed9nSL4xetVKdanJPUgbEVVK1BBcr8BwerfSSB8s/GS+LzMueL44yZMkNDMwNnYNZ6S/x+VsCpAj3ukFFXTxcyEcMaR+O6XfeWq192rtOmnL/ajYys4Ykc+81sbrjGlqC3UuCBVOSqF1vojh4ODI2/BFn4dmqgU2izEukvwPThcEMq328O2DZN6Mor/tkTsE84QgmO9ELkMGllyCZ3CM75qdWfbAva5wDqWLv7eHSF8W1C3O4bJM7lEAkruydDrva5uiV08/Rx5e9xMKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/J1iM7sVt3BSiBrbqG72Iiyy9YAL9EC57CBwfqPzkeU=;
 b=rEm7beCNecvEaJ7uzIYgGBQTo5dkBv7yG1QGLeeeZT9HXtI4zgk0oUCx47bFuNscy9Z+fmkP7Ldz0OG+J5wQzN7slkgSNIMcSApi04M3y2/XxHMLTte7b/qZBSJtuYj5PAhToSaaIZJ2k6LxKIxmDZL7eFMkFkTs7I1mfSBRBtfZsSMoUc7IP9FQwvqUcNOPWjZ/pimhMR5Eo6m30f5DwZBYjs4ZxJUUa5w4hOYvmFSi4xj9spDva78ePAil9qvC3Mhz1avxwVkbk2g9dWq+ViYRH1u5PwMLKeZ//NV1sg1vqtr9fq/CxumYKdlXXvpEalGtrv8362YeED02nz24Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=einfochips.com; dmarc=pass action=none
 header.from=einfochips.com; dkim=pass header.d=einfochips.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=einfochips.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/J1iM7sVt3BSiBrbqG72Iiyy9YAL9EC57CBwfqPzkeU=;
 b=gGXbslp8fEnrMZUuCYtfEBmWCjaPyRAT6cSWWbUSCvoNh9lHWvxWpCIe1vbKUwA33pOPVQpLNYcCudFMGy1oR61WeEfG6Ui817laE7DrSkthnsqyADxQdGeaLz3Gyf46Kigxps5aSTRabC8LQTG0hoeIl6UzESm+MpL5SEBHuz0=
Received: from BN7PR04MB4403.namprd04.prod.outlook.com (2603:10b6:406:f2::11)
 by SA0PR04MB636233.namprd04.prod.outlook.com (2603:10b6:806:ff::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:53:02 +0000
Received: from BN7PR04MB4403.namprd04.prod.outlook.com
 ([fe80::c1b2:5b80:942b:b28a]) by BN7PR04MB4403.namprd04.prod.outlook.com
 ([fe80::c1b2:5b80:942b:b28a%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:53:02 +0000
From: Parth Kansara <Parth.Kansara@einfochips.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Parth Kansara
	<Parth.Kansara@einfochips.com>
Subject: Re: [External] [OE-core] [PATCH 2/4] epiphany: Fix for
 CVE-2026-118598
Thread-Topic: [External] [OE-core] [PATCH 2/4] epiphany: Fix for
 CVE-2026-118598
Thread-Index: AQHdkStexd+rRcUoPUC9rx1tGIwVk7dnUGfy
Date: Mon, 21 Dec 2026 10:53:02 +0000
Message-ID: <BN7PR04MB44033A7BB6062B16E92E3C1B8B592@BN7PR04MB4403.namprd04.prod.outlook.com>
References: <18F339E45703065A.1166444@lists.openembedded.org>
In-Reply-To: <18F339E45703065A.1166444@lists.openembedded.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_Enabled=True;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_SiteId=0beb0c35-9cbb-4feb-99e5-589e415c7944;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_SetDate=2026-12-21T10:52:28.5657064Z;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_Name=879e395e-e3b5-421f-8616-70a10f9451af;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_ContentBits=0;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_Method=Standard
x-ms-reactions: allow
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=einfochips.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN7PR04MB4403:EE_|SA0PR04MB636233:EE_
x-ms-office365-filtering-correlation-id: 7d96d518-492c-4eda-cbdb-08df5f5095af
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|55112099003|18002099003|22082099003|10067099003|8096899003|4133799003|261021121427099003|261009223027099003|261021130227099003|261021135927099003|261021123027099003|261021133027099003|261022115727099003|261022075727099003|261026135527099003|261026130827099003|261022113327099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|11063799006|56012099006|260925022911599003|260925021311599003|260925021911599003|13003099007;
x-microsoft-antispam-message-info: OUNh4oYw71szrJRaEkgYGY3v8xzb43SjlEPVLh16Y/26jO24Gs/joLOL1hNPKx/1URQolfHppfoZxzT0IpgfL0usARo6jmCLoYt6LdYmyObLkQ2ms55/lxYXo+igLkUT4JvlX3+Y2zaEsCkPIowREcRoAnR5YtYJxvtZ5wFiUuWwSfq8nSKhNR7if6RAsTHiOBplRMuufGqRDQO0M6aeKoo912/9lDszvhtyDiMFziSOiXkM/lRdRDPKBM0pHpc2vRn9WIDHj7ghYRYsGwxVah1pAncd0SQzRK57WdfdUb3zQTrtizZWnhguM3azT9o7IsCk7ZoZlT0wVmN/oY8taKOH/Cx8ShxS7G2Dv+jrMGaaTStmmAna+nUp2mzq5qouocBjAGsoz9HiJr9AW+RmAndtj2vFsdO9VKN6n0FvTu5Gzec9SyIlsX1H2WbF9ox3LyGXFO6mf4OGVLkUFEclUqN5NmyMeUNar4FYZTix9LkNdyVTaqWxQrecQCohYviK0B4o5qpYSXPCjevnDdW5++sWTXZGAu3qLgFEHTI8gfq7T1f9vXcCScEdu8T+2QO3D7crHj1sX+c2iTCiT5+jxx8sH/jH9FsSC6ZEpRRd/fzk2tYyT1ESVrSw6s1pSumRI7UuPG9EYCYSsADZNGDVPI6yLJ7av4TPt92ee9838xM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN7PR04MB4403.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(55112099003)(18002099003)(22082099003)(10067099003)(8096899003)(4133799003)(261021121427099003)(261009223027099003)(261021130227099003)(261021135927099003)(261021123027099003)(261021133027099003)(261022115727099003)(261022075727099003)(261026135527099003)(261026130827099003)(261022113327099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(11063799006)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(13003099007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?+Tw9w96dTuIAGdnz5Ufp+akeqrFLd+ES6gu4/8iB5Rq8Wb4uLslyiB1Mr3RE?=
 =?us-ascii?Q?hLoQO3ZugjhK8CoYtuwEubNDLe/s1YJaFB+jJRU8dUf0Eivo4LUiZBpLV6Fw?=
 =?us-ascii?Q?4flPL+4d/v517PyC7C7FzAwtY3oiuXz0Sj2k3CYMdtSX8FKu5lxg1CJ1P+Ph?=
 =?us-ascii?Q?N1QpVJfhifn6vxA5OiCcyhDt7KbAn5k7/Y0eRUgxz2uRGjMGmkc/XPQpch23?=
 =?us-ascii?Q?Uh1baPjV1vXOjxm/t6P0ZcGqIC9U/gnlpB9MZK0KD//IuNlXJW8h8qKgyifx?=
 =?us-ascii?Q?c5QUq/l87LDiwUNWpB283fguFc+r7Edx4mTjCtJxeRGHB2g91RInJ5K6TPkT?=
 =?us-ascii?Q?aFk9cXrJh9/B8erxj9Tj+x3mX3LWAhlnpH2pUiRWAzTyKqZcZ9KLTQOM4QKW?=
 =?us-ascii?Q?tNjR90YaT0y2LY4qY/pAftieTtUxPAKIfPi8HQ6kYINWLAMzeop+qGuuX7+j?=
 =?us-ascii?Q?g5XzZ7ccaEemvPAOWgc7ERejG3RRLFUXp/CZXkeSGumXwyERM5xvhMIIE0OX?=
 =?us-ascii?Q?mXW14v7zUh7yNhk/cCK7VTB67ZOEprnMrbBMGAvj/vp6bRx3dfa6cCEG4rgc?=
 =?us-ascii?Q?vY59Lrnz6+LN7RGZaL32ijEXhlQmerRSXf18143LE/JPbr1D51nqevHSb0QX?=
 =?us-ascii?Q?hnn/LzAPHdZ/0hNGsep0xNYPMaVYVa8VY4BYmqSCuBOkXoCZSbj6l+Wmwwa1?=
 =?us-ascii?Q?s8cC9ETtm0UUamVGSvwlyNY/cLJ3/juPaekCXQ9UiMcc6TiePUwYHA1Vmt8G?=
 =?us-ascii?Q?9OfCxNQd3NVs4yzun6GH/Kuq+q3HckbcDahgFSYb14R+Gy/vaGF+mq4xWxcs?=
 =?us-ascii?Q?elJCwu/V7jCV+TlANxgw35sUOVyxuCye6j7H4rlu0DKNjI/n864RWkYFn+6U?=
 =?us-ascii?Q?MKQqARWkkP8D3cT4yFju/ZkS4DzmTAY6JS9GV3keuzehZOJaD/hh4KfWDDku?=
 =?us-ascii?Q?P6iCROgU1r5buwb3fAFSCkcYuH+Odt5CSPXgvXUixC+2i+tokWEaCRGMpit+?=
 =?us-ascii?Q?Ty3Abq5Gxyd9dgVrwn1w5pC0jZRXDprvxcRQPDajCXuyRU15z6301dNJiGlw?=
 =?us-ascii?Q?xNOUAbqzC5ff0XajMhGiTo+ki8qe8P1fMnPeQNCH+Xck42AptDsKXcPjoAVD?=
 =?us-ascii?Q?FOu2uu7OVjkOni8aLsABUqpFttxubCs76tHlmZDIlasJrswfMALimpgb+d7A?=
 =?us-ascii?Q?xitQ6PNWN2/DDLSK/kIpCiVZvwDukOLE7TEDPfxriKoOrBPrU+W9TQjxZsEj?=
 =?us-ascii?Q?2p1ojwPEGKFFQgs8KieoRaKh1LL/FXOe2AdR4/qewulXbaDcNPqzxHFmwxu2?=
 =?us-ascii?Q?2sn1gtTVEhOx+v1sm2g3ytLisMpLaFzcqKNjY+ivm3vUQ+jNvPbuOh6NNVEi?=
 =?us-ascii?Q?8xxoKqPbmeYc+tTQbQ73gxqgoMgN67mevSIXBryNuyRNuA/No8q2aKibNE8k?=
 =?us-ascii?Q?v69DlCDiZI0QKO2/2EuTS/LsJnHUAKKde04LSgeHrC+bhzC1Ienl7Fh8Jouv?=
 =?us-ascii?Q?lm3yECOt2YEGUbevoKgkbEiEe+JFeidJu0r9g4yHLATCt7L3G+fgUmoIejWK?=
 =?us-ascii?Q?E6MTMAqfXrIWGGCaIT7XvG0Rd5QEsS661ZrP2CwCgXooFmGgG4Wp661Ng+E2?=
 =?us-ascii?Q?Q7ENN6/F1R1mO6fQvb5Hx2p+ySJ4mbG4FSPQvXKPQ8LpifkQFnUfRD7f73Vd?=
 =?us-ascii?Q?rfzSyqIUuMeSdKD+b3w/vvoDnGrt6tgglhGOdF2GNjhkKih3ThYVHWKoKtUP?=
 =?us-ascii?Q?wJtDG8B+86/zv0vn/Jk+YBfajfChHBc=3D?=
Content-Type: multipart/alternative;
	boundary="_000_BN7PR04MB44033A7BB6062B16E92E3C1B8B592BN7PR04MB4403namp_"
MIME-Version: 1.0
X-OriginatorOrg: einfochips.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN7PR04MB4403.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d96d518-492c-4eda-cbdb-08df5f5095af
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 10:53:02.2756
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0beb0c35-9cbb-4feb-99e5-589e415c7944
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JrpTbSSZ1GijENT4Yz9RKa5o4mgheV1a3243qfaiO/aztPPJmX2+Lq7q39FuDWSbsQW2mBm7jjWG8Y9zQb+x9l7DdxDpbZcT82JRo1nwtb8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR04MB636233
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:53:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253456

--_000_BN7PR04MB44033A7BB6062B16E92E3C1B8B592BN7PR04MB4403namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi all,

kindly ignore this

Get Outlook for Android<https://aka.ms/AAb9ysg>

________________________________
From: Parth Kansara via openembedded-core <parth.kansara=3Deinfochips.com@l=
ists.openembedded.org>
Sent: Monday, December 21, 2026 2:42:14 pm
To: openembedded-core@lists.openembedded.org <openembedded-core@lists.opene=
mbedded.org>
Subject: [External] [OE-core] [PATCH 2/4] epiphany: Fix for CVE-2026-118598


CAUTION: This email originated from outside of the organization. This messa=
ge might not be safe, use caution in opening it. If in doubt, do not open t=
he attachment nor links in the message.


Pick the patch from [1], also referenced in the NVD report [2].

[1] https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fgit=
lab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fmerge_requests%2F2249&data=3D05%7C02=
%7Cparth.kansara%40einfochips.com%7Cdab0812b0408441a7b8608df5f427fd1%7C0beb=
0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411347254718%7CUnknown%7CTWFpb=
GZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoi=
TWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DrHSZdwRZLXRBsS2s%2FTpKYkldQhD=
iiVvgK90IM9CwPRA%3D&reserved=3D0<https://gitlab.gnome.org/GNOME/epiphany/-/=
merge_requests/2249>
[2] https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fnvd=
.nist.gov%2Fvuln%2Fdetail%2FCVE-2026-118598&data=3D05%7C02%7Cparth.kansara%=
40einfochips.com%7Cdab0812b0408441a7b8608df5f427fd1%7C0beb0c359cbb4feb99e55=
89e415c7944%7C1%7C0%7C639334411347285233%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU=
1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyf=
Q%3D%3D%7C0%7C%7C%7C&sdata=3DOSj3DfddalSOJBvYBMxURtnod4YcbOGR5LiBX39TwGw%3D=
&reserved=3D0<https://nvd.nist.gov/vuln/detail/CVE-2026-118598>

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
 meta/recipes-gnome/epiphany/epiphany_50.6.bb  |  1 +
 .../epiphany/files/CVE-2026-118598.patch      | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch

diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gn=
ome/epiphany/epiphany_50.6.bb
index b392f0070a..42a6bf7879 100644
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
@@ -32,6 +32,7 @@ SRC_URI +=3D "\
            file://distributor.patch \
            file://CVE-2026-18487_p1.patch \
            file://CVE-2026-18487_p2.patch \
+           file://CVE-2026-118598.patch \
            "
 SRC_URI[archive.sha256sum] =3D "458222a8694cfc914e7a2d6de9879067001a8d65e0=
0a907d96112059c67ad446"

diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch b/meta=
/recipes-gnome/epiphany/files/CVE-2026-118598.patch
new file mode 100644
index 0000000000..6bf370e3a8
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch
@@ -0,0 +1,39 @@
+From ef294a0e48c576c285278d0b0dbf5a6de808000d Mon Sep 17 00:00:00 2001
+From: Parth Kansara <parth.kansara@einfochips.com>
+Date: Fri, 18 Dec 2026 12:20:27 +0530
+Subject: [PATCH] ephy-window: Fix condition when saving webcam and microph=
one
+ permissions
+
+set_permission() checked
+EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE directly in an
+else-if clause rather than checking data->permission_type.
+Compare data->permission_type explicitly against
+EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE.
+
+CVE: CVE-2026-118598
+Upstream-Status: Backport [https://nam04.safelinks.protection.outlook.com/=
?url=3Dhttps%3A%2F%2Fgithub.com%2FGNOME%2Fepiphany%2Fcommit%2F480c364890a99=
6d893369b8e09e42e706140fc9e&data=3D05%7C02%7Cparth.kansara%40einfochips.com=
%7Cdab0812b0408441a7b8608df5f427fd1%7C0beb0c359cbb4feb99e5589e415c7944%7C1%=
7C0%7C639334411347310124%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIl=
YiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7=
C%7C&sdata=3DIp9GiVVBR%2BtFtcTBAukUzdmsJ0E%2F2Rbezm%2FFDf21WSY%3D&reserved=
=3D0<https://github.com/GNOME/epiphany/commit/480c364890a996d893369b8e09e42=
e706140fc9e>]
+
+Fixes: https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2=
Fgitlab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fwork_items%2F2976&data=3D05%7C02=
%7Cparth.kansara%40einfochips.com%7Cdab0812b0408441a7b8608df5f427fd1%7C0beb=
0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411347334836%7CUnknown%7CTWFpb=
GZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoi=
TWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3D9uDHiGhJFMVqeIftlQ05bQUvm6Hnm=
uoMWJYg%2Ffax3BA%3D&reserved=3D0<https://gitlab.gnome.org/GNOME/epiphany/-/=
work_items/2976>
+Part-of: <https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2=
F%2Fgitlab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fmerge_requests%2F2249&data=3D=
05%7C02%7Cparth.kansara%40einfochips.com%7Cdab0812b0408441a7b8608df5f427fd1=
%7C0beb0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411347359643%7CUnknown%=
7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsI=
kFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DZY9PsSamcjdyFD3j41e75t=
Oc7arKx00I1P0Hi9l5jyU%3D&reserved=3D0<https://gitlab.gnome.org/GNOME/epipha=
ny/-/merge_requests/2249>>
+(cherry picked from commit 480c364890a996d893369b8e09e42e706140fc9e)
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ src/ephy-window.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/ephy-window.c b/src/ephy-window.c
+index a5a539475..8c08c9041 100644
+--- a/src/ephy-window.c
++++ b/src/ephy-window.c
+@@ -3121,7 +3121,7 @@ set_permission (EphyPermissionRequestData *data,
+                                              data->permission_type, data-=
>origin,
+                                              response ? EPHY_PERMISSION_P=
ERMIT
+                                                       : EPHY_PERMISSION_D=
ENY);
+-  } else if (EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE) {
++  } else if (data->permission_type =3D=3D EPHY_PERMISSION_TYPE_ACCESS_WEB=
CAM_AND_MICROPHONE) {
+     ephy_permissions_manager_set_permission (permissions_manager,
+                                              EPHY_PERMISSION_TYPE_ACCESS_=
WEBCAM,
+                                              data->origin,
+--
+2.43.0
+
--
2.43.0



--_000_BN7PR04MB44033A7BB6062B16E92E3C1B8B592BN7PR04MB4403namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body>
<div dir=3D"auto" style=3D"font-family: Aptos, Aptos_MSFontService, -apple-=
system, Roboto, Arial, Helvetica, sans-serif; font-size: 12pt; color: rgb(3=
3, 33, 33);">
Hi all,</div>
<div dir=3D"auto" style=3D"font-family: Aptos, Aptos_MSFontService, -apple-=
system, Roboto, Arial, Helvetica, sans-serif; font-size: 12pt; color: rgb(3=
3, 33, 33);">
<br>
</div>
<div style=3D"font-family: Aptos, Aptos_MSFontService, -apple-system, Robot=
o, Arial, Helvetica, sans-serif; font-size: 12pt; color: rgb(33, 33, 33);" =
dir=3D"auto">
kindly ignore this</div>
<div id=3D"ms-outlook-mobile-body-separator-line" data-applydefaultfontstyl=
es=3D"true" style=3D"font-family: Aptos, Aptos_MSFontService, -apple-system=
, Roboto, Arial, Helvetica, sans-serif; font-size: 12pt;" dir=3D"auto">
<div dir=3D"auto" style=3D"font-family: Aptos, Aptos_MSFontService, -apple-=
system, Roboto, Arial, Helvetica, sans-serif; font-size: 12pt;">
<br>
</div>
</div>
<div style=3D"font-family: Aptos, Aptos_MSFontService, -apple-system, Robot=
o, Arial, Helvetica, sans-serif; font-size: 12pt; color: rgb(33, 33, 33);" =
id=3D"ms-outlook-mobile-signature" dir=3D"auto">
<span style=3D"font-family: Aptos, Aptos_MSFontService, -apple-system, Robo=
to, Arial, Helvetica, sans-serif; font-size: 12pt; color: rgb(33, 33, 33);"=
>Get
</span><span style=3D"font-family: Aptos, Aptos_MSFontService, -apple-syste=
m, Roboto, Arial, Helvetica, sans-serif; font-size: 12pt;"><a href=3D"https=
://aka.ms/AAb9ysg">Outlook for Android</a></span></div>
<div dir=3D"auto" id=3D"mail-editor-reference-message-container" class=3D""=
><br>
<hr style=3D"display:inline-block;width:98%">
<div id=3D"divRplyFwdMsg" style=3D"font-size: 11pt;"><strong>From:</strong>=
 Parth Kansara via openembedded-core &lt;parth.kansara=3Deinfochips.com@lis=
ts.openembedded.org&gt;<br>
<strong>Sent:</strong> Monday, December 21, 2026 2:42:14 pm<br>
<strong>To:</strong> openembedded-core@lists.openembedded.org &lt;openembed=
ded-core@lists.openembedded.org&gt;<br>
<strong>Subject:</strong> [External] [OE-core] [PATCH 2/4] epiphany: Fix fo=
r CVE-2026-118598<br>
</div>
<br>
<meta name=3D"Generator" content=3D"Microsoft Exchange Server">
<!-- converted from text --><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText"><br>
CAUTION: This email originated from outside of the organization. This messa=
ge might not be safe, use caution in opening it. If in doubt, do not open t=
he attachment nor links in the message.<br>
<br>
<br>
Pick the patch from [1], also referenced in the NVD report [2].<br>
<br>
[1] <a href=3D"https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/224=
9">https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fgitl=
ab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fmerge_requests%2F2249&amp;data=3D05%7=
C02%7Cparth.kansara%40einfochips.com%7Cdab0812b0408441a7b8608df5f427fd1%7C0=
beb0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411347254718%7CUnknown%7CTW=
FpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOI=
joiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DrHSZdwRZLXRBsS2s%2FTpK=
YkldQhDiiVvgK90IM9CwPRA%3D&amp;reserved=3D0</a><br>
[2] <a href=3D"https://nvd.nist.gov/vuln/detail/CVE-2026-118598">https://na=
m04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fnvd.nist.gov%2Fvu=
ln%2Fdetail%2FCVE-2026-118598&amp;data=3D05%7C02%7Cparth.kansara%40einfochi=
ps.com%7Cdab0812b0408441a7b8608df5f427fd1%7C0beb0c359cbb4feb99e5589e415c794=
4%7C1%7C0%7C639334411347285233%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRy=
dWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C=
0%7C%7C%7C&amp;sdata=3DOSj3DfddalSOJBvYBMxURtnod4YcbOGR5LiBX39TwGw%3D&amp;r=
eserved=3D0</a><br>
<br>
Signed-off-by: Parth Kansara &lt;parth.kansara@einfochips.com&gt;<br>
---<br>
&nbsp;meta/recipes-gnome/epiphany/epiphany_50.6.bb&nbsp; |&nbsp; 1 +<br>
&nbsp;.../epiphany/files/CVE-2026-118598.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
; | 39 +++++++++++++++++++<br>
&nbsp;2 files changed, 40 insertions(+)<br>
&nbsp;create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-118598.=
patch<br>
<br>
diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gn=
ome/epiphany/epiphany_50.6.bb<br>
index b392f0070a..42a6bf7879 100644<br>
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb<br>
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb<br>
@@ -32,6 +32,7 @@ SRC_URI +=3D &quot;\<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=
=3D"file://distributor.patch">file://distributor.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=
=3D"file://CVE-2026-18487_p1.patch">file://CVE-2026-18487_p1.patch</a> \<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=
=3D"file://CVE-2026-18487_p2.patch">file://CVE-2026-18487_p2.patch</a> \<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"fi=
le://CVE-2026-118598.patch">file://CVE-2026-118598.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;<b=
r>
&nbsp;SRC_URI[archive.sha256sum] =3D &quot;458222a8694cfc914e7a2d6de9879067=
001a8d65e00a907d96112059c67ad446&quot;<br>
<br>
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch b/meta=
/recipes-gnome/epiphany/files/CVE-2026-118598.patch<br>
new file mode 100644<br>
index 0000000000..6bf370e3a8<br>
--- /dev/null<br>
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch<br>
@@ -0,0 +1,39 @@<br>
+From ef294a0e48c576c285278d0b0dbf5a6de808000d Mon Sep 17 00:00:00 2001<br>
+From: Parth Kansara &lt;parth.kansara@einfochips.com&gt;<br>
+Date: Fri, 18 Dec 2026 12:20:27 +0530<br>
+Subject: [PATCH] ephy-window: Fix condition when saving webcam and microph=
one<br>
+ permissions<br>
+<br>
+set_permission() checked<br>
+EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE directly in an<br>
+else-if clause rather than checking data-&gt;permission_type.<br>
+Compare data-&gt;permission_type explicitly against<br>
+EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE.<br>
+<br>
+CVE: CVE-2026-118598<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/GNOME/epiphany/co=
mmit/480c364890a996d893369b8e09e42e706140fc9e">https://nam04.safelinks.prot=
ection.outlook.com/?url=3Dhttps%3A%2F%2Fgithub.com%2FGNOME%2Fepiphany%2Fcom=
mit%2F480c364890a996d893369b8e09e42e706140fc9e&amp;data=3D05%7C02%7Cparth.k=
ansara%40einfochips.com%7Cdab0812b0408441a7b8608df5f427fd1%7C0beb0c359cbb4f=
eb99e5589e415c7944%7C1%7C0%7C639334411347310124%7CUnknown%7CTWFpbGZsb3d8eyJ=
FbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIl=
dUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DIp9GiVVBR%2BtFtcTBAukUzdmsJ0E%2F2Rb=
ezm%2FFDf21WSY%3D&amp;reserved=3D0</a>]<br>
+<br>
+Fixes: <a href=3D"https://gitlab.gnome.org/GNOME/epiphany/-/work_items/297=
6">https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fgitl=
ab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fwork_items%2F2976&amp;data=3D05%7C02%=
7Cparth.kansara%40einfochips.com%7Cdab0812b0408441a7b8608df5f427fd1%7C0beb0=
c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411347334836%7CUnknown%7CTWFpbG=
Zsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiT=
WFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3D9uDHiGhJFMVqeIftlQ05bQUvm6=
HnmuoMWJYg%2Ffax3BA%3D&amp;reserved=3D0</a><br>
+Part-of: &lt;<a href=3D"https://gitlab.gnome.org/GNOME/epiphany/-/merge_re=
quests/2249">https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A=
%2F%2Fgitlab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fmerge_requests%2F2249&amp;d=
ata=3D05%7C02%7Cparth.kansara%40einfochips.com%7Cdab0812b0408441a7b8608df5f=
427fd1%7C0beb0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411347359643%7CUn=
known%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4=
zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DZY9PsSamcjdy=
FD3j41e75tOc7arKx00I1P0Hi9l5jyU%3D&amp;reserved=3D0</a>&gt;<br>
+(cherry picked from commit 480c364890a996d893369b8e09e42e706140fc9e)<br>
+Signed-off-by: Parth Kansara &lt;parth.kansara@einfochips.com&gt;<br>
+---<br>
+ src/ephy-window.c | 2 +-<br>
+ 1 file changed, 1 insertion(+), 1 deletion(-)<br>
+<br>
+diff --git a/src/ephy-window.c b/src/ephy-window.c<br>
+index a5a539475..8c08c9041 100644<br>
+--- a/src/ephy-window.c<br>
++++ b/src/ephy-window.c<br>
+@@ -3121,7 +3121,7 @@ set_permission (EphyPermissionRequestData *data,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; data-&gt;permission_type, da=
ta-&gt;origin,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; response ? EPHY_PERMISSION_P=
ERMIT<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp; : EPHY_PERMISSION_DENY);<br>
+-&nbsp; } else if (EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE) {<br=
>
++&nbsp; } else if (data-&gt;permission_type =3D=3D EPHY_PERMISSION_TYPE_AC=
CESS_WEBCAM_AND_MICROPHONE) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ephy_permissions_manager_set_permission (permissi=
ons_manager,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; EPHY_PERMISSION_TYPE_ACCESS_=
WEBCAM,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; data-&gt;origin,<br>
+--<br>
+2.43.0<br>
+<br>
--<br>
2.43.0<br>
<br>
</div>
</span></font><br>
</div>
</body>
</html>

--_000_BN7PR04MB44033A7BB6062B16E92E3C1B8B592BN7PR04MB4403namp_--
