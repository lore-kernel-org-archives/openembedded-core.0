Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71726.1797241029061309540
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 01:37:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@intel.com header.s=Intel header.b=I54Jk043;
 spf=pass (domain: intel.com, ip: 198.175.65.19, mailfrom: debal.ghosh@intel.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797241030; x=1828777030;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=Zl+2DrbYTWAIaZ3dlUOOjkg8tbqAtQQPlYnqFqBE7xw=;
  b=I54Jk043632uviGmF2dsjHVNaw/lOEnIRE0ijxYdE4DLzmg0UY1/rVAH
   zthqrhROR2EtGbfrK32tro6/kbVAix7OVa/uEUeiGErjBM67Npa6ZZSsM
   84i4lwb9pDxuCjFPu21yCIyQLYK4ZVrD+avsRcCYUjjNh2+THfde5RQt2
   jzJZBGSXzH8KrIaq5GebIWao8LShjlvRNXh8frU/Yj8sPq/2kZLhe5hD1
   Gh3DOl1EmmcZuUYKc0wcNiQ9W5JN0GsRhB0y1oQc0GswL0byUqLIy4uJm
   5NFewbLpk6gCzTDgTgg1Zt9lSOBDZOtiAstuwaIldPa9nqOLi2ubnIpBo
   A==;
X-CSE-ConnectionGUID: lJ3vhdbWSqS10OuB9KcNvA==
X-CSE-MsgGUID: 32FUip4zTaaC6OM7OATYZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6327915"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6327915"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:37:09 -0800
X-CSE-ConnectionGUID: fi70kjBfSw2vfwXhN8dHGA==
X-CSE-MsgGUID: NFlFHUMASZ61WFredF+QDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16795490"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:37:07 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 01:37:06 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 01:37:06 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.66) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 01:37:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cVIf1H+c5vpDq1Wf/EKQXcsZZA/dgGbfvPQ6jfSfq3x9YRGWVVPAPT4efUJPs9Xjl+gQFLce0VI9ev5OS9+qQAMaGbrQ/jTboXJ+/asQj31BuKL8Z0/OdhJvcdoTAOnP0TiJeZbFv/mgmd8+QsQ+Z0dySIiWlGd+rIWK1IlzHX+9gj0CodNof31FdWFU2Csnp/+KHcimzAbPCCmi6/VXfOKmGm1SCyOV/JnIjx8/Pd2LXHKgRVg0wjHoHHDGv+QhwpjSnxieXWkZCsnQxQVZvjDGje3j+AFldvy5pibCZtwgu6nEHgtERGy/XCC0JOGBJOsp9B4kqX9AhohFpuqB3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zl+2DrbYTWAIaZ3dlUOOjkg8tbqAtQQPlYnqFqBE7xw=;
 b=K0AJocy/XhaTstnCLWK1P/gM1jyq+54zPlmS6o+u8zKNjzkzIoPaCc6D6ynawsGsgI8DcfNd6ZAR/u1x/sQhMkAsPuOwPMosK6PkA9AsuGH2oPgMVoyrtQk+FXx8r6eQ/cax/SRpTRBuEEnURpuDmqz7gqkpc83+b5EyOWZELtgY3b21h5JBUYN1VHeMP/pW9tfTLU7K8r+SBYvhmB/s8rw2K4S5imM76YCJZmCIFrEdPsQnF7jTWEzLOO1Tv5TTPNYZDvo9FuNEUVV//FRCBwvy/Tml5k3dLUlaRdHKy8s+NAbHaqi0jma99BeH0HfjZlGktBFOX8PExJT/HBZIlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by MN2PR11MB4647.namprd11.prod.outlook.com (2603:10b6:208:262::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 09:36:54 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 09:36:54 +0000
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
Thread-Index: AQHdg7Ur1SPz0fYU2k6MU46K64BM7LdUcdQQgAfjbuA=
Date: Mon, 14 Dec 2026 09:36:53 +0000
Message-ID: <DS4PR11MB3523030537F20F0D256BE5888AF4502@DS4PR11MB352303.namprd11.prod.outlook.com>
References: <010101a23f003299-71aebd5a-802b-4a9e-bd78-05748d93ee92-000000@us-west-2.amazonses.com>
 <DNBPYGH415FX.3UNUN3RRVWOCF@smile.fr>
 <DS4PR11MB35230355EB0F45D9CB1AE6D717F4552@DS4PR11MB352303.namprd11.prod.outlook.com>
In-Reply-To: <DS4PR11MB35230355EB0F45D9CB1AE6D717F4552@DS4PR11MB352303.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR11MB352303:EE_|MN2PR11MB4647:EE_
x-ms-office365-filtering-correlation-id: 2f0c8d31-6a0b-451f-19e9-08df59c5c9dd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|4022899009|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|6133799003|38070700021|22082099003|18002099003|261021135927099003|261021130227099003|261021133027099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|261022115727099003|261026130827099003|261026121527099003|261022105027099003|261022075727099003|261026135527099003|261022113327099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: zJZ9FlMzdsyrTW1+mXNRKcGJuOhRiRxoXc3eopwVHL0NsEznCgTqA9BSDSsb+23H+2IUB75h6gVNExeugxwbpVhC84W43UJRdjsiNvCsWizMQCOFgaP3W6chF1PlEKf9gseYQ3w3iEkwgcNpZfpzra5hBMcoQX8+HuAdhNOyU0+XJX/VEHP9DtwG/CwuQ762D3cO0Zo7K9lWausOVSGpHkYxWoJ0tJWc78oYS0e9A76qxlDKc23664Dg7vo5yaqaEtxdW8dXrLDM+B1+5C3dp1VonD+ziz3GYx5+BiKjdsvU6+cELaU9gvCnTD47xM63oioXWn7+W5csmctbjPkU85/ZoksmfoR8ZykQ4yagXClOOdUwU5TTa1cfTwJzgn9A1tun4TSuHv7zBR+hUaBvoUE0SI6ZdVW7DJH/sGHk7bfX+OEN0diCCtX05cH3bt9sX2JmNZDREwbbgL5XX3dk5YVHRuNt9J5SHxkc+/BfpEM+iZ7o4JT7tt035dVeATGF7YfdKbyoFBrGNOU5GZqZdZs+2DQT3nFJiGLgkP0paeT8JLesW8dTUsLKERE5iKWwnI621IZDAHlH4Tmxw0A2Hv+WqagYAa+hKDsP9Ln1uI9etPg9thdeQOQ9E09kjjZ/ZDywz5emOM/1IPOsJ1seA7vqZFT9iHdBOdT0fdNS29k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR11MB352303.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(4022899009)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(6133799003)(38070700021)(22082099003)(18002099003)(261021135927099003)(261021130227099003)(261021133027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022115727099003)(261026130827099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026135527099003)(261022113327099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YzBZaENPbDY0eWVhbWJ4bXd1UHREQk9kSmd2SnNPOUJrVDRic1JKVUs5QWZh?=
 =?utf-8?B?MGQrM3dGVlRoR1NZMTE2MHFRbWxtaUdwZit5QTBkUWYzVVZ2aTBweVJRSVRM?=
 =?utf-8?B?WTlQcHA4YWpURU0yaEdkZDdBaVBpMVdLU3QrNWt4Qyt1SVNJelhQMW50cjhL?=
 =?utf-8?B?bGJWVEFkdjhTQ3A3NTRSYWU3Y1BJV1JlWThONTZJYVdvWGFvMVlubUNVOUlO?=
 =?utf-8?B?Z05jaVk5REh4OFoyaXg0amZkUjBUam9kTUI2SkRaV1pGYzRKbk9YRVRtcG5v?=
 =?utf-8?B?Y2UyN1laaVhJeEkrVk9XMzcvN2JscGFwVWM1ek01YXRjb0tzUDRGK3lGSlRh?=
 =?utf-8?B?a3lDUUc2RnhHc0J0SWxJNUM2bm9GZ3E1cU93anZtMzZ1SUlETTgvaC9wNWF6?=
 =?utf-8?B?cUx2ZExrT0NBNHdKWWJieHhHdzE4MHZ3cXdDbG90ck1nMkdqMmdkNUk3dnFz?=
 =?utf-8?B?Y0xTSUdqRHhrMng0SFBicmNMbjl4RU1FUm9SVlU1NmROeHBnQTJIREF2enoz?=
 =?utf-8?B?UlVDUWppWFRpdGw3VFhMOG9scjluamlqUUJSdGpEZFVsdHdlcmU5UGF6T1RX?=
 =?utf-8?B?dTh1VlhzSWZBMVhuamV3dTI0N1dMREdmMG5xZDdGM2VhQ1B6ODVIK0NyOXJ0?=
 =?utf-8?B?aktKL0l5TXVCQ3doakpsK0pBVEFLY2c3VkFkK0RGcFNmN2o4WDVRZDZvSU82?=
 =?utf-8?B?bWlwTGJ0SDV4TXdVcEkwaHNBaGVGWm5lRWp5T3JOWENYSHRYc3F0cjV4aEFs?=
 =?utf-8?B?VWdmNXNLZW9MTTZ0MmlzNVFyMGF3MUJLZ1RkRjk1TWM2Z3hkK08vekw2Z1M2?=
 =?utf-8?B?ZGNBSWg4dGxodWU2clZmZ3pDb1lKaVRBVE1TQ2l3cjRWclZVYUxtUllEQ1hJ?=
 =?utf-8?B?czV2WmlUcWY3R1JERkNqL2UvR0VWdFVjRmh3VElRQ1krZENOd3FhZHJzNkNB?=
 =?utf-8?B?cWh4eEtvMUUvSU83MVY1WEN0STVWb0JjQjgwaWpWbmxBNHJIMDBhUmhJM2Vw?=
 =?utf-8?B?dHBFOFBoZFNWOXdIU0doejdxNkhKTzU2bER5Q0RDQ2NFM3FXWDhVNFVoanhY?=
 =?utf-8?B?TW56cTBFVjIwVGV3ZGtjSVk1UXAwWmpiSXFNMjBjejVvTkhPNjBUaGtVdEdy?=
 =?utf-8?B?TnFBZm8yeGF1djlZTFBsV0RFT1ZIV3hSeWFxMURrektFaGE3MHVnc2czOTAw?=
 =?utf-8?B?ZzBmaU5WSW1WUWlUZjNhV2txV09ZYW1DTjhQM0dCWmcxdlBtc3dBOE1QVzlu?=
 =?utf-8?B?b3JOZkZEeUNOWHZuc3ExYlJsOU9MQ0wwOHlRdFpCVmVvL1VrRS9vbDNWRFBE?=
 =?utf-8?B?cHowRUxkOFY1Q3ZscHZkbU1ieGVLMU51ZzBhbFlFMUY5dDA1UWV2cm9ZUEZ1?=
 =?utf-8?B?b3UwdDROTUtDc1crNWJrUEZXbS9hdmg2WkI1TkkvRFZNWXpiTHFKV0pQSUJs?=
 =?utf-8?B?MkhpMURxWTBTdmFwOHNoRGtyNGRFbHEzWlVTRkY0bDE3SVk3NzVDc1pEU1Ru?=
 =?utf-8?B?UmlvM2RjdXU2WE1kSnJ3eldMSCtDZm1IYVZUOXJuNkRmbWlzeEFYTzFUOGtU?=
 =?utf-8?B?OVpZanpkQWxJRnhRV2o2TDZ3clRsY2k5ZUFxMk8ydTlZeHAxM3ZkcTNPK3NG?=
 =?utf-8?B?aG9pb1JCTmhHalY1N1VsVEZUQmRxSVA4Q00rbFcvdFVIRWhFYmlrSnhvRjhs?=
 =?utf-8?B?eHVYSmR1Q1hJYWN1c3phMXoxNG1kT0F5K1FTeHNRbWRhNlFZVjhXa2pPVE01?=
 =?utf-8?B?Y1dra3FMNUM3aU9UcFJVQXJUNWdjQTk0bUNrbkhWbzExY1I3MHR3NGZWZUNm?=
 =?utf-8?B?NEJGT3ZRZlNsamJUSW5DamU4akNJdHFLOHdYZEZEU0g4NXBhZ1pacHpWTlFH?=
 =?utf-8?B?UGRLQjRnNEZiNjZwUm1rZUtqcC9ySXBzbzdQS3VlV0IyeTRVL2lQWFVQZmtp?=
 =?utf-8?B?bXFCVHRSMTBXZnpNa2I4bzNtbkJGY3pMMnl6K2t2QnRpUllibHJoemRDdCty?=
 =?utf-8?B?WVFSWVJ4K3BNejJyQUw0d2Vud1JFNnVhbnlZdUI4UGVidTVpVHlYeGVObEdr?=
 =?utf-8?B?eTM3dGs4QlBTeS9UQWIva01zM1dJUktWdnRJV1pScFFvekh1bXdtWDJacEtq?=
 =?utf-8?B?SzRCV2VsRmtVdXBReXcyeTM4WUpyVExmUmRLbW9kZVhpTHlPUENEaCtMUzZi?=
 =?utf-8?B?emFPOWJYWWhKNDVQMWRBTmYxREFmQ2p4dS9XVmVFbHdXMEsxaXhEWnNMRW8r?=
 =?utf-8?B?WTJhOEl0Mk1IUDZhRXFMYXdJMWN6aDZZN2w4bkxjNk90aXhEbXplaE9QTGov?=
 =?utf-8?Q?I4+AVzDwlWpnCz+hCP?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OeRwB4Uc9X5PtO2JfxyzAEkqBzdtRGIhWs6a+jW169/xCAMjGNZEXOumYnRb8V6KPMo8tGJIEQ+Qyd97zoOKr6ekNfj6lrq85EMmKryFtcfToFTVn/AcAPfqptyPwom02ESXVA9YI28jP2ZMCEKCga6vHv0nUZyCKf7EQ5JBppfvP3wlQrPq5tUl+wmNGsQVuqbIW0UhZTEvhF19Ka0RpCzmTr/0taHdAzKXVTgYFkO8PpOA9kk5QYtrG/ueUjONEeYQSe1l1tunyg7o/uY5lRFU0X48cPcMq1kfcIi1+2/gdmKblWZAI+5TkKYohgCX+gNiOQTPtURkic09lN5EMg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f0c8d31-6a0b-451f-19e9-08df59c5c9dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 09:36:53.9999
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9Mvj7X26QJsiCICNwHBsseFcN3fEcYL3k5K5gYfX8th5i62yeXcw3K5w0RNFM2XiCZoikwsYatMN7mVzwsUY7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4647
Return-Path: debal.ghosh@intel.com
X-OriginatorOrg: intel.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 09:37:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252753

SGkgQWxsLA0KDQpRQSBmb3IgeW9jdG8tNS4wLjIyLnJjMiBpcyBjb21wbGV0ZWQuIFRoaXMgaXMg
dGhlIGZ1bGwgcmVwb3J0IGZvciB0aGlzIHJlbGVhc2U6IA0KaHR0cHM6Ly9naXQueW9jdG9wcm9q
ZWN0Lm9yZy95b2N0by10ZXN0cmVzdWx0cy1jb250cmliL3RyZWUvP2g9aW50ZWwteW9jdG8tdGVz
dHJlc3VsdHMNCg0KPT09PT09PSBTdW1tYXJ5ID09PT09PT09DQpObyBoaWdoIG1pbGVzdG9uZSBk
ZWZlY3RzLg0KDQpObyBuZXcgaXNzdWUgZm91bmQuDQoNClRoYW5rcywNCkRlYmFsIEdob3NoDQoN
Ci0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBHaG9zaCwgRGViYWwgDQpTZW50OiAw
OSBEZWNlbWJlciAyMDI2IDE0OjQwDQpUbzogJ3FhLWJ1aWxkLW5vdGlmaWNhdGlvbkBsaXN0cy55
b2N0b3Byb2plY3Qub3JnJyA8cWEtYnVpbGQtbm90aWZpY2F0aW9uQGxpc3RzLnlvY3RvcHJvamVj
dC5vcmc+OyAnWW9jdG8tbWFpbGluZy1saXN0JyA8eW9jdG9AbGlzdHMueW9jdG9wcm9qZWN0Lm9y
Zz47ICdPRS1Db3JlIE1MJyA8b3BlbmVtYmVkZGVkLWNvcmVAbGlzdHMub3BlbmVtYmVkZGVkLm9y
Zz47ICdQb2t5YnVpbGQgVXNlcicgPHBva3lidWlsZEB5b2N0b3Byb2plY3Qub3JnPg0KU3ViamVj
dDogUkU6IFtxYS1idWlsZC1ub3RpZmljYXRpb25dIFFBIG5vdGlmaWNhdGlvbiBmb3IgY29tcGxl
dGVkIGF1dG9idWlsZGVyIGJ1aWxkICh5b2N0by01LjAuMjIucmMyKQ0KDQpIaSBhbGwsDQoNCklu
dGVsIFlQIFFBIGlzIHBsYW5uaW5nIGZvciBRQSBleGVjdXRpb24gZm9yIFlQIGJ1aWxkIHlvY3Rv
LTUuMC4yMi5yYzIuIFdlIGFyZSBwbGFubmluZyB0byBleGVjdXRlIHRoZSBmb2xsb3dpbmcgdGVz
dHMgZm9yIHRoaXMgY3ljbGU6DQoNCk9FUUEtbWFudWFsIHRlc3RzIGZvciBmb2xsb3dpbmcgbW9k
dWxlOg0KDQpPRS1Db3JlDQpCU1AtaHcNCg0KUnVudGltZSBhdXRvIHRlc3QgZm9yIGZvbGxvd2lu
ZyBwbGF0Zm9ybXM6DQoNCkFsZGVyIExha2UNCkFtc3RvbiBMYWtlDQpBcnJvdyBMYWtlDQpCYXJ0
bGV0dCBMYWtlLVMNCk1ldGVvciBMYWtlDQpSYXB0b3IgTGFrZQ0KDQpFVEEgZm9yIGNvbXBsZXRp
b246IDEwLzEyLzIwMjYuDQoNCkJlc3QgcmVnYXJkcywNCkRlYmFsIEdob3NoDQoNCi0tLS0tT3Jp
Z2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBZb2FubiBDb25nYWwgdmlhIHFhLWJ1aWxkLW5vdGlm
aWNhdGlvbiA8eW9hbm4uY29uZ2FsPXNtaWxlLmZyQGxpc3RzLnlvY3RvcHJvamVjdC5vcmc+IA0K
U2VudDogMDQgRGVjZW1iZXIgMjAyNiAxMTozMw0KVG86IHFhLWJ1aWxkLW5vdGlmaWNhdGlvbkBs
aXN0cy55b2N0b3Byb2plY3Qub3JnOyB5b2N0b0BsaXN0cy55b2N0b3Byb2plY3Qub3JnDQpTdWJq
ZWN0OiBSZTogW3FhLWJ1aWxkLW5vdGlmaWNhdGlvbl0gUUEgbm90aWZpY2F0aW9uIGZvciBjb21w
bGV0ZWQgYXV0b2J1aWxkZXIgYnVpbGQgKHlvY3RvLTUuMC4yMi5yYzIpDQoNCk9uIEZyaSBEZWMg
NCwgMjAyNiBhdCA0OjAxIEFNIENFVCwgUG9reWJ1aWxkIFVzZXIgdmlhIHFhLWJ1aWxkLW5vdGlm
aWNhdGlvbiB3cm90ZToNCj4NCj4gICAgIEEgYnVpbGQgZmxhZ2dlZCBmb3IgUUEgKHlvY3RvLTUu
MC4yMi5yYzIpIHdhcyBjb21wbGV0ZWQgb24gdGhlIGF1dG9idWlsZGVyIGFuZCBpcyBhdmFpbGFi
bGUgYXQ6DQo+DQo+DQo+ICAgICAgICAgaHR0cHM6Ly92YWxreXJpZS55b2N0by5pby9wdWIvcmVs
ZWFzZXMveW9jdG8tNS4wLjIyLnJjMg0KPg0KPg0KPiAgICAgQnVpbGQgVVJMOiBodHRwczovL2F1
dG9idWlsZGVyLnlvY3RvcHJvamVjdC5vcmcvdmFsa3lyaWUvIy9idWlsZGVycy8yOS9idWlsZHMv
NTI1Nw0KPg0KPiAgICAgQnVpbGQgaGFzaCBpbmZvcm1hdGlvbjogDQo+DQo+ICAgICBiaXRiYWtl
OiA2YjQ0MzA2MGVlOTZhNjJlZmI5NDcyM2M5N2YyMmI1MWM5YjIwNTA3DQo+IG1ldGEtYWdsOiBk
MGY5NzQ0MWUzZmI5MDkxNTVlMDU0N2E1Y2JmOGFlOTEzZGI2MTc1DQo+IG1ldGEtYXJtOiAwYTRi
OTExZDlmZDYzYWIyOWM0NTMyYTkwN2ZhZTMyODJkYmRjZmU0DQo+IG1ldGEtYXdzOiA3NWRiNGI0
ODljMjFmZTQ4ZGQ2ZjBmZjNkMGY3ZjUyYWQ2NzAzM2ZiDQo+IG1ldGEtY2xhbmc6IGNjMjliZWIy
MTBhYjk0ZWFjYzUzYmJkNjdlMjg3ZTRlMzNlZGUzNDINCj4gbWV0YS1pbnRlbDogNWQxNTNlMzVi
NGU3NTI1MDVlZmVhZTM2OGYxODhmYWM1ZTMxY2YzMw0KPiBtZXRhLW1pbmd3OiBhMjA2NWYzMjFh
M2RiY2ExZTY5ZjA3MDUwMjkxN2M3NjY1M2Q5MTA1DQo+IG1ldGEtb3BlbmVtYmVkZGVkOiA5NmMy
Yzc4ZTEzZmYxYjk1NDcxNWZmM2M2ZDI2YmRkZDUwYTAyNTA5DQo+IG1ldGEtcWNvbTogZWM4MGEz
NmJjZTExZDgxODJiNGJiMmE2ZmEwMzU5YWRmZWNjZGUwYQ0KPiBtZXRhLXZpcnR1YWxpemF0aW9u
OiBhYmE4YzBmNGUxYTcyNTFlODBhYWJlYWMyNjFjYzU4MjVkZTlhNzYwDQo+IG1ldGEteW9jdG86
IDg5NzUzZTYyZjdjOTU0ZTg4ODdjMTZjMDAzYWM5MTZlN2QzNDA4N2INCj4gbWl4aW4td3J5bm9z
ZS1saW51eC1maXJtd2FyZTogZmNmYzI4ZGM3YjcxZGE1ZGU1NDhkMTA2OWE0MjJhNjgyYWZkMmMx
ZQ0KPiBvZWNvcmU6IGY4YTBjOTliM2E4MTMwZDJjZTYwZWNkZWMwMWYwYjZjNGI3OWIzMDUNCj4g
cG9reTogMDA5NmM3MDg0ZTJiY2ZiOWYxMzZlODI3YTdmZTk0OTIwNzQ0YWM2YQ0KPiB5b2N0by1k
b2NzOiBmYmVmYjFiMTAxOGNlYzkxMWViZDAyNmM1ZTNjMTYxMzRlNGU1MzM1DQoNClRoaXMgd2Fz
IGFuICJhbGwgZ3JlZW4iIGJ1aWxkLCBzbyBPSyB0byBwcm9jZWVkIHdpdGggUUEuDQotLSANCllv
YW5uIENvbmdhbA0KU21pbGUgRUNTDQoNCg0KDQotPS09LT0tPS09LT0tPS09LT0tPS09LQ0KTGlu
a3M6IFlvdSByZWNlaXZlIGFsbCBtZXNzYWdlcyBzZW50IHRvIHRoaXMgZ3JvdXAuDQpWaWV3L1Jl
cGx5IE9ubGluZSAoIzc3Nyk6IGh0dHBzOi8vbGlzdHMueW9jdG9wcm9qZWN0Lm9yZy9nL3FhLWJ1
aWxkLW5vdGlmaWNhdGlvbi9tZXNzYWdlLzc3Nw0KTXV0ZSBUaGlzIFRvcGljOiBodHRwczovL2xp
c3RzLnlvY3RvcHJvamVjdC5vcmcvbXQvMTIyNTg1NjI1Lzk5NzYxMjcNCkdyb3VwIE93bmVyOiBx
YS1idWlsZC1ub3RpZmljYXRpb24rb3duZXJAbGlzdHMueW9jdG9wcm9qZWN0Lm9yZw0KVW5zdWJz
Y3JpYmU6IGh0dHBzOi8vbGlzdHMueW9jdG9wcm9qZWN0Lm9yZy9nL3FhLWJ1aWxkLW5vdGlmaWNh
dGlvbi9sZWF2ZS8xNDQyNjk5OS85OTc2MTI3LzQ0MDMzNDU1L3h5enp5IFtkZWJhbC5naG9zaEBp
bnRlbC5jb21dDQotPS09LT0tPS09LT0tPS09LT0tPS09LQ0KDQoNCg==
