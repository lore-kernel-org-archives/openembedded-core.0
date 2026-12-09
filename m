Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7626.1796814415757161406
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 03:06:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=HZ5y7o5q;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASeSU1860110
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 03:06:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=IbPEWFwlW
	NJvbUlaOmqXYZP5EUVPZFO7yHiWTDxnmGU=; b=HZ5y7o5q16WVHMfuCCKv8b5Sk
	aCxPAktnzyq7tCZrgyxqaQPPYbziy98ZG64cs6r7VD4dh4Y8Vob3Appg/MidpHsc
	ypBHeoKCS8tC0N2aH3rdP+63Ns+HYGVF4XLUaLAjBiZg53ZHiIDipsDfit1sXJxV
	mwFNuluQCp6lCLGF1WY5op6AcUBTAN3oVejWIHJNBSOspSleA43fcg8/UjTQB184
	Moyh8XU2W0NUnuVPgWfNwTnqXeK6fRruLJ0Rn9iUV4qS+OvZkkjmx+qH6aZPhAfV
	feAfTk/NnCgS2VQ5efmP7DfpzYMZzqF2qSvFqZgYzBzO7RF0lzD62WT7W3NKg==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020121.outbound.protection.outlook.com [52.101.61.121])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j65t5-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 03:06:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZgZ//6wgLhMhIJKq3YygeMhgQW3U+a/mtBHsUUI4Op7CldyyjYnDvGwrkwgCQMBngsLcT7vTipj4kgo1bKgUUYXYyLkdm8+oQPWa5+8/jVHeNN8ELSH64WbwsoDz5D+yBzW6kYvjgywlzkfJ6wYUzK+oS2CtHlzgPcWLgy1z0mPS/hXr955UuT8TdI87HyRxs/kQvxiQCuNea5DGNsnIXBTEIO1zzl4TNOh24ZpYPu9P/WSAcpenpOQLoueHzoNwafzQnnTG6Mm7HgPgtnsJifchZ7qBoILLxuEpkfNFVfdh4iMGczO6hsK8HjR3ppBDIJYGQskvLnf9kuVUikl2Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IbPEWFwlWNJvbUlaOmqXYZP5EUVPZFO7yHiWTDxnmGU=;
 b=PohAtV1XOl+TYNNvZjNbhdD0GwRoCboZrFN2TN94k68LtX8nJwpICqGUAUdRHO3TNXOCykINO+PyouVa1+KXbCcsbfL1YabZsBr/XGHv8z98bJPhEbDbEyUR/SNpTOI/kY9zlf7CcKXesWpf5mxe09hZ/4sqDAZEFINniBJ4cF8ua2BXH+/r7EIpScSZ8JTDOPlvzZXIPyp6Q7q7KLcaUaRlquQ+56e6x4Ybdpx1CiDvkNQd/ObaHP+5BD6xEMKKb7raIX6TSNFhTALk5/fRlcCwCwcBd0Epyc3GwUl6RxlPZBwNwuXlaR65lWlXZQuVVoNK8GQhjZ6hpmc3qObdDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by DS0PR11MB8083.namprd11.prod.outlook.com
 (2603:10b6:8:15e::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 9 Dec
 2026 11:06:50 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:06:50 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [wrynose][PATCH v2 1/3] gcc: Fix for CVE-2026-115456
Date: Wed,  9 Dec 2026 03:06:27 -0800
Message-ID: <20261209110634.1403047-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.55.0
Content-Type: text/plain; charset=utf-8
X-ClientProxiedBy: SJ0PR05CA0058.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::33) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|DS0PR11MB8083:EE_
X-MS-Office365-Filtering-Correlation-Id: 380b0926-dda9-46e1-ddae-08df55e4864b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|52116014|366016|261009221727099003|18002099003|38350700014|261021133027099003|261026121527099003|56012099006|260925021911599003|10067099003|260925021311599003|260925022911599003|261026135527099003|261026140227099003|261026130827099003|261022113327099003|261021121427099003|261021130227099003|261102123227099003|261021123027099003|261022105027099003|261021135927099003|261022115727099003|261022075727099003|261028144727099003|261009223327099003|261009221227099003|11063799006|6133799003|261009223027099003|261009220027099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: jzHhF9MUJSDTfKES/wQYGeCGBZPVSP3nUImfyF+JYOueLizwnVtv1VEVbXYAx93anWBf/HztWBZZHeof+LRaXpsnHHTq9SUHAxWwa28oNZUrCPSqXMogbTlGxMySk5RZJZphrveI39jstxYjwch6X+Rdlgj6urDzLGFf+JvPYoFDzNFPdjGG56rGBVtbJ+cSNMZ7SBR37nnA9QeuSUWKHAChOuJPpb8jQFgw4XojpqVY4WNeZP89O+0Sm6+m4pJKPIc6mySUt2gqKhSUO4XNhz+9HPQj+e5CtQ9Gwtn1vmq7rJG/PAM66LAz8ZtrZkT1iI9Mu4VF+biCr4ScPv/k4AahPh5dMnFmdTYiTb1/T5r3FFc/iQrlg8NrhFddT0tpxmfqXIzHNvOYb/dOwIyylAV/VW1O6orR8V4Auqem99vkO2eFWAgtMXixhI5EGByY8/zxGzzxxSVgqibgwo7tks6fhx1p5PYMLPaob4iz2tZF4fQZ3tYx8bCre6PodKwUYJcW+gXhtL3JNez96MxLuoSCk/kitEeqB/TXGLUKuo7TRwby4Risk8mcYFO5QNzrvBX+7Oup9SC6SCwDpkE1IhMhaixaEGUgHqZMsmKJ1p2ygeq2BJUAEBBm9eBRYFyL7+D47ipRebE8jA7cbGDBMCfiYgkHG2F4f5qyMpbsGpjez2aO3pZ8ouXIQUGSWHIv
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(52116014)(366016)(261009221727099003)(18002099003)(38350700014)(261021133027099003)(261026121527099003)(56012099006)(260925021911599003)(10067099003)(260925021311599003)(260925022911599003)(261026135527099003)(261026140227099003)(261026130827099003)(261022113327099003)(261021121427099003)(261021130227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021135927099003)(261022115727099003)(261022075727099003)(261028144727099003)(261009223327099003)(261009221227099003)(11063799006)(6133799003)(261009223027099003)(261009220027099003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZThwYzgwR2pNUEFTUDRTbUoreTJvdU90aDRBeHpCZ0prQWZabUdkYmpuL1Fy?=
 =?utf-8?B?MitjNzJ6TC9Ib0dENklkUnI0RjM4RUc5Y1pta1pZNHNtUjBVZnVOT0hITE9p?=
 =?utf-8?B?cjB1S3k5UndaMms4MUNpVjRHbk5BR1p1Q2U2U0ozOW84cHVhcXlYQXhBV2Q0?=
 =?utf-8?B?dVd5YU81TngrdnNOdGwzWWErVkVER3piZ09LSTdFSUhlQ1hzTU9ESCs5U3VX?=
 =?utf-8?B?RzAvc2cvdzdaMjhqR0ZCcENLaTNIb2hTbWVOaU85OW1QK2RPS2VnVFZmSTlM?=
 =?utf-8?B?dWxlU0FoMHJDdlhvVzRqb25FL2dJeGlLVG1WL3JjQXRLMkpkOCthaFgyNnNN?=
 =?utf-8?B?bFd3R2dWS1pJY2FJMVV4SHJvRTdpcWFxcnM3Zkc3ellsQk8zbXB5LytJQU4r?=
 =?utf-8?B?QVp3cXFWeXRVWDZPOStTZDRvTmlOU3BxSW9tdG1HSUdpZGdrTE5rZWNUVjV3?=
 =?utf-8?B?T1d1N1N1SzlHeFRxWnJnZTdZNEU3bnc0ekE4ZXIvZ3JUKzNrV0JJZlczaGp4?=
 =?utf-8?B?cXhPRkt1SWF6REFmTkFBd2tYVlpjVlZDOThBVDJ1R1FWK2E0VFo4S2drSXo1?=
 =?utf-8?B?dFpWWVFEN2JwMGp4YXRBL2ZSQ1hPU3hITzlxU3Y4QnZTSnp5WUZRZDQySCt3?=
 =?utf-8?B?SjhEM2wwK053eGorVUlMV1ZWSWdaK1I3elVORWcrSlY0NkFjN210aUZMdDFI?=
 =?utf-8?B?Z1VZSkt4WEgwQ0c1TVA4ZUdBVHZMUE1UVE44NkxFSE9FVHREZ0d6Z3lneTZC?=
 =?utf-8?B?K29pYjFRY3ByQlE3NnJCcTZzelZSMjhCMXlGK3czUXh2WW1rN3R1eWUxeUUx?=
 =?utf-8?B?UnJyWENTOFB1ZFJOOXMraXFlZUlPZG5aaGd1WFpFbE90b3Z3TWFMUzM2N0sv?=
 =?utf-8?B?M3N1d25ramJDeU9xbGJ3N0poUmZ5NEZQK1RwcGR6TE1RYkZyQnZPaExFQ3p2?=
 =?utf-8?B?NWRrd1d3TGZVRzhuQUlPTm1qVExmK1dtdUZTT1RaOWJ2cG1TL2J1M3ArMVJG?=
 =?utf-8?B?YUZFY28vM0tNUVBmNFFYaHAxVWhGR1pCWjJPNCtyN3BHS3hYWnVhY0tTcnE1?=
 =?utf-8?B?MHdLdWtkRExQTjJXbzdNeWg2cXdvVUpCNmdLSzhDc3VZUW9vaE5TWXRySmNx?=
 =?utf-8?B?c0U0b3pMbEdZMWJQTU5zWXdkK2JwUVovWDJKdmducXpsdmUrT0wzWkd2SDds?=
 =?utf-8?B?YXRxTFAzM3BkbDdwemxiRFkzTG5aSWkrV0w1T3U0d3pCeHdRbE0yWGFaVWhq?=
 =?utf-8?B?NWdFTGhWZHNQejcxUnZOTnZPRzJORG5FQjJqdTluTElsSWJCZklMMGtJNXlH?=
 =?utf-8?B?UUh2aWZSREMweWFDZGhSQ040akl5V3ZWY2Z2bDJIRmlQNmJPZFBTTHFxb3BJ?=
 =?utf-8?B?aVo4cVNWMUlmNGFvUTZYdDBQQWhKRUtodWNnalF0cHY2NUpEZ0NDNVV1VVNQ?=
 =?utf-8?B?V2s5VW9relp1c1dnRlFXTVBmS2hMTzZJVlpJQkZmZkZzZjVsZStJQytsRE0x?=
 =?utf-8?B?d0d5RlA3K2ZBVllhenJaOUdOa0FzbFZJVkVKNmZJc0xLWXBuNFJoN3dRVXRP?=
 =?utf-8?B?aGprMzFIMnhEbWJxeTNXQ1Y0cGZPUE9TSUpzZUdJT0pqTU5sanUrSUZOVFll?=
 =?utf-8?B?b3JWQkhtaUo0ajR4N1RiZmVIRjZpYXE5a2hUWWVoR1FBd0xyNHIzOTAzdWNs?=
 =?utf-8?B?bTR0MkpuMEhxYm12QTFuSXMxdzlWejV6c1RvVHQ2dTVSNU1QWE5rV3NCc0RN?=
 =?utf-8?B?U0lUYnlFS3JNcW9MN3RqaXorZDIyakdQNU9UT1Q1dHRSR0JPaTVjVEdTUU9M?=
 =?utf-8?B?YWRWVFAwUE5yaldEVHN2MitJRWY5WWZyd3BYejl3U1BUc2pmUGxaeDZhSi96?=
 =?utf-8?B?N1pHYWdBSCtNQ1Q3TmxOeWlOZ2xEbEMzWmJxZXFVMFFpVUlHK1g1c0dkMzdz?=
 =?utf-8?B?WGkvNWU4V1AxK1NubkJack1kcGFrK05XQ0pSZktjbzJOZ2lFelhVV0QrMzVx?=
 =?utf-8?B?aDJicExrVTNHbnlySG9qTTRtcjNxWmR0OW5jVHhlYlNjZEplU2oyblRTTTBq?=
 =?utf-8?B?TTFDZHJKYlhHei9ZWXRJclJ1RU1yVGIwdGFMckFIUmxjd0dPekN0TEZWN0xL?=
 =?utf-8?B?cHB4Yk91aEpPTk14UzlQWUxyajJSSmZJd3ZheGhuOGo2Q0N2d1daWExzRm1O?=
 =?utf-8?B?Zmp2c1JoV1hpOElnTlJFK2ROckZPbFdHNWx0bUpvYWhidjg2MU4yR243aGtp?=
 =?utf-8?B?aUp6QkxCUmhpMjhTcTRFaklXUStWeUVmOWIxYVdHVk1wR0hvajBSbXFOaUFH?=
 =?utf-8?B?SEkwRmFPZVRQUlZ6NXZWL3ZlSWdsZTJ2d0VCa1FRcHZtSVFoYkNlRHFjNU9o?=
 =?utf-8?Q?mKtTDZ47QKA9qEkA=3D?=
X-Exchange-RoutingPolicyChecked: OnHa2u22RH+mUPALI2uU3ah+rhm0DTZhpbKS78i1+F40b5uz7zjhrChaDrMK0KLyOzLAQSxCH1dTD4eeoVR283ahoBhKT5CNU3LRkGhjX/dqkBxdCyKYztXlzNpBOszCfdH5XUISaQj4HePlEz6bXs06SruCw7tBI0F8g/X9tcqeu07BFdz/DeAue/ERoHNXsXStFl338fvXmm/N/OrDPDecogjQmP1pAiO8wcVuyGjI+Blh5X5OQNH0shTcFf2ZU2rjxQAir/2lnU7TB+dNfZWt3tHMc3nzze1kY08rQtMuuzDSamQK8qtd667/HopFn26esBGE7m+CxF9Z43zysw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 380b0926-dda9-46e1-ddae-08df55e4864b
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:06:50.4581
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +Ob3vucG13u26kyXjeCDfIFoufLNMcfVzxWZ0SydE5jXn6h3cPtA3bASFgR2JXPcXNEwlhqvGlHuO4mKg/3r33qmYTcCQOqoqf94nQGU5Hc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8083
X-Proofpoint-ORIG-GUID: XVJ3Dldpmo_YdvKqlIso4k_7Etx18Z2i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX1JoIKdlDAHHE
 h3GvfI6aUDms7voNgt0F9Fs2gUNyXQNHIOzdpNETrWC53BibBSjqq1TxI9IEwkN111lua/bOG36
 TBxb8kDP8i4HSWfH2B4sH3v1veUIa8YqF3hqk6P3xzKPHNJ+V+MA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfXzkGOBdRyQbNO
 YrgRbwmTCFpsOlZ9yTSHxQLBhUuDgKt+Jz5EXg6QEdPlp7kSO4avBxPI+5rfVVFT0/calWn7HcV
 8DRkVY1aI9dUbpAUkh/OBgNYilMhpOPZywm24V9izVPatRnabsfb1SVI9JMbvuI/7H2HQM1dudK
 35ML5ZJrhDMAMOolXIvfclQDDenSGxJAZSXaEboWE6NYecFpPLZQgVbwdJIqissWpvR2VuDj9BM
 TZXZm0idS0mVd+1eWoFo2OvbygZsuHaDneY9QUKyEkzOEb36aClQu+v0c2z9pYBvRbygCg4Bvdv
 1f/btmD7mExtZ9SlHSSOVh8Qc0vgooIHP97ImGTg+4MQbuY9zARjj2FpiTzPEwISLfOpQvLLYvC
 rp6nVKprBLAj2erRjQIWSU6hTkRdBYxUy2+ETdxPBYJ5PE3zKSq/lyT/byA91EGsMb64FsHeaD9
 tRiHMy9OcXZC0mRWxgA==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b19364f cx=c_pps
 a=gVSWREVB2+MMVoEXIx77hw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22
 a=PYnjg3YJAAAA:8 a=20KFwNOVAAAA:8 a=mDV3o1hIAAAA:8 a=t7CeM3EgAAAA:8
 a=hN6najDUr4UxPvgtyDcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: XVJ3Dldpmo_YdvKqlIso4k_7Etx18Z2i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090041
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B9ASeSU1860110
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 11:07:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252373

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix std::from_chars to not read past end of input [PR127666]

The bug report points out one out-of-bounds read and the second was
found by an LLM. The testcase was generated by an LLM. The code fixes
are artisanal handwritten code.

References:
https://nvd.nist.gov/vuln/detail/cve-2026-115456
https://bugzilla.redhat.com/show_bug.cgi?id=3D2563044
https://gcc.gnu.org/cgit/gcc/commit/?id=3D816c1a39ca9b656ba2d001c7b6fa421=
ebe44b3a0

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/recipes-devtools/gcc/gcc-15.3.inc        |   1 +
 .../gcc/gcc/0030-CVE-2026-115456.patch        | 145 ++++++++++++++++++
 2 files changed, 146 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0030-CVE-2026-115456.pa=
tch

diff --git a/meta/recipes-devtools/gcc/gcc-15.3.inc b/meta/recipes-devtoo=
ls/gcc/gcc-15.3.inc
index ed719197bc..c6695b4a1e 100644
--- a/meta/recipes-devtools/gcc/gcc-15.3.inc
+++ b/meta/recipes-devtools/gcc/gcc-15.3.inc
@@ -76,6 +76,7 @@ SRC_URI =3D "${BASEURI} \
 	    file://0025-gcc-testsuite-tweaks-for-mips-OE.patch \
            file://0001-mapper-localhost-might-not-be-known.patch \
 	   file://0029-CVE-2026-102010.patch \
+	   file://0030-CVE-2026-115456.patch \
 "
=20
 UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0030-CVE-2026-115456.patch b/m=
eta/recipes-devtools/gcc/gcc/0030-CVE-2026-115456.patch
new file mode 100644
index 0000000000..6d63a6fe6e
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0030-CVE-2026-115456.patch
@@ -0,0 +1,145 @@
+From 816c1a39ca9b656ba2d001c7b6fa421ebe44b3a0 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Thu, 1 Oct 2026 17:39:33 +0100
+Subject: [PATCH] libstdc++: Fix std::from_chars to not read past end of =
input
+ [PR127666]
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+The bug report points out one out-of-bounds read and the second was
+found by an LLM. The testcase was generated by an LLM. The code fixes
+are artisanal handwritten code.
+
+Assisted-by: LLM
+
+libstdc++-v3/ChangeLog:
+
+	PR libstdc++/127666
+	* src/c++17/floating_from_chars.cc (pattern): Avoid reading past
+	the end of the input. Remove unused variable.
+	* testsuite/20_util/from_chars/127666.cc: New test.
+
+CVE: CVE-2026-115456
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/commit/?id=3D816=
c1a39ca9b656ba2d001c7b6fa421ebe44b3a0]
+
+Reviewed-by: Tomasz Kami=C5=84ski <tkaminsk@redhat.com>
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+(cherry picked from commit 524847fec983eaedca147840ce46fcbb0cd38952)
+---
+ libstdc++-v3/src/c++17/floating_from_chars.cc |  9 ++-
+ .../testsuite/20_util/from_chars/127666.cc    | 70 +++++++++++++++++++
+ 2 files changed, 76 insertions(+), 3 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/20_util/from_chars/127666.cc
+
+diff --git a/libstdc++-v3/src/c++17/floating_from_chars.cc b/libstdc++-v=
3/src/c++17/floating_from_chars.cc
+index 9bad12c7f69..9846784c57f 100644
+--- a/libstdc++-v3/src/c++17/floating_from_chars.cc
++++ b/libstdc++-v3/src/c++17/floating_from_chars.cc
+@@ -452,13 +452,16 @@ namespace
+     // fmt has the value of one of the enumerators of chars_format.
+     __glibcxx_assert(valid_fmt(fmt));
+=20
+-    string_view res;
+-
++    // Fail if the input is empty or starts with '+'
+     if (first =3D=3D last || *first =3D=3D '+') [[unlikely]]
+ 	return nullptr;
+=20
+     const int neg =3D (*first =3D=3D '-');
+=20
++    // Fail if the input consists of a lone '-'
++    if (first + neg =3D=3D last)
++      return nullptr;
++
+     if (std::memchr("iInN", (unsigned char)first[neg], 4))
+       {
+ 	ptrdiff_t len =3D last - first;
+@@ -490,7 +493,7 @@ namespace
+ 	else // Only need 4 chars for "-NAN"
+ 	  len =3D neg + 3;
+=20
+-	buf.assign(first, 0, len);
++	buf.assign(first, len);
+ 	// prevent make_result correcting for "0x"
+ 	fmt =3D chars_format::general;
+ 	return buf.c_str();
+diff --git a/libstdc++-v3/testsuite/20_util/from_chars/127666.cc b/libst=
dc++-v3/testsuite/20_util/from_chars/127666.cc
+new file mode 100644
+index 00000000000..25989f2cfee
+--- /dev/null
++++ b/libstdc++-v3/testsuite/20_util/from_chars/127666.cc
+@@ -0,0 +1,70 @@
++// { dg-do run { target c++17 } }
++// { dg-require-effective-target mmap }
++// { dg-require-effective-target sysconf }
++// { dg-add-options ieee }
++// { dg-additional-options "-DSKIP_LONG_DOUBLE" { target aarch64-*-rtem=
s* aarch64-*-vxworks* x86_64-*-vxworks* } }
++
++// Bug 127666
++// std::from_chars(first, last, long double&) reads past 'last' for "in=
f"/"nan"
++
++#include <charconv>
++#include <string_view>
++#include <cstring>
++#include <sys/mman.h>
++#include <unistd.h>
++#include <testsuite_hooks.h>
++
++using namespace std::string_view_literals;
++
++// One past the last writable byte; the guard page starts here, so read=
ing
++// at or beyond this address faults.
++static char* buf_end;
++
++template<typename T>
++void
++check(std::string_view input, std::errc ec, std::size_t len)
++{
++  // Position the input against the guard page so an over-read faults.
++  char* const first =3D buf_end - input.size();
++  std::memcpy(first, input.data(), input.size());
++  T value =3D 1;
++  auto res =3D std::from_chars(first, buf_end, value);
++  VERIFY( res.ec =3D=3D ec );
++  VERIFY( res.ptr =3D=3D first + len );
++}
++
++template<typename T>
++void
++test_type()
++{
++  // The inf/nan forms used to read past the end via strlen.
++  check<T>("inf"sv, std::errc{}, 3);
++  check<T>("infinity"sv, std::errc{}, 8);
++  check<T>("nan"sv, std::errc{}, 3);
++  check<T>("nan(1)"sv, std::errc{}, 6);
++  check<T>("-nan(ab)"sv, std::errc{}, 8);
++
++  // A lone sign used to read one byte past the end.
++  check<T>("-"sv, std::errc::invalid_argument, 0);
++  check<T>("+"sv, std::errc::invalid_argument, 0);
++}
++
++int
++main()
++{
++  const long pg =3D ::sysconf(_SC_PAGESIZE);
++  VERIFY( pg > 0 );
++  char* const base =3D (char*) ::mmap(nullptr, 2 * pg, PROT_READ | PROT=
_WRITE,
++				    MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
++  VERIFY( base !=3D MAP_FAILED );
++  VERIFY( ::mprotect(base + pg, pg, PROT_NONE) =3D=3D 0 );
++  buf_end =3D base + pg;
++
++  test_type<float>();
++  test_type<double>();
++#ifndef SKIP_LONG_DOUBLE
++  test_type<long double>();
++#endif
++
++  ::munmap(base, 2 * pg);
++}
+--=20
+2.53.0
+
--=20
2.55.0

