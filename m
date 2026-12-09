Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6169.1796807401005899599
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:10:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@intel.com header.s=Intel header.b=VjH/RBZ/;
 spf=pass (domain: intel.com, ip: 192.198.163.9, mailfrom: debal.ghosh@intel.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796807402; x=1828343402;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=OQerSdGgxYCrDbGs/qwKupSeoIY7WmsCd2G6fIcobC4=;
  b=VjH/RBZ/3cHdKcJgJmpMB0H1PXzNOe1Otg9zfc/l3y7xEAtNGN9Xroit
   Y/gfq6OarUK2qYCaxEPdn8pzzN2eEzFWoiGueaP/wWhJjakVWOzY5f1VG
   xii0afstiD4u00fHwaTBA/srGVgzoNl8krT+UqlbWBhvPNYw9xqPyOXTA
   YXmcbmEgUegMcvvHMiPhl8uZZkRJkPRS/GSTwAISbWpEUm4nqeRQM9TnW
   uYEZrmkRpcAJF21lrRNY5snqMyhO8iZtF4Nhj37lv5swlbbCOAMuqsNMd
   IxoZ6NvGTkY2ais9ALFWPxzCBNqqcR2PDQY+rPb+PgQiRyOId14nSATN3
   w==;
X-CSE-ConnectionGUID: OtynZdTDQauugzKoVDFRqw==
X-CSE-MsgGUID: x/LJMChmQwW/LpkLL3LslQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5638027"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5638027"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 01:10:01 -0800
X-CSE-ConnectionGUID: gkz2w5qLQKCc2Uh5bH94lg==
X-CSE-MsgGUID: PMIC0e4MSSmSWZrgjm/u5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6713458"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 01:09:55 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:09:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 01:09:52 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.7) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:09:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y5dioz2YzS71kzHKDUh3jWwHCWjJlse4QowKBo5rlh9Ee3jI+IsoaTEHZ4CETfXUmMOeSVhJVhfMu57BIFy4Wuq0GY4Hu7M2pGS60qk5KMhzVCHcIntp+v6SvivwNQlY+uyO/HW5J3sSBfwe4UTAazMW/6onwnxeuZGXEI0broLkjm4XA3DFaEs0RmypUzUWapdsZxToFO5UZrKdegXv3gtoFhws3EYQ+34yP6IhEBySDiYuejrgyiyVdEeNKWHMyDlc8Zkk977TLsRW2JxL25M6/vjAIcrIfEXL6jviVztCNqZua8qomJ6XHNA7v+MBK8NMxTPHeWSnaeowwTRj4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OQerSdGgxYCrDbGs/qwKupSeoIY7WmsCd2G6fIcobC4=;
 b=ltiQf8akQA+Uy43+IREahx919w8zCaK81O42vN6OXJZZwyjJjWJ1qZvksGeJ+ZX9+rK3mgBjm/hSMqL27bZ9U3tqZ6cCkwVJtTlmvw3MtTFnDXwkp9FoyjvMBk9JZQFEPObDIKW2PJYUXX3eJw7HYkyGThFkhW19e1ByGTtDo8SToPOFFytTuq2XrJ2BuUz1/U6o+63lwsoFuplJGtO5Eh4GTSoK/nVnWh2Lyg8OF575o0aEXdpiPOkb5s3Jf4vbkl5/HKVkc61YCz+03IRADZCTkzJ/jLy6z2Kp7SdurxvA0Zu0NGaYUthhGHUVQRAP3Z/awXZnywdoHRZC7Cg5Qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:09:43 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:09:43 +0000
From: "Ghosh, Debal" <debal.ghosh@intel.com>
To: "qa-build-notification@lists.yoctoproject.org"
	<qa-build-notification@lists.yoctoproject.org>, Yocto-mailing-list
	<yocto@lists.yoctoproject.org>, OE-Core ML
	<openembedded-core@lists.openembedded.org>, Pokybuild User
	<pokybuild@yoctoproject.org>
Subject: RE: [qa-build-notification] QA notification for completed autobuilder
 build (yocto-5.0.22.rc2)
Thread-Topic: [qa-build-notification] QA notification for completed
 autobuilder build (yocto-5.0.22.rc2)
Thread-Index: AQHdg7Ur1SPz0fYU2k6MU46K64BM7LdUcdQQ
Date: Wed, 9 Dec 2026 09:09:43 +0000
Message-ID: <DS4PR11MB35230355EB0F45D9CB1AE6D717F4552@DS4PR11MB352303.namprd11.prod.outlook.com>
References: <010101a23f003299-71aebd5a-802b-4a9e-bd78-05748d93ee92-000000@us-west-2.amazonses.com>
 <DNBPYGH415FX.3UNUN3RRVWOCF@smile.fr>
In-Reply-To: <DNBPYGH415FX.3UNUN3RRVWOCF@smile.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR11MB352303:EE_|SN7PR11MB8066:EE_
x-ms-office365-filtering-correlation-id: 6f8bb61a-a194-47bd-968b-08df55d42a0c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|4022899009|23010399003|366016|1800799024|376014|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|261022113327099003|261022075727099003|56012099006|10067099003|261021133027099003|261102123227099003|261026135527099003|261026121527099003|261021135927099003|261026130827099003|261022105027099003|261021130227099003|261022115727099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: sBWgWi75OQWVus6QV7RTZ0J9qxIwr1L+g1MOzHhNnMObINBuLfzC5mVXpTwDh1JP1j4V+iMAO6mKjIQTOa/tvDKsnoLax3Y1+AcqGMsojYj3QCRCncQV+mbu75OwNVoDgCFZ8JDjzBODX4EY+0lj2rzUi1laScxmlC+2y4BSaDP/SGuhCuOCJkmF2be9920NGShZdCKeUIK7498ZZ56maTaQAYk4prx9sWP4bzFNoqOKCRJWr/UQytFmCIuQgMNlXkEWKwJHItb/WIksFOwvxhXq8AaZsxc32gaFjqm2QRWUVAyb4YLFyXycLuNkqpb6nMC7CXbDxfoqaBPgZuUlmANxV3Ksn5pHmS04Ft+3PPx2cpG9a80kJK/kIUwbGIzsjQT931ciyrnyDrcPUFiTrzOyDCjj33TCoqHMl/L/iCOBXFYadV3BP37pL7Q3GCNvoW4Enqs/tMAn1uLQhy0NwSCik6hWq4rNVhHuiKhM/T4gkCUtvPJq8bNxj5xYnwGuzF0WJrERowiFtU4ewFlx920TmAy37LtzEe1LhPqsVcoIkhjjLegQWKXx9BIIDjF9bbz7YmVv8d5OUPYI4VylunYsEYoBZvePkF8p2gkoOiIo5M+y2Z4RKZcxyQy7TdcKFHpEpR4L5UiNnRAX6cDrC3JqElNdYAp1/K216JaI1lw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR11MB352303.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(4022899009)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261022113327099003)(261022075727099003)(56012099006)(10067099003)(261021133027099003)(261102123227099003)(261026135527099003)(261026121527099003)(261021135927099003)(261026130827099003)(261022105027099003)(261021130227099003)(261022115727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aXZrUHNyUlRVUmVUNWhDUkR4UlZYdGhiM0xjakovZWdYT3lxYmd6RzFja01C?=
 =?utf-8?B?Qnl4V2xiZ3VNOVdEYk1uak8wcHNGU2tGQmNDVXFtSC9VSHc5aHdxeVFpMFV6?=
 =?utf-8?B?WGt2SGd5Y1RNNVJPVzd5SjU3ZFZuSHowZUgvbXd1RFd3OGcrZTVoaTVnOFAy?=
 =?utf-8?B?cFhCWnJUUERheS9JaURFdmt3RWRldkxtMlMwaFFkWXlKVEZ4QkNsUlJIVE5t?=
 =?utf-8?B?OW9Obm1hVlYvUkxidDVNQXR3ZHRwb1dYdUNUMHNoeTlDbVZGcEFaMnFVaXZz?=
 =?utf-8?B?RkNHaWd3bGs0QktxUDB6TEFpaEYrOUkzQUprYy93RFR5TEtWaHlxNXRYWWhl?=
 =?utf-8?B?cnFiZTBZYnRrOFUvUUdUa0h1c25YUTJ2Wk84WUJ2dmdtdmtaTXk3M3NOaEQw?=
 =?utf-8?B?ZWdBYysxb09sR2VCNDlrYWU0WlAyYlVlczFVaWlCc2tSWUdaU0lvME1XbWRM?=
 =?utf-8?B?bk5YQ2krRVJZQVZMclI3Q2Q0OFRjZlFVc2JHcGYzVTA4Q05EM0NIcndaNFZw?=
 =?utf-8?B?RGFZc3hLd01KT1dwazhoRXpqMUxOcGhFeXlpdXdIU2xJd3ZzUGtORHdjSVJW?=
 =?utf-8?B?OHhoUDNXczZFWFY4U3FxM0k3b2krS2M4R0hzbC9mK01KVTlKd3JuUkpVQllF?=
 =?utf-8?B?RjRrUmt2dVNXbGIvVy9maTMwZ0l4Z3R1ZGlFV2N5MmRFSzNia0wwMW1JNjY5?=
 =?utf-8?B?M0lYNmE5bEl0Mmh2L2ZoeVY4TkFlSjBGckF5U3VrdXFoa2FiZWE2cGdNYkFx?=
 =?utf-8?B?K2diTmh2b0FhSUhWdExlUWpidnNUdkg0QmR6UU02TmFQUzNTQ0dPMDY3Y3NE?=
 =?utf-8?B?ZmVONnRRaHFhV0twS3Q0MXNGeElOOWk2ZnUrQ2ZtZTZ6YkJRTXpNMW14SWlO?=
 =?utf-8?B?NmlQME9ScFF3a2l5WGdIRURIK2JpYkU3aHVVeEZVYmkrL3ZpNEREeHBmbm5W?=
 =?utf-8?B?em9OMnhKUHdWekpDOWdDU3ppQXRKcUFQdXN5K3lLcFdKeTRST0FGNEE0Qy9S?=
 =?utf-8?B?ZzJ1QUxWTnUyZWpaQjNlNVJSMkFYUVdCZVFHOVlZT1plMzRjNHFWNWpVdi8w?=
 =?utf-8?B?YktKUUg1QnNOVStlNEpqSkFqbWtvREdyYXJWZ3c4YWVMUWhRY1cwbzQwMmJI?=
 =?utf-8?B?a1pTSjh0MWVkMU1kcW1BWDFURkVoZm5HcTcxS3E0eTNIVEhxbU1lZkJ5VFp1?=
 =?utf-8?B?TGlMOUJPTTNmM1VKRGc1MVl6RElQVkxSUjR0OUZ6MHRvdVRaU0kwNTRQN0FJ?=
 =?utf-8?B?SjNDKzFYRCtybkRTK2t5czdtSFlDZHRrdlVTQldOMklpRnExa2QxNVk1MXli?=
 =?utf-8?B?blh5alJ6ekkvYm14eFo3dXpxbEdhMnBuVGpUcTF4ZXNPaDl6QzMwRlpoMUk5?=
 =?utf-8?B?UTNpTzFXVFlkNERFYlY1Z0ZPcXQ2b0l3Mnd0aTc4Yks3cWxrUEIzeUNZMU1s?=
 =?utf-8?B?MGE5Ri9TdG1SSFEvbUlacTlBU2JmREZ4c0dxN0s5VSs2SWM1eEVjRThjUGRY?=
 =?utf-8?B?Z0VQWSsvbU44M0RpdUFtSDh5dlQ3RE5qZ09JREowOVBHTGtFZVN0RmxZek9E?=
 =?utf-8?B?ZGh0dnhMb29kZnpLWnpiZE9aT1VEYlFmS2dTdzJuOUlyYWM2aHZHaEkzR3VB?=
 =?utf-8?B?MG1DSHE3dTBpa0NpTDJBblhBRDNEQ3dta25OdVhKd2tpK0p6THhLc2ttZ1p6?=
 =?utf-8?B?a0s4TnlEQVB0OFdMeUpzN2YvaStLME4zVzJlVDFBS2htZC9PQkwxWEtOeVVD?=
 =?utf-8?B?K0lubGRxUyt5NE5NbFUxbE9ETk9qOXZsVW03NlRPN0VHS1NJdkRidFdFR21Z?=
 =?utf-8?B?K0s4aUtNUVhoV2U2TjZ1UHhadXoxbkJuVEhsc0dPSC9TYXl6R2RwbHRGcEIv?=
 =?utf-8?B?dkYxZFZ2a3NqRlFQY04vYVc2ZUgwakdCbGFZNVc5NThqZlNnRUcrNWUxWlF5?=
 =?utf-8?B?cTBjTktQcTg1dFVjUWFJSXlvclVzWXJ5elZYdkc3V2tjQVFvYUY4aVpPVUJZ?=
 =?utf-8?B?WkxkSjNHa0dJbERNVVJ0bUtZUURWTjZYaFZGbGs4Qm5aTHBlMXdpcUZHWjBB?=
 =?utf-8?B?YlYvS3I1K29ESEt1aXpJWFNmM1Q3TG5xZDRUMUw2OExrQTlIME0rVVAydHQv?=
 =?utf-8?B?STg2K3dRSGtkRE1hVkNnMmkxOTRHYlRLN2M1VVdSQkJGQ0l0NXJQbS9yMnFm?=
 =?utf-8?B?TWpZeWJKMGxvZm5Sa2FQWk1GSDcxY2lEbzl6cWQ1akNaejlKZVlmOGtNWGxH?=
 =?utf-8?B?VW42ZHpPWUNiakREOXlqOTZyRSsxeTVkNVArVEVtRDJWaVlPLzA5N1VuTytP?=
 =?utf-8?Q?axRe/MkwtuB+45H24Q?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Gi3DE7CyWR2tbwxtPbS6Y9JPZLQWueOQjC9yHckVB7oeHFQqfaJava+eFsrxBP3zaWk/vAwV7ctnsfY5zuh0oGWJDKjg2tUX79w/Pgrno0mAdLVP89tZcx533o26CijEDcAxjSMBBe83ADU3vATJdU1zhPfG4fFiYzeP/XDHAprDgLHTp7b/YBj4my2VtaTJN1Yy2ofJfI2JfWZC82YhDZ1CsSayPb4EEGtBty4mSiMDPMZ+SGl/I6bk9+Z5TkQR4w/waNuWKhHlTw+HNIZXhkU88yhIxYCa53cBUqM1UZK4/uoPvpA8Ge6iDYh1bjLUyZlvCcI7B3ZjpIrJ4iPO7g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f8bb61a-a194-47bd-968b-08df55d42a0c
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 09:09:43.6539
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dzJ0vYNX1nKzhZ4xhBq68dgPVJkY10Vgz07K7OxuksrfC378HC1urwyGo1b8LfFFUhrvOkr88Nhn1vvRs8TUiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8066
Return-Path: debal.ghosh@intel.com
X-OriginatorOrg: intel.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:10:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252350

SGkgYWxsLA0KDQpJbnRlbCBZUCBRQSBpcyBwbGFubmluZyBmb3IgUUEgZXhlY3V0aW9uIGZvciBZ
UCBidWlsZCB5b2N0by01LjAuMjIucmMyLiBXZSBhcmUgcGxhbm5pbmcgdG8gZXhlY3V0ZSB0aGUg
Zm9sbG93aW5nIHRlc3RzIGZvciB0aGlzIGN5Y2xlOg0KDQpPRVFBLW1hbnVhbCB0ZXN0cyBmb3Ig
Zm9sbG93aW5nIG1vZHVsZToNCg0KT0UtQ29yZQ0KQlNQLWh3DQoNClJ1bnRpbWUgYXV0byB0ZXN0
IGZvciBmb2xsb3dpbmcgcGxhdGZvcm1zOg0KDQpBbGRlciBMYWtlDQpBbXN0b24gTGFrZQ0KQXJy
b3cgTGFrZQ0KQmFydGxldHQgTGFrZS1TDQpNZXRlb3IgTGFrZQ0KUmFwdG9yIExha2UNCg0KRVRB
IGZvciBjb21wbGV0aW9uOiAxMC8xMi8yMDI2Lg0KDQpCZXN0IHJlZ2FyZHMsDQpEZWJhbCBHaG9z
aA0KDQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KRnJvbTogWW9hbm4gQ29uZ2FsIHZpYSBx
YS1idWlsZC1ub3RpZmljYXRpb24gPHlvYW5uLmNvbmdhbD1zbWlsZS5mckBsaXN0cy55b2N0b3By
b2plY3Qub3JnPiANClNlbnQ6IDA0IERlY2VtYmVyIDIwMjYgMTE6MzMNClRvOiBxYS1idWlsZC1u
b3RpZmljYXRpb25AbGlzdHMueW9jdG9wcm9qZWN0Lm9yZzsgeW9jdG9AbGlzdHMueW9jdG9wcm9q
ZWN0Lm9yZw0KU3ViamVjdDogUmU6IFtxYS1idWlsZC1ub3RpZmljYXRpb25dIFFBIG5vdGlmaWNh
dGlvbiBmb3IgY29tcGxldGVkIGF1dG9idWlsZGVyIGJ1aWxkICh5b2N0by01LjAuMjIucmMyKQ0K
DQpPbiBGcmkgRGVjIDQsIDIwMjYgYXQgNDowMSBBTSBDRVQsIFBva3lidWlsZCBVc2VyIHZpYSBx
YS1idWlsZC1ub3RpZmljYXRpb24gd3JvdGU6DQo+DQo+ICAgICBBIGJ1aWxkIGZsYWdnZWQgZm9y
IFFBICh5b2N0by01LjAuMjIucmMyKSB3YXMgY29tcGxldGVkIG9uIHRoZSBhdXRvYnVpbGRlciBh
bmQgaXMgYXZhaWxhYmxlIGF0Og0KPg0KPg0KPiAgICAgICAgIGh0dHBzOi8vdmFsa3lyaWUueW9j
dG8uaW8vcHViL3JlbGVhc2VzL3lvY3RvLTUuMC4yMi5yYzINCj4NCj4NCj4gICAgIEJ1aWxkIFVS
TDogaHR0cHM6Ly9hdXRvYnVpbGRlci55b2N0b3Byb2plY3Qub3JnL3ZhbGt5cmllLyMvYnVpbGRl
cnMvMjkvYnVpbGRzLzUyNTcNCj4NCj4gICAgIEJ1aWxkIGhhc2ggaW5mb3JtYXRpb246IA0KPg0K
PiAgICAgYml0YmFrZTogNmI0NDMwNjBlZTk2YTYyZWZiOTQ3MjNjOTdmMjJiNTFjOWIyMDUwNw0K
PiBtZXRhLWFnbDogZDBmOTc0NDFlM2ZiOTA5MTU1ZTA1NDdhNWNiZjhhZTkxM2RiNjE3NQ0KPiBt
ZXRhLWFybTogMGE0YjkxMWQ5ZmQ2M2FiMjljNDUzMmE5MDdmYWUzMjgyZGJkY2ZlNA0KPiBtZXRh
LWF3czogNzVkYjRiNDg5YzIxZmU0OGRkNmYwZmYzZDBmN2Y1MmFkNjcwMzNmYg0KPiBtZXRhLWNs
YW5nOiBjYzI5YmViMjEwYWI5NGVhY2M1M2JiZDY3ZTI4N2U0ZTMzZWRlMzQyDQo+IG1ldGEtaW50
ZWw6IDVkMTUzZTM1YjRlNzUyNTA1ZWZlYWUzNjhmMTg4ZmFjNWUzMWNmMzMNCj4gbWV0YS1taW5n
dzogYTIwNjVmMzIxYTNkYmNhMWU2OWYwNzA1MDI5MTdjNzY2NTNkOTEwNQ0KPiBtZXRhLW9wZW5l
bWJlZGRlZDogOTZjMmM3OGUxM2ZmMWI5NTQ3MTVmZjNjNmQyNmJkZGQ1MGEwMjUwOQ0KPiBtZXRh
LXFjb206IGVjODBhMzZiY2UxMWQ4MTgyYjRiYjJhNmZhMDM1OWFkZmVjY2RlMGENCj4gbWV0YS12
aXJ0dWFsaXphdGlvbjogYWJhOGMwZjRlMWE3MjUxZTgwYWFiZWFjMjYxY2M1ODI1ZGU5YTc2MA0K
PiBtZXRhLXlvY3RvOiA4OTc1M2U2MmY3Yzk1NGU4ODg3YzE2YzAwM2FjOTE2ZTdkMzQwODdiDQo+
IG1peGluLXdyeW5vc2UtbGludXgtZmlybXdhcmU6IGZjZmMyOGRjN2I3MWRhNWRlNTQ4ZDEwNjlh
NDIyYTY4MmFmZDJjMWUNCj4gb2Vjb3JlOiBmOGEwYzk5YjNhODEzMGQyY2U2MGVjZGVjMDFmMGI2
YzRiNzliMzA1DQo+IHBva3k6IDAwOTZjNzA4NGUyYmNmYjlmMTM2ZTgyN2E3ZmU5NDkyMDc0NGFj
NmENCj4geW9jdG8tZG9jczogZmJlZmIxYjEwMThjZWM5MTFlYmQwMjZjNWUzYzE2MTM0ZTRlNTMz
NQ0KDQpUaGlzIHdhcyBhbiAiYWxsIGdyZWVuIiBidWlsZCwgc28gT0sgdG8gcHJvY2VlZCB3aXRo
IFFBLg0KLS0gDQpZb2FubiBDb25nYWwNClNtaWxlIEVDUw0KDQoNCg0KLT0tPS09LT0tPS09LT0t
PS09LT0tPS0NCkxpbmtzOiBZb3UgcmVjZWl2ZSBhbGwgbWVzc2FnZXMgc2VudCB0byB0aGlzIGdy
b3VwLg0KVmlldy9SZXBseSBPbmxpbmUgKCM3NzcpOiBodHRwczovL2xpc3RzLnlvY3RvcHJvamVj
dC5vcmcvZy9xYS1idWlsZC1ub3RpZmljYXRpb24vbWVzc2FnZS83NzcNCk11dGUgVGhpcyBUb3Bp
YzogaHR0cHM6Ly9saXN0cy55b2N0b3Byb2plY3Qub3JnL210LzEyMjU4NTYyNS85OTc2MTI3DQpH
cm91cCBPd25lcjogcWEtYnVpbGQtbm90aWZpY2F0aW9uK293bmVyQGxpc3RzLnlvY3RvcHJvamVj
dC5vcmcNClVuc3Vic2NyaWJlOiBodHRwczovL2xpc3RzLnlvY3RvcHJvamVjdC5vcmcvZy9xYS1i
dWlsZC1ub3RpZmljYXRpb24vbGVhdmUvMTQ0MjY5OTkvOTk3NjEyNy80NDAzMzQ1NS94eXp6eSBb
ZGViYWwuZ2hvc2hAaW50ZWwuY29tXQ0KLT0tPS09LT0tPS09LT0tPS09LT0tPS0NCg0KDQo=
