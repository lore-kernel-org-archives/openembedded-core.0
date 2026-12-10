Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24260.1796918685406174224
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 08:04:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=KIke1TDo;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6804d1e31b=sunilkumar.dora@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6upND3551776
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=8AF4JuSHoPZwyMB1S7KI1rVYIFLENqp0VY6Nb8NlhDM=; b=
	KIke1TDok1rl+wMlH2lA+beWC0e2oEIp7lA7itz1sBuphfCAP4BvkKKZq3h+i7+d
	7QSh1c4s4pL/redf2Nig/1ycXqgN3xVzMSojTwmvEoAIpQjts1DD0AJRNDTU+pUm
	qLT1ieaFsnCWqo+jG+UgW6TR/A2xNMT4/gP5d1FDUCSRE+PQauk8FfKK++HX6JPQ
	xIxuNzuTv0MAoBUTSlWTrOESCxDssnEZAaBIIkD3Km7JqFiamG9lYFWnTOxeZBEa
	WFGfmJTU3dwVAV/s2bA5WeNs3sj/QcrahO4vaTf5IkgsJRavGUKty1I8WjJUWjcK
	BTW4M297yNOAcOhylYFfoA==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023132.outbound.protection.outlook.com [40.93.196.132])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jces59fxa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mGr+Ac9vCHGqMZarBft3EV3a46y+Ry53ehcycPrbLxiZ9RVLV7opENhQ5W4frtTv4G30FHiuT+c/ItHlC+c2sP2/I3wNsj0b0DVYA9wxG3Cr4Ib1MCTpE4X/Mx5t6HLg1PaZ8umHjmctQ59AIglumuk5uz3s/GxU8SELmRUEKjFFqDM3MigEk1jakBFoRmIAY6zk8iK1BNVGl+/wvgpXCuxi/kJCwOMu2MzWOsemr6TDdcdVEO6e5BnxBUKXLsGiXPAkZWhmIDz4IZ+1V9Il7Mh9G/JUr73jPfl6nDQs+czkaVs7n/Pf8AIdpwW1ylarNiK9c25gTVXZSilCqS9Wug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8AF4JuSHoPZwyMB1S7KI1rVYIFLENqp0VY6Nb8NlhDM=;
 b=K84l5P141t2KqdyiNQUzhXSnqowcTfdW/T4igwGCSdTzTz7ZoivQTK6GPFZq78fVg5ofUcIQ4zUWyJqoligcuKE7tw39+w+hx7T7UBawszKyyH/UgCSbn758MJ9+uSUgLf8zZshmJAfXYAjqhkAL32SojnIm5K0HplKaKXrzwXY9lteEV3XKdSaZLABtO6TB875b1Htr5FWokVsAm5nCRCWIbqQ1s+G5b1qUwifTSKZJiEYPa+Lqnp5Gog85ruU/Fv/daO2M6eL2H+TefQKDxOHa/nNkBjAwsJJdDPIzrVc4sGtxGDaTiWkDpdguSkbUGfODqLshmbeJbNOcQMNUHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA0PR11MB7910.namprd11.prod.outlook.com (2603:10b6:208:40d::6)
 by IA3PR11MB9253.namprd11.prod.outlook.com (2603:10b6:208:571::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 16:04:39 +0000
Received: from IA0PR11MB7910.namprd11.prod.outlook.com
 ([fe80::b63b:e9f8:611f:ea53]) by IA0PR11MB7910.namprd11.prod.outlook.com
 ([fe80::b63b:e9f8:611f:ea53%3]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:04:38 +0000
From: sunilkumar.dora@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: randy.macleod@windriver.com, sundeep.kokkonda@windriver.com
Subject: [PATCH v2 2/3] rust: keep host-kind dependency metadata out of target -C metadata
Date: Thu, 10 Dec 2026 08:04:19 -0800
Message-ID: <20261210160420.2815602-3-sunilkumar.dora@windriver.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210160420.2815602-1-sunilkumar.dora@windriver.com>
References: <20261210160420.2815602-1-sunilkumar.dora@windriver.com>
Content-Type: text/plain; charset=UTF-8
X-ClientProxiedBy: BY3PR04CA0029.namprd04.prod.outlook.com
 (2603:10b6:a03:217::34) To IA0PR11MB7910.namprd11.prod.outlook.com
 (2603:10b6:208:40d::6)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7910:EE_|IA3PR11MB9253:EE_
X-MS-Office365-Filtering-Correlation-Id: 23ed51d5-3d50-44fc-0b08-08df56d74b10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|52116014|22082099003|18002099003|38350700014|260925021311599003|260925021911599003|10067099003|260925022911599003|56012099006|261026121527099003|261021123027099003|261102123227099003|261022075727099003|261021121427099003|261009223027099003|29003799003|12006099003|5023799004|11063799006|6133799003|13003099007|25016099003;
X-Microsoft-Antispam-Message-Info: ri9Nmbt+z5zmzwkGoMHE6oI+hszD9JFAvsbkdSpq2mt0mIyLi9SLMgNfVCr3alNPtsmuDe0IC5BKiwofvhw+SRA7Zo55eVzZKCrzlMEwjvDntUGsuI43zIK/MkyVnQpmBQHbMwUQ4TyDheshtlONiIqOa9nLPQW6IwHl4v2QV86JwgHTh5XBTjlSX+f8wdqK1XeccNQVM0cxE8W0d/k/dcV4wIJ1LDCatXv4UScPmLEN2hTSAkiu5ylf2hXtmrbCbT795E2D69B4Ui5pHoC9UEGeyLaL5Z7zGE5qD57wWz+hi59P40dOZnOp8FUNeTzXLm+r4ojRe6jiXB1w1asAi10Wxf2g0zEg1CpNnhv7OIifvDnwPgh47D/xJibvPwoGa88cdWj9OJShI1s9UJ1CpxsngZanPBAg+EW+osOa0+lSoYf1fYHC8wbF1BH4afx3itXgQJwBm+++b1+3m625z+OAVRNg+xTFDOu3yCD7FPn8DygsRtBwR1fLwb5W/re3wDIHBMnUV09A+njpeRxqutgcBGpYuJ7DeiiQf3hQRUa6O9G10vrsNuJQRb1hh52qudlvdPKToMNge90ZyBC7teloJThZPkyFhMvj9rQWFJt97lf1EDijQW2JkVidprb2vBdO+usN0wZOOGoLMeq/q/5si99VXHhH1JleTb98DfQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB7910.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(52116014)(22082099003)(18002099003)(38350700014)(260925021311599003)(260925021911599003)(10067099003)(260925022911599003)(56012099006)(261026121527099003)(261021123027099003)(261102123227099003)(261022075727099003)(261021121427099003)(261009223027099003)(29003799003)(12006099003)(5023799004)(11063799006)(6133799003)(13003099007)(25016099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aGRwVUtYRmtNb3BJVGtFc29DOFVoZjl4SFFyeU96ZDdyNzR4b2RRckVRYVJK?=
 =?utf-8?B?b1dXTU9lam9zNXNMSzc5azhTcXdEMlR2cS9HUnRDWFlzVjkvN1d0UGtlalZq?=
 =?utf-8?B?cEFkUWJURDJVYmF5aFM5c0NCNTNZMy9PM2JVaEV6SVh4Y2x5NVB1N2pKT1ZM?=
 =?utf-8?B?VFZ3Z0ViNklvQytVRzlQMEkrNnp0S2xleG5RekRKN1pLWC9XVkp5bGVOU3RL?=
 =?utf-8?B?TTlOdjl0RlorNGE4RGJlcU1NakU4ckJqYTltci9BWjhqbDNIT1JJVnBTMFhI?=
 =?utf-8?B?Z0NFRVNNd0h5TXF0R2VvVUtTNk1tUHU2Z1VMZ2FmK2xxdHZwbnN6dDBOdHU2?=
 =?utf-8?B?ZHlScmFOTkI1Z21uRW9Tb1l2Z05aSFZTWHBia1ZpZTFTWFl6eW9rT1YydXpV?=
 =?utf-8?B?RWxaTkwrak5sZFo2YU5XbDVZWU11cTl3MCt3cTlVSmZ4TDVoMC9LdVh3d3RO?=
 =?utf-8?B?S3BFd3RsSXV0VlhuanlKYnkxSWgwM3Y3M2M5UEQyRzFBYzROL2g3S0JiOXZk?=
 =?utf-8?B?VnJWQWZTWlpnb3F4bG1OVCtmKzMrbTh4cEJnaFVUM3JsWXR2LzVjUm84akxm?=
 =?utf-8?B?ZGx4a21FcUNYZXpRdXlDU3MxaHl1cmZNZDRCRFlQTDVkZE02NXIyam5MeXVF?=
 =?utf-8?B?ekpjT0ViRk5zZWRjRWFTSFFiRFZ5cXFQN0xlK0c3dlA0VkFoRlgvL0NBSDlr?=
 =?utf-8?B?VkNEVTRJUURrR2FXdTVzZkdlTkVCWndGakRMYUZEaENJdEpZM0tFOGUvQjFG?=
 =?utf-8?B?dXllZkNaenJtZEk0VFNjRE5wREFjZ0tlbmFmNDZPZ3JIczQxNWlIZkhHVVRZ?=
 =?utf-8?B?TnRSUmU1c2ZVdDIrS3I5VjNldGwzWVN5TmU1NUhvZG1VT3RPT25zeTk1Q2h3?=
 =?utf-8?B?dVRuQ3VFNlBUYVMvN1FIcWVYQ002ZUZzUFhqa0lXejdjZlEraE02VmRGYnN3?=
 =?utf-8?B?N2QrVFdKeldDRFRBWVp3QlFiSUJrdE0wNElXeDVwbUdlWjJsNi9UT3BzVXla?=
 =?utf-8?B?bWNYZEhqSUVycmE3VmRiRDRzOVF2R3BKNEVCa3VGUmFHNExGZlhkbFJoL3ZW?=
 =?utf-8?B?Q3hMOFhnaG0zR0dBMWdDbFM3YlBucC9DWllBNUNkSzVaY25lY3Y1QU5jbE82?=
 =?utf-8?B?UjFqZzhkcG4xUHdWazRLYktvbVBZSkE2S3ludXg0UkQ2Zm9pSWdZU29TNUc0?=
 =?utf-8?B?SXZhLzNoRTVDZWNBMk1ZTjdMU0FlZkV5RWg1bWdRQjBUcFcvQmFlejdXRUMw?=
 =?utf-8?B?elFnSXF6Tmt0c0JjR1IweU53ZGVDSzQ5VzhuVk5wVjB4bDRXcDBZTEVTdys2?=
 =?utf-8?B?UHhJbGhnQ2JLQnlyd0hSd2dpVVZoa2ZlUkkwdmRFVmdqL2djc0pKeDQ0cVFJ?=
 =?utf-8?B?cnRNdUdPaG9ua3MxM0liOXRDV3krODExTHVESkVScjgveUgwVWRJc3dwdTNr?=
 =?utf-8?B?cndUbEF0eG90Q1hsblYxRnB5NVhxeEVsK3M2VnljM0NNY1ROM3k0VlZCeHdN?=
 =?utf-8?B?Q0srWEcvcEpoMnhsd1VTTElOajZsK2NoWHJoYTZJQkVNRHFVZEsyckFLbFI5?=
 =?utf-8?B?SXJ2NUIwMlhzQlIvdE1UTDNoRUptNHdLTkR5M0Z5dEc1YVBReVh6TmtFK2Ey?=
 =?utf-8?B?bm5NKzlUVDZNbnhEMkl1R0RQRDh2SExNU0hlQjVGMEZhUlYyWXVmb1UvV1gx?=
 =?utf-8?B?YjVJalBNdVF3bmkvVzhFNHhVazVraUk4QkEySSs0b09Lc1RkSXdFYTFVYUhG?=
 =?utf-8?B?c2tleUMxTVhWQ2pvVHJJQVV5b21EVUtGWXVCb2w4TEtvMlE0S0UweEtUbXhW?=
 =?utf-8?B?dXR2aVZpOXl2OTJxcXlnWjNzSmIydUJnaTFaaUFpajM2OHVWYWdIdXpKdktF?=
 =?utf-8?B?UTRLbXM0TnBEdjN2R05nUkNEbXZnT0ticXF3RHI1cElVMjlLeHNLa0FzdGc3?=
 =?utf-8?B?QjJmY2dsUDlCZVBVNmNBQ1JoWFZMVjh1QlBEanpzZlhUNmRjQlRUcXh6ZVJO?=
 =?utf-8?B?ZlFmSG1TVlllOGpFbmJaSnU0Q2d6UHZHdjl4YlplMjM0cDB4aWtob0FNSmtW?=
 =?utf-8?B?c3ZxS0srelJCSmhENEI0OGhSdXpoR3dYVlBMNlFjbnF1MXRHM1NWZTB3a3po?=
 =?utf-8?B?RklUQkhzcGtpZjdINjRQOWE0ekZYZ2tqOEp6eDJWOThpb0o4ektDc1d1L1Ay?=
 =?utf-8?B?eUpidWxwNm5uaDRIczB3R0xuV1hKejBUVngxOEtSRGcrQVFyeXZWNHUxUUhC?=
 =?utf-8?B?WlJLUHpFTStySDlCR0crM21UcEY1WE1EaFJCaDgxTUpEMVZSenByVkU1dGZP?=
 =?utf-8?B?K09FZ1JuQjU3UmlvcDRwUEIxd3RVenhwUTZoMlRHZWZKTWRML3NLR2hpS3Er?=
 =?utf-8?Q?khDKCSISDqFfXRe8=3D?=
X-Exchange-RoutingPolicyChecked: b2UUaiKe5dT95rfJaGXrCxre8zQW4aZOtVOB0CGu+6msmtEl2+s1Nnfr5wqMylAPWWe067CuI3P7YsWKTY3ozuS7dpyZIBNRJifu5Mbeurg8FmfYLP5ft0kwSdjQ2VFyosIyXXLNIbvOhPd5vg5rqYOSLF2ZQZAr8cQUea9hGWpjbqAKz0gDNx702M4+UeYCzG1X5TAZ41U+UfR84nzgFm9Pj9R9tkoUBTWqLmEKTsf/MRy224hjQFUw60TBFwfFnL7dzHPCh/vwCIv8utE73fdkmVq50ZI16THbBAvUjIxsEbSZqInVDwGSyAhZA8UjUJiCwRDzCg+Yds0f/R0gIg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23ed51d5-3d50-44fc-0b08-08df56d74b10
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7910.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:04:38.8407
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RzucQt5jJSy8JoJRLOgggza9WGV/1FHfypQ9mgcqK5/Gy4ogbxWXjEBSUeSeW1J2aW5rSVREgOWzH3GaXukhQ7Sgpm/CL8OLwhuJllxFcbU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9253
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX/5cBmG2PZ0Xf
 ZasLP97+AL0c2A/QO+W1YxySF/T+HcysDlpSU1PzDvqUEyO2wJtzeOXiHUwbDO40QaogQHjK5hG
 bBo2hZMsv/zz5N7py69bHNq2dUc8c4pe/oIaBR9gYzmtHD0x2H0k
X-Proofpoint-ORIG-GUID: 64-92ahtNgIG3hVAGGWy1GOQxtv8mpJY
X-Authority-Analysis: v=2.4 cv=HJFWhYtv c=1 sm=1 tr=0 ts=6b1acd9c cx=c_pps
 a=LH/tFbq2k+kQ3xVriB62Mw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22
 a=NEAV23lmAAAA:8 a=ei4SEBeUAAAA:8 a=t7CeM3EgAAAA:8 a=psDUkV7eLCA45ejDN5cA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=8zIOOLb7Ym0NljyPXbuS:22
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: 64-92ahtNgIG3hVAGGWy1GOQxtv8mpJY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX/32prPTl662S
 dy10vIcblslmuSM4rpSkq3FjkEBqsz1988+HK0PQt+XbZCqZoJeaaFoatON8lQv+9E/x4oLomHV
 kXCf5Y5nncRTFVowT2Ll2s9wMVMKwEcllqPO4HquhCLNYNu8uJA8I3e1nCb+1ELRdlBDafz1PWB
 SK5R2cGEaGPb2AFNwIZJJpPK/Gj00fXfv9xUEjrWvpzgm+WVK1q8fbQBbIp6VDK3SKTL9Up+DcW
 M8lURDh5X6CP9l1shleJA+pkzNQZEl+fxoWmMem/CBj1yeCwaiR4bc2GFDGCn5YTeTFyLhwRWNz
 HE16hc053T+cjigrnVlPJpNaWYRCIASLHST2ZQZTLd4NoWcd28Ygrtq259RYNbVBrjdmdeifDVb
 VoUX9wJEXi6eOk7WsfXG9Y67rYKbhD4d5WoeuUiIqCUd4xBQ42BBoXipCxmHejDVtbq48t3Xbai
 sv1eCL50/EEBmnWqtTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100063
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6BA6upND3551776
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 16:04:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252549

From: Sunil Dora <sunilkumar.dora@windriver.com>

On the autobuilder the rust-rustdoc and librust-lib-example packages
were not reproducible between the x86_64 and the aarch64 workers.
Every symbol of librustdoc had a different hash on the aarch64 host,
nothing else in the package was different.

The reason is in how cargo computes -C metadata for a crate. It mixes
in the -C metadata of all the dependencies of the crate, including the
build script and the proc-macros. Those are built for the build host,
so their dependency tree can differ from one host to another.

For rustdoc the build script depends on sha2 -> cpufeatures, and
cpufeatures pulls in libc only on aarch64-linux. That one extra crate
changes the hash of the build script, from there the hash of librustdoc
itself, and with it every symbol in it.

Carry the fix sent upstream (rust-lang/cargo#17522)[1]: for a target unit=
,
host-kind dependencies contribute only their package id to -C metadata
instead of their full hash. They are not linked into the target
artifact anyway, so nothing is lost. unit_id, -C extra-filename and
fingerprints are not touched, so file names and rebuild decisions stay
as they are. Host units and builds without --target are not affected.

The upstream discussion is in rust-lang/cargo#8140[2]. The PR is still a
draft, the cargo team would rather solve this as part of a bigger
rework of fingerprinting (rust-lang/cargo#17439)[3], so we may have to
carry this for some time. Drop it on the rust upgrade that has the fix.

[YOCTO #16376]

[1] https://github.com/rust-lang/cargo/pull/17522/
[2] https://github.com/rust-lang/cargo/issues/8140
[3] https://github.com/rust-lang/cargo/issues/17439

Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
---
 ...ps-out-of-the-target-C-metadata-hash.patch | 128 ++++++++++++++++++
 meta/recipes-devtools/rust/rust-source.inc    |   1 +
 2 files changed, 129 insertions(+)
 create mode 100644 meta/recipes-devtools/rust/files/0007-cargo-keep-host=
-deps-out-of-the-target-C-metadata-hash.patch

diff --git a/meta/recipes-devtools/rust/files/0007-cargo-keep-host-deps-o=
ut-of-the-target-C-metadata-hash.patch b/meta/recipes-devtools/rust/files=
/0007-cargo-keep-host-deps-out-of-the-target-C-metadata-hash.patch
new file mode 100644
index 0000000000..f167874b02
--- /dev/null
+++ b/meta/recipes-devtools/rust/files/0007-cargo-keep-host-deps-out-of-t=
he-target-C-metadata-hash.patch
@@ -0,0 +1,128 @@
+From f936d6a954455eff3a60968d155852f9de730228 Mon Sep 17 00:00:00 2001
+From: Sunil Dora <sunilkumar.dora@windriver.com>
+Date: Sun, 27 Sep 2026 08:47:23 +0530
+Subject: [PATCH] fix(compile): Keep host deps out of the target `-C meta=
data`
+ hash
+
+A target unit's `-C metadata` mixed in the `c_metadata` of its
+host-kind dependencies (build scripts, proc-macros). Their dependency
+graph depends on the host `cfg`, e.g. `cpufeatures` pulls in `libc`
+only on aarch64-linux, so the build host leaked into the symbols of
+cross-compiled crates such as rustdoc.
+
+Host-kind dependencies are not linked into the target artifact, so use
+their package id instead. `unit_id`, `-C extra-filename` and
+fingerprints are unchanged, as are host units and builds without
+`--target`. The upstream PR also adds a testsuite test that fakes the
+reported host; it is not carried here.
+
+Upstream-Status: Submitted [https://github.com/rust-lang/cargo/pull/1752=
2]
+Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
+---
+ .../build_runner/compilation_files.rs         | 29 +++++++++++++++++--
+ .../cargo/src/compiler/fingerprint/mod.rs     |  7 +++--
+ 2 files changed, 31 insertions(+), 5 deletions(-)
+
+diff --git a/src/tools/cargo/src/compiler/build_runner/compilation_files=
.rs b/src/tools/cargo/src/compiler/build_runner/compilation_files.rs
+index 23d980f..35527d3 100644
+--- a/src/tools/cargo/src/compiler/build_runner/compilation_files.rs
++++ b/src/tools/cargo/src/compiler/build_runner/compilation_files.rs
+@@ -89,6 +89,8 @@ impl fmt::Debug for UnitHash {
+ /// mangled symbols need to be stable between different builds with dif=
ferent
+ /// settings. For example, profile-guided optimizations need to swap
+ /// `RUSTFLAGS` between runs, but needs to keep the same symbol names.
++/// Likewise a target unit only mixes the package id of its host-kind
++/// dependencies into `c_metadata`, see `compute_metadata`.
+ #[derive(Copy, Clone, Debug)]
+ pub struct Metadata {
+     unit_id: UnitHash,
+@@ -749,7 +751,7 @@ fn compute_metadata(
+     let deps_metadata =3D build_runner
+         .unit_deps(unit)
+         .iter()
+-        .map(|dep| *metadata_of(&dep.unit, build_runner, metas))
++        .map(|dep| (&dep.unit, *metadata_of(&dep.unit, build_runner, me=
tas)))
+         .collect::<Vec<_>>();
+     let c_extra_filename =3D use_extra_filename(bcx, unit);
+     let pkg_dir =3D use_pkg_dir(bcx, unit);
+@@ -848,16 +850,28 @@ fn compute_metadata(
+=20
+     let mut c_metadata_hasher =3D shared_hasher.clone();
+     // Mix in the target-metadata of all the dependencies of this targe=
t.
++    // Host-kind deps of a target unit (build scripts, proc-macros) are=
 not
++    // linked into it, and their metadata depends on the build host, so=
 use
++    // a host independent stand-in for them (rust-lang/cargo#8140).
+     let mut dep_c_metadata_hashes =3D deps_metadata
+         .iter()
+-        .map(|m| m.c_metadata)
++        .map(|(dep, m)| {
++            if !unit.kind.is_host() && dep.kind.is_host() {
++                host_independent_c_metadata(dep, ws_root)
++            } else {
++                m.c_metadata
++            }
++        })
+         .collect::<Vec<_>>();
+     dep_c_metadata_hashes.sort();
+     dep_c_metadata_hashes.hash(&mut c_metadata_hasher);
+=20
+     let mut unit_id_hasher =3D shared_hasher.clone();
+     // Mix in the target-metadata of all the dependencies of this targe=
t.
+-    let mut dep_unit_id_hashes =3D deps_metadata.iter().map(|m| m.unit_=
id).collect::<Vec<_>>();
++    let mut dep_unit_id_hashes =3D deps_metadata
++        .iter()
++        .map(|(_, m)| m.unit_id)
++        .collect::<Vec<_>>();
+     dep_unit_id_hashes.sort();
+     dep_unit_id_hashes.hash(&mut unit_id_hasher);
+     // Avoid trashing the caches on RUSTFLAGS changing via `unit_id`
+@@ -889,6 +903,15 @@ fn compute_metadata(
+     }
+ }
+=20
++/// Stand-in `c_metadata` for a host-kind dependency of a target unit:
++/// only the dependency's package id, see `compute_metadata`.
++fn host_independent_c_metadata(dep: &Unit, ws_root: &Path) -> UnitHash =
{
++    let mut hasher =3D StableHasher::new();
++    METADATA_VERSION.hash(&mut hasher);
++    dep.pkg.package_id().stable_hash(ws_root).hash(&mut hasher);
++    UnitHash(Hasher::finish(&hasher))
++}
++
+ /// HACK: Detect the *potential* presence of `--remap-path-prefix`
+ ///
+ /// As CLI parsing is contextual and dependent on the CLI definition to=
 understand the context, we
+diff --git a/src/tools/cargo/src/compiler/fingerprint/mod.rs b/src/tools=
/cargo/src/compiler/fingerprint/mod.rs
+index ebaa5c3..b8477c7 100644
+--- a/src/tools/cargo/src/compiler/fingerprint/mod.rs
++++ b/src/tools/cargo/src/compiler/fingerprint/mod.rs
+@@ -74,7 +74,7 @@
+ //! `TargetKind` (bin/lib/etc.)                | =E2=9C=93           | =
=E2=9C=93                        | =E2=9C=93
+ //! Enabled Features                           | =E2=9C=93           | =
=E2=9C=93                        | =E2=9C=93
+ //! Declared Features                          | =E2=9C=93           | =
                         |
+-//! Immediate dependency=E2=80=99s hashes              | =E2=9C=93[^1] =
      | =E2=9C=93                        | =E2=9C=93
++//! Immediate dependency=E2=80=99s hashes              | =E2=9C=93[^1] =
      | =E2=9C=93                        | =E2=9C=93[^9]
+ //! [`CompileKind`] (host/target)              | =E2=9C=93           | =
=E2=9C=93                        | =E2=9C=93
+ //! `__CARGO_DEFAULT_LIB_METADATA`[^4]         |             | =E2=9C=93=
                        | =E2=9C=93
+ //! `__CARGO_RUSTC_BOOTSTRAP_WS_REMAP`[^2]     | =E2=9C=93           | =
                         |
+@@ -91,7 +91,7 @@
+ //! `[lints.rust.unexpected_cfgs.check-cfg]`   | =E2=9C=93           | =
                         |
+ //! `--extern priv:`                           | =E2=9C=93           | =
                         |
+ //!
+-//! [^1]: Bin dependencies are not included.
++//! [^1]: Bin dependencies other than artifact dependencies are not inc=
luded.
+ //!
+ //! [^2]: `__CARGO_RUSTC_BOOTSTRAP_WS_REMAP` is set by rustc bootstrap
+ //!       to customize remap-path-prefix
+@@ -111,6 +111,9 @@
+ //!
+ //! [^8]: including `-Cextra-filename`
+ //!
++//! [^9]: For a target-kind unit, host-kind dependencies (build scripts=
,
++//!       proc-macros) contribute only their `package_id`.
++//!
+ //! When deciding what should go in the Metadata vs the Fingerprint, co=
nsider
+ //! that some files (like dylibs) do not have a hash in their filename.=
 Thus,
+ //! if a value changes, only the fingerprint will detect the change (co=
nsider,
+--=20
+2.43.0
diff --git a/meta/recipes-devtools/rust/rust-source.inc b/meta/recipes-de=
vtools/rust/rust-source.inc
index b5b35ce303..c1aa186082 100644
--- a/meta/recipes-devtools/rust/rust-source.inc
+++ b/meta/recipes-devtools/rust/rust-source.inc
@@ -9,6 +9,7 @@ SRC_URI +=3D "https://static.rust-lang.org/dist/rustc-${R=
UST_VERSION}-src.tar.xz;n
             file://0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch;=
patchdir=3D${RUSTSRC} \
             file://0005-rustc_llvm-drop-native-sysroot-L-when-cross-buil=
ding.patch;patchdir=3D${RUSTSRC} \
             file://0006-alloctests-use-thread-local-in-c_str_alloc_error=
.patch;patchdir=3D${RUSTSRC} \
+            file://0007-cargo-keep-host-deps-out-of-the-target-C-metadat=
a-hash.patch;patchdir=3D${RUSTSRC} \
 "
 SRC_URI[rust.sha256sum] =3D "0478d9d8c0e462dfc51bc277c77dab80de8f93d83a3=
9ad8f258bf92e6678a5ad"
=20
--=20
2.49.0

