Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8311.1796817855275468799
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 04:04:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=ht/skQeH;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASDcW1183765
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 12:04:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=3ihb3o231p6WnITtTbgUzNcTlBVmsPtxfWgBzvjZbdk=; b=
	ht/skQeHSyxzh29hXgYp2zCIGLyDaFfDxy10lIiE6ttSTl2cY0kRYOcTFXjhE323
	9p3WeITK5W+xz0Uof8V9oGaE+mqd/03WZHPCyyennVV2vn/4Z7vd3vAtaRISZcyO
	nZwB47tPdXVTaYOSL06bZf4eCX+6Hu9/u/ebssCoTycrJHkp9NLJc6QcobKcDQNc
	HXq04we3hDeQvSQ18AFZA8sTWj0iARV4LIdTUzqmIyKVqcBUNgTOpBcpsVfH+Nae
	e0HSsukzuHr/G4v+hhRK9ka/FkXxmHgiOiKdkedG0/qkGB/7fJDemTVJlEIWUj9X
	/zGwYiLvjdVIjCofLI472A==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023085.outbound.protection.outlook.com [40.107.201.85])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jc9k3xmnj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 12:04:13 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tn493a1/4K8mz1c5eatQAC7IaMqz4Jh12DpUMKgSvdOEr2jezRisgCDT09rA5LlTui4uzW5+OhRcUrryo5u9S60nyGTcBU4iV36b+7oBRjECfEVDkG31taQAlhdHYF4lWwTzQ0jDDnwE2b6dos+FIbIZrfaXcev76g2iQ0yeZ4IIOoisElF7lnhQz8l8JOgBu3axWXJSPp7KADaH8Qe9UQhhZLI5rLOZHlo+4n4EsjzuJNRRphameTn+N/rQkkKCrWCYLhmhDuE74oTqSa6rFpYssjNpmrsxnc1ZLSm/W8pezcqoF4gexog5RjdUt8q9wTRYJDbSSVaEr4PmEuWCPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ihb3o231p6WnITtTbgUzNcTlBVmsPtxfWgBzvjZbdk=;
 b=WzdJ+crNPQ6Tr29nllYXgJNmEyibYCYvJYN0laA5tnFTf6NlfRNd8zoi1sIx1KpEh3oO2eBrn7vRX9izYuihcf2EkL2Qjg+j0VY3Nji6fnnyz0SKOkPOB2CmuQcAzm4c/IvxfVa/lkeIYg+yKCqlTtu1jzFjz9sdyR/+U3cdY9kkM00b67kuEobpgeaEByWxMe3mkZsAtKTcz0VE0llWWSQuCWRwR/r5sEPsqCZOfeTMoIO3ZjvqD0kBBlAuP/9vV2IS/Xw7W1qyltvUEer/JX4OpVDmfl8FhGLkmP+oUkStteNTZIuZN0Sim1vBrN595wCPRohDmMj7O2W3rRmgwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by SJ0PR11MB4813.namprd11.prod.outlook.com
 (2603:10b6:a03:2df::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:04:10 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 12:04:10 +0000
Message-ID: <c434058b-7b33-4465-bcce-42f61f049fed@windriver.com>
Date: Wed, 9 Dec 2026 17:34:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [blacksail][PATCH 1/4] toolchain-scripts: drop unused
 OECORE_TARGET_SYSROOT environment-setup.d sourcing
To: Yoann Congal <yoann.congal@smile.fr>,
        openembedded-core@lists.openembedded.org
Cc: Sundeep.Kokkonda@windriver.com
References: <20261116083604.1926029-1-Harish.Sadineni@windriver.com>
 <DNEPC4R8UB22.24CGKM7XNPFFT@smile.fr>
Content-Language: en-US
From: Harish Sadineni <Harish.Sadineni@windriver.com>
In-Reply-To: <DNEPC4R8UB22.24CGKM7XNPFFT@smile.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PNYP287CA0090.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b6::11) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|SJ0PR11MB4813:EE_
X-MS-Office365-Filtering-Correlation-Id: bfe2445f-d57c-4fef-7f54-08df55ec88e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261022115727099003|261026130827099003|261026121527099003|261022113327099003|261022075727099003|261026135527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261021133027099003|261021135927099003|261021130227099003|11063799006|4143699003|5023799004|261009223027099003;
X-Microsoft-Antispam-Message-Info: m3OEAP4NElVJzQpDZ0Ujk0Z2DpFeRXVGPxHcs3c3amei5NTtYbmyljkT9dDCNceWmcvbOapm65IXCUtLBiRteYGc608OS7RVk9+amK3inQis/wd1MhUwwniaqZ/jlCnuX86FLw5g9Q1MKk/W3t4te5iS3bJ+cpZ5Q7y+etlzC+tAg13yN2jbMQZSEtg7HscgE0ESLOkc8+1R492kcBZ6jBUjOdCi8J5Xm7C71uFlaY1BIDlRpJs5pkhGmQG8Ql0/Up1KzbsnRn5dkjc0dj80qRs+uIIgg+F2oVNSqvG8mFCwPiiPpdN8y5HPPhCvSwgCKgS8hwrhKx017jT1ww0niDNSUTdMlIvJAgqMvMSl10/ELL7E4bO1LJFrHoV4E3amUhaJobisK+lrGSs2PgThOcTLy+kQ4zLJjff+5ejALpo6T7FliFtqtITyUCSUIhdKq8LTr/2ZX2DI8aKmpOJbL0Um0jWsdDMInpmjL6ARn+bR14JxKx5p2ABEhI3ZxNVhRg4KKi4Cbayc6V0ig87GSYILazKJea3HHtYeKWZSJYbzgYWhUrGUp/gCX3aNNkp3RggmT9ztGwFi9XecLcfbVaacqDAxP8r14mKuyViHF4dnR6+Z1IziWE1RN2J10B7jpMl0m/jr5FoTUI/otL178p0d3C982H0/zqFxegTs01g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261022115727099003)(261026130827099003)(261026121527099003)(261022113327099003)(261022075727099003)(261026135527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261021133027099003)(261021135927099003)(261021130227099003)(11063799006)(4143699003)(5023799004)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WHVUWlg1cDkwU0o1RjJXSlFOd0tsclhEd0NXMndWM05oK3l0aVJyTW1lWVBR?=
 =?utf-8?B?M3RZVE5CZkxaM1pOUWJPTnpNQlpDeEdxaHBpRXB2NmI1akZkZlp5VzV2cHov?=
 =?utf-8?B?R1ByWWtmNksxUmd6NzkvQ3B1Wk5zYjNyeWJ2cFVhdGI4Qnp6MUZHVEZGb3VY?=
 =?utf-8?B?dEs4RzFjdGplalQ3R2pWS0N2ZjNoc0RHZ0FyNFkzVGdnRUhRd2V6YzRhcjU1?=
 =?utf-8?B?WlNCMzlrNUhrNG5OYmQxWGsyM0phcW1IeUNLanpvNVlnUUFObER3VlY2RWp0?=
 =?utf-8?B?UllFclNPZldMalRBZDZBWk9ubDdvQXphTDFPUkpEK1JVK3VIeGRoK21mWTMz?=
 =?utf-8?B?TWtCcU9aOUpKUElaSU1QYVN3NDVNV2JEOXY0dm55dXRETDlzNlJzNGVveEVs?=
 =?utf-8?B?KzYrNDkySGgrOHdpakU1NWN2eThiMllUZ2lld0QvREdOY0VDMG1TT1VkMzZo?=
 =?utf-8?B?c0RKZUtpMG4zUDV0a1Fodm9rTHhKb2tGTzhkb3JnY2dNcHNRS2tJeXJWSmlj?=
 =?utf-8?B?OWJIRFNoTFFiaS9HcjBrU0x0NDM3UmJxRUNUSzVCYVUrZGczbUNDbVo3UFV5?=
 =?utf-8?B?UGxRakJtK1d2YmpwUk42QUVtbzFhQ3lFTzhGWDZESWJpRjRSVlgxWUN2OTJl?=
 =?utf-8?B?OG81a2l5VDNlSGkvd2NTYytNVEV6SUowSm9EYUhQRURPRmdyT3lrSHh0elNI?=
 =?utf-8?B?NFNJME1HTkJ2MzFtZHFWOUdTWms4M3pQQmhKNDgxUWlGSER1MHFxZVN3c1dX?=
 =?utf-8?B?TkFPbkREN0M1L0tkcFkyL3pRdi91cE5kOHowZzRzWlowVnJiMGpkWi9QaVVp?=
 =?utf-8?B?ckRNVTVoeGN0U3JKSWtNanNRUFdDcjhoZjNvZVZTTll3cWN6NXhFZ2Z0Mi9D?=
 =?utf-8?B?dytZTzFLbmxaRzlJYWNQeE9aM24zbjAvOXRmOVNKRU44UFJWb0tHREhMQkxR?=
 =?utf-8?B?SVNKMEJ0MUo4M3pkdjdkVUtYZ0NURGtBTCtKMFl4RW85UmgwdGV3Q3NCaXFk?=
 =?utf-8?B?MkE5MVVPUnJDNjZiTytpdE4yYWhxazAyL1lFakFBQWM2a2ZWb3BiL3RPS2VH?=
 =?utf-8?B?WVZGL3VZUGRPWmNsODhreldRWlNFdUk0YU9ZYkIwWnRJMWdIWGVoNm02cnlE?=
 =?utf-8?B?T2l0bnhUcUlPUWxLOFpDckhDN2dUS2hUSXc3bUJzRWdDbElSeWI2TTlxSWJ4?=
 =?utf-8?B?VXZTOGE4VzFkMEJvSjJkOFNucUJsKzM1c01Ua3ljZUpyaG5nZlRkR1BQWkhV?=
 =?utf-8?B?a0xlSUswc1Q1cGtuRktWYlZaWXR1SHhDU285MldoU1JDZy9pUFh1OUhxNU13?=
 =?utf-8?B?bkZocWV2dC81NTdHd3NucG1zNk9KamxUck5uYmo0eXBseXJuanVwRk1iVEcz?=
 =?utf-8?B?M2Jnb0Y5elVSS2hySkd6R0tMOGV6ZVZlUWxmWkkwZVpmZElDeFJ4Vndoc05j?=
 =?utf-8?B?YW15WnF3RlNzNnJPVXkyL2dEekIyVWQ0V0N6R0RkdjhQNUFFbHFkZWh3Sk9D?=
 =?utf-8?B?Y0Zhc0dRQjdZVXBtRTJvTHhxc2dIMDNsQ0J1Yk1GWmxmTURqYiswbEc4T3N5?=
 =?utf-8?B?SGJZbVovaWxRa0l4RlRaRFVaZ25JK2Fyc1FNakI2Ny9XTCtNTXI5RWFETUlL?=
 =?utf-8?B?OGppT2I0NnF5UWVMK2pFaEUxT3U2UmFTaVR6WjhrYU02RGgycElsOWVhYmpk?=
 =?utf-8?B?aEV4dUdzUGtvNWs0ZVdPWUZRTDNXZzBMTkMwTmRwYjlXSjhZMUdqZGtyNTcx?=
 =?utf-8?B?enhEaGlUVTg5NWZIQ05jSWZtVTlwZnRFR2JqeER6RFpsNTFod2xXK0d3b2Qv?=
 =?utf-8?B?NlVDZnFYK0hvdGp4Mk42Y1EyL3Z5VHZJbmQvWXJHSkxuK2tpTzlpN3BsMVpY?=
 =?utf-8?B?QkZwVTBhRkM3SWtSN2tuNTkxaTg4d3RpSmVERkd4N3JKeWFESWJUb3BCSEhw?=
 =?utf-8?B?M2NiN0w4N0RnZ2hSREYvM3JiLzZJUUR5UlNSRFB0eFdIWUVVajdZOW5rY3dQ?=
 =?utf-8?B?elhJOU96dFZEWTRBOWJGS3RVMUdQODVPeTUxbzZhVEZmQS9sTU81Tktxa05B?=
 =?utf-8?B?S3BFRDJzZWx6TFBob0RzYmhBK2JnYi9oRFZvazJsYllHNjA4OUp6a0NEcnNV?=
 =?utf-8?B?Wlk3c3NWaCtIakRyczVYTjY1eFphVUFYaWx1dnB4T01FdFVEWmg4dlFTb3lQ?=
 =?utf-8?B?dURxZUtxMGR1QzZsNFZqT1YrOUZOK0FqM0xlQnN0TUZvQ1U5YWEzRm5rN0py?=
 =?utf-8?B?NXZLSGFWVjlXZlczSVhBMjVXRTJ2WEZMTXFhVUJwNlpOaEZBVWxoaVFFNHNX?=
 =?utf-8?B?b0Jwd1ZZMVVnSzFiS2tyOFFwdzlpb3ZoN1FXZStscjZvTkFSUkRRU2dkTlc5?=
 =?utf-8?Q?wiat9w7kzY/Vgcnk=3D?=
X-Exchange-RoutingPolicyChecked: IFLdhuQj/ccT1y9gUXN1CtacOyE5tidtbuNPb4EAYTxsSW1pC0UKK75PR2KV2xd1cvWkl5fswE/W9k9c3R5UNUi3Dz2xy2/KcQdW6fOScS2JNXOIkwuVUdZ2D061thEXhXBGy1Hak5+d7FG0BwdauSBhPE6dO5QsXrlFajpR/PxYhbgk5xSAJK5U8x6u/BTgLmKAPaTOu9lvaE+P63Ye6BJlHQFVpEtrzSJNytzrP+Adbt9cpGKxzhUh93pJKaByKlHvgLTeMjEwtlka7izGwxTbliaMGcadKyM19OTZWgiL1jW+GWTz9swMjQ+60IgO7u/76BMDuFhmUW/Pzl1A3A==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfe2445f-d57c-4fef-7f54-08df55ec88e0
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:04:10.8270
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NwxOBHo9q6BIW8v54sXhIXFmChQyuSLoR00RbR3fv/42SolkqbtxYJWq5Qw4l8KGGI+Zq5JQbKa5+NBM54oAnzg2VVbVp+n/u0xGkYPBVbc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4813
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NCBTYWx0ZWRfX8A8aGRWY9638
 yyfNYfqLJVUYrVKvtaQ4nV01a94/xJGhq4y3JDUhEwd4cBSjPlTAvVY48P1OVMeW7uhIjpzJzeN
 lh8tuLDJKGpSG+0IC4h5h8giXc5SF4hMDyfgYZiXiHZxG2N5dKzn2fkcBToFatO1yrf6zpAzb4V
 Ykr56aZe9nCDLHVxr8z+s5ukoEMRo4S9Rg+fo3PNOFowK1wPG0BK9OIW1mWIY6pMtQJQoyBC6nP
 mxKW00ScjUYUNfzuh9nOxlLe+Xg+TCXGH3VKqMgVqhnsWU2USgbe2/g5UlfJiN0e0VqK6PWyg1q
 LekDyJgIr+smuDweU8H6q7yKKX7qI+q/s4KNJdeNsiXhzs+PFDeKom5Gka9mjMuHuXWxMZrLbzN
 wV4+qtHdzEqemlHPYFMMgZQa6X1Km38sJpK2zWLK3aHiY/mVOxjL27JEa0R5dDj90XiQs6AHVzm
 uFZmwpz4EdtSJsRsTQA==
X-Proofpoint-GUID: SOxVd8DWBN02LIUbUQDmjPcCRuawjBxl
X-Authority-Analysis: v=2.4 cv=ROUmjIi+ c=1 sm=1 tr=0 ts=6b1943be cx=c_pps
 a=hLZKniPSsdZe/G0VmHakBw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22
 a=t7CeM3EgAAAA:8 a=ag1SF4gXAAAA:8 a=P-IC7800AAAA:8 a=WCUtKJFdzY_6tOLqOAQA:9
 a=QEXdDO2ut3YA:10 a=FdTzh2GWekK77mhwV6Dw:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NCBTYWx0ZWRfX9DITAzVW56Am
 sScsJIdRaeQnBF2rAUhb4AR1iVn+pVYz/gBPUvtnYk9wd3xrj9aqfb+vpS4OAyvBwgFL1XHe0De
 +0kANg2wJgO1fsKUW0/Z/+WgvJKZV6VyEFKO5MS3e+zUEP/hmvDe
X-Proofpoint-ORIG-GUID: fxDVnxa3XM9hRFB_2BVUps1OW1sdz_im
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 adultscore=0 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090044
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 12:04:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252378


On 07-12-2026 11:41 pm, Yoann Congal wrote:
> CAUTION: This email comes from a non Wind River email account!
> Do not click links or open attachments unless you recognize the sender and know the content is safe.
>
> On Mon Nov 16, 2026 at 9:36 AM CET, Harish via openembedded-core Sadineni wrote:
>> From: Harish Sadineni <Harish.Sadineni@windriver.com>
>>
>> Fixes [YOCTO #15061]
>>
>> The generated SDK/tree environment scripts source *.sh fragments from
>> $OECORE_TARGET_SYSROOT/environment-setup.d. This target-sysroot handling
>> was added in 2d9466734f0c ("toolchain-scripts: Add mechanism to add
>> environment setup scripts") back in 2014, but nothing in oe-core (or the
>> other core layers) has ever installed a fragment into the target
>> sysroot's environment-setup.d. Every environment-setup.d producer
>> (openssl, rpm, git, curl, file, babeltrace2, python3-requests, cmake,
>> rust, cargo, rust-cross-canadian, ...) installs into the native sysroot
>> (SDKPATHNATIVE / native base_prefix), i.e. everything is nativesdk based.
>>
>> The target-sysroot loop is therefore dead code that only adds confusion
>> about where environment fragments are expected to live. Remove it.
>>
>> Suggested-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>> Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
>> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
>> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>> (cherry picked from commit eff3abdbd84993d2fb100a52159835e98e176f59)
>> ---
>>   meta/classes-recipe/toolchain-scripts.bbclass | 5 -----
>>   1 file changed, 5 deletions(-)
>>
>> diff --git a/meta/classes-recipe/toolchain-scripts.bbclass b/meta/classes-recipe/toolchain-scripts.bbclass
>> index e971b9a270..8bfcde55b5 100644
>> --- a/meta/classes-recipe/toolchain-scripts.bbclass
>> +++ b/meta/classes-recipe/toolchain-scripts.bbclass
>> @@ -164,11 +164,6 @@ toolchain_shared_env_script () {
>>       cat >> $script <<EOF
>>
>>   # Append environment subscripts
>> -if [ -d "\$OECORE_TARGET_SYSROOT/environment-setup.d" ]; then
>> -    for envfile in \$OECORE_TARGET_SYSROOT/environment-setup.d/*.sh; do
>> -         . \$envfile
>> -    done
>> -fi
>>   if [ -d "\$OECORE_NATIVE_SYSROOT/environment-setup.d" ]; then
>>       for envfile in \$OECORE_NATIVE_SYSROOT/environment-setup.d/*.sh; do
>>            . \$envfile
> Hello,
>
> Are you sure that no downstream user can use this feature to configure
> their SDK?
Hi Yoann,

AFAIK In the layers I have checked, none of them use this feature to 
generate .sh files in environment-setup.d in the target sysroot.
>
> Also, removal of unused feature is a cleanup that is prohibited by
> stable policy. From your commit message, it looks like this removal does
> not fix any problem/bug.
>
> Is this needed for the remainder of the series? Depending on what you
> think about the above 2 issues, you might resend this without this 1/4.
Understood. This patch is not required by the rest of the series, so I 
will drop 1/4 and send a v2 for blacksail and wrynose.

Thanks,
Harish
> Thanks!
> --
> Yoann Congal
> Smile ECS
