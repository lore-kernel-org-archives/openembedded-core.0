Received: from MW6PR02CU001.outbound.protection.outlook.com (MW6PR02CU001.outbound.protection.outlook.com [52.101.48.141])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19366.1796152323528454116
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 11:12:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@inmusicbrands.com header.s=selector2 header.b=AfPp8kE4;
 spf=pass (domain: inmusicbrands.com, ip: 52.101.48.141, mailfrom: jkeeping@inmusicbrands.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JLDYITsch7xeYzjli4zsxOaMsQmVpVIXyTFgcuntXGq7To2AyT/TKrZa+suW8HqyJqS2jF9wwnyPJDQsKvJxqW9/SLbf3RUW3WS0ee68z15TQltlNUjduW5TfiQp8uwW5MksL5JlVmyuVGc+uo9cu11RxcwfAzsSCByvLHJutGY6mTjvjasd9r1NU92W22b876oKQqRleG6rlJG2xa/foFkTermIwXwBUSQyrMnuxGNkMpad3YSHJ/eVhrXteJH74Sf5dGK7K4x9kUDS+eFRASLAoRGLuKnM1J3KKhLk6KeTVzW6pB6OJYdfCRmEeNHwYfdoJWAp4kzk7u528cZZHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kwh7dEDZx+NCECxwtOiCH8gEpxs7bKFRADfDDd/p8LQ=;
 b=mmK15++HDlV10/PYGK4Ld/mPJxp0cyk+cDBdIMS+zKKSttp0qvwt0w1fvhzoEHWGwI9TJSf7a7cY/CZC+E9q3g8ucR/Da3II4VIWFYu9BfCtHrfOmNpDwsGu90hJgf9Wi8WZk4E9cjrKNxXYwODCcLSvP0MSqzYOkuwS0NLcAKWws3q0d0Z1jHci12Owi5ZmSs+MlX0m0kBy6we/wxpDeOflgeGYzZEXzaC4P8fVAAOVXdMs5D3p+VHucJsyyFL3w1qydW0btId/+a9SqvcXdGjasHRR5dsKlMaKhWbn+weLbz+IjI8y1Kev94O9xlw21acOH+xLW8SqFKRBLGE3fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=inmusicbrands.com; dmarc=pass action=none
 header.from=inmusicbrands.com; dkim=pass header.d=inmusicbrands.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inmusicbrands.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kwh7dEDZx+NCECxwtOiCH8gEpxs7bKFRADfDDd/p8LQ=;
 b=AfPp8kE4WcuMLc2OWQWvK4GgK45Dv9CTfl25bUNm4n2YZh/QGBqvGh5dc5HPGzScb5dc3C2BUrpTZnIZfgATfsg/9rZ4EDVgyEg+PuHs0NW/ze5aKe0mRoAWIUx6EHisIDDYGSzM5AOd2fe9nmszU0cLSrizsVtpXu9orGPQ8u8=
Received: from IA3PR08MB10274.namprd08.prod.outlook.com
 (2603:10b6:208:537::11) by SJ0PR08MB7831.namprd08.prod.outlook.com
 (2603:10b6:a03:3d8::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:12:00 +0000
Received: from IA3PR08MB10274.namprd08.prod.outlook.com
 ([fe80::fa40:1ea3:1e72:703b]) by IA3PR08MB10274.namprd08.prod.outlook.com
 ([fe80::fa40:1ea3:1e72:703b%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 19:11:58 +0000
From: "Keeping, John" <jkeeping@inmusicbrands.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "Keeping, John" <jkeeping@inmusicbrands.com>
Subject: [PATCH] classes/archiver: sort entries in tarballs
Thread-Topic: [PATCH] classes/archiver: sort entries in tarballs
Thread-Index: AQHdgcfV0Sk9P4SVak6bVWSjUnMikw==
Date: Tue, 1 Dec 2026 19:11:57 +0000
Message-ID: <20261201191155.1516034-1-jkeeping@inmusicbrands.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=inmusicbrands.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR08MB10274:EE_|SJ0PR08MB7831:EE_
x-ms-office365-filtering-correlation-id: 511d467f-9c91-4cc8-5257-08df4fdef882
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|38070700021|10067099003|56012099006|261026121527099003|261021123027099003|261022075727099003|261021121427099003|261102123227099003|18002099003;
x-microsoft-antispam-message-info: oU2Vn6Iwglv/9YpyXaKVAGS4alCflLMNsiu/U0GVmMgf8o1LF1UUn1yQmsm3/tfLjVDo1kD9tZ8GJx0ZxGlHIAq+N6RemwSroodIEjX8Z34FXGViWtsyy7gaSHhLKOVOkGRiRfS1sNCTOq+UXXvRCVM+fnlVWwUDt+TqIBxL5in9VyHXYFSfgDO4fuFbs2qckZ+npnIMVXn/LTxbs4L+B7vnUhbd9Npvfl/rHMgUJ8eoj68VojnjL9Sp5MuI/b4J2oO8znKDHvp3VZ9CAIhqD81ug+/cMFo5QSX8RjfXkXb6tx5VEkA995Nlj8RZ0YoUgCH37lib2g7hVqfEtMCYiGzFe32wj+02zJ4AgMtmaR65F1yNN1GA3XdkXgWcZqSClSNTauO8YnhEX72Hn+/OwJojIALIrewD9Zg28t+VS//6wXFiGdMRIbbDBCyzTtY2XUZuKew5mLIN+uDMdF1HzGNLKRO4jpfhV8L6u8sJZ8w6WqlC7zYZmUvWnKRQZurlza/2gP/GlylG5grJPbNcN/lAFETi8LneZZ/ZODZWaYCvrQrROxfqbhaMaOJWy4oaGa92olfn/VlYjzWLEfO6+7edkRCSDNKprwtZM/PaXlQc0PSsfhNdt9a5q/o4ea7pSQAokUYCDrDULm2KbZMAg0oKtwyrd8jrp1nSY3QZjlnK2VoGaLpxZ11oAXVWqLNAlEivHgsFFeMAjo/aHSlfMiF5avMzonWaOUHgzus2ZHs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR08MB10274.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(38070700021)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?GNTsqo2Zfug94aBl2QIIrkXsVtj7zEN1cTUm9daytRLk5UBimJrBnhFQVe?=
 =?iso-8859-1?Q?hEEvnMyl9p87hJWNjVlkEulsu95xA+98fwIrtyEtzNLsNDI5EZwnxKZeqO?=
 =?iso-8859-1?Q?eGskRLdZV5jjtcCRggf4PJTI0ue9pzhGbLKdBhmlzhfyxnf7ZOW79POABF?=
 =?iso-8859-1?Q?lezuVWQCMqcqi/kU5Fk0GyD0DwA4XmXaIRFzLq1rI7AqfYhWFGYFOMWseU?=
 =?iso-8859-1?Q?P/QkU8SRiOSUH9IoSPOS7wudreZAUnP9CyKTDZd/TWdPgYFL8teARniESu?=
 =?iso-8859-1?Q?F0zVC+VTlHPvmppAwqXOU4Q2N2TosfbZmyTEC4e4lHJo1Uhm7k8v7pCwCC?=
 =?iso-8859-1?Q?74ix4fMqd/ucJrLwfVduEke/eKrRub4iw2X31QlozAgK2onWiZL3lSKk7y?=
 =?iso-8859-1?Q?plcIfTy2zUBX/g/TgA2/ipTB27t7yKMJ4wCXlvfbfCWil83YnxPGP8HFo4?=
 =?iso-8859-1?Q?aqEg3YL6zh3D7ZGgZfJGcDNBG/xRdNdf0y18InnrsajhXCZCYYSpwgJRKE?=
 =?iso-8859-1?Q?HkQBg+3VnOdOzO8Gji/nYm8ZUiLmo3fzqGbxtE/jxJz3tEhh1zYEKXbotR?=
 =?iso-8859-1?Q?AZbu9SkeKiFbAUn5x1OVON9pI828Ar9NvkZMPyLFUDW2jua/nt+spDhwRu?=
 =?iso-8859-1?Q?PAiixhqViKhqYyJFVPFIph2H5022thUxGWED6m8STIh+5QaeS/IXLcpq3g?=
 =?iso-8859-1?Q?/181/6yu3g0jx/wqK/YKHwJhbbXNzWvSMDdXfy3Gc1pYcmOSCaMBe++8fB?=
 =?iso-8859-1?Q?9MkfK3tSUcvhgCVIUrCsUoyQhgmBOL3teRaOiCaqgx2uWp8pMm+4BJVU8E?=
 =?iso-8859-1?Q?VcmHAqGAsI4sb0rzm+K8N6Tex8t3V6PUtYdWti+qHyyF9sqsBIGEkcsxuc?=
 =?iso-8859-1?Q?1sEXCP9Hggq3yWy0X0uONP2MPl2zLPA8Zjji1ZYli7ft1/YkLuVfqmu8SZ?=
 =?iso-8859-1?Q?qgZcKsqHOK34/zSgVts89UdH8ghR2rwPjYRu9gOYIKcrFj2LERT1Cr27U8?=
 =?iso-8859-1?Q?+ErG43uM6t4stWjFGSwCipP9I73fzU7f/kdOiORCc2k9qA8EoFNwFYK6uw?=
 =?iso-8859-1?Q?2qm4p2vrKejGZjAVP6M3h1z93BvGSLzRcaSFq+jgUO5qmQ5FE7KIMW9oNe?=
 =?iso-8859-1?Q?ClrEEeHn34KPmYV/vDikQw2O5wK4khoNp1ibdReCdjinUTqERIkIr9+Ut8?=
 =?iso-8859-1?Q?eiYZuNu4T5msh2vlug5qXI4R+KQRk7FUx7yuwFPNuVOVMXNlTUH1nJ5CAI?=
 =?iso-8859-1?Q?26j8hfjEP+ntQWQp1qYOb9RH69EsisNlOXEkCkCHJwHmFjl+vsIxtuv4TR?=
 =?iso-8859-1?Q?wz6548DvKyfFBTVezTcEOLeAyoYshhImczZVzxe49ZfdBtzqr3T4PKrA5I?=
 =?iso-8859-1?Q?3eIpCwCej+ycoeQ+6PMPwQMcvzsKNCBm0MVpIbvvGY1C+sh5ssd6kLWO39?=
 =?iso-8859-1?Q?EIB7TtzGsyiSaiiuNuogmrr/g+Y3pOAKFPU1mRcOvFNFV3sbd6LQz/I7M8?=
 =?iso-8859-1?Q?icXzWIlamkAiLUbyakMQ68BoTzHI8wwyySpd2YuOr1zD2eihr0JH3XYKv9?=
 =?iso-8859-1?Q?dBbO1J/GKWNxUx26v5it6YVuBlRVYi1qtUba7XqlYO1E3vsxFi/br72+/i?=
 =?iso-8859-1?Q?Up6CAsFtI1/r9elgn8Zyk1pmByqdtefBVM6mFw/cxNS6F93NYRMKVFRVyT?=
 =?iso-8859-1?Q?CGNRZ3mZ7rcC+IjlOEKmWvFTXTD24nO+Dv18yslSSB8XMsp4gAQYbeNtcC?=
 =?iso-8859-1?Q?lN7CTpFHFYtI7HNzgSjlJCBgqtk30gusm1X3jvRm7ORLdKaGH0DakEABp3?=
 =?iso-8859-1?Q?o683//MXng=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: inmusicbrands.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR08MB10274.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 511d467f-9c91-4cc8-5257-08df4fdef882
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 19:11:58.0060
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 24507e43-fb7c-4b60-ab03-f78fafaf0a65
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gMmTIwQMlARsIPFT4vGNwRZsW6MeyAPL8MI8D6sAa9H1t4kcpsMDwh4zTgkH3Rxc/J8AvPVo8UovHBSTL4I1VeCpkIj4g2fu95aZJqAobvs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR08MB7831
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 19:12:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251773

Make source archives more reproducible by sorting tar entries by name.=0A=
This provides a predictable sort order which does not depend on=0A=
iteration order of any particular filesystem or system.=0A=
=0A=
Signed-off-by: John Keeping <jkeeping@inmusicbrands.com>=0A=
---=0A=
 meta/classes/archiver.bbclass | 2 +-=0A=
 1 file changed, 1 insertion(+), 1 deletion(-)=0A=
=0A=
diff --git a/meta/classes/archiver.bbclass b/meta/classes/archiver.bbclass=
=0A=
index 792e85445f..8353bfb061 100644=0A=
--- a/meta/classes/archiver.bbclass=0A=
+++ b/meta/classes/archiver.bbclass=0A=
@@ -422,7 +422,7 @@ def create_tarball(d, srcdir, suffix, ar_outdir):=0A=
     bb.note('Creating %s' % tarname)=0A=
     dirname =3D os.path.dirname(srcdir)=0A=
     basename =3D os.path.basename(srcdir)=0A=
-    tar_cmd =3D ["tar", "--exclude=3Dtemp", "--exclude=3Dpatches", "--excl=
ude=3D.pc", '-cf', tarname, basename, '-I', compression_cmd]=0A=
+    tar_cmd =3D ["tar", "--exclude=3Dtemp", "--exclude=3Dpatches", "--excl=
ude=3D.pc", '--sort=3Dname', '-cf', tarname, basename, '-I', compression_cm=
d]=0A=
     subprocess.check_call(tar_cmd, cwd=3Ddirname)=0A=
 =0A=
 # creating .diff.gz between source.orig and source=0A=
-- =0A=
2.56.1=0A=
=0A=
