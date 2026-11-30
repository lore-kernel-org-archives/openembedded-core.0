Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30441.1796038155367387662
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 03:29:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@intel.com header.s=Intel header.b=ZBR52Ia9;
 spf=pass (domain: intel.com, ip: 198.175.65.14, mailfrom: debal.ghosh@intel.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038155; x=1827574155;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=o5inyut79ecDowEFYf1wghSN6PoSFuJTop70UOTLb88=;
  b=ZBR52Ia9VVTaDgCUGIkLq72P+Bu+Rgkl+Xy2yIi8JZ4RGWe4ZvQXg3br
   H6etUviCXXj/adXpCVxL5gsUM7IOUHmemxQsvG4Pqnd1EAHyZ1bzosdjp
   VFTkrZ6jY1Wxw3NKvsG0LFaR6Cs/2c0R20mM8I8AlKB1mjB2olqSkTJWx
   FsCSiv0NuJnB1shdm7bv/QZB/5DnmF6w/Nrkd8P1ZSyF2xYpyj/4bCElO
   xQowx93nhT6uqw/u2wj+7QwCreUxlMOCAyr+RvxelfwvjGZZF2UFj5oCu
   NxucJ0KzNxHK7X/DS42jE4sA6k1Rz1fdtavoS2ybfGB3DqvThrONUdDt5
   w==;
X-CSE-ConnectionGUID: DXRLYNy5Q062QKDuBrOMdg==
X-CSE-MsgGUID: uH09kFojTXKmR8PK65S97w==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4771155"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4771155"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:29:14 -0800
X-CSE-ConnectionGUID: FHr/MqWGRa+NIWu4VudoBQ==
X-CSE-MsgGUID: bgysAwcURgqFDWE43W/Aig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13143628"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:29:14 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:29:13 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 03:29:13 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.61) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:29:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZttcHnD2h6NMj58/Q64HoaPlgClOS1GL8gS+LXxGHqzboJ+lmgzwfg806RzrxpxJn+LcAm1DlbZDRL/RG0NVbVqrXNnc82gj9su4Ax6mrQU9+zP78tnWR6g0rgnvdBFDftzWKSs/vOw5Y4EiG3QhOpXtTuoGZTFRasL0DS9rBVHNxILZL5ihuUO0KUf1kXQTf4dEVgERwbzr4rg0V+QtZ0ttP44kyyplMiDwDtl5kFsR5jZ/WM4ifJJHdkA0JmGlRPb1YFbSlLMNkEwVhFEmtnQd5KWZBS9Hy3UfDMTH865V6Z0RBZuifzvWMYV/wClRnKRSZHCGIp4F74crEhXL+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o5inyut79ecDowEFYf1wghSN6PoSFuJTop70UOTLb88=;
 b=lboMQycCgnDYJHLT0gOPa9vjXgDTGohykPPDx3k4jN7zhMN+68K2z1IsigVzIqYZAaMAE/tgfKJrkBojfkexEyA+OCntL5nQKIydZHfjLc4zZMemN+6vd1A53R7RM9pL69nJWTyF1i9Y0iD55jmnzOUEfesqE22VnLhhRTz1l3rWNNu/fLP9peVmSfCJ547wn/LDwjSUM0wU9IhRlIQj9Z/3dqVhDxEIKTNWPQi16sZKnEQrLN2FdkNg9aV5M4jIcEsy4b9rxjiy1FqaA03+oT6pI3/UpqtdIWV6xlW2yGw18rYQabvFL8asaLEu015eA47SDP45A83s5WyT6lR2Mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA3PR11MB917490.namprd11.prod.outlook.com
 (2603:10b6:806:530::15) by DS0PR11MB876909.namprd11.prod.outlook.com
 (2603:10b6:8:3de::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Mon, 30 Nov
 2026 11:29:11 +0000
Received: from SA3PR11MB917490.namprd11.prod.outlook.com
 ([fe80::e9:a298:bbb0:ff82]) by SA3PR11MB917490.namprd11.prod.outlook.com
 ([fe80::e9:a298:bbb0:ff82%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:29:11 +0000
From: "Ghosh, Debal" <debal.ghosh@intel.com>
To: "qa-build-notification@lists.yoctoproject.org"
	<qa-build-notification@lists.yoctoproject.org>, Yocto-mailing-list
	<yocto@lists.yoctoproject.org>, OE-Core ML
	<openembedded-core@lists.openembedded.org>, Pokybuild User
	<pokybuild@yoctoproject.org>
Subject: RE: [qa-build-notification] QA notification for completed autobuilder
 build (yocto-6.0.5.rc1)
Thread-Topic: [qa-build-notification] QA notification for completed
 autobuilder build (yocto-6.0.5.rc1)
Thread-Index: AQHdeP5uvSeNZjZT00OimGyqGdR75rc+3ffwgAeruvA=
Date: Mon, 30 Nov 2026 11:29:11 +0000
Message-ID: <SA3PR11MB9174907BC981F85BEBE4106570F44E2@SA3PR11MB917490.namprd11.prod.outlook.com>
References: <010101a1f96f774d-78432ac4-7ac8-4131-a918-627d037a8112-000000@us-west-2.amazonses.com>
 <DS4PR11MB3523032CAEB6877482D11BD525F4432@DS4PR11MB352303.namprd11.prod.outlook.com>
In-Reply-To: <DS4PR11MB3523032CAEB6877482D11BD525F4432@DS4PR11MB352303.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA3PR11MB917490:EE_|DS0PR11MB876909:EE_
x-ms-office365-filtering-correlation-id: 98a34ccb-2df5-4566-be67-08df4ed52817
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|4022899009|23010399003|1800799024|366016|376014|4143699003|11063799006|6133799003|18002099003|261009223027099003|22082099003|260925021911599003|260925022911599003|10067099003|56012099006|261102123227099003|261022115727099003|260925021311599003|261026140227099003|261026121527099003|261026130827099003|261028144727099003|261026135527099003|261021133027099003|261021123027099003|261022075727099003|261021135927099003|261021121427099003|261022105027099003|261021130227099003|261022113327099003|38070700021;
x-microsoft-antispam-message-info: stwnLEzKDsUVahihBoicZje8h2TEdnrTrSgDNze+0z+72Svz3ZsSLrEve5guMOIQJQMaOHlLUjre7mYV+FKp/9pGQZAGWCUM3p6JTwppvqSNAa2L1g6c2TlX+NEPoq4S51a5lNw84syAreTvvOlpAlS03BWiNvyEENBpaL5TYE5SF9goWkIYg+uQDNCPqsdFa+JJqb5RktQv/uYKzVtpWPWojsGjNGHHjfWWawXrDACqMxKITFAqdB2WecTw+9Xg8hINgCG1uvAdAs3EiqMMMY2ctmSleS2A7Xp+HDVuCG5nh8zLJvzX+Tsoh1FfJBgg5XapImIYvpMZvm9WxqjDfjRR3JPW0fA2CrWwPM1B9JmCH9wqDYQy3rss2vnI7Z2uXkooE8hIctnZMCzcE2ubFrO9sJf66APBZ43fFEj3lPAfGmAoQm2XZx1sGJVB5euQcu+18pBL1J9mJ/QaKgxuussq10s3gxHkUT+chWpLsys5C7YDK8vYt4Ab4clcbgq0T66VWyQ+Gmfz5EOw7+VTz3oDjit1GqsVOCF6AmuEtduKbBb8l4H8FFM7c0NDGAJEPgawpaKraUfCADbcShgNyo4mZIf5NlRHoXNA+SUO4RuHoLUBoKsowNMtYl2+I5ltIayiTs/rcq7A8/QaAPNDJ5vC5TMmZmlP4V79jZ07/QA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB917490.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(4022899009)(23010399003)(1800799024)(366016)(376014)(4143699003)(11063799006)(6133799003)(18002099003)(261009223027099003)(22082099003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(260925021311599003)(261026140227099003)(261026121527099003)(261026130827099003)(261028144727099003)(261026135527099003)(261021133027099003)(261021123027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261022105027099003)(261021130227099003)(261022113327099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?1RAzJbP5UxLyqMCC6DXYgyvxf43LtDhtIPl8xDGp5LBhBdpBvYYS64zlQW0w?=
 =?us-ascii?Q?JsTVVgB97mi/vam6ssJACkYn6lAscOPJFaIy7LmHgH1ZAFgStI8gs4qYCLrK?=
 =?us-ascii?Q?rZgjqOU8JK643zR/9Xm+mO9moe08GwY27GCjDVfu04vs09rPqb07uNAjLCGI?=
 =?us-ascii?Q?3Ify9Ki2LCYInWDYxEJ0POzp2MK25MSyXS3T1YQozbJWkocFUt+g9rDWL7R/?=
 =?us-ascii?Q?X5ICly1JauqFYIDoSExn9foyrbM/6g0m3/zxlzOXgZv617bEGYf3IlG0o+g6?=
 =?us-ascii?Q?X7uHYb1L3PVcAJOKBJXbvI+nXg0YdaynHrQbdHQ8HFVm5MoYWTz+l715UYYm?=
 =?us-ascii?Q?skBTe1VeiT1+GU7HXJK/eNS0bkzvMGFJL4Lo6bmNL2IZqoJ1mJ+Ws6m8EkPN?=
 =?us-ascii?Q?cPihXpsHjRk0DkQN+cghxpFGBKeRK6ds0obU0NpPMtREf0da6ftW5uwfwsxU?=
 =?us-ascii?Q?Dv75uEr+0zd418RUWkcjWqXN/cvJwDQaMa6WexQh1EJZwrOglSUTNippRqMc?=
 =?us-ascii?Q?ukEgnrGCvX1bVxtD4gJgex9HsmNhk8j/FuO3AdKOtBgrr5PEEvsYFc3zPLRn?=
 =?us-ascii?Q?Vx4G5U9SbpgTPAcVWPYpDW4WYEFYna+vnLwZn89hJJEwWbknK0SYRMZHavQt?=
 =?us-ascii?Q?o4qVRxhzfJhkBsemsT/yL8StT7ZdKz+ULZum4N2MpooqSzw1x+mJJlBHsqXm?=
 =?us-ascii?Q?BJPqsV9o/CUWK1teRFkhcl1vuCwTNl38yGZAAZrUPpgeTA15h2y3R2UGRUF3?=
 =?us-ascii?Q?qBebtoAaPjw9JPDzUunfM3iqt8GjaOGKEHdqL+HYGj66Dly7yGEScekwLmwb?=
 =?us-ascii?Q?AEaN65ToOi5owEvqUWr/YE4aQvc8v5sprz3DW8Lhx7fBZwItkSYIou0Ebxeb?=
 =?us-ascii?Q?JPab2fmqXyw0ZEc3K0yJ/Vhu2YmkO8t4ENIkhh8CzoNDGivZ/9pv0vNN/8Cf?=
 =?us-ascii?Q?gtsy9E255UWJULZc20AgYT5CNvoTmDIWc0wpgiMbcorlkE4bnwWxo+c3nJKe?=
 =?us-ascii?Q?O1lUJ5RW+8qKfY2NnIOCjGKYhy3pv3KN/ZkuPChrjHXqUvLrHQv4z23xugQI?=
 =?us-ascii?Q?ya/X4WVs4CCh6LNpnPL+PMRCKrXDJZUaCuFsntzrDuPcE0VA+quXK91sk0KG?=
 =?us-ascii?Q?EuzypWoLZ5b4ELp3OO1BGoLBWvRl/KmrQRU0vFIqSUA4XUjoEHeVaBv3ubbT?=
 =?us-ascii?Q?RcdozFxBk3sE0IKeKptw2IXKPr6DRjcFn/FY9Tjki4V1k3HlTOgC1pPBZutr?=
 =?us-ascii?Q?KP8TyTdWgye8XKcfnKPsTrJOWtMfg2v0qtseuwWHLTTHap9crxuH5iJwYft3?=
 =?us-ascii?Q?aDt97LvGI/G7oa8/62CpUuTrYlJIECCetPNZOpt/M8hxgLB827MMtuqcVo0L?=
 =?us-ascii?Q?gw3MDksPY2TiJRtgtIFWucd/QGVMESyZzON7FtDDJgMutLExFbQRzYqFdFbc?=
 =?us-ascii?Q?qo0GjGLMqZm9GCYKpp4Lo0gzz815zI7m+Nm3Ly1Z7a7LsXOsGnCFIVzIRpxX?=
 =?us-ascii?Q?7QXj1FohG2kn1dBQ73z524SZ3GXIw+VXc2tguMX+cSEG+N93bKY5PZgWZkLx?=
 =?us-ascii?Q?Rlu6V4Lm5WpAoBm4kyQHxJoArhqSsVNW5ZdDP/NrCwRQfALbqkVedmVOZ2jm?=
 =?us-ascii?Q?iup9uEm3K8SmHwb+XkPVsWCEH27KXG3I7vDWgulAnLljSz8hUQ/LQLqurNCQ?=
 =?us-ascii?Q?HaM87rhulxeQUf3mJppm2jXvL9awvVIiBnJIgD3/xIiuLcOL8pZzrp8CY8FT?=
 =?us-ascii?Q?AK/gDlzBuA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Te6Nguj0D6ps6KJkzrPnjqEFfNf3rLUPPwoVuRJFPcYvSdIqA/IyyNs4YS1G+ATlLI6sZwVvVNUYCPvF4GRdjcdzQGHfFTmb5Fv7bKxsQM9K3nmtlbtIvNROn5UD1dnGfkX9rAZO19zSXIG4ZKjFdkzSd89HohdHZYtF2tVXvMNBNF/bEgrs1Zce+bVhaIaLTzq0+xk2RVw02o9hLw6VUYOF5Dufo07y+czx/0Z528Ns7NZfB0uuHzaBweHTEpE7dlDt5Qt5wM5biesPNauemweYNRjfMuWhlcL/8R/e3z/7qX9Q5nu2nJKK9IWQ1AcW2sJrRyMezOq2Rwq3d/WNqg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB917490.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 98a34ccb-2df5-4566-be67-08df4ed52817
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 11:29:11.7431
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +RQiwIR5bproQ4/AdrSdhW1P+t7MxImyk1CwTdjRMq+xU4hS1x1Jmj8FlyDSW8jkg/PWn/LKFrg21o2bMkro4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB876909
Return-Path: debal.ghosh@intel.com
X-OriginatorOrg: intel.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 11:29:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251589

Hi All,

QA for yocto-6.0.5.rc1 is completed. This is the full report for this relea=
se:=20
https://git.yoctoproject.org/yocto-testresults-contrib/tree/?h=3Dintel-yoct=
o-testresults

=3D=3D=3D=3D=3D=3D=3D Summary =3D=3D=3D=3D=3D=3D=3D=3D
No high milestone defects.

No new issue found.

Thanks,
Debal Ghosh

-----Original Message-----
From: Ghosh, Debal=20
Sent: 25 November 2026 20:42
To: qa-build-notification@lists.yoctoproject.org; Yocto-mailing-list <yocto=
@lists.yoctoproject.org>; OE-Core ML <openembedded-core@lists.openembedded.=
org>; Pokybuild User <pokybuild@yoctoproject.org>
Subject: RE: [qa-build-notification] QA notification for completed autobuil=
der build (yocto-6.0.5.rc1)

Hi all,

Intel YP QA is planning for QA execution for YP build yocto-6.0.5.rc1. We a=
re planning to execute the following tests for this cycle:

OEQA-manual tests for following module:

OE-Core
BSP-hw

Runtime auto test for following platforms:

Alder Lake
Amston Lake
Arrow Lake
Bartlett Lake-S
Meteor Lake
Raptor Lake

ETA for completion: 27/11/2026.

Best regards,
Debal Ghosh

-----Original Message-----
From: Pokybuild User via qa-build-notification <pokybuild=3Dyoctoproject.or=
g@lists.yoctoproject.org>=20
Sent: 20 November 2026 20:20
To: yocto@lists.yoctoproject.org
Cc: qa-build-notification@lists.yoctoproject.org
Subject: [qa-build-notification] QA notification for completed autobuilder =
build (yocto-6.0.5.rc1)


    A build flagged for QA (yocto-6.0.5.rc1) was completed on the autobuild=
er and is available at:


        https://valkyrie.yocto.io/pub/releases/yocto-6.0.5.rc1


    Build URL: https://autobuilder.yoctoproject.org/valkyrie/#/builders/29/=
builds/5161

    Build hash information:=20

    bitbake: 6e260eb6ab1631607ea414d9ff8ede1155faa5d9
meta-agl: f5bae8295caf377908099079d810321d3acc2463
meta-arm: 673e8d7c5dcd14de58092eb73e6ecc5eee5c1735
meta-aws: a498da240af9a9c80a8a3d4bd494c2e12165c74e
meta-clang: ef0d22f21910a0c30c967eeb17d8f209806e2d81
meta-intel: fcd2544222aa8e2f6caf100b854971cf1618a8fe
meta-mingw: 5876c193da3ad86b5e23012374b5350e49b0c755
meta-openembedded: c0fcd7cca3760ef24e087ac4a31b8f357cb204da
meta-qcom: baecdeaf8f7fed25f553d4cc8f6ee554f548c6b6
meta-virtualization: f27e2594ab43f4e596eb8e287e7e446ef4064810
meta-yocto: e941c69844c28fc40c4f149251f7281207525abe
mixin-wrynose-linux-firmware: d0fd372d1da9cacca04585f7a1b088fdfb32b77e
oecore: 16a03ed6c2db2fa1d7edac4f288a74958a00eb9f
yocto-docs: a361ccfc75eb853805e5acd4ab32b439f6d0af06


   =20
This is an automated message from the Yocto Project Autobuilder
Git: git://git.yoctoproject.org/yocto-autobuilder2
Email: richard.purdie@linuxfoundation.org


    =20


-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
Links: You receive all messages sent to this group.
View/Reply Online (#768): https://lists.yoctoproject.org/g/qa-build-notific=
ation/message/768
Mute This Topic: https://lists.yoctoproject.org/mt/122367495/9976127
Group Owner: qa-build-notification+owner@lists.yoctoproject.org
Unsubscribe: https://lists.yoctoproject.org/g/qa-build-notification/leave/1=
4426999/9976127/44033455/xyzzy [debal.ghosh@intel.com]
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-


