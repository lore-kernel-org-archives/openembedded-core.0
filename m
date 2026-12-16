Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7337.1797415203088859841
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 02:00:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@intel.com header.s=Intel header.b=HTVcqXH4;
 spf=pass (domain: intel.com, ip: 198.175.65.11, mailfrom: debal.ghosh@intel.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797415204; x=1828951204;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=+NUqZszwdn74bBNHC9l2SCLu8V6jw1vJYbLM+Lh+KyE=;
  b=HTVcqXH4kwmUCC/TDkzHDwEURETa+ZQ7vqJae1AJVg32VF3IiRsYWuQr
   E9m3GGU1dUyyjl4OE4VKau6gp2oJE6k9pqe88M7PoRo+zIUhGTxTqHwT2
   AY2DeWEg1p9SlZeQrUmynMSBQ/H/Kc511AvoNImIe7JeAxuvrsScnOJKM
   zclbMm8e4XOvBQnE8Xk7osfRLBRkHRSDrAxes0Z3RLwx0FE5JwxbmMDrn
   qTWNMOcDhjsDzRarfmihh8aNyz8x1LdpfrX5wTT17/438nEqAZszXnCsI
   bvFYkdSwOK06hHjI7SK+t/G1btGQ/nfZwRmbd9qwIRGBex2e0LFGLjuTi
   Q==;
X-CSE-ConnectionGUID: Ka/uycpjRDGy0wPCNVhb3g==
X-CSE-MsgGUID: gRsfPZb1TB6HuU06BF6Gew==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6389236"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6389236"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:00:03 -0800
X-CSE-ConnectionGUID: 7/DyqJuDRN+IZdp8i1AMNQ==
X-CSE-MsgGUID: 7mMdWR1mRlKUwOCqv7X9lQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="8824144"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:00:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:00:02 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 02:00:02 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.67) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:00:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=srLaDOAudHCaIkpguXG12aBn23Pgu+WJOguHAiLCpB5U0bkkzYB4yupoH2c+i6oiIzJO5N2wjQ4+f2bBD8c6l3Qbu9RfjOqUjW5TFl4Ic/yXWiRgK5FVGuMTXMSn13ISb5D10dORercmOAT5kSIHTrtElZw0BDEFuQ51nWUvEKsufPhGrwgj2vjB+W47KRgkoWhMh2jYpRqv2UY2PVbpZvoTzw/YSsHuImTJxf42JKTdmXpeEC7cKDZ485GMnf90ffr4KIp9u9UqebXBTh8F3Thc7t4rHjMw+rywpp2lHLJmQQXt/1I+cnXGdkS4uu6TAhFRnCWO+TLbOhj1kBnP9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+NUqZszwdn74bBNHC9l2SCLu8V6jw1vJYbLM+Lh+KyE=;
 b=PWV8ekbK8sgTtlMCfsznHUkFeKD07S/Yx+TDydJzXXFprjI0DRafHh6XtoPt+qF85Z8aTiZH999Yn8YX8TtT5dqPqFExJolbiy1vBfrpOr6RTzuoCqY1srwjVDATOHALh9+vMhVs2wST7pQpoLmlDG/6ibA8Pg0M/p+7LbaFUFqV6nlw1orDzLJKjoweoEZ8aFo5q/mHhK5UlhR8U9yxAT/wRbjDWF5W7TPCSCEO7FPBjd/LYXAUGPrVD3IrT1ZIrouJFEUiGN2NNOo/pYHRSBN5/jup+BSwqy6TB/3Bl+RO0mVZsXTx56mNIPvyOUFHXujchzKPvdx+h5t+X7Gtbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by PH7PR11MB5820.namprd11.prod.outlook.com (2603:10b6:510:133::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:59:54 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 09:59:54 +0000
From: "Ghosh, Debal" <debal.ghosh@intel.com>
To: "qa-build-notification@lists.yoctoproject.org"
	<qa-build-notification@lists.yoctoproject.org>, Yocto-mailing-list
	<yocto@lists.yoctoproject.org>, OE-Core ML
	<openembedded-core@lists.openembedded.org>, Pokybuild User
	<pokybuild@yoctoproject.org>
Subject: RE: [qa-build-notification] QA notification for completed autobuilder
 build (yocto-6.2_M1.rc1)
Thread-Topic: [qa-build-notification] QA notification for completed
 autobuilder build (yocto-6.2_M1.rc1)
Thread-Index: AQHdh/lUr8rm+ODyZUuj2PCzWUrwAbdcTqQggAMpHhA=
Date: Wed, 16 Dec 2026 09:59:54 +0000
Message-ID: <DS4PR11MB352303CB78E9C5469987C2D20FF45E2@DS4PR11MB352303.namprd11.prod.outlook.com>
References: <010101a25764cf6b-47c6f805-4232-49c0-bad7-0cfe5e03c0c9-000000@us-west-2.amazonses.com>
 <25155afb569da55ab1307fcaa25ed83a057e6788.camel@linuxfoundation.org>
 <DS4PR11MB3523034BA7AB196684672257CAF4502@DS4PR11MB352303.namprd11.prod.outlook.com>
In-Reply-To: <DS4PR11MB3523034BA7AB196684672257CAF4502@DS4PR11MB352303.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR11MB352303:EE_|PH7PR11MB5820:EE_
x-ms-office365-filtering-correlation-id: f02d2a1a-2df4-46c2-2497-08df5b5b5561
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|4022899009|1800799024|366016|22082099003|38070700021|18002099003|261028144727099003|10067099003|261026135527099003|261021133027099003|261022115727099003|261021123027099003|261021130227099003|261009223027099003|261021135927099003|261022113327099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261102123227099003|261026130827099003|6133799003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: JlEVQNvRMvh85u5qI15gZvytVQbdZ328RVH7+5E7aC+hAjBHLwKQYqxnnqsWjnPoQSWabFg2tgLnFaoQ6i8t89aXg5fhzDt2aWiQBPYlE+W3IsjFTaJVlD2ypP/JR1/+GUZNPC11zP82oMS2S/7NaLJGolrUXXpMZnyjsDu/Z/ay5rVZPAGpE5Ri+ix2Q04SJuMed+7yzxF0Mm/tEI8XTrtCnYcUsS0fRRqLILyBm6JUeSyBjI8naT6WbU7Vz2uLY7Yme9KIWqMEYNYDNcje5VJUpFOKn7VvH3/3U93o07gn75aTOxbhvRpcINOYlorYIl3HOzzZd7iQaZkkfbXjSntY4z87PfnLRGUt6WHczc6ndsQ69ishYFtA6ssmyC0xLUB/iKchQCm089wZVo3SQaUjL78rJuxiLJIvl/RRdF0HYFsSAfT655YYYOIpkzkRroCKLc5Z4wP0MAcFde+Cr3mFpCMbMaxJ+yBY5Z0aAZ4ca81khzcYSoTWHssvM6c2Xf8j/XkqbFiOjZ3PgiKSdkdTkvSZyym93/+G658LY+eZWnWfxVDRA6rcYo2cHrM2JMkBWycOrGWl/bBLt2Oz/r34b70NKDTiab2AH/azB7v7JLRgYRspbh47OzA0DFWSNzwuiCNWbmC3I172OW5+lzeMl7CdKJf3EmyxWV36cEY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR11MB352303.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(4022899009)(1800799024)(366016)(22082099003)(38070700021)(18002099003)(261028144727099003)(10067099003)(261026135527099003)(261021133027099003)(261022115727099003)(261021123027099003)(261021130227099003)(261009223027099003)(261021135927099003)(261022113327099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261026130827099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?T2c0ZURIOEl2OW5oNDlkNjFXTE1vZjQxV0F2V01RUmlaTzF0UDM0djZ1eDdZ?=
 =?utf-8?B?NnBXNmV4U3lqeWs3UEpjaEF2ZUIxVnQ3RFE2SjM2eUttc3BDSUgwdG00Z3Mw?=
 =?utf-8?B?MGh3Nlc1ZnVnZXJzc0Vzcld0YW50WGFTS3R0c1NvY0ExWU5uRVhJTnhIdEVs?=
 =?utf-8?B?dWdNMjB4WjRiMldxeVZodTYzeHhaMVpaWGNJRS9SQkxlY284a3hFaTE5ckZD?=
 =?utf-8?B?UHVUZXduaWpRcSt4dVJPbnBBWWNBS0NGdnV5YjhEM3lYMHFueitSbUEya1hn?=
 =?utf-8?B?UW0wK2J3YnJWb3phUzNETTI3ZGZycFlwSkphQktoMk5FY25oc2dwYkUwOUlw?=
 =?utf-8?B?QmhQZVZzVUZLWTlpVXhuTnozRFZLL1NneFhKcVErVXZZbHE4NXgxUEpmZGFQ?=
 =?utf-8?B?UHEwcTVMZ2J0dEcweEZvTUtTcndzRS9SWS9Eb3NMTzlNTFAxUTAyM1JNQW9s?=
 =?utf-8?B?b1FvL28rUDlCK1Y5SnVON0svbDBCY0Fudm1SZTdUa2NvY2oyOTZXN3hkbDEv?=
 =?utf-8?B?QVprT2xSVFNYajA5bWFRY2VpUzZFUzZUWUVqaUMyQzJSNUdFMWVaQ2RtNVMx?=
 =?utf-8?B?VHd4aWtkOTQwcFhjYXI2VFloVURyYmF1bWFYNzVCODdHK3pvQzRlb29Fb2xs?=
 =?utf-8?B?dUkzNkdxRFRLSHNJaFBpalVTcDEyajFnRk1Cdm9jUW5yYXZNMC9FQnc2Q2VZ?=
 =?utf-8?B?MTNqSGIzR1RWcnBCeXpDSURRZ3RHeS9RSFZLMzJIek8wVFArZ3JJWE94Wlhu?=
 =?utf-8?B?bWRlOG5kckpORE1vYnJRcDVDa1JldUttZnpTblpDUXZnM21rVVowZnNsZkV1?=
 =?utf-8?B?OWNKZlhCSGpWWG4vcUtDNDJQUXkwb0piaWU0VkJqMHdNRjB2MnNIZUpHck5n?=
 =?utf-8?B?Z1VJZHVyTHBldWRvb3pReG9PNGlDL1I5cnpxNzhDUkdVSGFwMEFDQ3EvSDdy?=
 =?utf-8?B?MHNrcWU1bG5FczZzUTdrWFBZODlVQTlZbmhONUNtRFhZYnF6UTdKQ042Y2RY?=
 =?utf-8?B?M3NCZFh5clpBOGZNblFjbTlubXJQUVhJWi9JZTZYZjY2ZmdNMWxROU1pem4r?=
 =?utf-8?B?dWMxRFFMeXJCSjQyN0oyRS93ZHk4cWk2V3M2Q21UM1RqZzQyTmlueVlJZk41?=
 =?utf-8?B?TUc5RUNiQWlLTW12QWpBOGxpc0NjemM4N0VRdXd6Y3AzdEZjRHdDUHloSXQr?=
 =?utf-8?B?WDh6NWRYL2tOYTRyZGJSbG5BZjFvczJGemttY3pSQzkrdWlmY1FOTGd0NW9B?=
 =?utf-8?B?bW9tdnozZXFUQUx6dHV4RFJsdnBGN3hMd1NmLzc4WWgycDJXTTVHS2lhNVg0?=
 =?utf-8?B?UXpKWC9LemRXRGdTWi9GUE51MFIzR3FIT0ZlV2k4R3FPUjh2ZXRkWVJxS3gz?=
 =?utf-8?B?aXZNSkVpQmJ0S3Y5ai9zY012Mm95N2NvaUttZDA5TGxGdS9qYjc5cnNJRDAv?=
 =?utf-8?B?RDNMUW5Xd2lLUlAwR0l3VlhzSG5yT3BUQXdoaUwyZVBPZFR1YmRCVnd6aUNs?=
 =?utf-8?B?ODRjT0xJbTJ2eDAzVlQ0dzVPekhTejc5dVdLNGdEZExLcHAydDJHRzRwRlB4?=
 =?utf-8?B?UEYzdTdWYWY4RnExb05BcUdENVdub1FUcWJrbmM1T2ZKLzQ2d1Bvc04reExI?=
 =?utf-8?B?SHBpUW16a1FxMWRReUE4SWYwSHdEZ1NJZFN4Y0xvOGpzcE5hRzZqeVpWSW9x?=
 =?utf-8?B?NUtHWHdOZ0NKclU0SmJhL0VzbG1HYzJoUDZxK1BZWmFKOVNIM0xNWDBVV2xY?=
 =?utf-8?B?UEt5ZHJYSlJwU1AzUVVGQ0VMRXBOQ3VpUG9tOW1Vb1ZYbkpyTzVhL21NUmxB?=
 =?utf-8?B?ZGh2bHAzdEpid1c2aW1NSFE4SU1TaUt3RHZpRnZGK21XMEdsWkVvMlF5S2N3?=
 =?utf-8?B?T3JyNGtBV21IM1FzYm9PVW83K3NzRzRrZk9WUGlMbGdkSElpN2s0YUFEaGZF?=
 =?utf-8?B?TDhKc1lGeXZMY01JZ1crSm83Y3B0Zmw4NFpkR3lqL1lMbW5IYnZQc0Z0WWh6?=
 =?utf-8?B?RS8xVXppTm9LY2toWGtHV3NVSjJoR3dhRTN3d2lWc1RRZ1ZIMUpnckxoT1JM?=
 =?utf-8?B?MDBzS25HbHdHRHU3NkplZWVUMDZySi9FKzNEWmRjR21ZRDIxZnYwdmxQZFhU?=
 =?utf-8?B?WVA5MC9oeU9EelJKck5OZHB0aDQ3WkhkdkwyaUM2dHFXWmFrSHh6Y0R4U2V4?=
 =?utf-8?B?QWFhaElsUE4xTE5lK01GNEtVZ3Y5K0JOeVVBVTJOYUxFbHI4V09WaDJQSHpR?=
 =?utf-8?B?cTRLYmZ0VHUvcnlKV0Q4amNObGFhRmtsWkhMb1hmTGo2MnFuNlRmeUZsQk9C?=
 =?utf-8?Q?c0++3tS6Fpmi1SaXE3?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: T1M6gBFJUeqvTKJj3GT0xXfXtCubXZyCpYDrGt5w/D46fuIE+7+N73zJV4xklkAxY1SYd5H/DxCc9SmIFpyob0ViFQr9umPvUXYtIloByiQyy1Bort+swbEy1dn5/rL9KXhF7a1xrBQrDtOMFUynspcopKmltl1z9ZowukPDfTRYH98XJRDaYvLr5TbFZaF3VJSUoAMyAqggXUh5F+GV8qxkG/lp2pQAtAcQBtRP4hdry/OKYC8J2W98gBtunMLa5RcNuOG6PgiYYlI+a/ljZ+VJga6Jq39lEGBQoz4SXRXIR3gGeXPqmdidHHtrEC2UKN7YbOcPBgE1GbsRkr576w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f02d2a1a-2df4-46c2-2497-08df5b5b5561
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:59:54.1851
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: g+sOvq10jKk+wlRuiJoR8r5ITRmHbaNSlCOeZBvlw9udG5UQhv6yFWG9DEa5Wg4CG4pTOX0xOo6KQqzYdst1sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5820
Return-Path: debal.ghosh@intel.com
X-OriginatorOrg: intel.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:00:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253075

SGkgQWxsLA0KDQpRQSBmb3IgeW9jdG8tNi4yX00xLnJjMSBpcyBjb21wbGV0ZWQuIFRoaXMgaXMg
dGhlIGZ1bGwgcmVwb3J0IGZvciB0aGlzIHJlbGVhc2U6IA0KaHR0cHM6Ly9naXQueW9jdG9wcm9q
ZWN0Lm9yZy95b2N0by10ZXN0cmVzdWx0cy1jb250cmliL3RyZWUvP2g9aW50ZWwteW9jdG8tdGVz
dHJlc3VsdHMNCg0KPT09PT09PSBTdW1tYXJ5ID09PT09PT09DQpObyBoaWdoIG1pbGVzdG9uZSBk
ZWZlY3RzLg0KDQpObyBuZXcgaXNzdWUgZm91bmQuDQoNClRoYW5rcywNCkRlYmFsIEdob3NoDQoN
Ci0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBHaG9zaCwgRGViYWwgDQpTZW50OiAx
NCBEZWNlbWJlciAyMDI2IDE1OjE1DQpUbzogcWEtYnVpbGQtbm90aWZpY2F0aW9uQGxpc3RzLnlv
Y3RvcHJvamVjdC5vcmc7IFlvY3RvLW1haWxpbmctbGlzdCA8eW9jdG9AbGlzdHMueW9jdG9wcm9q
ZWN0Lm9yZz47IE9FLUNvcmUgTUwgPG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRl
ZC5vcmc+OyBQb2t5YnVpbGQgVXNlciA8cG9reWJ1aWxkQHlvY3RvcHJvamVjdC5vcmc+DQpTdWJq
ZWN0OiBSRTogW3FhLWJ1aWxkLW5vdGlmaWNhdGlvbl0gUUEgbm90aWZpY2F0aW9uIGZvciBjb21w
bGV0ZWQgYXV0b2J1aWxkZXIgYnVpbGQgKHlvY3RvLTYuMl9NMS5yYzEpDQoNCkhpIGFsbCwNCg0K
SW50ZWwgWVAgUUEgaXMgcGxhbm5pbmcgZm9yIFFBIGV4ZWN1dGlvbiBmb3IgWVAgYnVpbGQgeW9j
dG8tNi4yX00xLnJjMS4gV2UgYXJlIHBsYW5uaW5nIHRvIGV4ZWN1dGUgdGhlIGZvbGxvd2luZyB0
ZXN0cyBmb3IgdGhpcyBjeWNsZToNCg0KT0VRQS1tYW51YWwgdGVzdHMgZm9yIGZvbGxvd2luZyBt
b2R1bGU6DQoNCk9FLUNvcmUNCkJTUC1odw0KDQpSdW50aW1lIGF1dG8gdGVzdCBmb3IgZm9sbG93
aW5nIHBsYXRmb3JtczoNCg0KQWxkZXIgTGFrZQ0KQW1zdG9uIExha2UNCkJhcnRsZXR0IExha2Ut
Uw0KTWV0ZW9yIExha2UNClJhcHRvciBMYWtlDQoNCkVUQSBmb3IgY29tcGxldGlvbjogMTUvMTIv
MjAyNi4NCg0KQmVzdCByZWdhcmRzLA0KRGViYWwgR2hvc2gNCg0KLS0tLS1PcmlnaW5hbCBNZXNz
YWdlLS0tLS0NCkZyb206IFJpY2hhcmQgUHVyZGllIHZpYSBxYS1idWlsZC1ub3RpZmljYXRpb24g
PHJpY2hhcmQucHVyZGllPWxpbnV4Zm91bmRhdGlvbi5vcmdAbGlzdHMueW9jdG9wcm9qZWN0Lm9y
Zz4gDQpTZW50OiAwOSBEZWNlbWJlciAyMDI2IDIxOjUxDQpUbzogcWEtYnVpbGQtbm90aWZpY2F0
aW9uQGxpc3RzLnlvY3RvcHJvamVjdC5vcmc7IHlvY3RvQGxpc3RzLnlvY3RvcHJvamVjdC5vcmcN
ClN1YmplY3Q6IFJlOiBbcWEtYnVpbGQtbm90aWZpY2F0aW9uXSBRQSBub3RpZmljYXRpb24gZm9y
IGNvbXBsZXRlZCBhdXRvYnVpbGRlciBidWlsZCAoeW9jdG8tNi4yX00xLnJjMSkNCg0KT24gVHVl
LCAyMDI2LTEyLTA4IGF0IDIwOjQyICswMDAwLCBQb2t5YnVpbGQgVXNlciB2aWEgcWEtYnVpbGQt
bm90aWZpY2F0aW9uIHdyb3RlOg0KPiANCj4gwqDCoMKgIEEgYnVpbGQgZmxhZ2dlZCBmb3IgUUEg
KHlvY3RvLTYuMl9NMS5yYzEpIHdhcyBjb21wbGV0ZWQgb24gdGhlIGF1dG9idWlsZGVyIGFuZCBp
cyBhdmFpbGFibGUgYXQ6DQo+IA0KPiANCj4gwqDCoMKgwqDCoMKgwqAgaHR0cHM6Ly92YWxreXJp
ZS55b2N0by5pby9wdWIvcmVsZWFzZXMveW9jdG8tNi4yX00xLnJjMQ0KPiANCj4gDQo+IMKgwqDC
oCBCdWlsZCBVUkw6IA0KPiBodHRwczovL2F1dG9idWlsZGVyLnlvY3RvcHJvamVjdC5vcmcvdmFs
a3lyaWUvIy9idWlsZGVycy8yOS9idWlsZHMvNTI4DQo+IDINCj4gDQo+IMKgwqDCoCBCdWlsZCBo
YXNoIGluZm9ybWF0aW9uOiANCj4gDQo+IMKgwqDCoCBiaXRiYWtlOiBlZTJlMWNmZjAyMzE2ZDVi
M2E2YWY1NmNkZjFjN2VjMTVkZmYyZDg1DQo+IG1ldGEtYWdsOiBjMzZmMGUwYmJlZDYwMDBmMjhj
ZmQxMDQxN2MyODBjOWZkY2EzN2NkDQo+IG1ldGEtYXJtOiA3OTA0MGEyNTZiNWJmYmNkOGRkZjNk
NmM2ODY3ZjU1MjA0YzllNzBlDQo+IG1ldGEtYXdzOiA5NDVmYTc1YjhmNzE2ZjFlOWZmYTdkMWUx
OTc4MGQ3MjljN2UyOGI4DQo+IG1ldGEtY2xhbmc6IDU1NTg4MjQ4NDA3NGJiYzk3ZjNiZDJlNmNl
ZDdjMzRmMWFkNTQ4ZjgNCj4gbWV0YS1pbnRlbDogMjVkZDllNDY3ZTA2NzU0MzAwNzM4MDFjOGI5
MzFhZjBhNDc1OGIzMA0KPiBtZXRhLW1pbmd3OiA2NTFiZmQzYjNjZmI5YzUxZDM5NTNjYTk5NzE4
MzRhY2M2ZjRlZjE0DQo+IG1ldGEtb3BlbmVtYmVkZGVkOiA1YjM4NGY0NTE2MTljODQyZDgwMjhk
ZWJjNGUxZmFkNDMyYmZhNzQ2DQo+IG1ldGEtcWNvbTogYjZkZjA4N2JjYmRkZWUwYTljODY2MTIz
OTUxNDdhMGMyOTMxNzJjYg0KPiBtZXRhLXZpcnR1YWxpemF0aW9uOiA2Y2ExMTI2MDQ3YWMwZGE5
MmJiODY2NjdlYzkzYjBkZjBjMDU4NzlhDQo+IG1ldGEteW9jdG86IGI3ZDdiZWMyOGNiZmQwZGUw
YWIzNTYzNDgwZDJiNjI1ZDIxZGI2NWINCj4gb2Vjb3JlOiBkYTUyNTMwMDAzYTI0NjczOTliZjdl
MTU5NTE2OTJkMmNmMmMxMjA2DQo+IHlvY3RvLWRvY3M6IDdhM2Q0Y2Y1N2QyYjFlZTM5OGYyMzRk
ZjFmYTBlNzNjMWZhMDZiZjANCj4gDQoNCm1ldGEtaW50ZWwsIG1ldGEtYXdzIGFuZCBtZXRhLWFy
bSBmYWlsZWQgZHVyaW5nIHRoZSBidWlsZCBidXQgdGhpcyBpcyBleHBlY3RlZCBhZnRlciB0aGUg
cmVjZW50IGxheWVyIGNoYW5nZXMuIEkgdGhpbmsgdGhpcyBidWlsZCBpcyBnb29kIGZvciBRQS4N
Cg0KQ2hlZXJzLA0KDQpSaWNoYXJkDQoNCg0KLT0tPS09LT0tPS09LT0tPS09LT0tPS0NCkxpbmtz
OiBZb3UgcmVjZWl2ZSBhbGwgbWVzc2FnZXMgc2VudCB0byB0aGlzIGdyb3VwLg0KVmlldy9SZXBs
eSBPbmxpbmUgKCM3ODApOiBodHRwczovL2xpc3RzLnlvY3RvcHJvamVjdC5vcmcvZy9xYS1idWls
ZC1ub3RpZmljYXRpb24vbWVzc2FnZS83ODANCk11dGUgVGhpcyBUb3BpYzogaHR0cHM6Ly9saXN0
cy55b2N0b3Byb2plY3Qub3JnL210LzEyMjY2MTI5Ni85OTc2MTI3DQpHcm91cCBPd25lcjogcWEt
YnVpbGQtbm90aWZpY2F0aW9uK293bmVyQGxpc3RzLnlvY3RvcHJvamVjdC5vcmcNClVuc3Vic2Ny
aWJlOiBodHRwczovL2xpc3RzLnlvY3RvcHJvamVjdC5vcmcvZy9xYS1idWlsZC1ub3RpZmljYXRp
b24vbGVhdmUvMTQ0MjY5OTkvOTk3NjEyNy80NDAzMzQ1NS94eXp6eSBbZGViYWwuZ2hvc2hAaW50
ZWwuY29tXQ0KLT0tPS09LT0tPS09LT0tPS09LT0tPS0NCg0KDQo=
