Received: from rcdn-iport-2.cisco.com (rcdn-iport-2.cisco.com [173.37.86.73])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13214.1796637586041720720
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:59:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=E0jXN6fM;
 spf=pass (domain: cisco.com, ip: 173.37.86.73, mailfrom: yurade@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=20307; q=dns/txt;
  s=iport01; t=1796637586; x=1797847186;
  h=from:to:subject:date:message-id:references:in-reply-to:
   mime-version;
  bh=mm54tGP9gOFT/ucV45vSclRGY+yM4G/rH/vqaOc4p0Y=;
  b=E0jXN6fMtCWFwpRn3Qai4TF9MudKz2SiO/lK9a5703HDaRpy40IkaucS
   umRwAZbYrNw1x1XDhG11omRYPpzTPCUcdsNO2Jna7KPS0IglVFby5Cgu1
   Jg5spsMuc25lTjDJCYnQmMDp+RcJQn9wBgGw13D35u5w73uZswQP7hxse
   9oGiplq4CXYs8pH6Tjvw6xxY2027hT/8MPFpwp0fisPqizqfpm4RamY9t
   aLlad40vtNGozTEMrAy+3Y+sNfpztFkWYAf0q3T0UkM5EifQBnA6v3Pn0
   avlB25VmIF+Oq5YJGY5dmsZAkKb4StTqhTqVqFT+dweNGV7A27TiFMQ9n
   g==;
X-CSE-ConnectionGUID: D4mpwfiIQa+o0y7cfTehRQ==
X-CSE-MsgGUID: rtuKJQsGTpK8fsfpeq3sug==
X-IPAS-Result: =?us-ascii?q?A0CeAwCughZr/5P/Ja1aHgEBCxIMZYEgC4E9MVOBCQKBE?=
 =?us-ascii?q?RIaL4glA4UrhlmCIQOeKhSBag8BAQENAi4BCBoEAQGFBQKOJAImNAkOAQIEA?=
 =?us-ascii?q?wIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBBwWBDhOGXJASAQEBAQMBETkBGyICA?=
 =?us-ascii?q?QgRBAEBLycKHQgCBBMIGoJhgh0WQQMBAq5kcwKKHXiBNIEBgykB3RMVgTiFQ?=
 =?us-ascii?q?oMfAQErgTaCXoEkGYR+JxsbgXKBV4JqPoJhBIE1DxyEFIIwBIEOgRR6EhuCN?=
 =?us-ascii?q?wQJiUmCPQEBgUiJclJyIgMmMywBVRMXCwcFgSVDAyovLSNLBS0dgSMSKRcRH?=
 =?us-ascii?q?lgbBgUSICpAQ1uBEoEDW4ErJl4CH0QtFYF2AoJRgSNdAgFGQQ4HRVMJFg8+B?=
 =?us-ascii?q?RJHJCIIEgkBExosCoEaNTwJJj8VDFsMCxoFGkcIAgsCDHIoERATHRwkLwUXJ?=
 =?us-ascii?q?jwbB4EMJx0bFw4CKAYVIQuBCxoFB2ZtPTcVGQMEgTUFlCwHXYIscxYnUgdUH?=
 =?us-ascii?q?4E1DwEYow2BfKF9CiiDe4wljT+IMheEBI0UmVuZCCOjb4UMAgQCBAUCEQEBB?=
 =?us-ascii?q?oFoPIFZcBWDIglKGQ/gXnoCOwEBBwIHDgMLgWiEXosiggABAQ?=
IronPort-PHdr: A9a23:OOve2BEwByD1JtskZeiIpZ1GfhMY04WdBeZdwoAsh7QLdbys4NG4e
 kfe/v5qylTOWNaT5/FFjr/Ourv7ESwb4JmHuWwfapEESRIfiMsXkgBhSM6IAEH2NrjrOgQxH
 d9JUxlu+HTTDA==
IronPort-Data: A9a23:yKzq1KthBRGjbXeBUH3BMffyIufnVA9fMUV32f8akzHdYApBsoF/q
 tZmKW2BMvfba2v2Kt5ybYzi/U4PuZ/TytcySQNsrSlnHn5AgMeUXt7xwmUckM+xwmwvaGo9s
 q3yv/GZdJhcokf0/0nrb/656ykmiMlkf5KkYMbcICd9WAR4fykojBNnioYRj5Vh6TSDK1vlV
 eja/YuFaTdJ5xYuajhKsvjb90s21BjPkGpwUmIWNKgjUGD2zxH5PLpHTYmtIn3xRJVjH+LSb
 47r0LGj82rFyAwmA9Wjn6yTWhVirmn6ZFXmZtJ+AsBOszAazsAA+v9T2Mk0NS+7vw60c+VZk
 72hg3AfpTABZcUgkMxFO/VR/roX0aduoNcrKlDn2SCfItGvn3bEm51T4E8K0YIw1rpyGX5A9
 N0hIXMKNgHcjOyKzbKBc7w57igjBJGD0II3oHpsy3TdSP0hW52GGv2M7t5D1zB2jcdLdRrcT
 5NGMnw0M1KaPkAJYwtIYH49tL/Aan3XYiBCoV6YjaE2+GPUigd21dABNfKIIYzXGJgKzhfwS
 mTu5XjkITMjL/Oj0RnV/GminuLWxjjmV9dHfFG/3rsw6LGJ/UQUEBAQWF6xrPW1h0L7UNVFJ
 mQQ+zEytu417EGtQ9z3UhG0rXLCuQQTM+e8CMUg4w2Lj66R6AGDCy1dFnhKaccts4k9QjlCO
 kK1ou4FzAdH6dW9YXmc7byT6zi1PEAowaUqPEfokSNtDwHfnbwO
IronPort-HdrOrdr: A9a23:u7dRta8reMW4RWgSPCluk+HRdr1zdoMgy1knxilNoENuA6+lfp
 GV/MjziyWUtN9IYgBepTnhAsW9qADnhOBICOgqTPuftWbdyRCVxe1ZnO/fKnjbalHDH41mpO
 hdmspFeafN5DFB5K6QjnjbYrMdKZu8gd2VbIzlvhFQpHRRGtldBnBCe3+m+yNNNW57LKt8Pq
 CxouBAoD2tc2kWaMOUOlkpNtKom/T70LjdTVojHRAI1Cmi5AnE1JfKVzSI1BYXVD1ChYwl7X
 XElALB4KCiueGQyxPX1WPfhq4m1ucJzOEtOOW8zuwubhn8gAehY4psH5eYuioune2p4FE21P
 HRvhYJJa1ImjPsV1DwhSGo9xjr0T4o5XOn40Sfm2HfrcvwQy9/I9ZdhLhebgDS5yMbzZJBOe
 NwriCkXqhsfFf9dRfGlp/1vtZR5wyJSE8Z4KsuZrpkINIjgfFq3NQiFQhuYeY99WrBmfAa+a
 9VfYDhzccTV0+GZHbEuWQq6tmtUnMvWiqieCE5y5eoO/w8pgEl86Per/ZvxEvp+P8GOup5zv
 WBPaJymL5USMgKKap7GecaWMOyTnfAWBTWLQupUB/a/Yw8SjvwQqTMkf0IzfDvfIZNwIo5mZ
 zHXl8dvWkue1j2AcnL2JFQ6BjCTGi0QDyok6hlltVEk6y5QKCuPTyISVgoncflq/IDAtfDU/
 L2PJ5NGffsIWbnBI4M1QzjXJtZL2UYTaQuy5wGckPLptiOJpzht+TdfvqWLL3xESw8Ume6GX
 cHVCibHrQ30qlqYA6OvPH8YQKYRqWkx+MDLEHzxZln9LQw
X-Talos-CUID: 9a23:Pqc0A26eSbzfCCyOO9ss2BIRAt8rc1zkxTTXe17nAmhVRb2vcArF
X-Talos-MUID: 9a23:85c31AUUsBLqBKLq/CXwmRJADdxH37yNWE4Wn40LopKfKCMlbg==
X-IronPort-Anti-Spam-Filtered: true
Received: from rcdn-l-core-10.cisco.com ([173.37.255.147])
  by rcdn-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 09:59:45 +0000
Received: from rcdn-opgw-2.cisco.com (rcdn-opgw-2.cisco.com [72.163.7.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-10.cisco.com (Postfix) with ESMTPS id F097818000A5E
	for <openembedded-core@lists.openembedded.org>; Mon,  7 Dec 2026 09:59:44 +0000 (GMT)
X-CSE-ConnectionGUID: oMmqSWFcRBmO76hwtOsHcw==
X-CSE-MsgGUID: fVp2niFRQk+whz/fHlo5vA==
Authentication-Results: rcdn-opgw-2.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208,217";a="79798306"
Received: from mail-northcentralusazon11010011.outbound.protection.outlook.com (HELO CH1PR05CU001.outbound.protection.outlook.com) ([52.101.193.11])
  by rcdn-opgw-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 09:59:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oz2V7MDJyrA4/WWdq2RTLveiYpdJzlbZ6eu8Ol/igRYGCYc6D9MKRb6CWfDjHnpM5p5G9Z6ZVvh0/AxwMrtdFT3KnRgotMqtUqrOa/kHtnxjeJY3GHYWHN5GNC4Di3q0mhmpaWYw2Vx3MhuZF4B7Ou61N3099cawrvhV4FRsNQYJ1ZQeFnDXziTJn5oNRT2DFtkfgsO4ccP0lzx38G4OECcnT4vphqLgeHfGGL46LSzHpWbffuowBaOQ/GMQA5yYhfwv35FvV/YmyTt3BdwzyUJNi6P+M6lG9Grgh/kNTSez7a5P4Vzfqc5bCypL/E0wC6t1N0tfjt0n8cZRNA/XrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mm54tGP9gOFT/ucV45vSclRGY+yM4G/rH/vqaOc4p0Y=;
 b=xfG8VcmbcB7p+e4DwFG3yOjqFQWt9WMQuXGWZYGk1U4bL5IaDKYRoLlTuZM0g9wNsenJjJsIcj201MkLxNqU8NYhuGZY6R/YLKbpZIj98UBG5hl/LqHOAFZA0PBWTwao9qRsWh5sLQTK6oXbzvE7TZrc6Sj2ZLAjaxfoy2F0ydR2kxEwaOaxobOqRzy9VCeCLWH7mlWm2U198Qyxd8fD1iZnT7cRH7DU1ez3yeNQHRzWdE2hMZX9ImlaNV3ttY6+U9wZ4qqT6+Jhc0EEKFk+a0i/q1oC+byx03inI9xUTR2k99nEVmwINZZUR88yB01T8cZ1/tAWXaqEpp5kJhbXeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH8PR11MB8107.namprd11.prod.outlook.com (2603:10b6:510:256::6)
 by DSVPR11MB9890.namprd11.prod.outlook.com (2603:10b6:8:459::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:59:42 +0000
Received: from PH8PR11MB8107.namprd11.prod.outlook.com
 ([fe80::1ff:1e09:994b:21ff]) by PH8PR11MB8107.namprd11.prod.outlook.com
 ([fe80::1ff:1e09:994b:21ff%7]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 09:59:42 +0000
From: "Yogita Urade -X (yurade - E INFOCHIPS PRIVATE LIMITED at Cisco)"
	<yurade@cisco.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, "Yogita Urade -X (yurade - E
 INFOCHIPS PRIVATE LIMITED at Cisco)" <yurade@cisco.com>
Subject: Re: [OE-core][wrynose][v3 PATCH 00/27] python3-git: Security fixes
Thread-Topic: [OE-core][wrynose][v3 PATCH 00/27] python3-git: Security fixes
Thread-Index: AQHdd92OcJK8ZaRyjk2Wvt282tQAKbdRcwAL
Date: Mon, 7 Dec 2026 09:59:42 +0000
Message-ID: <PH8PR11MB8107D29590A1BA2B7DE46D51DE572@PH8PR11MB8107.namprd11.prod.outlook.com>
References: <20261106144331.3354811-1-yurade@cisco.com>
 <18E95787D641058A.1432118@lists.openembedded.org>
In-Reply-To: <18E95787D641058A.1432118@lists.openembedded.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH8PR11MB8107:EE_|DSVPR11MB9890:EE_
x-ms-office365-filtering-correlation-id: c9534504-3d30-4631-1a28-08df5448d0d5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022113327099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003|8096899003;
x-microsoft-antispam-message-info: gYWrWSQXW5rbqSxB6hvf4R0Ds+JscmhHKmnARNjGKU9NkbA17VoL9LuvIvl2LY/xaZY5m4QTFfQu6yipeBcA/2Tn7FHSEzE0ULUzV26a+l+EtPxD+xvlkppsiiFbB54rO/4WdwVz1gBQYrLrE5geo+YCewWvMb3oPHL0VEu5ZvzaStZxlLmyGQU8PumhNc4esnWmYm3TVKQrtN2xf75VEbhEBJNbkU74PiwqgRMQUwBilkLynvNPpT040tQ3iM34lanFuYT8VZmldSiz6ZrsME6eVn9qHpJXlnAPq1re20gOHt6Kc7ScmbPEzXijjWJnJRuirzlB/BrgyNJG59iELzwShI6wZSFuqGSURs3zvMDd3KlsbFQLuz8kF42ksXDiKHI8e2d0BkChfj1Gvo2N5k0MB4/CmWqQvsk4BxOJtJenEX5eZItjoCU6V+L0ywZXy+FdEcGcVfU+7mB+xTt/t4llbPiXJadjdg5P0w6yeRsldw7wJmjX0iu2NaH0a1xHo9dZhENT/+O0VcPmoGq3jeFcqWcwdb5ael8CAikJb8z5Mh4NM1ks69t0ENnS1z9W0gI+BptXIMYkvGZaJYOm6P8vfbCxnGZaweP2vMj0g7cQwWr2XW09nyxVynp9kEttzETLSublBrYs8qIwhKWNehodx7c4IjI7F6YPvmdU29x6qJIg8H6SqBUmxpVXKZNywtrq484v6uXVjnxLJ9cAKyP0XOEtlC5JqPR1rJvQNQs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR11MB8107.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022113327099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(8096899003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?cgzBe9Wix6l9Ydv0pqw+k1S+5cnjeI20zkQ7QbYGUL88lrNSwjBSCHzhfV?=
 =?iso-8859-1?Q?N31g9TGMzJZN3w9Lgjk8jmGBwElGQDG+GNPLDVHl00t5+WYVa/eC6EgqjD?=
 =?iso-8859-1?Q?RvRvmx14lYxA4mfd0ejOatPevebUhLHvmsHw/+mYMpbynd+JDo6yxNKJvK?=
 =?iso-8859-1?Q?AklIt04ZBWr159Z4lLecgBoFNvvA4QMimY9XP+1bGy1/kkEboAn1v1VKwu?=
 =?iso-8859-1?Q?AbI4IzTGgkWya5ihQ0wQaZt0Doa6eJnp0IaIxywfTAmD7t/QM5GEuIrXeU?=
 =?iso-8859-1?Q?uMNo+ovnCurQzRWpLcWkGcgUOOurTsgnDuyQK5hM6b6iOUu2jjOWgoSFYe?=
 =?iso-8859-1?Q?EZMpzBsUcJ4izs5u4DRmRzTBi9Lku5qEI3ZjaVPZuwF51zfhb2CWu3hka9?=
 =?iso-8859-1?Q?GMd5AHAptbKvHN8/5CQMx2HhNgwbq+UqzL5I27OC6xvEPINgZ2/ovkXiZP?=
 =?iso-8859-1?Q?MfsffFkCglRgsKPUsQfM08feNyNrln/qLDkSm5FUKn1WpKeM1pJsB7ilQW?=
 =?iso-8859-1?Q?p/VwBCJll3qTciqXOSfoD9tRIZIqO0yyBe7fUMsf914bneJwECSaukaO94?=
 =?iso-8859-1?Q?w/y8NRilVFU0LFilErUtExlAhLOy0VUOYZKf+/80C9FL0+adjU5DVyEXIB?=
 =?iso-8859-1?Q?a5IKaSLRGd3K/3r/pLYtKEjA4MtTeGXrsfOWidJEoJOpHIFhhXal85fNTO?=
 =?iso-8859-1?Q?Y89mi7zSYH+5SuwpnqbYaBbx3LwL4ti7hz/Q3PGiBeEw6PcbkcEPfY7dMt?=
 =?iso-8859-1?Q?MYEjXG5WLf3n/oDLVDBnkExZwwH1VT+6IWH3BcTM6bT67b2w0VIgUnRQgT?=
 =?iso-8859-1?Q?mRQOjzaeBhCovv9+TUUdD64OjU9GS/e8K0Bp62mfvCFjSvUCm5MGshVQw1?=
 =?iso-8859-1?Q?NFJME8tCQeOnKqlObccnYL9Bi/XBYm0Eg5Z8Or9XpQfVLXEYDGsPVOxLkc?=
 =?iso-8859-1?Q?A5WlgqgXY+tHKeI/ozzHu+ZxTmpLvWdG4XHOzNwtzJfIA5E2dLvYGs6idm?=
 =?iso-8859-1?Q?UIeoyieGnA0mJuwye8QYqJcBqAKJ9Y4fg0E4GvbuOGSOWW93E28WuBY+L9?=
 =?iso-8859-1?Q?V5cAFWrQdrsapewKvvgUQC77QsOfpnqLQJAFmVtz78mxJBQDXxCLl1x3VT?=
 =?iso-8859-1?Q?uNkZsw526UiVIitGjlgtaxxgicVwH4hF7rbTOlZn7h80t8GK5545iyOZUN?=
 =?iso-8859-1?Q?1lKXDu+e3d4k8TUMfevrYHGgN5qUp/qAmvEug8mtd3roalTGO9pcASd0sR?=
 =?iso-8859-1?Q?LxwB6wRhk03Nt49kk/68+PURxYL8k5JdsSNM1euJ4h0LmhhT0A66TuWtEK?=
 =?iso-8859-1?Q?zkPXX2ehzkRiwH1U8wlJjrZnTNEy5/0hNNMb+gU/bUnm5FP0AO7MQEYKIr?=
 =?iso-8859-1?Q?cx7FMfsIJWgTic6UYLIT6x7fG0TM7JC8wd8cwV+PUZfFv3JF2RcurLmzWi?=
 =?iso-8859-1?Q?PL4WEzgKYwXhxyevxPOyUyVUdhKAdc8dNrYvNgAC9Tjx3VWU9uFUZD3tDg?=
 =?iso-8859-1?Q?ym9IakJKYrS+nvBb/80Hb2OLhy+ywQdLadwLNrpSiuii4exakZFVamgyzV?=
 =?iso-8859-1?Q?isWUFn4vxcpaP66k96ZslYByXQevHHt2rJoA94smbK16baQMS6RALu8NVX?=
 =?iso-8859-1?Q?CkvSlFJyhjgwwaIYHEvVpZAu3Z00mZxroddquIQgaL+yRLAOk4pMGYlbVG?=
 =?iso-8859-1?Q?dLvEJ2Ex4Hx4bovDghhRZXfGYLoTaERG6w2O73dO5ZYFuDOa1GTfAq3S9F?=
 =?iso-8859-1?Q?WxfbT9N6UtHMHuC5cXA7kPcjpBkGySaFvHDews62giHND5kAH4l02619YA?=
 =?iso-8859-1?Q?nEFcrJ40yw=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_PH8PR11MB8107D29590A1BA2B7DE46D51DE572PH8PR11MB8107namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Z2dRTCx032JV3UZfx7oYB39aB1z97L4aGE5p8up5D1/+VNNNOibwQzQm+7ZOPZQnKcTxBA9jJ7XriR4eEYaScaiEtwwhQmXL4A/B3jCH0m3kapZRNU2utCjUUzoGPltyjRrQqsJ3l8aADt0lXJdHsRvyO6aH1wt0p5JR9dRwRtokyNvWtvpP7jZv0K85ikTRmqZsTD+FV+xmwp1LhOvCtpSW7z6+4PC7czV/RUtmomHz49h56jcs+Jc030czEYcMAFr+wlZ6byqe8/rbOgNKRjx2kNtlOAKYeEHOZH0LGb+N9xRqeyAE7etyeB1sqlhaZd3o3pkCz00aTMPLB7YAPA==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8107.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9534504-3d30-4631-1a28-08df5448d0d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 09:59:42.7837
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LXc3WwO0qb2o65AurIHBPi1u+01/uE/LR17XFE+YUtaW82M6SXIAy50YF0FYzFj6T9LiHj3o//jJA1sIijqwBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9890
X-Outbound-Client-TLS: ANONYMOUS;rcdn-opgw-2.cisco.com [72.163.7.163];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 72.163.7.163, rcdn-opgw-2.cisco.com
X-Outbound-Node: rcdn-l-core-10.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 09:59:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252181

--_000_PH8PR11MB8107D29590A1BA2B7DE46D51DE572PH8PR11MB8107namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Yoann,

I would like to kindly follow up on the status of this patch series.
Could you please let me know if there are any review comments, concerns, or=
 additional changes required from my side?
I would appreciate any feedback regarding the current status of the series =
and its suitability for merging into the Wrynose branch.
Thank you for your time and review.

Best regards,
Yogita Urade
________________________________
From: Yogita Urade -X (yurade - E INFOCHIPS PRIVATE LIMITED at Cisco) via o=
penembedded-core <yurade=3Dcisco.com@lists.openembedded.org>
Sent: Thursday, November 19, 2026 09:52
To: openembedded-core@lists.openembedded.org <openembedded-core@lists.opene=
mbedded.org>
Subject: [OE-core][wrynose][v3 PATCH 00/27] python3-git: Security fixes

Backport 27 GitPython security fixes covering 28 CVEs to the python3-git
3.1.43 recipe on wrynose. The series adds the fixes as patches and updates
the recipe to apply them.

CVE-2026-78678 and CVE-2026-78679 are addressed together. The CVE-2026-7622=
2
fix includes a regression correction and follow-up patch, CVE-2026-73619
and CVE-2026-87819 are each carried in two patches. The patches retain
upstream references.

Changes in v2:
- Re-reviewed all patches and removed changes that were not needed for the =
backports.
- Restored upstream commit metadata and corrected CVE references.
- Updated Backport Changes notes to describe the differences from upstream.
- Removed trailing whitespace and regenerated the series diffstat.

Changes in v3:
- Restored the required trailing spaces.
- Added rationale explaining that CVE-2026-67324 and CVE-2026-87818 complet=
e
  unsafe-option guards backported earlier in the series, without claiming
  that the published affected ranges include unmodified GitPython 3.1.43.

Yogita Urade (27):
  python3-git: fix CVE-2026-67326
  python3-git: fix CVE-2026-67323
  python3-git: Fix CVE-2026-67325
  python3-git: fix CVE-2026-67324
  python3-git: fix CVE-2026-67322
  python3-git: fix CVE-2026-69097
  python3-git: fix CVE-2026-73625
  python3-git: fix CVE-2026-73623
  python3-git: fix CVE-2026-73624
  python3-git: fix CVE-2026-73622
  python3-git: fix CVE-2026-73621
  python3-git: fix CVE-2026-73620
  python3-git: fix CVE-2026-73619
  python3-git: fix CVE-2026-76221
  python3-git: fix CVE-2026-76220
  python3-git: fix CVE-2026-76219
  python3-git: fix CVE-2026-76218
  python3-git: fix CVE-2026-76217
  python3-git: fix CVE-2026-76222
  python3-git: fix CVE-2026-78678 CVE-2026-78679
  python3-git: fix CVE-2026-78677
  python3-git: fix CVE-2026-78676
  python3-git: fix CVE-2026-78675
  python3-git: fix CVE-2026-87817
  python3-git: fix CVE-2026-87818
  python3-git: Fix CVE-2026-87819
  python3-git: fix CVE-2026-100689

 .../python/python3-git/CVE-2026-100689.patch  |  91 ++++
 .../python/python3-git/CVE-2026-67322.patch   | 171 +++++++
 .../python/python3-git/CVE-2026-67323.patch   | 356 ++++++++++++++
 .../python/python3-git/CVE-2026-67324.patch   |  94 ++++
 .../python3-git/CVE-2026-67325_p1.patch       |  49 ++
 .../python3-git/CVE-2026-67325_p2.patch       |  52 ++
 .../python/python3-git/CVE-2026-67326.patch   | 107 +++++
 .../python/python3-git/CVE-2026-69097.patch   |  60 +++
 .../python3-git/CVE-2026-73619_p1.patch       |  58 +++
 .../python3-git/CVE-2026-73619_p2.patch       |  43 ++
 .../python/python3-git/CVE-2026-73620.patch   | 130 +++++
 .../python/python3-git/CVE-2026-73621.patch   |  72 +++
 .../python/python3-git/CVE-2026-73622.patch   |  60 +++
 .../python/python3-git/CVE-2026-73623.patch   |  53 +++
 .../python/python3-git/CVE-2026-73624.patch   | 139 ++++++
 .../python/python3-git/CVE-2026-73625.patch   |  59 +++
 .../python/python3-git/CVE-2026-76217.patch   | 179 +++++++
 .../python/python3-git/CVE-2026-76218.patch   |  92 ++++
 .../python/python3-git/CVE-2026-76219.patch   | 153 ++++++
 .../python/python3-git/CVE-2026-76220.patch   |  65 +++
 .../python/python3-git/CVE-2026-76221.patch   |  59 +++
 .../CVE-2026-76222-regression.patch           |  39 ++
 .../python3-git/CVE-2026-76222_p1.patch       | 118 +++++
 .../python3-git/CVE-2026-76222_p2.patch       |  45 ++
 .../python/python3-git/CVE-2026-78675.patch   |  47 ++
 .../python/python3-git/CVE-2026-78676.patch   |  67 +++
 .../python/python3-git/CVE-2026-78677.patch   |  87 ++++
 .../CVE-2026-78678_CVE-2026-78679.patch       | 220 +++++++++
 .../python/python3-git/CVE-2026-87817.patch   | 443 ++++++++++++++++++
 .../python/python3-git/CVE-2026-87818.patch   |  56 +++
 .../python3-git/CVE-2026-87819_p1.patch       |  78 +++
 .../python3-git/CVE-2026-87819_p2.patch       | 146 ++++++
 .../python/python3-git_3.1.43.bb              |  32 ++
 33 files changed, 3520 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-10068=
9.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-67322=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-67323=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-67324=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-67325=
_p1.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-67325=
_p2.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-67326=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-69097=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-73619=
_p1.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-73619=
_p2.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-73620=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-73621=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-73622=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-73623=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-73624=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-73625=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-76217=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-76218=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-76219=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-76220=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-76221=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-76222=
-regression.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-76222=
_p1.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-76222=
_p2.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-78675=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-78676=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-78677=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-78678=
_CVE-2026-78679.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-87817=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-87818=
.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-87819=
_p1.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-87819=
_p2.patch

--
2.35.6


--_000_PH8PR11MB8107D29590A1BA2B7DE46D51DE572PH8PR11MB8107namp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Hi Yoann,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"line-height: 20px; margin-top: 1em; =
margin-bottom: 1em; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontSer=
vice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);=
">
I would like to kindly follow up on the status of this patch series.</div>
<div class=3D"elementToProof" style=3D"line-height: 20px; margin-top: 1em; =
margin-bottom: 1em; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontSer=
vice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);=
">
Could you please let me know if there are any review comments, concerns, or=
 additional changes required from my side?</div>
<div class=3D"elementToProof" style=3D"line-height: 20px; margin-top: 1em; =
margin-bottom: 1em; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontSer=
vice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);=
">
I would appreciate any feedback regarding the current status of the series =
and its suitability for merging into the Wrynose branch.</div>
<div class=3D"elementToProof" style=3D"line-height: 20px; margin-top: 1em; =
margin-bottom: 1em; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontSer=
vice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);=
">
Thank you for your time and review.</div>
<div class=3D"elementToProof" style=3D"line-height: 20px; margin-top: 1em; =
margin-bottom: 1em; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontSer=
vice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);=
">
<br>
</div>
<div class=3D"elementToProof" style=3D"line-height: 20px; margin-top: 1em; =
margin-bottom: 1em; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontSer=
vice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);=
">
Best regards,</div>
<div class=3D"elementToProof" style=3D"line-height: 20px; margin-top: 1em; =
margin-bottom: 1em; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontSer=
vice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);=
">
Yogita Urade</div>
<div class=3D"elementToProof" style=3D"line-height: 20px; margin-top: 1em; =
margin-bottom: 1em; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontSer=
vice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);=
">
<span style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-siz=
e: 12pt;"></span></div>
<hr style=3D"display: inline-block; width: 98%;">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<b>From:</b> Yogita Urade -X (yurade - E INFOCHIPS PRIVATE LIMITED at Cisco=
) via openembedded-core &lt;yurade=3Dcisco.com@lists.openembedded.org&gt;<b=
r>
<b>Sent:</b> Thursday, November 19, 2026 09:52<br>
<b>To:</b> openembedded-core@lists.openembedded.org &lt;openembedded-core@l=
ists.openembedded.org&gt;<br>
<b>Subject:</b> [OE-core][wrynose][v3 PATCH 00/27] python3-git: Security fi=
xes </div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-size: 11pt;">Backport 27 GitPython security fixes coveri=
ng 28 CVEs to the python3-git<br>
3.1.43 recipe on wrynose. The series adds the fixes as patches and updates<=
br>
the recipe to apply them.<br>
<br>
CVE-2026-78678 and CVE-2026-78679 are addressed together. The CVE-2026-7622=
2<br>
fix includes a regression correction and follow-up patch, CVE-2026-73619<br=
>
and CVE-2026-87819 are each carried in two patches. The patches retain<br>
upstream references.<br>
<br>
Changes in v2:<br>
- Re-reviewed all patches and removed changes that were not needed for the =
backports.<br>
- Restored upstream commit metadata and corrected CVE references.<br>
- Updated Backport Changes notes to describe the differences from upstream.=
<br>
- Removed trailing whitespace and regenerated the series diffstat.<br>
<br>
Changes in v3:<br>
- Restored the required trailing spaces.<br>
- Added rationale explaining that CVE-2026-67324 and CVE-2026-87818 complet=
e<br>
&nbsp; unsafe-option guards backported earlier in the series, without claim=
ing<br>
&nbsp; that the published affected ranges include unmodified GitPython 3.1.=
43.<br>
<br>
Yogita Urade (27):<br>
&nbsp; python3-git: fix CVE-2026-67326<br>
&nbsp; python3-git: fix CVE-2026-67323<br>
&nbsp; python3-git: Fix CVE-2026-67325<br>
&nbsp; python3-git: fix CVE-2026-67324<br>
&nbsp; python3-git: fix CVE-2026-67322<br>
&nbsp; python3-git: fix CVE-2026-69097<br>
&nbsp; python3-git: fix CVE-2026-73625<br>
&nbsp; python3-git: fix CVE-2026-73623<br>
&nbsp; python3-git: fix CVE-2026-73624<br>
&nbsp; python3-git: fix CVE-2026-73622<br>
&nbsp; python3-git: fix CVE-2026-73621<br>
&nbsp; python3-git: fix CVE-2026-73620<br>
&nbsp; python3-git: fix CVE-2026-73619<br>
&nbsp; python3-git: fix CVE-2026-76221<br>
&nbsp; python3-git: fix CVE-2026-76220<br>
&nbsp; python3-git: fix CVE-2026-76219<br>
&nbsp; python3-git: fix CVE-2026-76218<br>
&nbsp; python3-git: fix CVE-2026-76217<br>
&nbsp; python3-git: fix CVE-2026-76222<br>
&nbsp; python3-git: fix CVE-2026-78678 CVE-2026-78679<br>
&nbsp; python3-git: fix CVE-2026-78677<br>
&nbsp; python3-git: fix CVE-2026-78676<br>
&nbsp; python3-git: fix CVE-2026-78675<br>
&nbsp; python3-git: fix CVE-2026-87817<br>
&nbsp; python3-git: fix CVE-2026-87818<br>
&nbsp; python3-git: Fix CVE-2026-87819<br>
&nbsp; python3-git: fix CVE-2026-100689<br>
<br>
&nbsp;.../python/python3-git/CVE-2026-100689.patch&nbsp; |&nbsp; 91 ++++<br=
>
&nbsp;.../python/python3-git/CVE-2026-67322.patch&nbsp;&nbsp; | 171 +++++++=
<br>
&nbsp;.../python/python3-git/CVE-2026-67323.patch&nbsp;&nbsp; | 356 +++++++=
+++++++<br>
&nbsp;.../python/python3-git/CVE-2026-67324.patch&nbsp;&nbsp; |&nbsp; 94 ++=
++<br>
&nbsp;.../python3-git/CVE-2026-67325_p1.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp; 49 ++<br>
&nbsp;.../python3-git/CVE-2026-67325_p2.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp; 52 ++<br>
&nbsp;.../python/python3-git/CVE-2026-67326.patch&nbsp;&nbsp; | 107 +++++<b=
r>
&nbsp;.../python/python3-git/CVE-2026-69097.patch&nbsp;&nbsp; |&nbsp; 60 ++=
+<br>
&nbsp;.../python3-git/CVE-2026-73619_p1.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp; 58 +++<br>
&nbsp;.../python3-git/CVE-2026-73619_p2.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp; 43 ++<br>
&nbsp;.../python/python3-git/CVE-2026-73620.patch&nbsp;&nbsp; | 130 +++++<b=
r>
&nbsp;.../python/python3-git/CVE-2026-73621.patch&nbsp;&nbsp; |&nbsp; 72 ++=
+<br>
&nbsp;.../python/python3-git/CVE-2026-73622.patch&nbsp;&nbsp; |&nbsp; 60 ++=
+<br>
&nbsp;.../python/python3-git/CVE-2026-73623.patch&nbsp;&nbsp; |&nbsp; 53 ++=
+<br>
&nbsp;.../python/python3-git/CVE-2026-73624.patch&nbsp;&nbsp; | 139 ++++++<=
br>
&nbsp;.../python/python3-git/CVE-2026-73625.patch&nbsp;&nbsp; |&nbsp; 59 ++=
+<br>
&nbsp;.../python/python3-git/CVE-2026-76217.patch&nbsp;&nbsp; | 179 +++++++=
<br>
&nbsp;.../python/python3-git/CVE-2026-76218.patch&nbsp;&nbsp; |&nbsp; 92 ++=
++<br>
&nbsp;.../python/python3-git/CVE-2026-76219.patch&nbsp;&nbsp; | 153 ++++++<=
br>
&nbsp;.../python/python3-git/CVE-2026-76220.patch&nbsp;&nbsp; |&nbsp; 65 ++=
+<br>
&nbsp;.../python/python3-git/CVE-2026-76221.patch&nbsp;&nbsp; |&nbsp; 59 ++=
+<br>
&nbsp;.../CVE-2026-76222-regression.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp; |&nbsp; 39 ++<br>
&nbsp;.../python3-git/CVE-2026-76222_p1.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; | 118 +++++<br>
&nbsp;.../python3-git/CVE-2026-76222_p2.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp; 45 ++<br>
&nbsp;.../python/python3-git/CVE-2026-78675.patch&nbsp;&nbsp; |&nbsp; 47 ++=
<br>
&nbsp;.../python/python3-git/CVE-2026-78676.patch&nbsp;&nbsp; |&nbsp; 67 ++=
+<br>
&nbsp;.../python/python3-git/CVE-2026-78677.patch&nbsp;&nbsp; |&nbsp; 87 ++=
++<br>
&nbsp;.../CVE-2026-78678_CVE-2026-78679.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; | 220 +++++++++<br>
&nbsp;.../python/python3-git/CVE-2026-87817.patch&nbsp;&nbsp; | 443 +++++++=
+++++++++++<br>
&nbsp;.../python/python3-git/CVE-2026-87818.patch&nbsp;&nbsp; |&nbsp; 56 ++=
+<br>
&nbsp;.../python3-git/CVE-2026-87819_p1.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp; 78 +++<br>
&nbsp;.../python3-git/CVE-2026-87819_p2.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; | 146 ++++++<br>
&nbsp;.../python/python3-git_3.1.43.bb&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; |&nbsp; 32 ++<br>
&nbsp;33 files changed, 3520 insertions(+)<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
100689.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
67322.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
67323.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
67324.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
67325_p1.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
67325_p2.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
67326.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
69097.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
73619_p1.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
73619_p2.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
73620.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
73621.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
73622.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
73623.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
73624.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
73625.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
76217.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
76218.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
76219.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
76220.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
76221.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
76222-regression.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
76222_p1.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
76222_p2.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
78675.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
78676.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
78677.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
78678_CVE-2026-78679.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
87817.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
87818.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
87819_p1.patch<br>
&nbsp;create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-=
87819_p2.patch<br>
<br>
--<br>
2.35.6<br>
<br>
</div>
</body>
</html>

--_000_PH8PR11MB8107D29590A1BA2B7DE46D51DE572PH8PR11MB8107namp_--
