Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71817.1797241513757166826
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 01:45:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@intel.com header.s=Intel header.b=RewLKey0;
 spf=pass (domain: intel.com, ip: 198.175.65.18, mailfrom: debal.ghosh@intel.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797241514; x=1828777514;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=6+gGpfTfTFTlbmLxjncKWx1z5sW5qr6+kIAzuPm8nEk=;
  b=RewLKey0Xg8qv4rqFZszMBhdl4xg6HSzihifkHXYpNS8KRU10YeYwTQG
   N76lfCk5EHFdLfusw4ak8fUSUkYe32IMQaXyhYq8k3jo+XlagFpDQzM10
   A8c1TKfkE56y1mmMUaBH3IcALnZXGtGrbEtZAdqQSAigmt0+ZYsE6H06V
   g5/rpBvhu38RX9wY7tnc/0/OoJ9A+9sh5R03Y4bWsxY6o0eeCziyF7L4n
   ZLAg8vouXYmv9EQvdY3OTIdtL8xM8eNfN7JlYWotplC2sI2C/hPsnJyEu
   qe2UfSYANgSmjQcNiG/sK7RVG0txJ+E/vDYJOpErKRbjuVmp4m+rsDeWK
   A==;
X-CSE-ConnectionGUID: DEBdVFRbRfS5im3FGiFaeg==
X-CSE-MsgGUID: lKmL6NOeRvCEra+kCHl4HA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6280306"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6280306"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:45:13 -0800
X-CSE-ConnectionGUID: pIx820wRROaQQ6g7mgM0XA==
X-CSE-MsgGUID: F8GDUdTMTNSDI4cyLOd59g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16373582"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:45:13 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 01:45:12 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 01:45:12 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.58) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 01:45:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SlDwrNqZhMJDQwcSf5/eRxLnIBj1N0r7qeVSqFJ9lY4yNsZoIJMYfF433LHZ/h3qZYhVbyUXSmxxcIfNjVOXfNAzjhmJt9CGGriqeMpxdpK0rldEfRZF7iW0J+7Y8FuL1bxXh9Q2EosUZO+M8vdD9cXTVxZ9rCJGy2kmgp40TTHaShsI1bD3QNepLMSjwY7Ysoe+7IBo+FIqA3UBnXJiSQGmWgRkrZl5IBBvXvvHaK09Yu9iX4JGmKW1qXDpq7UxIJdjx5t/hepw+GNEbjHJfEp0tyq+zOP+UqQSio1dGS9uCQ1lWdFDnGUapVbvTy0sdXdNygP7qQpouCAXNtikXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6+gGpfTfTFTlbmLxjncKWx1z5sW5qr6+kIAzuPm8nEk=;
 b=caZHob2ZcbwrY+zRa2Yx7rkF3r5LGscEw1mBghFhli6J1kmSPzkSfKZCDZyaTpo8wwIr5B+s2XOAQl26+k0fZ9oILzYB6KYprD6s9897UKlMI/oHg89L1wZwWIcNm9cWHyX+sBlRMcshZteeRu7+nMTi/SN+sRa5vIlqdoIUNJdKS1XTkVE4v+TArfjJ7O9v0DqqexfXSnveP8mVfCyn7k1wnIIXdJ88bzi27f3Ya3VSwCXBcwTHbnZFanj4Wt4utO4WY3QCcoNXvr/Qw3QWxrU6W13ebtSikzeIYe2pCh39nDL7TrObvKR5SLz6KjY/PFc0D0TZHu8s7dwZkufElw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by MN2PR11MB4647.namprd11.prod.outlook.com (2603:10b6:208:262::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 09:45:10 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 09:45:10 +0000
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
Thread-Index: AQHdh/lUr8rm+ODyZUuj2PCzWUrwAbdcTqQg
Date: Mon, 14 Dec 2026 09:45:10 +0000
Message-ID: <DS4PR11MB3523034BA7AB196684672257CAF4502@DS4PR11MB352303.namprd11.prod.outlook.com>
References: <010101a25764cf6b-47c6f805-4232-49c0-bad7-0cfe5e03c0c9-000000@us-west-2.amazonses.com>
 <25155afb569da55ab1307fcaa25ed83a057e6788.camel@linuxfoundation.org>
In-Reply-To: <25155afb569da55ab1307fcaa25ed83a057e6788.camel@linuxfoundation.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR11MB352303:EE_|MN2PR11MB4647:EE_
x-ms-office365-filtering-correlation-id: e1f25d7e-0b95-46a8-7741-08df59c6f196
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|4022899009|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|6133799003|38070700021|22082099003|18002099003|261021135927099003|261021130227099003|261021133027099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|261022115727099003|261026130827099003|261026121527099003|261022105027099003|261022075727099003|261026135527099003|261022113327099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: zICAPz32DlXQ7LhtD5hM+TJUtA9kA+srUv8dBDctVn0yHUCYNyKQhOwZPaLQso6bCbvjkUJUVfGzmV1R3/lRvVKJYG6WBro5M1jWIHlgh7VEKmp1EIC9dINSm2hb8mNzioEcsTZmaNnUPohja01reMI8P1WspnqTU0ZPjuiDLn/f0MjqcJwL3L1/CdeeeUvBn9wOS8y5kyV6JFftdZTm6UeTI5GUaRpkocjbMJ4FZpIDCznU5HQbojPzmqJetFXNw1ugcVJydqCf3knm9S6habyOLuqwNtsj4UxCtpYokDjHP2SCMktFxIRPSKyVQHA1Q9Rry27mPMkW7VFX/7udHMe/q8sHhD2ynZrLD4swe5l81fIFYOaUd7SKKwaFVLYV1DIw1crRkviDiy+eWk2UpF9HXbo2eoZUz1SyinqfBUCepjJU489joFB00CBQIEKFK2XB1g9InEGkJcXX4kqesoCiShrE02cBC265Z9FIlyCl8vbEgTeBD2/j0S0TtQ926lO4T1/6oes+I9idC3op+F/FtMFJ2p/NppaMF9JoXNVLQLqeF/hrlaDY7ZookgIjj7HlLCfjTOVprBdzoTmWSLI0rvFbJioJX9KMIBFM5r76JZFzm+28WWACMbS7p8z7Ram+Tw9ykMx7FP4rC5LMulBbB916IFkDcY37zGWB8x4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR11MB352303.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(4022899009)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(6133799003)(38070700021)(22082099003)(18002099003)(261021135927099003)(261021130227099003)(261021133027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022115727099003)(261026130827099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026135527099003)(261022113327099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Yk9WZ0RHWlhvLzloS2R1QnVpTzcyUW1WbThLNVpzS082dVplS2duUFRob3lI?=
 =?utf-8?B?dHNoMXloLy9zaFJteWhZWTFkSnQrWStLQkhrTmlnRE9xYmQwbGZha2FnN0lX?=
 =?utf-8?B?NlRRZFpZdkV0MWRtamhwdGhabVd2a2RHbFQyaUFiZE9JMVVMM2ZOQytmL09k?=
 =?utf-8?B?VW4xNGVGUStLd0hoTGQ5L042cmRycnNXRHRxM2UvUWh2U2MrUmFnc2dSc1h4?=
 =?utf-8?B?aUNsaEJ4azRTQWp3VWlsRFZzdWlsamJFd1lPdFptVEhSYnhyTVZkUE4zZGN2?=
 =?utf-8?B?SDR5ekpEUGpnVjRyWnVQQm9HT3VvZGxEekVMelhFeGczSkd4bUtIWm9hWmxo?=
 =?utf-8?B?Q21nNnpsazFDZVgyWUNJVXFrckszRkJiNkx5WVlPQnA5N3pFVThZeG9PdHdJ?=
 =?utf-8?B?NUhoamFwdzFSaUxPMTV1Vm1TenNZTWJpVS92U0hXRDBXVXU0T29zMGRCMXlx?=
 =?utf-8?B?Y1FIWFFNOWVWL1R4aGFVT0RmQVpOMm5yaXFxbHJwS3BwcGFJSmxON3dNdnZY?=
 =?utf-8?B?aWNpSEIwS2g5MVJibm9iS041ZVZQcDJGT25qdHp1aDJZK0tFUG1hOTlvVkwx?=
 =?utf-8?B?YXFBM1lRRVhBNTVtR0xqb01oZkVxdHQ3RXlGRmgvUHIrdFJZZDJ2WXB5SlBk?=
 =?utf-8?B?VGIrVTFOU2E3SHUvdTZVZ2xiSUZWRW9lQ3VXSXp1Rmd6N2gyK3pDMWt3REY2?=
 =?utf-8?B?cm94Y1JvbVJVVk5GeFdvTk5rZExXTUhHajVjYnJCRml1akFuM1BLdHRvVWJq?=
 =?utf-8?B?QzBacnpXeGdxdFV1bm5nOGFqN0Y1NEF3Q3k1TmlQSDNFKzUyMzJFUFFPcUxw?=
 =?utf-8?B?TzNxa3VuT0M0V2NxK1YrY0d0S3U5YUZuT1FWL0RHZXNSbDdzMmlJODlyVDll?=
 =?utf-8?B?c2FndVBFMy9aWmMybG5PbUU4WlB3S2MxeVdJRTg0TStYODQ3R2gyc2o1QW1O?=
 =?utf-8?B?MWQ3OE1aVEIrZjdGRklMOXZqYllHM0hDdGx5NzkrTUVUS2V4SWt5em5oNC9Z?=
 =?utf-8?B?V1ZpSnBoMU1lTVhUZmFwREIwdlJLV1Bmb2xmcGNyUVhiZnNJbG1uOVhkOEwv?=
 =?utf-8?B?cDVpZ1RONHR5YVFjOW9HN25SWkxNeVJTSkladnlVMDBmb0kzOHZNdzZUdWRS?=
 =?utf-8?B?ZmU3bSswaDk5d3VHTW9BVkJwS3pvQnNhUCt1dXlPSy84djhjQVBIaXFzRStX?=
 =?utf-8?B?QzV6UUwwV2dvU2F6UExWcWFlRC8zY1h0bDN1VE5xbWFvUXRsMVFmZmpIWUNP?=
 =?utf-8?B?cVpkZExZVTVaL1kxREJvajVVdFNFc2NNc3E4ZS9yYjdyWFo0cUtwZnZrSlE5?=
 =?utf-8?B?b0Nibld3c0E4RnVIM2NkeVdsZXUyOTFmeW5oNUw1VHFmbytxQ21OdGVkclZz?=
 =?utf-8?B?NDZDUGwzOTNLbE1ER0VpUUlkai9ncytiNkNUbEdzSDd6TTlIeWU3b1hLVUcv?=
 =?utf-8?B?WjM2YXQ3YUlQVmhlWklWdldMdndsdk1DUjBWUVJ5VDdBRmJ2b21JM2VRVFlW?=
 =?utf-8?B?ak1uWU1DcmszbFRQcFpuaTVNTnNqLzdTZ1Z3ZUVUZVVBcHQwTk9RQzI1UFBC?=
 =?utf-8?B?b0x1dzhsNkFOMmorTG1mTEdYZ0xRVXM3eWdSQ201OTYwclN2UzllOU5GUk8v?=
 =?utf-8?B?cFd6OXpiN05ubjNrNk5VT0lSYUxoRTArRlArUWw5Ty9GclZaRG1DWGs2TWJt?=
 =?utf-8?B?d3FvTlUzQ3lVSkNIRCtrSmRPd0Q3TDZHdEI2TVg5OG5sUHZyczg5MmFtQVlw?=
 =?utf-8?B?bzBDbVRFS2E2VnhwQzIyaVYxMXlrVTlhMWJabFA4T0VXdHRVcGtZTitYNXlK?=
 =?utf-8?B?KzhXcTFTY0s5ZUNtUU5mODlXdXhmRk5wWnpOckI2RVhYTzl0R0UvK3Q2QmdO?=
 =?utf-8?B?YkdCRmZreWR0dEtyVHR3OFFYVi9pSWltUVBzaUJvYWJzSllzVnMrY0NjcWFG?=
 =?utf-8?B?VlVYVkZKQisyLzA1bEVwcE4wMkxUVmZQTHkzZmp3RmpjZ21QTEJjZi94dFJn?=
 =?utf-8?B?K3oyOE5Ya1g1QlBnSVNNMFhZZ2oxNXZ1L211R1BNaW1aZ2JMek1QQ2xGbUh3?=
 =?utf-8?B?OUhnd21KZHNaR1NoZlNDMHlXUlRZRENnSXdOZWxWam1yVWFvSElROStyMnIr?=
 =?utf-8?B?Yjc4eGpiWEwwcDErdWVpQ284K3M1bWY4dlBwSmxldDZtOUlkMGdVWjlTSlcy?=
 =?utf-8?B?TFM5SDZyeXdNdnJ5dWlJaC9SYUhrMmRMY2R0UlhPWXE0VDFnZHlDWmJxRHBQ?=
 =?utf-8?B?c3h1L2RaQjd6WStDa3dlZ3NCV0lTTDQ5Nys2NUJCSXExYnhWYkZvT1ZlMGUw?=
 =?utf-8?Q?TU3GFpsrTuBKJJl/ze?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RjVVlWoCNYdDgBUaHqBxRQLGiBplLwKL571S2dmmkB4dgqEbuCPMJiSCLO43x+Ks9D99mqEKE0qROxUNdGkWalAKxCgg2Q8/ARN5rmreys9NcQPax4z7vCuCPi+qgX+qluB82nKj4j7teyiXoG89ET2MyGwn+dMFjMX9bp3r51+CuKhRBBCPGt6MrFkxG+7Fa23We96GjpGSsTev7Jx3rStfp/dw41X6PUkvB4IAMhkf/AtG9cFaRwlcowwXgBNX04oHvIK65BfH1tIMi88K5/DUod0RUnWoc06tyaLeOvi41pJBnzyV3Y9zrNdZNW3x3rfp0urarsoVQffEKYJEBQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1f25d7e-0b95-46a8-7741-08df59c6f196
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 09:45:10.0566
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nxz1GJ6RtMbsLWcKmhOCkLtpdgjHDv8U8J9ovutzZySgVcPF6eWUyJXKy3HWIN0tDIQn0fZRREffd7gK97IzVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4647
Return-Path: debal.ghosh@intel.com
X-OriginatorOrg: intel.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 09:45:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252754

SGkgYWxsLA0KDQpJbnRlbCBZUCBRQSBpcyBwbGFubmluZyBmb3IgUUEgZXhlY3V0aW9uIGZvciBZ
UCBidWlsZCB5b2N0by02LjJfTTEucmMxLiBXZSBhcmUgcGxhbm5pbmcgdG8gZXhlY3V0ZSB0aGUg
Zm9sbG93aW5nIHRlc3RzIGZvciB0aGlzIGN5Y2xlOg0KDQpPRVFBLW1hbnVhbCB0ZXN0cyBmb3Ig
Zm9sbG93aW5nIG1vZHVsZToNCg0KT0UtQ29yZQ0KQlNQLWh3DQoNClJ1bnRpbWUgYXV0byB0ZXN0
IGZvciBmb2xsb3dpbmcgcGxhdGZvcm1zOg0KDQpBbGRlciBMYWtlDQpBbXN0b24gTGFrZQ0KQmFy
dGxldHQgTGFrZS1TDQpNZXRlb3IgTGFrZQ0KUmFwdG9yIExha2UNCg0KRVRBIGZvciBjb21wbGV0
aW9uOiAxNS8xMi8yMDI2Lg0KDQpCZXN0IHJlZ2FyZHMsDQpEZWJhbCBHaG9zaA0KDQotLS0tLU9y
aWdpbmFsIE1lc3NhZ2UtLS0tLQ0KRnJvbTogUmljaGFyZCBQdXJkaWUgdmlhIHFhLWJ1aWxkLW5v
dGlmaWNhdGlvbiA8cmljaGFyZC5wdXJkaWU9bGludXhmb3VuZGF0aW9uLm9yZ0BsaXN0cy55b2N0
b3Byb2plY3Qub3JnPiANClNlbnQ6IDA5IERlY2VtYmVyIDIwMjYgMjE6NTENClRvOiBxYS1idWls
ZC1ub3RpZmljYXRpb25AbGlzdHMueW9jdG9wcm9qZWN0Lm9yZzsgeW9jdG9AbGlzdHMueW9jdG9w
cm9qZWN0Lm9yZw0KU3ViamVjdDogUmU6IFtxYS1idWlsZC1ub3RpZmljYXRpb25dIFFBIG5vdGlm
aWNhdGlvbiBmb3IgY29tcGxldGVkIGF1dG9idWlsZGVyIGJ1aWxkICh5b2N0by02LjJfTTEucmMx
KQ0KDQpPbiBUdWUsIDIwMjYtMTItMDggYXQgMjA6NDIgKzAwMDAsIFBva3lidWlsZCBVc2VyIHZp
YSBxYS1idWlsZC1ub3RpZmljYXRpb24gd3JvdGU6DQo+IA0KPiDCoMKgwqAgQSBidWlsZCBmbGFn
Z2VkIGZvciBRQSAoeW9jdG8tNi4yX00xLnJjMSkgd2FzIGNvbXBsZXRlZCBvbiB0aGUgYXV0b2J1
aWxkZXIgYW5kIGlzIGF2YWlsYWJsZSBhdDoNCj4gDQo+IA0KPiDCoMKgwqDCoMKgwqDCoCBodHRw
czovL3ZhbGt5cmllLnlvY3RvLmlvL3B1Yi9yZWxlYXNlcy95b2N0by02LjJfTTEucmMxDQo+IA0K
PiANCj4gwqDCoMKgIEJ1aWxkIFVSTDogDQo+IGh0dHBzOi8vYXV0b2J1aWxkZXIueW9jdG9wcm9q
ZWN0Lm9yZy92YWxreXJpZS8jL2J1aWxkZXJzLzI5L2J1aWxkcy81MjgNCj4gMg0KPiANCj4gwqDC
oMKgIEJ1aWxkIGhhc2ggaW5mb3JtYXRpb246IA0KPiANCj4gwqDCoMKgIGJpdGJha2U6IGVlMmUx
Y2ZmMDIzMTZkNWIzYTZhZjU2Y2RmMWM3ZWMxNWRmZjJkODUNCj4gbWV0YS1hZ2w6IGMzNmYwZTBi
YmVkNjAwMGYyOGNmZDEwNDE3YzI4MGM5ZmRjYTM3Y2QNCj4gbWV0YS1hcm06IDc5MDQwYTI1NmI1
YmZiY2Q4ZGRmM2Q2YzY4NjdmNTUyMDRjOWU3MGUNCj4gbWV0YS1hd3M6IDk0NWZhNzViOGY3MTZm
MWU5ZmZhN2QxZTE5NzgwZDcyOWM3ZTI4YjgNCj4gbWV0YS1jbGFuZzogNTU1ODgyNDg0MDc0YmJj
OTdmM2JkMmU2Y2VkN2MzNGYxYWQ1NDhmOA0KPiBtZXRhLWludGVsOiAyNWRkOWU0NjdlMDY3NTQz
MDA3MzgwMWM4YjkzMWFmMGE0NzU4YjMwDQo+IG1ldGEtbWluZ3c6IDY1MWJmZDNiM2NmYjljNTFk
Mzk1M2NhOTk3MTgzNGFjYzZmNGVmMTQNCj4gbWV0YS1vcGVuZW1iZWRkZWQ6IDViMzg0ZjQ1MTYx
OWM4NDJkODAyOGRlYmM0ZTFmYWQ0MzJiZmE3NDYNCj4gbWV0YS1xY29tOiBiNmRmMDg3YmNiZGRl
ZTBhOWM4NjYxMjM5NTE0N2EwYzI5MzE3MmNiDQo+IG1ldGEtdmlydHVhbGl6YXRpb246IDZjYTEx
MjYwNDdhYzBkYTkyYmI4NjY2N2VjOTNiMGRmMGMwNTg3OWENCj4gbWV0YS15b2N0bzogYjdkN2Jl
YzI4Y2JmZDBkZTBhYjM1NjM0ODBkMmI2MjVkMjFkYjY1Yg0KPiBvZWNvcmU6IGRhNTI1MzAwMDNh
MjQ2NzM5OWJmN2UxNTk1MTY5MmQyY2YyYzEyMDYNCj4geW9jdG8tZG9jczogN2EzZDRjZjU3ZDJi
MWVlMzk4ZjIzNGRmMWZhMGU3M2MxZmEwNmJmMA0KPiANCg0KbWV0YS1pbnRlbCwgbWV0YS1hd3Mg
YW5kIG1ldGEtYXJtIGZhaWxlZCBkdXJpbmcgdGhlIGJ1aWxkIGJ1dCB0aGlzIGlzIGV4cGVjdGVk
IGFmdGVyIHRoZSByZWNlbnQgbGF5ZXIgY2hhbmdlcy4gSSB0aGluayB0aGlzIGJ1aWxkIGlzIGdv
b2QgZm9yIFFBLg0KDQpDaGVlcnMsDQoNClJpY2hhcmQNCg0KDQotPS09LT0tPS09LT0tPS09LT0t
PS09LQ0KTGlua3M6IFlvdSByZWNlaXZlIGFsbCBtZXNzYWdlcyBzZW50IHRvIHRoaXMgZ3JvdXAu
DQpWaWV3L1JlcGx5IE9ubGluZSAoIzc4MCk6IGh0dHBzOi8vbGlzdHMueW9jdG9wcm9qZWN0Lm9y
Zy9nL3FhLWJ1aWxkLW5vdGlmaWNhdGlvbi9tZXNzYWdlLzc4MA0KTXV0ZSBUaGlzIFRvcGljOiBo
dHRwczovL2xpc3RzLnlvY3RvcHJvamVjdC5vcmcvbXQvMTIyNjYxMjk2Lzk5NzYxMjcNCkdyb3Vw
IE93bmVyOiBxYS1idWlsZC1ub3RpZmljYXRpb24rb3duZXJAbGlzdHMueW9jdG9wcm9qZWN0Lm9y
Zw0KVW5zdWJzY3JpYmU6IGh0dHBzOi8vbGlzdHMueW9jdG9wcm9qZWN0Lm9yZy9nL3FhLWJ1aWxk
LW5vdGlmaWNhdGlvbi9sZWF2ZS8xNDQyNjk5OS85OTc2MTI3LzQ0MDMzNDU1L3h5enp5IFtkZWJh
bC5naG9zaEBpbnRlbC5jb21dDQotPS09LT0tPS09LT0tPS09LT0tPS09LQ0KDQoNCg==
