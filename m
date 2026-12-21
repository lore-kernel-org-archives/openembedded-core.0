Received: from PH8PR06CU001.outbound.protection.outlook.com (PH8PR06CU001.outbound.protection.outlook.com [40.107.209.32])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47842.1797850400918059290
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:53:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@einfochips.com header.s=selector1 header.b=HQ0dSF78;
 spf=pass (domain: einfochips.com, ip: 40.107.209.32, mailfrom: parth.kansara@einfochips.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m0UkTj0o9SaqEubo8Ze6leu5iDH6IiagT4XuI6SGMqDXpJScnFiAoJwg1ZR/9ygEdWIpnuLYBC5YBGdwCWwpgkwzqmZ+nQx3ei+zSSthxaiM9FsGsIAQuavx1jXoZD34s/Zgn6CizLqGtTD0CSA7WXp6VsI0HCvrHR4jrb7L2xZ7aGFn+Tq05bfzbU3YQ6+d6S9U6G4I/cziLF253tO4pHVw42mJR7kwD3HYQKkF+iHKK9OzU+bzmC8BNtTtXHPAawYlp9DJaA1cUt+KPytSnEDA7nSpq6zr8phYwcnsmQX2IGivjU09RAViFvZk8I5EuO1qu5W44kNYRn1bRffxEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UziFh51ZkSs8gDzOjM7v/L9Z0MKJkTDjmp2/FS2r3/E=;
 b=PQdv++j4r6xpCVuq+w/KnB7iUGphM7yDQMQ1yhds+jojYvn0OGkWi3W3viYa4rkOMme7imuva/xN4Uw15LJ/GAgUBgqVrwCZk/xMD87gU1/U/Yps7Vgp+Mo0z4KbhtfGlMM/s/0P00FzMGceR4aNM4n6K22/4YhmCzQqaEqFXgm5stjKgDjOc+6UUoHddDdEFdDHzaijoWwDH7xovqM0UFdwpuwHKl0alUKth4VipWrpfSlwGVhqNsnSh4zdz1OLFRp7Q3+NbVQSg2v3ibfKMCaQ4AUibD+5eC2x/6bEdrd6XjH/3XRcVGB+FQsd+bSYe3gowPYRG/0n+JDcW4Rfmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=einfochips.com; dmarc=pass action=none
 header.from=einfochips.com; dkim=pass header.d=einfochips.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=einfochips.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UziFh51ZkSs8gDzOjM7v/L9Z0MKJkTDjmp2/FS2r3/E=;
 b=HQ0dSF780A3e8yIV1k1Y4FyUePzjQUD4+tXF2xvelGcwWrldMsnOXHwDzqzb36rj7cH9mRPgkuWeNRIGVQxWxIROuq1/tL6E5HZqLVLqryLZr+4gf4M6s4D6eaaOieb3Sb0d6UJsaAXVYuTnneGZzCQ75HQfN/QWSuPetfoXkIM=
Received: from BN7PR04MB4403.namprd04.prod.outlook.com (2603:10b6:406:f2::11)
 by SA0PR04MB636233.namprd04.prod.outlook.com (2603:10b6:806:ff::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:53:19 +0000
Received: from BN7PR04MB4403.namprd04.prod.outlook.com
 ([fe80::c1b2:5b80:942b:b28a]) by BN7PR04MB4403.namprd04.prod.outlook.com
 ([fe80::c1b2:5b80:942b:b28a%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:53:18 +0000
From: Parth Kansara <Parth.Kansara@einfochips.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Parth Kansara
	<Parth.Kansara@einfochips.com>
Subject: Re: [External] [OE-core] [PATCH 1/4] epiphany: Fix for CVE-2026-18487
Thread-Topic: [External] [OE-core] [PATCH 1/4] epiphany: Fix for
 CVE-2026-18487
Thread-Index: AQHdkStapflyElVULEOLRcisrTgZLLdnUJgZ
Date: Mon, 21 Dec 2026 10:53:18 +0000
Message-ID: <BN7PR04MB4403710EEC5ECF9EC45757FF8B592@BN7PR04MB4403.namprd04.prod.outlook.com>
References: <18F339E260D5E431.1166444@lists.openembedded.org>
In-Reply-To: <18F339E260D5E431.1166444@lists.openembedded.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_Enabled=True;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_SiteId=0beb0c35-9cbb-4feb-99e5-589e415c7944;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_SetDate=2026-12-21T10:53:09.8645603Z;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_Name=879e395e-e3b5-421f-8616-70a10f9451af;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_ContentBits=0;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_Method=Standard
x-ms-reactions: allow
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=einfochips.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN7PR04MB4403:EE_|SA0PR04MB636233:EE_
x-ms-office365-filtering-correlation-id: abd2bb7b-9e2a-4633-03e9-08df5f509f9a
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|6133799003|38070700021|55112099003|18002099003|22082099003|10067099003|8096899003|4133799003|261021121427099003|261009223027099003|261021130227099003|261021135927099003|261021123027099003|261021133027099003|261022115727099003|261022075727099003|261026135527099003|261026130827099003|261022113327099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|11063799006|5023799004|56012099006|260925022911599003|260925021311599003|260925021911599003|13003099007;
x-microsoft-antispam-message-info: 5MeKf9a2mbK0qE3/KUssRQK79a1N7195LxVI4GlYslOpNWACOAeMxjDtx0jeUKqt2XwRkJNGCpRmbUeKflutzE76Ooj5bnXzUxDhSkwkxmlhC6P/1Xd7LF99Nd9ILbiAd0pizs8GddKwOiuyk91lxtsIBxhIPqAn/EdqBbtkyqaEzQVSd5tg9QuN/grmMJ7rERcy3nclL3hSGxPiTsozYoAa7P9O1eN4ecB9QRa9k0489U4nu+wHCezfFlwZ5g3quwkZYe5ehOGwCvO4Z7MehjH0dQECnwD3LsDwLQ2P4bLvKjpp7o2uc6pK79ldCYZFR3GH+h/sKJzUQljvltn0HZUbc9vp2MJLra3mUvjcOu2Ysh7n02kZ8h994YhIWNOPpbqm/YBEQjyCEV73rDTjpL9FFaiyYLi2J+9ip/b4OZEyx8vmJaTojklWyZK4nl174H/QfeuegPmTw4suvXP3qtcE8xs//8qHctTp8NZDMyKLMQwsGhCQhvTNNC+ApKo0YAK7u2aOmlQ6Pbl3c9DLYujKwKZ9haf/vjTTXAVouux5DRo1F4HGmBuZ+vAQTLucwk7nm6I0SGKwbBubxBcmPa0AZR7uzbY3oNrTdCtMuG/TAxV2X4t7A2nhlLYisf8QBS0FiSId3p464VfABpSgqETt9jlRkzrAv+loQ9j+ZS4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN7PR04MB4403.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(6133799003)(38070700021)(55112099003)(18002099003)(22082099003)(10067099003)(8096899003)(4133799003)(261021121427099003)(261009223027099003)(261021130227099003)(261021135927099003)(261021123027099003)(261021133027099003)(261022115727099003)(261022075727099003)(261026135527099003)(261026130827099003)(261022113327099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(11063799006)(5023799004)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(13003099007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?C/+NqEHd64U+yypGBt6bEmE9jAvBH5c3cCNn9PsbpHsqoD8IBDphkCGkkrdK?=
 =?us-ascii?Q?xIJ6HziQfgCh4rKe9ULQjWAac+I/l9TFHfqB8Dgah92MpQP1QMxGsjIe6u+m?=
 =?us-ascii?Q?X7sWGhJPlHaTYZGc1ozDEhfTgxaUlBjjzYO2uovN4lJ2RecckFNHr/i7zjuS?=
 =?us-ascii?Q?NgUfE2870VB6J833shBB1hOC4wuvx38GD+/qo0HwOrvop4kpNhyCmVcD94nc?=
 =?us-ascii?Q?4JbH/k8j+idGx3LpzufxSQ80a66LmoP+38+/i1yusWV5Gh/V6yfo7Ntm8KtB?=
 =?us-ascii?Q?+DOxlaGbUJyOqZunT7433ZAeBeH1loscwazp8Bca3+CkDm4H4Wn/OzT2FkrT?=
 =?us-ascii?Q?ZZy1lUTmoABkodyzyFC1B+Hv3Uhg5a+fOf8drvleDnBgZ3PIqVWNGB2QlkSB?=
 =?us-ascii?Q?zGkFVoKeAuQ0uHe/0iS+dYhNlfutUrqXjG7HjmVjCMi0VUgEu8cgETOGjKWc?=
 =?us-ascii?Q?PMbBmU3g2b69hOmC7N8CcMuQgKz0u7l2FfNMPU66mW4Eje//7i3J32lqetEM?=
 =?us-ascii?Q?XbgicRKdmNhFhLycaT956OYJMSyUqh/gZ/bsHHeXl5CUqeBozEGeu0Q+Teg5?=
 =?us-ascii?Q?HfP1T9IX9FNWjCT9Ynu6NnxQr1JTp0oE0Bqgs1NYNzR6peS2P2xsOrZSJyBk?=
 =?us-ascii?Q?jfJKMpWmxUQ4bkNADb8luzfsj7WtWxh3dEjw42UkQyw+Zlpg6yYZ+SlOiPpc?=
 =?us-ascii?Q?wJCs2i2bkDs5Zep9ZwyrAUmTMrzMIGm3hVZfnCQTG/5L4MPp4ZvCman8oJ0b?=
 =?us-ascii?Q?ZUrsKIUbkH91QppJaW+os4EzzGLVdQ6iVLeKfuPrn722nYwOYSIqfZqlQ6Zx?=
 =?us-ascii?Q?eZee9Ui+2AqZgKnXxhvsxQyaElWUceJ8wKsklb7liwMb2VDSP5WZp4uGyYuW?=
 =?us-ascii?Q?Mi+kPaulaZQstMXhc02nHZjGQ7XY7Z55nVMzY/Qu6rJWgR3nEJrcQg0ueyzH?=
 =?us-ascii?Q?JhoJF+MFtOAXZ7pGH0CbyJNuLsipBN9LWhf3VAAhL0HqtTfZUvnL99d0Fohq?=
 =?us-ascii?Q?z59FktMx1H0ZRM31px2btYio2L+sRPNA4ovW+1W12pSDGNd6gd943anTwNn9?=
 =?us-ascii?Q?+jea0e3dOyVGYy8U1pJb5o2NOJe67rVkwo3UVjJ0xDa4ofbAHJhriplEQkKh?=
 =?us-ascii?Q?naJ9M95l3AJNKPYYlSG+3X2TNlQ9nKy3niUWk+PqbqK3VTDuEmEW0aQmIuVV?=
 =?us-ascii?Q?e6jN2Qpf1ZB7WYz+3NR8pEWOUuxzsXewpC0xhYXWEX91aqpHMjdGgvt1QtCE?=
 =?us-ascii?Q?jKzDpD94+VIzU2JhuJsWgWuQNysPY1wdXt0z6FJmreO0n7euqCa2UGdAeLz/?=
 =?us-ascii?Q?XCyWixvpi+R+IrsD2Js91LRCbHsW9OGNtdtrhsW/37UTjdZebkV2GfFPPbv/?=
 =?us-ascii?Q?tQHg8NS2M2VlLkwkZsp0VlNYRJta5FmIkvI0ec1StLZ7wzFu6uFt4yxAx7dS?=
 =?us-ascii?Q?iwc9NVR2cUhud2AGIuHPY+jRXHUMBG714dJbwMuyygYNY6ztyyhN/UpSoRCT?=
 =?us-ascii?Q?nKKhIVtppiScypkSIpmS7WFPCSSBS5bQq89FITaWl3dTlKEag7GULGuxNXyE?=
 =?us-ascii?Q?K53g5zKQZu6ZQkbdWviQ1xxE9SP8oq3I7c8AH4SeBvcaW/fYHUoTVDqdqXMc?=
 =?us-ascii?Q?GDNDw5lNKlBvAlldDyV3mixS6DIOcWq6aJK2skIMx3+iQHwShffCHXcqVQm7?=
 =?us-ascii?Q?gP3UX/Czy2O4QYBKni10QeTxUOLPW7sIjaaPRfvAkAn7ClGt9jXH8BxJZ+Da?=
 =?us-ascii?Q?Z7ktfdYim0ZFAqooLOqBR+cMWTSI3OhDqq8JtHiCvppkwip+gpxn?=
Content-Type: multipart/alternative;
	boundary="_000_BN7PR04MB4403710EEC5ECF9EC45757FF8B592BN7PR04MB4403namp_"
MIME-Version: 1.0
X-OriginatorOrg: einfochips.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN7PR04MB4403.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: abd2bb7b-9e2a-4633-03e9-08df5f509f9a
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 10:53:18.9006
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0beb0c35-9cbb-4feb-99e5-589e415c7944
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +BzjicR+6E9iDpWbl0tiZofgv5LE/q/BAlN0Lw2p/jEGH/4KqfduCZc3nVVw4tzgrbzCu9filos1I4y3YFEXsg2J6r1qoGBr/D5UnFGtxnw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR04MB636233
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:53:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253457

--_000_BN7PR04MB4403710EEC5ECF9EC45757FF8B592BN7PR04MB4403namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi all,

kindly ignore this

Get Outlook for Android<https://aka.ms/AAb9ysg>
________________________________
From: Parth Kansara via openembedded-core <parth.kansara=3Deinfochips.com@l=
ists.openembedded.org>
Sent: Monday, 21 December 2026 14:41:57
To: openembedded-core@lists.openembedded.org <openembedded-core@lists.opene=
mbedded.org>
Subject: [External] [OE-core] [PATCH 1/4] epiphany: Fix for CVE-2026-18487

[You don't often get email from parth.kansara=3Deinfochips.com@lists.openem=
bedded.org. Learn why this is important at https://aka.ms/LearnAboutSenderI=
dentification ]

CAUTION: This email originated from outside of the organization. This messa=
ge might not be safe, use caution in opening it. If in doubt, do not open t=
he attachment nor links in the message.


Pick the patch from [1], also referenced in the NVD report [2].

[1] https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fgit=
lab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fmerge_requests%2F2245&data=3D05%7C02=
%7Cparth.kansara%40einfochips.com%7C441aa3da2a1c406c881108df5f427aed%7C0beb=
0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411272042162%7CUnknown%7CTWFpb=
GZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoi=
TWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DHH9NUkd2zbX2emT9fvXH7EzkW69ZA=
CQ2FxBeKoiXRZU%3D&reserved=3D0<https://gitlab.gnome.org/GNOME/epiphany/-/me=
rge_requests/2245>
[2] https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fnvd=
.nist.gov%2Fvuln%2Fdetail%2FCVE-2026-18487&data=3D05%7C02%7Cparth.kansara%4=
0einfochips.com%7C441aa3da2a1c406c881108df5f427aed%7C0beb0c359cbb4feb99e558=
9e415c7944%7C1%7C0%7C639334411272073114%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1=
hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ=
%3D%3D%7C0%7C%7C%7C&sdata=3DtWgA9hxeRyblnQtGCaaOUHNU4gw%2FQMNpHZHRTpsa44g%3=
D&reserved=3D0<https://nvd.nist.gov/vuln/detail/CVE-2026-18487>

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
 meta/recipes-gnome/epiphany/epiphany_50.6.bb  |   2 +
 .../epiphany/files/CVE-2026-18487_p1.patch    | 260 ++++++++++++++++++
 .../epiphany/files/CVE-2026-18487_p2.patch    | 113 ++++++++
 3 files changed, 375 insertions(+)
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-18487_p1.pat=
ch
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-18487_p2.pat=
ch

diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gn=
ome/epiphany/epiphany_50.6.bb
index ad0fad1a65..b392f0070a 100644
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
@@ -30,6 +30,8 @@ SRC_URI +=3D "\
            file://0002-help-meson.build-disable-the-use-of-yelp.patch \
            file://migrator.patch \
            file://distributor.patch \
+           file://CVE-2026-18487_p1.patch \
+           file://CVE-2026-18487_p2.patch \
            "
 SRC_URI[archive.sha256sum] =3D "458222a8694cfc914e7a2d6de9879067001a8d65e0=
0a907d96112059c67ad446"

diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-18487_p1.patch b/me=
ta/recipes-gnome/epiphany/files/CVE-2026-18487_p1.patch
new file mode 100644
index 0000000000..45da355044
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-18487_p1.patch
@@ -0,0 +1,260 @@
+From 0818a34578964163902a406c0de648894bb4fb53 Mon Sep 17 00:00:00 2001
+From: Michael Catanzaro <mcatanzaro@gnome.org>
+Date: Wed, 21 Oct 2026 18:20:41 -0500
+Subject: [PATCH 1/2] web-view: register main world message handlers when
+ LOAD_COMMITTED
+
+When registering the message handler immediately before the next page
+load, we allow a tiny race window where untrusted web content is able to
+access it for a few milliseconds. Oops. Instead, let's wait until the
+next load has been committed.
+
+Fixes #2978
+
+CVE: CVE-2026-18487
+Upstream-Status: Backport [https://nam04.safelinks.protection.outlook.com/=
?url=3Dhttps%3A%2F%2Fgithub.com%2FGNOME%2Fepiphany%2Fcommit%2F0b9a28d4f2789=
3bf820562d4fc669d203c204077&data=3D05%7C02%7Cparth.kansara%40einfochips.com=
%7C441aa3da2a1c406c881108df5f427aed%7C0beb0c359cbb4feb99e5589e415c7944%7C1%=
7C0%7C639334411272097654%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIl=
YiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7=
C%7C&sdata=3DxJZ0xWid%2BilmYgIfJIdEhbSmB%2FKJU3XT4ExdeoOhApA%3D&reserved=3D=
0<https://github.com/GNOME/epiphany/commit/0b9a28d4f27893bf820562d4fc669d20=
3c204077>]
+
+Part-of: <https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2=
F%2Fgitlab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fmerge_requests%2F2245&data=3D=
05%7C02%7Cparth.kansara%40einfochips.com%7C441aa3da2a1c406c881108df5f427aed=
%7C0beb0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411272125056%7CUnknown%=
7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsI=
kFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3Drro%2BMC%2FL2kTb3L0ndv=
jIxwOce7sJjsTxFe96%2Fq%2FDCIA%3D&reserved=3D0<https://gitlab.gnome.org/GNOM=
E/epiphany/-/merge_requests/2245>>
+(cherry picked from commit 0b9a28d4f27893bf820562d4fc669d203c204077)
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ embed/ephy-about-handler.c |  6 +--
+ embed/ephy-web-view.c      | 92 ++++++++++++++++++++++++++------------
+ embed/ephy-web-view.h      | 10 +----
+ 3 files changed, 68 insertions(+), 40 deletions(-)
+
+diff --git a/embed/ephy-about-handler.c b/embed/ephy-about-handler.c
+index a51550685..be249c2c3 100644
+--- a/embed/ephy-about-handler.c
++++ b/embed/ephy-about-handler.c
+@@ -246,13 +246,13 @@ handle_applications_finished_cb (EphyAboutHandler   =
    *handler,
+                                  GAsyncResult           *result,
+                                  WebKitURISchemeRequest *request)
+ {
+-  WebKitWebView *view;
++  WebKitWebView *view =3D webkit_uri_scheme_request_get_web_view (request=
);
+   GString *data_str;
+   gsize data_length;
+   GList *applications, *p;
+
+-  view =3D webkit_uri_scheme_request_get_web_view (request);
+-  ephy_web_view_register_message_handler (EPHY_WEB_VIEW (view), EPHY_WEB_=
VIEW_ABOUT_APPS_MESSAGE_HANDLER, EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR=
_CURRENT_PAGE);
++  /* The load has started, but has not been committed yet, so it's not to=
o late to register. */
++  ephy_web_view_register_message_handler_for_next_load (EPHY_WEB_VIEW (vi=
ew), EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER);
+
+   data_str =3D g_string_new (NULL);
+   applications =3D g_task_propagate_pointer (G_TASK (result), NULL);
+diff --git a/embed/ephy-web-view.c b/embed/ephy-web-view.c
+index 70c4bbc74..2d35f8f70 100644
+--- a/embed/ephy-web-view.c
++++ b/embed/ephy-web-view.c
+@@ -127,8 +127,8 @@ struct _EphyWebView {
+
+   EphyWebViewErrorPage error_page;
+
+-  EphyWebViewMessageHandler message_handlers_to_unregister;
+-  gboolean just_registered_message_handlers;
++  EphyWebViewMessageHandler message_handlers_to_register;
++  EphyWebViewMessageHandler registered_message_handlers;
+
+   guint unresponsive_process_timeout_id;
+
+@@ -1343,12 +1343,9 @@ about_apps_message_received_cb (WebKitUserContentMa=
nager *ucm,
+ }
+
+ void
+-ephy_web_view_register_message_handler (EphyWebView                    *v=
iew,
+-                                        EphyWebViewMessageHandler       h=
andler,
+-                                        EphyWebViewMessageHandlerScope  s=
cope)
++ephy_web_view_register_message_handler_for_next_load (EphyWebView        =
       *view,
++                                                      EphyWebViewMessageH=
andler  handler)
+ {
+-  WebKitUserContentManager *ucm =3D webkit_web_view_get_user_content_mana=
ger (WEBKIT_WEB_VIEW (view));
+-
+   /* Use this function to temporarily register message handlers in the ma=
in
+    * script world so they are accessible to Epiphany's internal web conte=
nt. Use
+    * main world message handlers only for internal Epiphany pages. They s=
hould
+@@ -1360,20 +1357,27 @@ ephy_web_view_register_message_handler (EphyWebVie=
w                    *view,
+    * WebKitUserContentManager is shared between many WebKitWebViews and t=
he
+    * callback will execute for every view.
+    *
++   * We always delay registration until the next load is committed, to av=
oid
++   * opening a race window where web content can access the message handl=
er.
++   *
+    * Message handlers registered here will be unregistered when starting =
a new
+-   * load unless ephy_web_view_register_message_handler() has been called=
 again.
+-   * That is, it's possible for them to "stack" by loading different page=
s
+-   * in succession without loading any pages that do not use message hand=
lers.
+-   * This should be fine, although there is theoretical abuse potential i=
n
+-   * unrealistic scenarios if there are XSS vulnerabilities in internal p=
ages.
++   * load.
+    */
+
+-  if (scope =3D=3D EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_LOAD)
+-    view->just_registered_message_handlers =3D TRUE;
++  view->message_handlers_to_register |=3D handler;
++}
++
++static void
++register_message_handler (EphyWebView               *view,
++                          EphyWebViewMessageHandler  handler)
++{
++  WebKitUserContentManager *ucm =3D webkit_web_view_get_user_content_mana=
ger (WEBKIT_WEB_VIEW (view));
+
+-  if (view->message_handlers_to_unregister & handler)
++  if (view->registered_message_handlers & handler)
+     return;
+
++  view->registered_message_handlers |=3D handler;
++
+   switch (handler) {
+     case EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER:
+       webkit_user_content_manager_register_script_message_handler (ucm, "=
tlsErrorPage", NULL);
+@@ -1394,8 +1398,27 @@ ephy_web_view_register_message_handler (EphyWebView=
                    *view,
+                                view, 0);
+       break;
+   }
++}
++
++static void
++register_pending_message_handlers (EphyWebView *view)
++{
++  if (view->message_handlers_to_register & EPHY_WEB_VIEW_TLS_ERROR_PAGE_M=
ESSAGE_HANDLER)
++    register_message_handler (view, EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_=
HANDLER);
++
++  if (view->message_handlers_to_register & EPHY_WEB_VIEW_RELOAD_PAGE_MESS=
AGE_HANDLER)
++    register_message_handler (view, EPHY_WEB_VIEW_RELOAD_PAGE_MESSAGE_HAN=
DLER);
++
++  if (view->message_handlers_to_register & EPHY_WEB_VIEW_ABOUT_APPS_MESSA=
GE_HANDLER)
++    register_message_handler (view, EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HAND=
LER);
+
+-  view->message_handlers_to_unregister |=3D handler;
++  view->message_handlers_to_register =3D 0;
++}
++
++static void
++unregister_pending_message_handlers (EphyWebView *view)
++{
++  view->message_handlers_to_register =3D 0;
+ }
+
+ static void
+@@ -1403,22 +1426,22 @@ unregister_message_handlers (EphyWebView *view)
+ {
+   WebKitUserContentManager *ucm =3D webkit_web_view_get_user_content_mana=
ger (WEBKIT_WEB_VIEW (view));
+
+-  if (view->message_handlers_to_unregister & EPHY_WEB_VIEW_TLS_ERROR_PAGE=
_MESSAGE_HANDLER) {
++  if (view->registered_message_handlers & EPHY_WEB_VIEW_TLS_ERROR_PAGE_ME=
SSAGE_HANDLER) {
+     webkit_user_content_manager_unregister_script_message_handler (ucm, "=
tlsErrorPage", NULL);
+     g_signal_handlers_disconnect_by_func (ucm, tls_error_page_message_rec=
eived_cb, view);
+   }
+
+-  if (view->message_handlers_to_unregister & EPHY_WEB_VIEW_RELOAD_PAGE_ME=
SSAGE_HANDLER) {
++  if (view->registered_message_handlers & EPHY_WEB_VIEW_RELOAD_PAGE_MESSA=
GE_HANDLER) {
+     webkit_user_content_manager_unregister_script_message_handler (ucm, "=
reloadPage", NULL);
+     g_signal_handlers_disconnect_by_func (ucm, reload_page_message_receiv=
ed_cb, view);
+   }
+
+-  if (view->message_handlers_to_unregister & EPHY_WEB_VIEW_ABOUT_APPS_MES=
SAGE_HANDLER) {
++  if (view->registered_message_handlers & EPHY_WEB_VIEW_ABOUT_APPS_MESSAG=
E_HANDLER) {
+     webkit_user_content_manager_unregister_script_message_handler (ucm, "=
aboutApps", NULL);
+     g_signal_handlers_disconnect_by_func (ucm, about_apps_message_receive=
d_cb, view);
+   }
+
+-  view->message_handlers_to_unregister =3D 0;
++  view->registered_message_handlers =3D 0;
+ }
+
+ static int
+@@ -1592,11 +1615,6 @@ load_changed_cb (WebKitWebView   *web_view,
+       }
+
+       ephy_web_view_set_loading_message (view, NULL);
+-
+-      if (view->just_registered_message_handlers)
+-        view->just_registered_message_handlers =3D FALSE;
+-      else if (view->message_handlers_to_unregister)
+-        unregister_message_handlers (view);
+       break;
+     }
+     case WEBKIT_LOAD_REDIRECTED:
+@@ -1638,11 +1656,27 @@ load_changed_cb (WebKitWebView   *web_view,
+       else
+         view->error_page =3D EPHY_WEB_VIEW_ERROR_PAGE_NONE;
+
+-      /* Zoom level. */
++      unregister_message_handlers (view);
++      register_pending_message_handlers (view);
++
+       restore_zoom_level (view, uri);
+       break;
+     }
+     case WEBKIT_LOAD_FINISHED:
++      /* If the load was canceled before WEBKIT_LOAD_COMMITTED, we must a=
void
++       * improper message handler registration on next WEBKIT_LOAD_COMMIT=
TED, so
++       * we need to unregister here.
++       *
++       * But if the load has just failed, we may be about to start a subs=
equent
++       * load to display an error page, in which case we must not unregis=
ter.
++       *
++       * Confusing: although view->loading_error_page is set to FALSE on
++       * WEBKIT_LOAD_COMMITTED, above, it will get set to TRUE later on. =
Error
++       * pages are loaded in load_failed_cb().
++       */
++      if (!view->loading_error_page)
++        unregister_pending_message_handlers (view);
++
+       ephy_web_view_unset_loading_message (view);
+
+       /* Ensure we load the icon for this web view, if available. */
+@@ -2277,7 +2311,9 @@ ephy_web_view_load_error_page (EphyWebView          =
*view,
+                    button_accesskey, button_label);
+ #pragma GCC diagnostic pop
+
+-  ephy_web_view_register_message_handler (view, EPHY_WEB_VIEW_RELOAD_PAGE=
_MESSAGE_HANDLER, EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_LOAD);
++  ephy_web_view_register_message_handler_for_next_load (view, EPHY_WEB_VI=
EW_RELOAD_PAGE_MESSAGE_HANDLER);
++  if (page =3D=3D EPHY_WEB_VIEW_ERROR_INVALID_TLS_CERTIFICATE)
++    ephy_web_view_register_message_handler_for_next_load (view, EPHY_WEB_=
VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER);
+
+   /* Make our history backend ignore the next page load, since it will be=
 an error page. */
+   ephy_web_view_freeze_history (view);
+@@ -2353,8 +2389,6 @@ load_failed_with_tls_error_cb (WebKitWebView        =
*web_view,
+   g_clear_object (&view->certificate);
+   g_clear_pointer (&view->tls_error_failing_uri, g_free);
+
+-  ephy_web_view_register_message_handler (view, EPHY_WEB_VIEW_TLS_ERROR_P=
AGE_MESSAGE_HANDLER, EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_LOAD);
+-
+   view->certificate =3D g_object_ref (certificate);
+   view->tls_errors =3D errors;
+   view->tls_error_failing_uri =3D g_strdup (uri);
+diff --git a/embed/ephy-web-view.h b/embed/ephy-web-view.h
+index b718832ff..ef98b63fa 100644
+--- a/embed/ephy-web-view.h
++++ b/embed/ephy-web-view.h
+@@ -83,11 +83,6 @@ typedef enum {
+   EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER =3D 1 << 2,
+ } EphyWebViewMessageHandler;
+
+-typedef enum {
+-  EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_CURRENT_PAGE,
+-  EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_LOAD
+-} EphyWebViewMessageHandlerScope;
+-
+ GtkWidget *                ephy_web_view_new                      (void);
+ GtkWidget                 *ephy_web_view_new_with_related_view    (WebKit=
WebView             *related_view);
+ void                       ephy_web_view_load_request             (EphyWe=
bView               *view,
+@@ -187,9 +182,8 @@ char                      *ephy_web_view_get_web_app_m=
anifest_url_finish (EphyWe
+                                                                          =
 GAsyncResult  *result,
+                                                                          =
 GError       **error);
+
+-void                       ephy_web_view_register_message_handler (EphyWe=
bView                    *view,
+-                                                                   EphyWe=
bViewMessageHandler       handler,
+-                                                                   EphyWe=
bViewMessageHandlerScope  scope);
++void                       ephy_web_view_register_message_handler_for_nex=
t_load (EphyWebView               *view,
++                                                                         =
        EphyWebViewMessageHandler  handler);
+
+ void ephy_web_view_autofill                                       (EphyWe=
bView               *view,
+                                                                    const =
char                *selector,
+--
+2.43.0
+
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-18487_p2.patch b/me=
ta/recipes-gnome/epiphany/files/CVE-2026-18487_p2.patch
new file mode 100644
index 0000000000..1d05e989e1
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-18487_p2.patch
@@ -0,0 +1,113 @@
+From cebe3390a919081ba886c7ba67774d377c725578 Mon Sep 17 00:00:00 2001
+From: Parth Kansara <parth.kansara@einfochips.com>
+Date: Fri, 18 Dec 2026 11:34:11 +0530
+Subject: [PATCH 2/2] web-view: remove unnecessary user_data parameter
+
+ephy_web_view_load_error_page() is not an async function. It does
+nothing with its user data parameter. There is nothing *to* be done with
+it. Accordingly, none of the callers pass anything. It's just a
+completely unused NULL pointer parameter, for no reason.
+
+CVE: CVE-2026-18487
+Upstream-Status: Backport [https://nam04.safelinks.protection.outlook.com/=
?url=3Dhttps%3A%2F%2Fgithub.com%2FGNOME%2Fepiphany%2Fcommit%2F3a6b9216b75d9=
13c496f5a81809382744cf46633&data=3D05%7C02%7Cparth.kansara%40einfochips.com=
%7C441aa3da2a1c406c881108df5f427aed%7C0beb0c359cbb4feb99e5589e415c7944%7C1%=
7C0%7C639334411272150034%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIl=
YiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7=
C%7C&sdata=3D820U8F76IJxb8btgIfDfljI52NTkyHzc1Q8WAxHmt74%3D&reserved=3D0<ht=
tps://github.com/GNOME/epiphany/commit/3a6b9216b75d913c496f5a81809382744cf4=
6633>]
+
+Part-of: <https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2=
F%2Fgitlab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fmerge_requests%2F2245&data=3D=
05%7C02%7Cparth.kansara%40einfochips.com%7C441aa3da2a1c406c881108df5f427aed=
%7C0beb0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411272174748%7CUnknown%=
7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsI=
kFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DSafVU1lBqNNrkS94UaTVO7=
pIR1xQ0Joj2gRfsan%2F%2FTU%3D&reserved=3D0<https://gitlab.gnome.org/GNOME/ep=
iphany/-/merge_requests/2245>>
+(cherry picked from commit 3a6b9216b75d913c496f5a81809382744cf46633)
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ embed/ephy-web-view.c | 14 ++++++--------
+ embed/ephy-web-view.h |  3 +--
+ src/ephy-session.c    |  2 +-
+ 3 files changed, 8 insertions(+), 11 deletions(-)
+
+diff --git a/embed/ephy-web-view.c b/embed/ephy-web-view.c
+index 2d35f8f70..c910a6ee0 100644
+--- a/embed/ephy-web-view.c
++++ b/embed/ephy-web-view.c
+@@ -793,7 +793,7 @@ process_terminated_cb (EphyWebView                    =
   *web_view,
+
+   if (widget && !ephy_embed_has_load_pending (EPHY_EMBED (widget))) {
+     ephy_web_view_load_error_page (web_view, ephy_web_view_get_address (w=
eb_view),
+-                                   error_page, NULL, NULL);
++                                   error_page, NULL);
+   }
+ }
+
+@@ -2149,7 +2149,6 @@ format_no_such_file_error_page (EphyWebView  *view,
+  * @uri: uri that caused the failure
+  * @page: one of #EphyWebViewErrorPage
+  * @error: a GError to inspect, or %NULL
+- * @user_data: a pointer to additional data
+  *
+  * Loads an error page appropriate for @page in @view.
+  *
+@@ -2158,8 +2157,7 @@ void
+ ephy_web_view_load_error_page (EphyWebView          *view,
+                                const char           *uri,
+                                EphyWebViewErrorPage  page,
+-                               GError               *error,
+-                               gpointer              user_data)
++                               GError               *error)
+ {
+   g_autoptr (GBytes) html_file =3D NULL;
+   g_autoptr (GString) html =3D g_string_new (NULL);
+@@ -2336,9 +2334,9 @@ load_failed_cb (WebKitWebView   *web_view,
+       error->domain !=3D WEBKIT_NETWORK_ERROR &&
+       error->domain !=3D WEBKIT_POLICY_ERROR) {
+     if (view->address && g_str_has_prefix (view->address, "file:"))
+-      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_NO_SU=
CH_FILE, error, NULL);
++      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_NO_SU=
CH_FILE, error);
+     else
+-      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_PAGE_=
NETWORK_ERROR, error, NULL);
++      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_PAGE_=
NETWORK_ERROR, error);
+     return TRUE;
+   }
+
+@@ -2351,7 +2349,7 @@ load_failed_cb (WebKitWebView   *web_view,
+     case WEBKIT_POLICY_ERROR_CANNOT_SHOW_MIME_TYPE:
+     case WEBKIT_POLICY_ERROR_CANNOT_SHOW_URI:
+     case WEBKIT_POLICY_ERROR_CANNOT_USE_RESTRICTED_PORT:
+-      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_PAGE_=
NETWORK_ERROR, error, NULL);
++      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_PAGE_=
NETWORK_ERROR, error);
+       return TRUE;
+     case WEBKIT_NETWORK_ERROR_CANCELLED: {
+       if (!view->typed_address) {
+@@ -2393,7 +2391,7 @@ load_failed_with_tls_error_cb (WebKitWebView        =
*web_view,
+   view->tls_errors =3D errors;
+   view->tls_error_failing_uri =3D g_strdup (uri);
+   ephy_web_view_load_error_page (EPHY_WEB_VIEW (web_view), uri,
+-                                 EPHY_WEB_VIEW_ERROR_INVALID_TLS_CERTIFIC=
ATE, NULL, NULL);
++                                 EPHY_WEB_VIEW_ERROR_INVALID_TLS_CERTIFIC=
ATE, NULL);
+
+   return TRUE;
+ }
+diff --git a/embed/ephy-web-view.h b/embed/ephy-web-view.h
+index ef98b63fa..7f364f0b0 100644
+--- a/embed/ephy-web-view.h
++++ b/embed/ephy-web-view.h
+@@ -128,8 +128,7 @@ EphyWebViewErrorPage       ephy_web_view_get_error_pag=
e           (EphyWebView
+ void                       ephy_web_view_load_error_page          (EphyWe=
bView               *view,
+                                                                    const =
char                *uri,
+                                                                    EphyWe=
bViewErrorPage       page,
+-                                                                   GError=
                    *error,
+-                                                                   gpoint=
er                   user_data);
++                                                                   GError=
                    *error);
+ void                       ephy_web_view_get_best_web_app_icon    (EphyWe=
bView               *view,
+                                                                    GCance=
llable              *cancellable,
+                                                                    GAsync=
ReadyCallback        callback,
+diff --git a/src/ephy-session.c b/src/ephy-session.c
+index 84763d722..de9110c2e 100644
+--- a/src/ephy-session.c
++++ b/src/ephy-session.c
+@@ -1034,7 +1034,7 @@ confirm_before_recover (EphyWindow *window,
+                                    EPHY_NEW_TAB_APPEND_LAST);
+
+   ephy_web_view_load_error_page (ephy_embed_get_web_view (embed), url,
+-                                 EPHY_WEB_VIEW_ERROR_PAGE_CRASH, NULL, NU=
LL);
++                                 EPHY_WEB_VIEW_ERROR_PAGE_CRASH, NULL);
+ }
+
+ typedef struct {
+--
+2.43.0
+
--
2.43.0


--_000_BN7PR04MB4403710EEC5ECF9EC45757FF8B592BN7PR04MB4403namp_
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
<div dir=3D"auto" style=3D"font-family: Aptos, Aptos_MSFontService, -apple-=
system, Roboto, Arial, Helvetica, sans-serif; font-size: 12pt; color: rgb(3=
3, 33, 33);">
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
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Parth Kansara via ope=
nembedded-core &lt;parth.kansara=3Deinfochips.com@lists.openembedded.org&gt=
;<br>
<b>Sent:</b> Monday, 21 December 2026 14:41:57<br>
<b>To:</b> openembedded-core@lists.openembedded.org &lt;openembedded-core@l=
ists.openembedded.org&gt;<br>
<b>Subject:</b> [External] [OE-core] [PATCH 1/4] epiphany: Fix for CVE-2026=
-18487</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">[You don't often get email from parth.kansara=3Dei=
nfochips.com@lists.openembedded.org. Learn why this is important at
<a href=3D"https://aka.ms/LearnAboutSenderIdentification">https://aka.ms/Le=
arnAboutSenderIdentification</a> ]<br>
<br>
CAUTION: This email originated from outside of the organization. This messa=
ge might not be safe, use caution in opening it. If in doubt, do not open t=
he attachment nor links in the message.<br>
<br>
<br>
Pick the patch from [1], also referenced in the NVD report [2].<br>
<br>
[1] <a href=3D"https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/224=
5">https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fgitl=
ab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fmerge_requests%2F2245&amp;data=3D05%7=
C02%7Cparth.kansara%40einfochips.com%7C441aa3da2a1c406c881108df5f427aed%7C0=
beb0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411272042162%7CUnknown%7CTW=
FpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOI=
joiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DHH9NUkd2zbX2emT9fvXH7E=
zkW69ZACQ2FxBeKoiXRZU%3D&amp;reserved=3D0</a><br>
[2] <a href=3D"https://nvd.nist.gov/vuln/detail/CVE-2026-18487">https://nam=
04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fnvd.nist.gov%2Fvul=
n%2Fdetail%2FCVE-2026-18487&amp;data=3D05%7C02%7Cparth.kansara%40einfochips=
.com%7C441aa3da2a1c406c881108df5f427aed%7C0beb0c359cbb4feb99e5589e415c7944%=
7C1%7C0%7C639334411272073114%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydW=
UsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%=
7C%7C%7C&amp;sdata=3DtWgA9hxeRyblnQtGCaaOUHNU4gw%2FQMNpHZHRTpsa44g%3D&amp;r=
eserved=3D0</a><br>
<br>
Signed-off-by: Parth Kansara &lt;parth.kansara@einfochips.com&gt;<br>
---<br>
&nbsp;meta/recipes-gnome/epiphany/epiphany_50.6.bb&nbsp; |&nbsp;&nbsp; 2 +<=
br>
&nbsp;.../epiphany/files/CVE-2026-18487_p1.patch&nbsp;&nbsp;&nbsp; | 260 ++=
++++++++++++++++<br>
&nbsp;.../epiphany/files/CVE-2026-18487_p2.patch&nbsp;&nbsp;&nbsp; | 113 ++=
++++++<br>
&nbsp;3 files changed, 375 insertions(+)<br>
&nbsp;create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-18487_p=
1.patch<br>
&nbsp;create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-18487_p=
2.patch<br>
<br>
diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gn=
ome/epiphany/epiphany_50.6.bb<br>
index ad0fad1a65..b392f0070a 100644<br>
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb<br>
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb<br>
@@ -30,6 +30,8 @@ SRC_URI +=3D &quot;\<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=
=3D"file://0002-help-meson.build-disable-the-use-of-yelp.patch">
file://0002-help-meson.build-disable-the-use-of-yelp.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=
=3D"file://migrator.patch">file://migrator.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=
=3D"file://distributor.patch">file://distributor.patch</a> \<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"fi=
le://CVE-2026-18487_p1.patch">file://CVE-2026-18487_p1.patch</a> \<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"fi=
le://CVE-2026-18487_p2.patch">file://CVE-2026-18487_p2.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;<b=
r>
&nbsp;SRC_URI[archive.sha256sum] =3D &quot;458222a8694cfc914e7a2d6de9879067=
001a8d65e00a907d96112059c67ad446&quot;<br>
<br>
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-18487_p1.patch b/me=
ta/recipes-gnome/epiphany/files/CVE-2026-18487_p1.patch<br>
new file mode 100644<br>
index 0000000000..45da355044<br>
--- /dev/null<br>
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-18487_p1.patch<br>
@@ -0,0 +1,260 @@<br>
+From 0818a34578964163902a406c0de648894bb4fb53 Mon Sep 17 00:00:00 2001<br>
+From: Michael Catanzaro &lt;mcatanzaro@gnome.org&gt;<br>
+Date: Wed, 21 Oct 2026 18:20:41 -0500<br>
+Subject: [PATCH 1/2] web-view: register main world message handlers when<b=
r>
+ LOAD_COMMITTED<br>
+<br>
+When registering the message handler immediately before the next page<br>
+load, we allow a tiny race window where untrusted web content is able to<b=
r>
+access it for a few milliseconds. Oops. Instead, let's wait until the<br>
+next load has been committed.<br>
+<br>
+Fixes #2978<br>
+<br>
+CVE: CVE-2026-18487<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/GNOME/epiphany/co=
mmit/0b9a28d4f27893bf820562d4fc669d203c204077">https://nam04.safelinks.prot=
ection.outlook.com/?url=3Dhttps%3A%2F%2Fgithub.com%2FGNOME%2Fepiphany%2Fcom=
mit%2F0b9a28d4f27893bf820562d4fc669d203c204077&amp;data=3D05%7C02%7Cparth.k=
ansara%40einfochips.com%7C441aa3da2a1c406c881108df5f427aed%7C0beb0c359cbb4f=
eb99e5589e415c7944%7C1%7C0%7C639334411272097654%7CUnknown%7CTWFpbGZsb3d8eyJ=
FbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIl=
dUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DxJZ0xWid%2BilmYgIfJIdEhbSmB%2FKJU3X=
T4ExdeoOhApA%3D&amp;reserved=3D0</a>]<br>
+<br>
+Part-of: &lt;<a href=3D"https://gitlab.gnome.org/GNOME/epiphany/-/merge_re=
quests/2245">https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A=
%2F%2Fgitlab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fmerge_requests%2F2245&amp;d=
ata=3D05%7C02%7Cparth.kansara%40einfochips.com%7C441aa3da2a1c406c881108df5f=
427aed%7C0beb0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411272125056%7CUn=
known%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4=
zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3Drro%2BMC%2FL=
2kTb3L0ndvjIxwOce7sJjsTxFe96%2Fq%2FDCIA%3D&amp;reserved=3D0</a>&gt;<br>
+(cherry picked from commit 0b9a28d4f27893bf820562d4fc669d203c204077)<br>
+Signed-off-by: Parth Kansara &lt;parth.kansara@einfochips.com&gt;<br>
+---<br>
+ embed/ephy-about-handler.c |&nbsp; 6 +--<br>
+ embed/ephy-web-view.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | 92 ++++++++++++++++=
++++++++++------------<br>
+ embed/ephy-web-view.h&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | 10 +----<br>
+ 3 files changed, 68 insertions(+), 40 deletions(-)<br>
+<br>
+diff --git a/embed/ephy-about-handler.c b/embed/ephy-about-handler.c<br>
+index a51550685..be249c2c3 100644<br>
+--- a/embed/ephy-about-handler.c<br>
++++ b/embed/ephy-about-handler.c<br>
+@@ -246,13 +246,13 @@ handle_applications_finished_cb (EphyAboutHandler&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *handler,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GAsyncResult&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *result,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; WebKitURISchemeRequest *r=
equest)<br>
+ {<br>
+-&nbsp; WebKitWebView *view;<br>
++&nbsp; WebKitWebView *view =3D webkit_uri_scheme_request_get_web_view (re=
quest);<br>
+&nbsp;&nbsp; GString *data_str;<br>
+&nbsp;&nbsp; gsize data_length;<br>
+&nbsp;&nbsp; GList *applications, *p;<br>
+<br>
+-&nbsp; view =3D webkit_uri_scheme_request_get_web_view (request);<br>
+-&nbsp; ephy_web_view_register_message_handler (EPHY_WEB_VIEW (view), EPHY=
_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER, EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLE=
R_FOR_CURRENT_PAGE);<br>
++&nbsp; /* The load has started, but has not been committed yet, so it's n=
ot too late to register. */<br>
++&nbsp; ephy_web_view_register_message_handler_for_next_load (EPHY_WEB_VIE=
W (view), EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER);<br>
+<br>
+&nbsp;&nbsp; data_str =3D g_string_new (NULL);<br>
+&nbsp;&nbsp; applications =3D g_task_propagate_pointer (G_TASK (result), N=
ULL);<br>
+diff --git a/embed/ephy-web-view.c b/embed/ephy-web-view.c<br>
+index 70c4bbc74..2d35f8f70 100644<br>
+--- a/embed/ephy-web-view.c<br>
++++ b/embed/ephy-web-view.c<br>
+@@ -127,8 +127,8 @@ struct _EphyWebView {<br>
+<br>
+&nbsp;&nbsp; EphyWebViewErrorPage error_page;<br>
+<br>
+-&nbsp; EphyWebViewMessageHandler message_handlers_to_unregister;<br>
+-&nbsp; gboolean just_registered_message_handlers;<br>
++&nbsp; EphyWebViewMessageHandler message_handlers_to_register;<br>
++&nbsp; EphyWebViewMessageHandler registered_message_handlers;<br>
+<br>
+&nbsp;&nbsp; guint unresponsive_process_timeout_id;<br>
+<br>
+@@ -1343,12 +1343,9 @@ about_apps_message_received_cb (WebKitUserContentMa=
nager *ucm,<br>
+ }<br>
+<br>
+ void<br>
+-ephy_web_view_register_message_handler (EphyWebView&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; *view,<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp; EphyWebViewMessageHandler&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; h=
andler,<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp; EphyWebViewMessageHandlerScope&nbsp; scope)<br>
++ephy_web_view_register_message_handler_for_next_load (EphyWebView&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
; *view,<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; EphyWebViewMessageHandler&nbsp; handler)<br>
+ {<br>
+-&nbsp; WebKitUserContentManager *ucm =3D webkit_web_view_get_user_content=
_manager (WEBKIT_WEB_VIEW (view));<br>
+-<br>
+&nbsp;&nbsp; /* Use this function to temporarily register message handlers=
 in the main<br>
+&nbsp;&nbsp;&nbsp; * script world so they are accessible to Epiphany's int=
ernal web content. Use<br>
+&nbsp;&nbsp;&nbsp; * main world message handlers only for internal Epiphan=
y pages. They should<br>
+@@ -1360,20 +1357,27 @@ ephy_web_view_register_message_handler (EphyWebVie=
w&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *view,<br>
+&nbsp;&nbsp;&nbsp; * WebKitUserContentManager is shared between many WebKi=
tWebViews and the<br>
+&nbsp;&nbsp;&nbsp; * callback will execute for every view.<br>
+&nbsp;&nbsp;&nbsp; *<br>
++&nbsp;&nbsp; * We always delay registration until the next load is commit=
ted, to avoid<br>
++&nbsp;&nbsp; * opening a race window where web content can access the mes=
sage handler.<br>
++&nbsp;&nbsp; *<br>
+&nbsp;&nbsp;&nbsp; * Message handlers registered here will be unregistered=
 when starting a new<br>
+-&nbsp;&nbsp; * load unless ephy_web_view_register_message_handler() has b=
een called again.<br>
+-&nbsp;&nbsp; * That is, it's possible for them to &quot;stack&quot; by lo=
ading different pages<br>
+-&nbsp;&nbsp; * in succession without loading any pages that do not use me=
ssage handlers.<br>
+-&nbsp;&nbsp; * This should be fine, although there is theoretical abuse p=
otential in<br>
+-&nbsp;&nbsp; * unrealistic scenarios if there are XSS vulnerabilities in =
internal pages.<br>
++&nbsp;&nbsp; * load.<br>
+&nbsp;&nbsp;&nbsp; */<br>
+<br>
+-&nbsp; if (scope =3D=3D EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_L=
OAD)<br>
+-&nbsp;&nbsp;&nbsp; view-&gt;just_registered_message_handlers =3D TRUE;<br=
>
++&nbsp; view-&gt;message_handlers_to_register |=3D handler;<br>
++}<br>
++<br>
++static void<br>
++register_message_handler (EphyWebView&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *view,<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p; EphyWebViewMessageHandler&nbsp; handler)<br>
++{<br>
++&nbsp; WebKitUserContentManager *ucm =3D webkit_web_view_get_user_content=
_manager (WEBKIT_WEB_VIEW (view));<br>
+<br>
+-&nbsp; if (view-&gt;message_handlers_to_unregister &amp; handler)<br>
++&nbsp; if (view-&gt;registered_message_handlers &amp; handler)<br>
+&nbsp;&nbsp;&nbsp;&nbsp; return;<br>
+<br>
++&nbsp; view-&gt;registered_message_handlers |=3D handler;<br>
++<br>
+&nbsp;&nbsp; switch (handler) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp; case EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER=
:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; webkit_user_content_manager_register_=
script_message_handler (ucm, &quot;tlsErrorPage&quot;, NULL);<br>
+@@ -1394,8 +1398,27 @@ ephy_web_view_register_message_handler (EphyWebView=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *view,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; view, 0);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; break;<br>
+&nbsp;&nbsp; }<br>
++}<br>
++<br>
++static void<br>
++register_pending_message_handlers (EphyWebView *view)<br>
++{<br>
++&nbsp; if (view-&gt;message_handlers_to_register &amp; EPHY_WEB_VIEW_TLS_=
ERROR_PAGE_MESSAGE_HANDLER)<br>
++&nbsp;&nbsp;&nbsp; register_message_handler (view, EPHY_WEB_VIEW_TLS_ERRO=
R_PAGE_MESSAGE_HANDLER);<br>
++<br>
++&nbsp; if (view-&gt;message_handlers_to_register &amp; EPHY_WEB_VIEW_RELO=
AD_PAGE_MESSAGE_HANDLER)<br>
++&nbsp;&nbsp;&nbsp; register_message_handler (view, EPHY_WEB_VIEW_RELOAD_P=
AGE_MESSAGE_HANDLER);<br>
++<br>
++&nbsp; if (view-&gt;message_handlers_to_register &amp; EPHY_WEB_VIEW_ABOU=
T_APPS_MESSAGE_HANDLER)<br>
++&nbsp;&nbsp;&nbsp; register_message_handler (view, EPHY_WEB_VIEW_ABOUT_AP=
PS_MESSAGE_HANDLER);<br>
+<br>
+-&nbsp; view-&gt;message_handlers_to_unregister |=3D handler;<br>
++&nbsp; view-&gt;message_handlers_to_register =3D 0;<br>
++}<br>
++<br>
++static void<br>
++unregister_pending_message_handlers (EphyWebView *view)<br>
++{<br>
++&nbsp; view-&gt;message_handlers_to_register =3D 0;<br>
+ }<br>
+<br>
+ static void<br>
+@@ -1403,22 +1426,22 @@ unregister_message_handlers (EphyWebView *view)<br=
>
+ {<br>
+&nbsp;&nbsp; WebKitUserContentManager *ucm =3D webkit_web_view_get_user_co=
ntent_manager (WEBKIT_WEB_VIEW (view));<br>
+<br>
+-&nbsp; if (view-&gt;message_handlers_to_unregister &amp; EPHY_WEB_VIEW_TL=
S_ERROR_PAGE_MESSAGE_HANDLER) {<br>
++&nbsp; if (view-&gt;registered_message_handlers &amp; EPHY_WEB_VIEW_TLS_E=
RROR_PAGE_MESSAGE_HANDLER) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp; webkit_user_content_manager_unregister_script_mes=
sage_handler (ucm, &quot;tlsErrorPage&quot;, NULL);<br>
+&nbsp;&nbsp;&nbsp;&nbsp; g_signal_handlers_disconnect_by_func (ucm, tls_er=
ror_page_message_received_cb, view);<br>
+&nbsp;&nbsp; }<br>
+<br>
+-&nbsp; if (view-&gt;message_handlers_to_unregister &amp; EPHY_WEB_VIEW_RE=
LOAD_PAGE_MESSAGE_HANDLER) {<br>
++&nbsp; if (view-&gt;registered_message_handlers &amp; EPHY_WEB_VIEW_RELOA=
D_PAGE_MESSAGE_HANDLER) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp; webkit_user_content_manager_unregister_script_mes=
sage_handler (ucm, &quot;reloadPage&quot;, NULL);<br>
+&nbsp;&nbsp;&nbsp;&nbsp; g_signal_handlers_disconnect_by_func (ucm, reload=
_page_message_received_cb, view);<br>
+&nbsp;&nbsp; }<br>
+<br>
+-&nbsp; if (view-&gt;message_handlers_to_unregister &amp; EPHY_WEB_VIEW_AB=
OUT_APPS_MESSAGE_HANDLER) {<br>
++&nbsp; if (view-&gt;registered_message_handlers &amp; EPHY_WEB_VIEW_ABOUT=
_APPS_MESSAGE_HANDLER) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp; webkit_user_content_manager_unregister_script_mes=
sage_handler (ucm, &quot;aboutApps&quot;, NULL);<br>
+&nbsp;&nbsp;&nbsp;&nbsp; g_signal_handlers_disconnect_by_func (ucm, about_=
apps_message_received_cb, view);<br>
+&nbsp;&nbsp; }<br>
+<br>
+-&nbsp; view-&gt;message_handlers_to_unregister =3D 0;<br>
++&nbsp; view-&gt;registered_message_handlers =3D 0;<br>
+ }<br>
+<br>
+ static int<br>
+@@ -1592,11 +1615,6 @@ load_changed_cb (WebKitWebView&nbsp;&nbsp; *web_vie=
w,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_view_set_loading_message (vi=
ew, NULL);<br>
+-<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (view-&gt;just_registered_message_handl=
ers)<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; view-&gt;just_registered_messa=
ge_handlers =3D FALSE;<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; else if (view-&gt;message_handlers_to_unre=
gister)<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; unregister_message_handlers (v=
iew);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; break;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp; case WEBKIT_LOAD_REDIRECTED:<br>
+@@ -1638,11 +1656,27 @@ load_changed_cb (WebKitWebView&nbsp;&nbsp; *web_vi=
ew,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; else<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; view-&gt;error_page =3D E=
PHY_WEB_VIEW_ERROR_PAGE_NONE;<br>
+<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* Zoom level. */<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; unregister_message_handlers (view);<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; register_pending_message_handlers (view);<=
br>
++<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; restore_zoom_level (view, uri);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; break;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp; case WEBKIT_LOAD_FINISHED:<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* If the load was canceled before WEBKIT_=
LOAD_COMMITTED, we must avoid<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * improper message handler registrat=
ion on next WEBKIT_LOAD_COMMITTED, so<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * we need to unregister here.<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * But if the load has just failed, w=
e may be about to start a subsequent<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * load to display an error page, in =
which case we must not unregister.<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * Confusing: although view-&gt;loadi=
ng_error_page is set to FALSE on<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * WEBKIT_LOAD_COMMITTED, above, it w=
ill get set to TRUE later on. Error<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * pages are loaded in load_failed_cb=
().<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; */<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (!view-&gt;loading_error_page)<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; unregister_pending_message_han=
dlers (view);<br>
++<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_view_unset_loading_message (=
view);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* Ensure we load the icon for this w=
eb view, if available. */<br>
+@@ -2277,7 +2311,9 @@ ephy_web_view_load_error_page (EphyWebView&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *view,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; button_accesskey, button_label);<b=
r>
+ #pragma GCC diagnostic pop<br>
+<br>
+-&nbsp; ephy_web_view_register_message_handler (view, EPHY_WEB_VIEW_RELOAD=
_PAGE_MESSAGE_HANDLER, EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_LOAD=
);<br>
++&nbsp; ephy_web_view_register_message_handler_for_next_load (view, EPHY_W=
EB_VIEW_RELOAD_PAGE_MESSAGE_HANDLER);<br>
++&nbsp; if (page =3D=3D EPHY_WEB_VIEW_ERROR_INVALID_TLS_CERTIFICATE)<br>
++&nbsp;&nbsp;&nbsp; ephy_web_view_register_message_handler_for_next_load (=
view, EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER);<br>
+<br>
+&nbsp;&nbsp; /* Make our history backend ignore the next page load, since =
it will be an error page. */<br>
+&nbsp;&nbsp; ephy_web_view_freeze_history (view);<br>
+@@ -2353,8 +2389,6 @@ load_failed_with_tls_error_cb (WebKitWebView&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *web_view,<br>
+&nbsp;&nbsp; g_clear_object (&amp;view-&gt;certificate);<br>
+&nbsp;&nbsp; g_clear_pointer (&amp;view-&gt;tls_error_failing_uri, g_free)=
;<br>
+<br>
+-&nbsp; ephy_web_view_register_message_handler (view, EPHY_WEB_VIEW_TLS_ER=
ROR_PAGE_MESSAGE_HANDLER, EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_L=
OAD);<br>
+-<br>
+&nbsp;&nbsp; view-&gt;certificate =3D g_object_ref (certificate);<br>
+&nbsp;&nbsp; view-&gt;tls_errors =3D errors;<br>
+&nbsp;&nbsp; view-&gt;tls_error_failing_uri =3D g_strdup (uri);<br>
+diff --git a/embed/ephy-web-view.h b/embed/ephy-web-view.h<br>
+index b718832ff..ef98b63fa 100644<br>
+--- a/embed/ephy-web-view.h<br>
++++ b/embed/ephy-web-view.h<br>
+@@ -83,11 +83,6 @@ typedef enum {<br>
+&nbsp;&nbsp; EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER =3D 1 &lt;&lt; 2,<br=
>
+ } EphyWebViewMessageHandler;<br>
+<br>
+-typedef enum {<br>
+-&nbsp; EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_CURRENT_PAGE,<br>
+-&nbsp; EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_LOAD<br>
+-} EphyWebViewMessageHandlerScope;<br>
+-<br>
+ GtkWidget *&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_view_new&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; (void);<br>
+ GtkWidget&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *ephy_web_view_new_with_related_view&nbsp;=
&nbsp;&nbsp; (WebKitWebView&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; *related_view);<br>
+ void&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_vi=
ew_load_request&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp; (EphyWebView&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *view,<br>
+@@ -187,9 +182,8 @@ char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
; *ephy_web_view_get_web_app_manifest_url_finish (EphyWe<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GAsy=
ncResult&nbsp; *result,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GErr=
or&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; **error);<br>
+<br>
+-void&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_vi=
ew_register_message_handler (EphyWebView&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp; *view,<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp; EphyWebViewMessageHandler&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; handler,<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp; EphyWebViewMessageHandlerScope&nbsp; scope);<br>
++void&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_vi=
ew_register_message_handler_for_next_load (EphyWebView&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *view,<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; EphyWebViewMessageHandler&nbsp; handler);<=
br>
+<br>
+ void ephy_web_view_autofill&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (EphyWebView&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *view,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; const char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *selector,<br>
+--<br>
+2.43.0<br>
+<br>
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-18487_p2.patch b/me=
ta/recipes-gnome/epiphany/files/CVE-2026-18487_p2.patch<br>
new file mode 100644<br>
index 0000000000..1d05e989e1<br>
--- /dev/null<br>
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-18487_p2.patch<br>
@@ -0,0 +1,113 @@<br>
+From cebe3390a919081ba886c7ba67774d377c725578 Mon Sep 17 00:00:00 2001<br>
+From: Parth Kansara &lt;parth.kansara@einfochips.com&gt;<br>
+Date: Fri, 18 Dec 2026 11:34:11 +0530<br>
+Subject: [PATCH 2/2] web-view: remove unnecessary user_data parameter<br>
+<br>
+ephy_web_view_load_error_page() is not an async function. It does<br>
+nothing with its user data parameter. There is nothing *to* be done with<b=
r>
+it. Accordingly, none of the callers pass anything. It's just a<br>
+completely unused NULL pointer parameter, for no reason.<br>
+<br>
+CVE: CVE-2026-18487<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/GNOME/epiphany/co=
mmit/3a6b9216b75d913c496f5a81809382744cf46633">https://nam04.safelinks.prot=
ection.outlook.com/?url=3Dhttps%3A%2F%2Fgithub.com%2FGNOME%2Fepiphany%2Fcom=
mit%2F3a6b9216b75d913c496f5a81809382744cf46633&amp;data=3D05%7C02%7Cparth.k=
ansara%40einfochips.com%7C441aa3da2a1c406c881108df5f427aed%7C0beb0c359cbb4f=
eb99e5589e415c7944%7C1%7C0%7C639334411272150034%7CUnknown%7CTWFpbGZsb3d8eyJ=
FbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIl=
dUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3D820U8F76IJxb8btgIfDfljI52NTkyHzc1Q8=
WAxHmt74%3D&amp;reserved=3D0</a>]<br>
+<br>
+Part-of: &lt;<a href=3D"https://gitlab.gnome.org/GNOME/epiphany/-/merge_re=
quests/2245">https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A=
%2F%2Fgitlab.gnome.org%2FGNOME%2Fepiphany%2F-%2Fmerge_requests%2F2245&amp;d=
ata=3D05%7C02%7Cparth.kansara%40einfochips.com%7C441aa3da2a1c406c881108df5f=
427aed%7C0beb0c359cbb4feb99e5589e415c7944%7C1%7C0%7C639334411272174748%7CUn=
known%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4=
zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DSafVU1lBqNNr=
kS94UaTVO7pIR1xQ0Joj2gRfsan%2F%2FTU%3D&amp;reserved=3D0</a>&gt;<br>
+(cherry picked from commit 3a6b9216b75d913c496f5a81809382744cf46633)<br>
+Signed-off-by: Parth Kansara &lt;parth.kansara@einfochips.com&gt;<br>
+---<br>
+ embed/ephy-web-view.c | 14 ++++++--------<br>
+ embed/ephy-web-view.h |&nbsp; 3 +--<br>
+ src/ephy-session.c&nbsp;&nbsp;&nbsp; |&nbsp; 2 +-<br>
+ 3 files changed, 8 insertions(+), 11 deletions(-)<br>
+<br>
+diff --git a/embed/ephy-web-view.c b/embed/ephy-web-view.c<br>
+index 2d35f8f70..c910a6ee0 100644<br>
+--- a/embed/ephy-web-view.c<br>
++++ b/embed/ephy-web-view.c<br>
+@@ -793,7 +793,7 @@ process_terminated_cb (EphyWebView&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *web_view,<br>
+<br>
+&nbsp;&nbsp; if (widget &amp;&amp; !ephy_embed_has_load_pending (EPHY_EMBE=
D (widget))) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_view_load_error_page (web_view, ephy_web=
_view_get_address (web_view),<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; error_page, NULL, =
NULL);<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; error_page, NULL);=
<br>
+&nbsp;&nbsp; }<br>
+ }<br>
+<br>
+@@ -2149,7 +2149,6 @@ format_no_such_file_error_page (EphyWebView&nbsp; *v=
iew,<br>
+&nbsp; * @uri: uri that caused the failure<br>
+&nbsp; * @page: one of #EphyWebViewErrorPage<br>
+&nbsp; * @error: a GError to inspect, or %NULL<br>
+- * @user_data: a pointer to additional data<br>
+&nbsp; *<br>
+&nbsp; * Loads an error page appropriate for @page in @view.<br>
+&nbsp; *<br>
+@@ -2158,8 +2157,7 @@ void<br>
+ ephy_web_view_load_error_page (EphyWebView&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp; *view,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; const char&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *uri,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; EphyWebViewErrorPage&nbsp; page,<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GError&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *error,<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gpointer&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; user_data)<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GError&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *error)<br>
+ {<br>
+&nbsp;&nbsp; g_autoptr (GBytes) html_file =3D NULL;<br>
+&nbsp;&nbsp; g_autoptr (GString) html =3D g_string_new (NULL);<br>
+@@ -2336,9 +2334,9 @@ load_failed_cb (WebKitWebView&nbsp;&nbsp; *web_view,=
<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; error-&gt;domain !=3D WEBKIT_NETWORK_=
ERROR &amp;&amp;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; error-&gt;domain !=3D WEBKIT_POLICY_E=
RROR) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp; if (view-&gt;address &amp;&amp; g_str_has_prefix =
(view-&gt;address, &quot;file:&quot;))<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_view_load_error_page (view, uri, =
EPHY_WEB_VIEW_ERROR_NO_SUCH_FILE, error, NULL);<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_view_load_error_page (view, uri, =
EPHY_WEB_VIEW_ERROR_NO_SUCH_FILE, error);<br>
+&nbsp;&nbsp;&nbsp;&nbsp; else<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_view_load_error_page (view, uri, =
EPHY_WEB_VIEW_ERROR_PAGE_NETWORK_ERROR, error, NULL);<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_view_load_error_page (view, uri, =
EPHY_WEB_VIEW_ERROR_PAGE_NETWORK_ERROR, error);<br>
+&nbsp;&nbsp;&nbsp;&nbsp; return TRUE;<br>
+&nbsp;&nbsp; }<br>
+<br>
+@@ -2351,7 +2349,7 @@ load_failed_cb (WebKitWebView&nbsp;&nbsp; *web_view,=
<br>
+&nbsp;&nbsp;&nbsp;&nbsp; case WEBKIT_POLICY_ERROR_CANNOT_SHOW_MIME_TYPE:<b=
r>
+&nbsp;&nbsp;&nbsp;&nbsp; case WEBKIT_POLICY_ERROR_CANNOT_SHOW_URI:<br>
+&nbsp;&nbsp;&nbsp;&nbsp; case WEBKIT_POLICY_ERROR_CANNOT_USE_RESTRICTED_PO=
RT:<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_view_load_error_page (view, uri, =
EPHY_WEB_VIEW_ERROR_PAGE_NETWORK_ERROR, error, NULL);<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_view_load_error_page (view, uri, =
EPHY_WEB_VIEW_ERROR_PAGE_NETWORK_ERROR, error);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return TRUE;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; case WEBKIT_NETWORK_ERROR_CANCELLED: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (!view-&gt;typed_address) {<br>
+@@ -2393,7 +2391,7 @@ load_failed_with_tls_error_cb (WebKitWebView&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *web_view,<br>
+&nbsp;&nbsp; view-&gt;tls_errors =3D errors;<br>
+&nbsp;&nbsp; view-&gt;tls_error_failing_uri =3D g_strdup (uri);<br>
+&nbsp;&nbsp; ephy_web_view_load_error_page (EPHY_WEB_VIEW (web_view), uri,=
<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; EPHY_WEB_VIEW_ERROR_INVALID_TL=
S_CERTIFICATE, NULL, NULL);<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; EPHY_WEB_VIEW_ERROR_INVALID_TL=
S_CERTIFICATE, NULL);<br>
+<br>
+&nbsp;&nbsp; return TRUE;<br>
+ }<br>
+diff --git a/embed/ephy-web-view.h b/embed/ephy-web-view.h<br>
+index ef98b63fa..7f364f0b0 100644<br>
+--- a/embed/ephy-web-view.h<br>
++++ b/embed/ephy-web-view.h<br>
+@@ -128,8 +128,7 @@ EphyWebViewErrorPage&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p; ephy_web_view_get_error_page&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; (EphyWebView<br>
+ void&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_vi=
ew_load_error_page&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (E=
phyWebView&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; *view,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; const char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *uri,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; EphyWebViewErrorPage&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; page,<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp; GError&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *erro=
r,<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp; gpointer&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; user_data=
);<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp; GError&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *erro=
r);<br>
+ void&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ephy_web_vi=
ew_get_best_web_app_icon&nbsp;&nbsp;&nbsp; (EphyWebView&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *view,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; GCancellable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *cancellable,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; GAsyncReadyCallback&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; callback,<br>
+diff --git a/src/ephy-session.c b/src/ephy-session.c<br>
+index 84763d722..de9110c2e 100644<br>
+--- a/src/ephy-session.c<br>
++++ b/src/ephy-session.c<br>
+@@ -1034,7 +1034,7 @@ confirm_before_recover (EphyWindow *window,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; EPHY_NEW_TAB_=
APPEND_LAST);<br>
+<br>
+&nbsp;&nbsp; ephy_web_view_load_error_page (ephy_embed_get_web_view (embed=
), url,<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; EPHY_WEB_VIEW_ERROR_PAGE_CRASH=
, NULL, NULL);<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; EPHY_WEB_VIEW_ERROR_PAGE_CRASH=
, NULL);<br>
+ }<br>
+<br>
+ typedef struct {<br>
+--<br>
+2.43.0<br>
+<br>
--<br>
2.43.0<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_BN7PR04MB4403710EEC5ECF9EC45757FF8B592BN7PR04MB4403namp_--
