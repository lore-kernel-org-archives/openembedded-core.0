Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7506.1796813859441135843
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 02:57:39 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=U1NtNoqH;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASBJA1388782
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 02:57:39 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=gEtd3AvTH0LSgwWwLzXJHqNQtqSh353xbf7JfdgWMMQ=; b=
	U1NtNoqH6A7p9mB2dSBs8ezVhieWI0VhyV4Yh0p/fuI378gFnNXPJ9dfNWcXbsvn
	t5h2xywPPMPKcxUFnugfcxwc9yjB8te5VcQJ8unyYLJMs7WlpH0+1ZHjNMeB3HAE
	0oXypnSn4CAPq/qGNaqD4GgTMDPs2zfPMjd5OtLVVnAyrnOchmzrK5eLVFBdKxqo
	pywUIcycxgCIm6vJhnDQEGFTNmCNqqtQqzJtyqqmg4MP2urAfeobsOQNUZWE4bcK
	1nYHiSbpagsLDNlWOlqB+j60NOL3iCZddBZyVsQaRvjMW5edaCbLEws9Fk/65QLI
	QbNlJXEQ9ixcn2paXpYEwA==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020121.outbound.protection.outlook.com [52.101.85.121])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jces56c86-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 02:57:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tg2JrdRok8KIAEtWrcCfvSfS+3sm+XR4/4aPgqqL7VQePS+yOd9HdK0uJsWKEuVVr6qtwS/JZLYeO099n34fKe0TbwV4v9yoNMGOK6Y6DdL8UURK+tUHyoTyFzl8jpJxqGdcXfSOLEdRFCIMbZyxZtPo2fTaWtR2oIgmZJufJezIeN4/xb8NrlgtjDZbuxYCyV763cSJeK07BvOzWH8KaSZx00p+u877xss8RkAHtcScu/tcHMgWpvT7ybZgOeGqYyGhthnRcfV2oesBkK43gK8WhQmhG3KnPZbrYwHZieERRyoyvb1Q6A/gLDkn6/BjhArOlxQsn8ckGheRgEJZlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gEtd3AvTH0LSgwWwLzXJHqNQtqSh353xbf7JfdgWMMQ=;
 b=JKlTGoTRxR2wGpPahNZVKQTHY21CR88YwgdlhdeG9hZS5giuOxmeSZSxuz7VxKyMlENIDoHkPohOE2pqIr7x6/F8MNyTR4Oyd8SxEPM1sItIAzL+OqWayIjWa/HVF+2QUkgqRqCMJAYLltseLa5HejjdvhmP+YZtTTxIZn5wrQseJewed5sEOId5xks68ZyUbSXdTZMB1k3uRSnIbPtb7ZlHnkWr07dv68joOSrglHYtsdYaYR++1EMnwNGHj8rou203RFjRyuieVIo+ujTgbEB5PxAkvKCcZ6e3VpGF33EDH1iPjM+9y2OkLKi4gPinYJTNsiRLWzRzxI5jQoN1Fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by SJ5PPF183C9380E.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::815) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:57:36 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:57:36 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [blacksail][PATCH v2 3/3] gcc: Fix for CVE-2026-115455
Date: Wed,  9 Dec 2026 02:56:40 -0800
Message-ID: <20261209105707.999121-3-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209105707.999121-1-Harish.Sadineni@windriver.com>
References: <20261209105707.999121-1-Harish.Sadineni@windriver.com>
Content-Type: text/plain; charset=utf-8
X-ClientProxiedBy: SJ0PR03CA0242.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::7) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|SJ5PPF183C9380E:EE_
X-MS-Office365-Filtering-Correlation-Id: 4de56f87-c238-46f0-a85b-08df55e33bc7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|52116014|1800799024|23010399003|261009221227099003|38350700014|10067099003|260925021911599003|260925021311599003|56012099006|260925022911599003|261021123027099003|261102123227099003|261021121427099003|261102124527099003|261009223027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|22082099003|18002099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: +vjs5w2Tgjb+TsZf3gNl0NBQ41V/+fxf4vRIrBg0UaSXCXE2lo9nq3ajW0vjh939useZlnc9qWzFnO4R9ztP1LMItyqEJAkguhaf3DuJjreoeF/SiwRma6AFZoyf/ghbnMyWgkv9ZuXLrJoprsl7ZOchPtT1rCZu+s3oRXp340L25IDCpQSvsviv0lQ9slrDYi1aFhGmHBLKQvutd0x7nfC+vi1TBTN5DplI/auiqeiTLeXFM9eHRT9CG6W/RMCltb7kWdYfZCj5J1GTAVG3hUAvkv29LPUgEz89BG8BinhdWc8KqJLW49P/LX3tNn9N1EzkBTzgmbmcgmJgcvuJshtZCG/8sZfOIZDPWqU7WW8jL/ecVvE3pOmr19u6u5Rm8p9hbhtijQkAoBKP0mpSxCP8VUpdLJLuufBdcM2yOYRjNohoZdx/9ZGqcdewnbDxP/Z4sgOKN+ML/u5N14uEvpNcNDRdt631P2ZtJirDYiw/0CXlH+b7LXYkwQ1VoFxn466l/mmxrA80MSF/6SzsrXpZMFQKNPGU8xOuGGdTyz5w3+u4l2ijIdYc+vY6Njg2wiv9tWQF5IcC/YGETtwOgQcEDCubfk8v57QJj5clZEendXw348AWj947kocEdHm6RmEPA0vaojErh/WAzkoVpsZ/WM9xFHVW/hzRc+KVAjasImZpCT1Gg6AJmVfoEELVmcdyJnJ9PEoUAy4fmnOEpthReAkD817u11tRgxhG7iQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(52116014)(1800799024)(23010399003)(261009221227099003)(38350700014)(10067099003)(260925021911599003)(260925021311599003)(56012099006)(260925022911599003)(261021123027099003)(261102123227099003)(261021121427099003)(261102124527099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(22082099003)(18002099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHZXVVo1WStsTVRxOStjbXVCYUNxbGRUTXJRS2ZkcWpheUluZy9MVnFLV3Zm?=
 =?utf-8?B?S1h0bXVOUGFwUUxIYk1GRjVaYmN5d3lHM09FOW5KekcrMXkranFZR3VraURh?=
 =?utf-8?B?YjJ0aHk1MHpiOTdQdHZINmw2NUMzWmlQeU5zTE9qRXpmeXRoak8vT0xFQzRN?=
 =?utf-8?B?bWk2WWhLdXluOE1CVCtFVkJrL05ycWlYUVlmV1E1MFJrYU8vcUNDOGhXTnhP?=
 =?utf-8?B?RTRTVnlWenlzSUNsOERmU25EMEFtemFyR3ZYNWdyNjR0cEkvUWZVcGlMQVpL?=
 =?utf-8?B?TTRZeTNGKzh2ZTBYSmhYelVrUytISFpBbWVLNWRVZEJkbmo2dE9MRDkyQzZF?=
 =?utf-8?B?WWcwUVRsTUVmK2JlUTAzL3FrRXpZSSsxejM2Q0x3ZUFSc3prdzlZOVNpNExH?=
 =?utf-8?B?aEJ6UGZFVXg0aEZPR1QvUXlmekNzaTJzT2liR3EvR2pHc0VlVGoxblpqRTVN?=
 =?utf-8?B?aUpHZmMvZXFyWVQ2NjVINHRHRmxxRGV2K1RSL0hiUEhmb2pGKytaRnUwelR2?=
 =?utf-8?B?TlZnOTNOVjhYZVRldlVMRjZmbVVJNGpOQW12bHdSSjc5aFBJdEVHUkhZaHhp?=
 =?utf-8?B?MWN1blpHWGhSNWhCZXB0RXNVTHNkWXdUczZrZUREeEtmbGhOakxNN3QwMVI4?=
 =?utf-8?B?YU12d2c1WS9xUkZzYVdrWVloY2t1NnBqWVgza21nUStpNktyZGJlQ09wQ3Y0?=
 =?utf-8?B?V0FWTEI2NXE5ZUFpeGRTVkV0WlBvUzZjZW5Fck1tNUtuT0pXRnR1ZXV1ZXJk?=
 =?utf-8?B?UVJENzRxY05oUEMzTlg2YmgxSk1Cd2dYd2o4d29ONlpuSVF6a0xpRUdEb1BL?=
 =?utf-8?B?dWV6SCt5MDJQNElhUmVNZjhsUGlGdVhCbzArdldjQ0VRRWdmWjdhemJjZVd6?=
 =?utf-8?B?SDJ0OUc2bWpJNmVDSjJ6Tm9RQkMxSjQ4bXUyR05nR3FTQkdqUk5kVlU2QUd1?=
 =?utf-8?B?aSszTW1OZ21tZEVRWS9TdWx3WHRRMDRLUk5uWEovZ0RqZlc1cmd1eTYzQWN0?=
 =?utf-8?B?K1pDei8weTZjVUhRTnpkRWVIeUFqZHFYODNzVytyS2ZWOXBocmZSZEhibnZp?=
 =?utf-8?B?dHMwOEZvK01VVjBZbGQ5ZnhFbmxoc05EcHV5KzVRTzY0ZDlkblFlZ1dWRjMy?=
 =?utf-8?B?cDFCZ1RDUkRmZ01Eb05tU0xxRzhMZlljQlp4VUpCOEloT0F5R0FWQ2U2Q09t?=
 =?utf-8?B?UGdXYVdIbUduTFZyc3BFNkRqbzBPV0xOSWlFZk0xQjgzaG8wMTh2NVNaZEFX?=
 =?utf-8?B?WEFDSDZqL1R4TEp6SlVteHJmdUJ0aURteWkreVIyeE9GWmdzcXdtN3RpOUl0?=
 =?utf-8?B?RHBDTk8rdlduVTdQcmhyeHl6eS9CZUtTaFo5ZzROaE1wVDlZamtYOU90N0JV?=
 =?utf-8?B?YXFBdXNzWTlzSWxob0MzQmFuNXNiY29MbnR3aWlzeXVyZ0VQZ09VdUNmSm0y?=
 =?utf-8?B?VGpQa0Zvd25YV3JUa2d0TnFYak9Ha2x6ZTB0UFBrbXhGOG8zUFVQdytabEcy?=
 =?utf-8?B?L2plcC9wQXQ4VzRxcERkS2VaWFlwQjUzNGZyT2orZHk2TWtjT2FVanErVjVW?=
 =?utf-8?B?ajZObG1OS0lvazM2ZW45Z0NQZVRMR2pXT2NPSmV2Q3Zhc2p2Z0w5S0N0TEZy?=
 =?utf-8?B?bHg1UHoxd3ZCVS9zVGMzVGhwZGFabjF6UktuTzZPTmNhSWQzZDdCT3ZCSHdL?=
 =?utf-8?B?djFzeE9OOVdNenM2MmhpUldvMHVIY0xyajFib2tORUhPQWVtakN4ckNXUUtZ?=
 =?utf-8?B?NktjQVJ3MFNxQTJaMWJzeXdjSWV0YzJNRHNGcWR6cUgrbTVFRzlkQlhyZ0hm?=
 =?utf-8?B?cFZha3ZrVGkvVmR0dTBIbXBhbE9oRXVqRFF6MzZreUNubUFGdTUzM2VXd3Z4?=
 =?utf-8?B?QUk3ZWF0aUZHMndrazZza1A3aFErUjhkaExuZFVTWnRjUEcxSXdYcTN4THFi?=
 =?utf-8?B?ZVNJczRmNzUzaGZrNGs1MHR0KytnYjhrYmRSRHBuVTZiN1V3NWd3Q2RteGlY?=
 =?utf-8?B?blhDWTB0eThYVk56S3MxbWhROUV1eXFnaktqK21VRzRSeXVPS2hZeGpEZmRj?=
 =?utf-8?B?SEllZlF4eHUybTVDQ0JBcVJZYmFLdlQ5NGd0Z1FsVFVVb0xLS0ZaS09KUzQr?=
 =?utf-8?B?Q29sYWZjVVplU1NFUm9TMW1CMjlmUmhQZ1A3dExuNEEyTExXVWxBNEUyQnNm?=
 =?utf-8?B?bHBnSk1FZ3B6bUxtbWpuQnB5R0dBODNCaDduOElYK1NnT0pqck0zZXZyeWN5?=
 =?utf-8?B?aUNTYkR3ZWpkenhJb053UERtS2FNWVhtUFZHcURZT3htT2dISmlSRmZrMmJm?=
 =?utf-8?B?RC9kcG1wRStpbTVPL0lHRXFJc2p6b1dWMHFNVjFlcVozWVQwenJhNXQ3R0tt?=
 =?utf-8?Q?R3cvR4iPbSK5NWmY=3D?=
X-Exchange-RoutingPolicyChecked: DTBV8Z5pi0HnyU6GyXDc0QrHwLpfVqDI2u1+a81ppOuw9ZVaB7oqzhcRZXHGnipqE2SZGcXH+0qAhXkMmAefTp6f8xOP9Ne2+NGLkGbpiXbix3OIM5A57mampvzgCYFd3UOMnNqRhzFUvOCqzM3bmD7Y7lO0M1D2+n/fJ+XvYis6CXwn5HRyGCwEQlOlQcofErZC2Rjx2gm1sZECzHQY8csu2YV5mDWfqo+Yz/sbncMYLIIbapc2Yfn9xyfTPA1OkDRYTLOiXeabNqdZm8ZHG4K/Czu6bZf2hqkWEnrZcmECD3lWQ6kv8XG2Rn/bl1r3c4zLp8cKwfnIiUHYIGh0tg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4de56f87-c238-46f0-a85b-08df55e33bc7
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:57:35.9306
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L8EWhtLYv+lwygGyXjeJdnTodVRxnwgCB13m4gV6lhRWLMDbqxK9u472YwLantwh5LExCNET6H7Fsb3c7fGr/NMavQQ8KCFgdkT3UP/y/Rs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF183C9380E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX4+ef7lNkkJ84
 ubURvrs7T8SGcQe8dZqKWRPOjXf4q8rbHDWR6FuhrcBjgYszWMNZOhDft2WZKA08mIij/8+/6RA
 wXvv5EK9jLpQVVZiuvfk2zHOmDuwExuzkw8qSXc2jgG430lwm9Tu
X-Proofpoint-ORIG-GUID: FuaAOPvc6I3T4JGUAb8Yd-VS3GZFAN7s
X-Authority-Analysis: v=2.4 cv=HJFWhYtv c=1 sm=1 tr=0 ts=6b193422 cx=c_pps
 a=Yi5XoY1Pvk1/bV4Hj+lk7Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22
 a=PYnjg3YJAAAA:8 a=mDV3o1hIAAAA:8 a=t7CeM3EgAAAA:8 a=20KFwNOVAAAA:8
 a=5uHtDAzNaJ_H4I_E8DUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: FuaAOPvc6I3T4JGUAb8Yd-VS3GZFAN7s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX3oC5hGx0Lv5i
 iOqWoUR4t9PedIkRmZlfBojRCOnbLEgy8wEEJC37kaztP9xqQo+h7ZXlIOOS058ZA9hGpcaKMfN
 SDgi1rDn51mpcsCPwtngVY+HFtam3dg/ACyFnO2w1kVrJoSQ7NySmLgYRQ5dpm4PELT9N9RwII6
 y+JvdVnY691HtLj8LMOSCOyvGU08/3satE1fLPljtFZo23TdgRgCg6u9fPdhpHqsXsUokzJrUnt
 OHZALtK/xH+e9voQIOq94xUP5FgwedQU51LLunROr7oNm9M471t/qtM4MGhK7WWs6RtYnspfBS2
 xwc83qkKyU1VYIW9A6aWBCihbidxLoyXWUGT3N6qA54MdywU5XxiL29GRoSZ4rg6yHuAYSy/2oU
 LEePgeNf/6y2GUxHE9OF/5VUTQo4702tsPx0RSS1kFB7o9zxfj3juEL9rrlfJsVP2Mag6AxvTvn
 yX3IeE5IG9TYpTBwigg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090040
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B9ASBJA1388782
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 10:57:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252369

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix stack corruption in std::bitset stream extraction [PR12437=
0]

The __builtin_alloca argument didn't account for the size or alignment
of wide characters.
Replace __builtin_alloca with an array _CharT[small ? N : 1] which is
used for small, or a heap allocation otherwise.

Refrences:
https://nvd.nist.gov/vuln/detail/cve-2026-115455
https://gcc.gnu.org/cgit/gcc/patch/?id=3D5d419c69ce2e6b86d7da75f187369048=
85674219

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
 .../gcc/gcc/0029-CVE-2026-115455.patch        | 147 ++++++++++++++++++
 2 files changed, 148 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0029-CVE-2026-115455.pa=
tch

diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtoo=
ls/gcc/gcc-16.2.inc
index 2ddab20fe3..7fcb9cc087 100644
--- a/meta/recipes-devtools/gcc/gcc-16.2.inc
+++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
@@ -77,6 +77,7 @@ SRC_URI =3D "${BASEURI} \
 	   file://0026-CVE-2026-102010.patch \
 	   file://0027-CVE-2026-115456.patch \
 	   file://0028-CVE-2026-114691.patch \
+	   file://0029-CVE-2026-115455.patch \
 "
=20
 UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0029-CVE-2026-115455.patch b/m=
eta/recipes-devtools/gcc/gcc/0029-CVE-2026-115455.patch
new file mode 100644
index 0000000000..f2e56208bc
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0029-CVE-2026-115455.patch
@@ -0,0 +1,147 @@
+From 5d419c69ce2e6b86d7da75f18736904885674219 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Thu, 1 Oct 2026 22:50:13 +0100
+Subject: [PATCH] libstdc++: Fix stack corruption in std::bitset stream
+ extraction [PR124370]
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+The __builtin_alloca argument didn't account for the size or alignment
+of wide characters.
+Replace __builtin_alloca with an array _CharT[small ? N : 1] which is
+used for small, or a heap allocation otherwise.
+
+libstdc++-v3/ChangeLog:
+
+	PR libstdc++/124370
+	* include/std/bitset (operator>>): Use array inside _Buffer
+	instead of __builtin_alloca.
+	* testsuite/20_util/bitset/io/input.cc: Suppress pedwarn about
+	C++14 binary literal.
+	* testsuite/20_util/bitset/io/wchar_t.cc: New test.
+
+CVE: CVE-2026-115455
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=3D5d41=
9c69ce2e6b86d7da75f18736904885674219]
+
+Reviewed-by: Tomasz Kami=C5=84ski <tkaminsk@redhat.com>
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+---
+ libstdc++-v3/include/std/bitset               | 31 ++++++++-------
+ .../testsuite/20_util/bitset/io/input.cc      |  2 +
+ .../testsuite/20_util/bitset/io/wchar_t.cc    | 39 +++++++++++++++++++
+ 3 files changed, 57 insertions(+), 15 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+
+diff --git a/libstdc++-v3/include/std/bitset b/libstdc++-v3/include/std/=
bitset
+index d581606e7dd..469c8da9ece 100644
+--- a/libstdc++-v3/include/std/bitset
++++ b/libstdc++-v3/include/std/bitset
+@@ -1705,30 +1705,31 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       typedef std::basic_istream<_CharT, _Traits>  __istream_type;
+       typedef typename __istream_type::ios_base    __ios_base;
+=20
+-#pragma GCC diagnostic push
+-#pragma GCC diagnostic ignored "-Wc++17-extensions" // if constexpr
++      static const bool __use_local =3D _Nb * sizeof(_CharT) <=3D 256;
++
+       struct _Buffer
+       {
+-	static _GLIBCXX_CONSTEXPR bool _S_use_alloca() { return _Nb <=3D 256; =
}
+-
+-	explicit _Buffer(_CharT* __p) : _M_ptr(__p) { }
++#pragma GCC diagnostic push
++#pragma GCC diagnostic ignored "-Wc++17-extensions" // if constexpr
++	_Buffer() : _M_ptr(_M_local)
++	{
++	  if _GLIBCXX_CONSTEXPR (!__use_local)
++	    _M_ptr =3D new _CharT[_Nb];
++	}
+=20
+ 	~_Buffer()
+ 	{
+-	  if _GLIBCXX_CONSTEXPR (!_S_use_alloca())
++	  if _GLIBCXX_CONSTEXPR (!__use_local)
+ 	    delete[] _M_ptr;
+ 	}
+-
+-	_CharT* const _M_ptr;
+-      };
+-      _CharT* __ptr;
+-      if _GLIBCXX_CONSTEXPR (_Buffer::_S_use_alloca())
+-	__ptr =3D (_CharT*)__builtin_alloca(_Nb);
+-      else
+-	__ptr =3D new _CharT[_Nb];
+-      const _Buffer __buf(__ptr);
+ #pragma GCC diagnostic pop
+=20
++	_CharT* _M_ptr;
++	_CharT _M_local[__use_local && _Nb !=3D 0 ? _Nb : 1];
++      } __buf;
++
++      _CharT* __ptr =3D __buf._M_ptr;
++
+       // _GLIBCXX_RESOLVE_LIB_DEFECTS
+       // 303. Bitset input operator underspecified
+       const char_type __zero =3D __is.widen('0');
+diff --git a/libstdc++-v3/testsuite/20_util/bitset/io/input.cc b/libstdc=
++-v3/testsuite/20_util/bitset/io/input.cc
+index b0e301a42b1..a01e48cf284 100644
+--- a/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
++++ b/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
+@@ -42,6 +42,8 @@ void test01()
+   VERIFY( ss.rdstate() =3D=3D ios_base::goodbit ); // LWG 3199
+ }
+=20
++#pragma GCC diagnostic ignored "-Wc++14-extensions" // 0b literals
++
+ void
+ test02()
+ {
+diff --git a/libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc b/libst=
dc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+new file mode 100644
+index 00000000000..6c7c496daa1
+--- /dev/null
++++ b/libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+@@ -0,0 +1,39 @@
++// { dg-do run }
++
++// C++98 23.3.5.3 bitset operators
++
++#include <bitset>
++#include <sstream>
++#include <testsuite_hooks.h>
++
++#pragma GCC diagnostic ignored "-Wc++14-extensions" // 0b literals
++
++// Bug 124370 - Out-of-bounds write for wistream >> bitset
++void
++test_pr124370()
++{
++  std::wistringstream input(L"10011011001101");
++  std::bitset<10> b;
++  input >> b;
++  VERIFY( b =3D=3D std::bitset<10>(0b1001101100) );
++}
++
++// Round-trip through a wide stream.
++template<int N>
++void
++test_round_trip()
++{
++  std::bitset<N> a(0b100110110011010101101010), b;
++  std::wstringstream ss;
++  ss << a;
++  ss >> b;
++  VERIFY( b =3D=3D a );
++}
++
++int main()
++{
++  test_pr124370();
++  test_round_trip<0>();
++  test_round_trip<24>();
++  test_round_trip<1024>();
++}
+--=20
+2.49.0
+
--=20
2.55.0

