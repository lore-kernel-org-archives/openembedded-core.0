Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4460.1796411311678065473
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 11:08:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=CAulV8xL;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6798929b92=randy.macleod@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I7cPs2199499
	for <openembedded-core@lists.openembedded.org>; Fri, 4 Dec 2026 11:08:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PPS06212021; bh=fBbhMClzNx0/hmn787XXUS
	dIvZh9zf1/c/1nqelXazA=; b=CAulV8xL7oebzu9TBcFqBf509VbX6l4sikZCOE
	w0fiD8rZ/brlewQ3vCMuZ/YuYnpsMN13Zk3jyQ33mjFHJh3ABmv63Pm31vCve5s+
	K5TutnyqsZyGROgyA5pjop4HP/N352DLBYe7G/ZwYogeW5m/l9ATNDhD37gxFQfD
	VdT3Jwx2ABS9Bv+NsBuOzn991zmPYcrZ28nr3Z8laOPgSvV1mCHbFGdXPc5Dj1KW
	387OkPM3pFTSarfSofbtQscMRda6axEBMtlXSXIAePpwV+/OH0Wgp32jPLr/e+TQ
	XKp8Plm1YqBHMPeDiRmrN20IOrtLevC9SBxFywkShWDH4/Mw==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023125.outbound.protection.outlook.com [40.107.201.125])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jbq89af1s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:08:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BcW891UwE4dDY+kiwQPYUhiJce+Fg8xzLYJBuFIU0O9aHPiUPCM0AG4fBbGQMbD/VlWy2104yTgA6TtqqMreN45mGWJ2ICOW+QubUWDmr/ikrNZQuV+bFczOqfP/0KQOeidXl412XUKLctk363T0/LQHIOUp88Ce5QiRdtHAd0oVZ9FsjGrgPXRvZATLohedOntJaR7jbzPh/Uw0zhKABkBq4aGxvTnNAzsLlCv3IehIvJHFpjd6eOxNHyfZpklSPqE1T9B395sTGjxust/IdUgun2AGdwTxvKyYtNbwIk7dUBvqYj6pVbxPUBuHuSXu1yDdHrLfN3Rzi1E09gl5dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fBbhMClzNx0/hmn787XXUSdIvZh9zf1/c/1nqelXazA=;
 b=iq6ZHrN9P0cU20Zenxo1U5UeA833x/4bL9pGNCLP9pawIK+qO3m4vy998m68ASKa+/We4WqUB7jgr4wDF6WEURvNeG0LLPgDgSUpONfy/QyFyoxSjn+VTfQtal0NX6h4XevVRsJduCRQwk4EF9UlN3w7uppMkHnJC8e7m4N1h4XbdxS0w5CWpz0b81pswi5Vu0dJeCYogbLWH0zalNFqlFi6uCk483lGUMdZqz8sZqaMotfIWxIRD3LPlsp+bKxQpQUPnfhLiXbD5fW2sM0Lg824lcf8Evi6D1/ZtFMvfdlT3SFwR4acU/xQTf51zsASqXppRdvuygq9P4SbivtXqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from CH3PR11MB8496.namprd11.prod.outlook.com (2603:10b6:610:1ba::22)
 by DM6PR11MB4548.namprd11.prod.outlook.com (2603:10b6:5:2ad::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:08:19 +0000
Received: from CH3PR11MB8496.namprd11.prod.outlook.com
 ([fe80::5627:e3a5:cb26:b555]) by CH3PR11MB8496.namprd11.prod.outlook.com
 ([fe80::5627:e3a5:cb26:b555%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:08:19 +0000
Content-Type: multipart/alternative;
 boundary="------------LcjX0kQPD10PvXNajlUWnq0F"
Message-ID: <6996e110-d88b-4dc0-9267-2eddc38ec073@windriver.com>
Date: Fri, 4 Dec 2026 14:08:18 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [wrynose][PATCH] glibc: Do not use Transparent Huge
 Pages in malloc by default
To: Yoann Congal <yoann.congal@smile.fr>
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
        "Dora, Sunil Kumar" <SunilKumar.Dora@windriver.com>,
        "Kokkonda, Sundeep" <Sundeep.Kokkonda@windriver.com>,
        ecordonnier@snap.com, openembedded-core@lists.openembedded.org
References: <20261120160746.314-1-ecordonnier@snap.com>
Content-Language: en-CA
From: Randy MacLeod <randy.macleod@windriver.com>
In-Reply-To: <20261120160746.314-1-ecordonnier@snap.com>
X-ClientProxiedBy: CH0P223CA0026.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:610:116::27) To CH3PR11MB8496.namprd11.prod.outlook.com
 (2603:10b6:610:1ba::22)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB8496:EE_|DM6PR11MB4548:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a9a72c5-be3e-4c2e-90d3-08df5239f587
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|4022899009|376014|22082099003|18002099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261028144727099003|261102123227099003|261026140227099003|261022075727099003|261026121527099003|261102130727099003|261021121427099003|261022105027099003|261022113327099003|10067099003|261009223027099003|11063799006|5023799004|13003099007|8096899003|3023799007;
X-Microsoft-Antispam-Message-Info: U0ERlc4IsUJ3CAp8ZY5yO2oqUMTGJTyVGQjjvGd8jPDUKuEQVhMvI8aw+RyFgsXDVqLoUXAuq916u2oOmzSD9oMavYLIelF+5NVdIhx8PtKPzadMnb8U5di2FKjcGaB8S9BJb1L4VF9Jn0X0ij4mKxjc0IGtyaV9M21Ca8CEEbqkDwVpBv3eMuMVAb5Uby9IbRG4uT1o6+GERZ60nPT2f2683qF1AHtsjw4RP8uVzfgJG5451lUL2iiiqQmJtQzeOYQ0RIaMmQw++Y1Ui3n9nTCNa31b+dGUkTffGv68DfEJMxlMz7aRAVJfOxrVROhvO06IYx2ysXaFHbNKO5eMtbqLJkPNSsHqga64Tmf2P8GkR/YsMBK7FJPd6n15aVUc08/RM5SujmTS7xWO5AhN/USfht5KWSGayJQlfou1Cf38yLm6uwnWDjO95Q+0/T9GgTaD4eaNf1eEmgpz0JzAbVmrYyq3ngieiJ5MpZyrMF2oF7ygoXY2hB/ctfsBdoecC/caqH/wGo83JB+CVsQYzEHYZZw0tbQkLw1gTHS60/fWcYRaq92Zd5U6x0nUJm0vmWyo+oX0TIjXxwsN9BhRh/q9y49GJJtpIbxZf6od6+eRPMeocliUfOeyt6avcw6X
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB8496.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(4022899009)(376014)(22082099003)(18002099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261028144727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261026121527099003)(261102130727099003)(261021121427099003)(261022105027099003)(261022113327099003)(10067099003)(261009223027099003)(11063799006)(5023799004)(13003099007)(8096899003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHoyWFVSZTFhNVhXTjFBb0pKd1FmTlU2Z2xPT1hlN3BpdzBkdjFrSWJhb1dm?=
 =?utf-8?B?amN2MTZLdjUvaE9zZXJ6eWRBWHVGUXlTaUpmbkJEQ2t2dFZ3aHZQa2VsZ2Vk?=
 =?utf-8?B?VTNQK3o4WEJPcWMya0JGakJqeHFWV0FHUEwwaVdBdHpxeVNiTVFrbmdSaXRJ?=
 =?utf-8?B?NzJRWFNLSTJCUjlhOWFVNFRmM2lWZllKQzFNMnhsbTNud2N2a29KZzZqSTdi?=
 =?utf-8?B?c1BnQ1FNbG1WcU9XQlFZbzFoTWkrQkV5VmptQ0VhNSs5WWN3WVVXMm10R3Mv?=
 =?utf-8?B?ZmZaMzJjZmw0Ymk5amxCb3FnNHNXRmdyd0hmVEN5b0NzSXB6THhmbWRZeGc2?=
 =?utf-8?B?UUEvR3RaOXBkdWo3Z2h2UnlnNi8zdll4OXhCNmlWS05RaG92MU94TzFvcEJ0?=
 =?utf-8?B?ZXF6ODJuamVnUEdVZW9XWkdQbDJvNkVDUTZ1L2V3enJYSlhNYVhrRW1CWmZw?=
 =?utf-8?B?SDVmaHVGdlRPR1ZlZEZkK1N3bTZ2K2dEYllzZVg5Vk10OXJuNys0YWJNdTBh?=
 =?utf-8?B?cURtVzR4Q1RSeTFWeE1tZUVHcXcwQ0IxcG03YXZUQzRSc0h2YTQ4ZHNMQTFD?=
 =?utf-8?B?MDc2clg1SGRLdnl5ZmtUYWJacW5nc0VNZ25CNjBFbjBWWkxGSStIVEc0K1kz?=
 =?utf-8?B?UW5LZjg4VEV3ZGxkY0IyeHlNVzNqOU1xdFlydVhuUFM0UENLZ1NtNnZTTVY2?=
 =?utf-8?B?d0N6bEFqVHVmeU54UE9lSmI3NXRReHVHZ2dqNDF6aHJwZXQ0Z0lzelZhaVZr?=
 =?utf-8?B?ZXYwUmM1T1E2UHQwVlVtcUthVGIzMXMvdG1KSjJRMk1hUzdHekh2UDBTOEdR?=
 =?utf-8?B?bmNwRFZNNWlqM0FqcklyNU16NzMwcEhaTm5oT1BFSDU3dTM0V0pIR09hSnRT?=
 =?utf-8?B?T2JoOGpOZGZQWmtHbzRIZ0tXMmhyVFovQVc1bFRnZkR1ZWpFNGxFT3dxeXF0?=
 =?utf-8?B?RVY2T2FoK2tLbmtSSFRBWUc5KzR4cE1xY25wcDNhMSs4blR6cXRySjJiZHFK?=
 =?utf-8?B?RUdFdXN3cmx3NFRRcGQ2bWRodlY5eFBUdlcrVEo1VG1OOFFHNXI3NVR4MjJt?=
 =?utf-8?B?aVpRY251MmUwV3Q5L2ZXaCtRZ1dWNk5DSFY3TXM3c2czbDROQ0NKeWx0bXd1?=
 =?utf-8?B?b1FhZWdoYVhuODlTM0VpR0ZwY3JPM05vTThta3FlMGw5cUY3Y1BNZ1B4dEw2?=
 =?utf-8?B?NEhlMVMrblNtS0hTMFZkWWdPdEhaVVk3MytKa2t3VTNSRnJHTEFGOC9uZnZU?=
 =?utf-8?B?TVNKMGJsa2tTV3lYdG5jQ2JLSzBla0RSVk41Vmg0SkZmUk1kVGRXOEFOM29m?=
 =?utf-8?B?aVRpYWxEZzZOWHAwWDU3d2hrNElhYmFpMzA3cW5hYkRPa3hreXNpTEVuMVg1?=
 =?utf-8?B?RDhzU1laYWRBQXU5aGt2SjhUV096Z3pRVEQ3VERDdXJ1T2JXOXVLYWtlN0pK?=
 =?utf-8?B?cEQvTThTM0FjT3JGSldCek8xSGQzTHNwaWZ3RXphOFpsOG85ajZLMS9YVC9R?=
 =?utf-8?B?QkVoRVV0NnVjd1VuTXdFNms5TnZ2RitvKzQ5VzgvQm5UR1RwNHZ4dFlBYU83?=
 =?utf-8?B?b1p6UDNGMXM0WjZhczdsMXhLNExpK2lQUU1ibURZajlQSTV5SGR6MkV5K0ZD?=
 =?utf-8?B?Z2NCWkJIemFCMkVEV1U4Nm5YR25OY0tQcTh6cUFWb0JMNTV6VWNaTjdWb0lV?=
 =?utf-8?B?U3F3Rk5GNHdMRDU4VEs5Z3hDRi9UV2k5cmoxN1BhUXZYd016TEZ6TFNnUXNw?=
 =?utf-8?B?Zy9HNkZjV2l3MFd2a0pJbHJJdDAwQzAreVRwamVVdCttaGZVYitjQ0lIRWtM?=
 =?utf-8?B?N2xlSGRBbmlTV0o3Z2N4UXhnYTZkRFRrQmFqTjFWMDU5NnYxZDBiMjVkZnFK?=
 =?utf-8?B?UFF6c3d3VWhGRlhjZ0t5S2Z4eXdkY3BKTHVjUkpIVDZaUGFxVTd4b29TY3Ex?=
 =?utf-8?B?MlUwUlEybWkyazBhbHFOU2Jhb2w3S2pxQU8rWVZMSk1Ub1VWcGZNZS9TRXQw?=
 =?utf-8?B?YjlVRnJiZXBTY0p5ZlJBQmJXMU9DOVgyb01pc2Q5WDh4YS9yNjNUQ1ZUdUI4?=
 =?utf-8?B?QThMWmx3S240a2ZUMlJvMFhlYllBa2RrTCtXK1JaVnEyQWlwb01pYldGLzcv?=
 =?utf-8?B?WElwZkdRN0Vibm9MQkUrRmhDajJiRlcycGZaQjV3RGVkOE5Jdm1nTzk5a0VG?=
 =?utf-8?B?ZzNCYU9IbVdrTUdDTUg1bFhtLzNQZ2tNTkp0R3QyT2UxVHZYbmdnNW5JeFRF?=
 =?utf-8?B?OHZmVzdDbjB6b1RXLzdyaWtkcFNSTDFOMXhUdDJwQjNzbEJmVUF1RFdXWG94?=
 =?utf-8?B?RzZ0bUNVcUtyQ3h5dmlIVHRrWnJnT1dURlArVWptZlphMVQ2MGFDYnVXUmtC?=
 =?utf-8?Q?8mlRyncGvqiR5OYk=3D?=
X-Exchange-RoutingPolicyChecked: YyMiKq2QcMH+sKGcBjsUuho7J+zsWB1L5xx8C/nzi9x6uxLkPItH65s8T/+UgiHKQzNK3gy0ysKJpd3TQGVjwdKaLkqkOGIN0iokEKbRjxVBWcH38mY0/d2FC0BKfg7jDfVTB7IextBAVX1iTCQj6vIbVlfeEFtDMxnxdtSoa/z9hteiHEDNEHL1rO53JL59QMi4DNakBYN+WJlMtuqH+tYCt7Qvf4LF9kpRdQiyU5K2EfEeeXUut/JmFj+wncgddR5ZZNySa+qB09OHBuBMv2qwa0Mrb30TGW74ZCFONvM3u9aB69DXSSXUyHYb5AJYggUqwh4KXP7Uj+4Lg5CyNA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a9a72c5-be3e-4c2e-90d3-08df5239f587
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8496.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:08:19.8004
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ofFWyTmjMnvrdQUphAGOGL8yLZMlnqArwGQ4U6L1lr20r7N3gplVDIygh++MhgRkJ81OKCyva6UR7hl3irIY+gz+mqPj42lFc4kutYuRWOQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4548
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: TaM_j6kaHg-3sZMw4-_vywcTjLhqHKJS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX1IzYoM4ezPUp
 uTPoqu/0EcQDWyaQlKFh8QFDd0Ij90Nppfn+jindzUoe3uZfbevH4hr7wUl7ORbWQyTLxDkrWIh
 ShyvguPnyCSwuD3fOolkqrvy2S8yHShVTA47J8HPrr/ezjgUUvzn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX9U6sYhR2q5SP
 SL1ccSafErZ+v7CqCPYnfws6h0Sxnx6pJwWbsew8+77HZvZ6FOOv2ZvMTeHV7XGnUtb8JXh9cF1
 fgUuHR3exymHapLlmo4VMat2RdxK4foHzeuVu7IkQ+aTZm49gsvoX2/p6rYKUk2CatOomz7OtFT
 UQOLpFxws7MbBkfLuoaY7i3Fm3QLwZrayWEuPvlaXPSp4vcTvuu/dO8ycS3y+oSZ1z2K39dQb2L
 QPjoOPZxpK0EWi4lLyXOTUDVl2M6MkUyNaym4NXpQUR6WdwR75P9kbSLWaXgc8gmQV27idImaqH
 jqaRRAWP61QQrWQOWWuJ1VdqgVO6edNWyvUjiYP3Qa6TBKIJXCvzGH4KD7qCRcnFwHNoG2Nf8lC
 DEdP4XPW8QYWtYNVMh+WOpw4rQIcwRhVqzsJ8rIQ+9jW2yeHHlC6cGxGjv6TbqFx/9b8bGfZIpu
 naPfvHOwavPlFISdzKQ==
X-Authority-Analysis: v=2.4 cv=e8WT2qp/ c=1 sm=1 tr=0 ts=6b130faf cx=c_pps
 a=g3nsf9Nys+dPEIjP5hMVlQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=Q4-j1AaZAAAA:8
 a=NEAV23lmAAAA:8 a=mDV3o1hIAAAA:8 a=iGHA9ds3AAAA:8 a=_iH6NxeTAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=t7CeM3EgAAAA:8 a=zeyb76GfQQm3yaLRDf8A:9
 a=QEXdDO2ut3YA:10 a=QdEDzlMImKxDJUQNBAMA:9 a=2A6bXmVl4dPH0Vpk:21
 a=_W_S_7VecoQA:10 a=lqcHg5cX4UMA:10 a=9H3Qd4_ONW2Ztcrla5EB:22
 a=nM-MV4yxpKKO9kiQg6Ot:22 a=zZzRKORMDKZaSe7LaTAy:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: PmLOQMMA7NKCzvs5Tts7EqScxQJWgcb0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1011 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040076
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 19:08:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252091

--------------LcjX0kQPD10PvXNajlUWnq0F
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Yoann,

I don't see this in:
https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-next
https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-nut
https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-review

and I don't see a reply the patch on this list.

Did you miss it ?

../Randy

On 2026-11-20 11:07, Etienne Cordonnier via openembedded-core wrote:
> From: Etienne Cordonnier<ecordonnier@snap.com>
>
> Since glibc 2.43 malloc on aarch64 defaults to glibc.malloc.hugetlb=1
> with a 2MB THP size, which considerably increases memory usage on
> embedded systems (an aarch64 system went from 465 MiB to 1105 MiB
> AnonPages at idle and started swapping).
>
> The default is a compile-time constant in glibc and GLIBC_TUNABLES does
> not reach AT_SECURE programs. Add a configure option to glibc to disable
> the default and wire it up as the malloc-default-thp PACKAGECONFIG, off
> by default to get the pre-2.43 behavior. THP can still be enabled at run
> time with glibc.malloc.hugetlb=1.
>
> Backported to wrynose (glibc 2.43): the glibc patch is the 2.43 backport
> of the upstream submission, using the pre-refactor malloc-hugepages.h.
>
> [YOCTO #16490]
>
> Signed-off-by: Khem Raj<khem.raj@oss.qualcomm.com>
> Tested-by: Etienne Cordonnier<ecordonnier@snap.com>
> (cherry picked from commit 766b888b41243980b811e848b40fb09894995ea7)
> AI-Generated: Uses Claude Code
> Signed-off-by: Etienne Cordonnier<ecordonnier@snap.com>
> ---
>   ...le-malloc-default-thp-configure-opti.patch | 189 ++++++++++++++++++
>   meta/recipes-core/glibc/glibc_2.43.bb         |   7 +
>   2 files changed, 196 insertions(+)
>   create mode 100644 meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch
>
> diff --git a/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch b/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch
> new file mode 100644
> index 0000000000..9731dc08fd
> --- /dev/null
> +++ b/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch
> @@ -0,0 +1,189 @@
> +From f9f37cf138a539263b48e2a6fbe53dce95fe6244 Mon Sep 17 00:00:00 2001
> +From: Khem Raj<raj.khem@gmail.com>
> +Date: Sat, 14 Nov 2026 21:11:13 +0100
> +Subject: [PATCH] malloc: Add --disable-malloc-default-thp configure option
> +
> +Since glibc 2.43, malloc on aarch64 defaults to glibc.malloc.hugetlb=1
> +with a 2MB THP size and also applies MADV_HUGEPAGE to thread arenas.  On
> +memory constrained embedded systems this significantly increases the
> +resident memory of every process (BZ #34081).
> +
> +Add a configure option, --disable-malloc-default-thp, which makes the
> +generic malloc-hugepages.h override any target definition of
> +DEFAULT_THP_PAGESIZE with 0.  The aarch64 header gets an include guard
> +so it cannot redefine DEFAULT_THP_PAGESIZE after the generic header has
> +undefined it.  This gives the pre-2.43 behavior (glibc.malloc.hugetlb
> +defaults to 0, THP can still be enabled at run time with
> +glibc.malloc.hugetlb=1).  The default is unchanged.
> +
> +Upstream-Status: Submitted [https://github.com/kraj/glibc/commit/f42cbe83a44f816cd1780516d738a8681044e9d7]
> +
> +Backported to glibc 2.43 (pre "hugepages abstraction" refactor): the
> +sysdeps hunks apply to sysdeps/generic/malloc-hugepages.h and
> +sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h using
> +DEFAULT_THP_PAGESIZE instead of MALLOC_DEFAULT_THP_PAGESIZE, and the
> +manual/tunables.texi hunk is dropped.  Functional change is identical.
> +
> +Signed-off-by: Khem Raj<raj.khem@gmail.com>
> +---
> + INSTALL                                       |  9 ++++++++
> + config.h.in                                   |  4 ++++
> + configure                                     | 21 +++++++++++++++++++
> + configure.ac                                  |  8 +++++++
> + manual/install.texi                           |  8 +++++++
> + sysdeps/generic/malloc-hugepages.h            |  4 ++++
> + .../sysv/linux/aarch64/malloc-hugepages.h     |  7 +++++++
> + 7 files changed, 61 insertions(+)
> +
> +diff --git a/INSTALL b/INSTALL
> +index 4174c9661fa..b1388784076 100644
> +--- a/INSTALL
> ++++ b/INSTALL
> +@@ -250,6 +250,15 @@ passed to 'configure'.  For example:
> +      Disable using 'scv' instruction for syscalls.  All syscalls will
> +      use 'sc' instead, even if the kernel supports 'scv'.  PowerPC only.
> +
> ++'--disable-malloc-default-thp'
> ++     Do not make 'malloc' use Transparent Huge Pages by default.  This
> ++     restores the behavior of 'glibc.malloc.hugetlb=0' as the default,
> ++     which can reduce memory usage on systems with limited memory.  Huge
> ++     pages can still be enabled at run time by setting the
> ++     'glibc.malloc.hugetlb' tunable to '1'.  This only affects targets
> ++     which use Transparent Huge Pages in 'malloc' by default, currently
> ++     AArch64.
> ++
> + '--build=BUILD-SYSTEM'
> + '--host=HOST-SYSTEM'
> +      These options are for cross-compiling.  If you specify both options
> +diff --git a/config.h.in b/config.h.in
> +index 2cd8c90eb66..74b1a2824c7 100644
> +--- a/config.h.in
> ++++ b/config.h.in
> +@@ -29,6 +29,10 @@
> + /* On powerpc*, define if scv should be used for syscalls (when available).  */
> + #undef USE_PPC_SCV
> +
> ++/* Define if malloc should use Transparent Huge Pages by default on
> ++   targets which define DEFAULT_THP_PAGESIZE.  */
> ++#undef USE_MALLOC_DEFAULT_THP
> ++
> + /* Define if _Unwind_Find_FDE should be exported from glibc.  */
> + #undef  EXPORT_UNWIND_FIND_FDE
> +
> +diff --git a/configure b/configure
> +index 0cd2269859c..d4c8aee085d 100755
> +--- a/configure
> ++++ b/configure
> +@@ -820,6 +820,7 @@ enable_pt_chown
> + enable_mathvec
> + enable_cet
> + enable_scv
> ++enable_malloc_default_thp
> + enable_fortify_source
> + enable_sframe
> + with_cpu
> +@@ -1503,6 +1504,10 @@ Optional Features:
> +                           (CET), x86 only
> +   --disable-scv           syscalls will not use scv instruction, even if the
> +                           kernel supports it, powerpc only
> ++  --disable-malloc-default-thp
> ++                          malloc will not use Transparent Huge Pages by
> ++                          default on targets which enable them,
> ++                          glibc.malloc.hugetlb=1 can still enable them
> +   --enable-fortify-source[=1|2|3]
> +                           Use -D_FORTIFY_SOURCE=[1|2|3] to control code
> +                           hardening, defaults to highest possible value
> +@@ -4872,6 +4877,22 @@ then :
> +
> + fi
> +
> ++# Check whether --enable-malloc-default-thp was given.
> ++if test ${enable_malloc_default_thp+y}
> ++then :
> ++  enableval=$enable_malloc_default_thp; use_malloc_default_thp=$enableval
> ++else case e in #(
> ++  e) use_malloc_default_thp=yes ;;
> ++esac
> ++fi
> ++
> ++
> ++if test "$use_malloc_default_thp" != "no"
> ++then :
> ++  printf "%s\n" "#define USE_MALLOC_DEFAULT_THP 1" >>confdefs.h
> ++
> ++fi
> ++
> + # Check whether --enable-fortify-source was given.
> + if test ${enable_fortify_source+y}
> + then :
> +diff --git a/configure.ac b/configure.ac
> +index 3e4a601c01f..941babaefd0 100644
> +--- a/configure.ac
> ++++ b/configure.ac
> +@@ -429,6 +429,14 @@ AC_ARG_ENABLE([scv],
> +
> + AS_IF([[test "$use_scv" != "no"]],[AC_DEFINE(USE_PPC_SCV)])
> +
> ++AC_ARG_ENABLE([malloc-default-thp],
> ++	      AS_HELP_STRING([--disable-malloc-default-thp],
> ++			     [malloc will not use Transparent Huge Pages by default on targets which enable them, glibc.malloc.hugetlb=1 can still enable them]),
> ++	      [use_malloc_default_thp=$enableval],
> ++	      [use_malloc_default_thp=yes])
> ++
> ++AS_IF([[test "$use_malloc_default_thp" != "no"]],[AC_DEFINE(USE_MALLOC_DEFAULT_THP)])
> ++
> + dnl Build glibc with _FORTIFY_SOURCE
> + AC_ARG_ENABLE(fortify-source,
> +               AS_HELP_STRING([--enable-fortify-source@<:@=1|2|3@:>@],
> +diff --git a/manual/install.texi b/manual/install.texi
> +index 073cda05309..0a6534e3b35 100644
> +--- a/manual/install.texi
> ++++ b/manual/install.texi
> +@@ -280,6 +280,14 @@ C++ libraries.
> + Disable using @code{scv} instruction for syscalls. All syscalls will use
> + @code{sc} instead, even if the kernel supports @code{scv}. PowerPC only.
> +
> ++@item --disable-malloc-default-thp
> ++Do not make @code{malloc} use Transparent Huge Pages by default.  This
> ++restores the behavior of @code{glibc.malloc.hugetlb=0} as the default,
> ++which can reduce memory usage on systems with limited memory.  Huge pages
> ++can still be enabled at run time by setting the @code{glibc.malloc.hugetlb}
> ++tunable to @code{1}.  This only affects targets which use Transparent
> ++Huge Pages in @code{malloc} by default, currently AArch64.
> ++
> + @item --build=@var{build-system}
> + @itemx --host=@var{host-system}
> + These options are for cross-compiling.  If you specify both options and
> +diff --git a/sysdeps/generic/malloc-hugepages.h b/sysdeps/generic/malloc-hugepages.h
> +index ab2690f7b8a..23a4cdd5bce 100644
> +--- a/sysdeps/generic/malloc-hugepages.h
> ++++ b/sysdeps/generic/malloc-hugepages.h
> +@@ -41,6 +41,10 @@ enum malloc_thp_mode_t __malloc_thp_mode (void) attribute_hidden;
> + void __malloc_hugepage_config (size_t requested, size_t *pagesize, int *flags)
> +      attribute_hidden;
> +
> ++#ifndef USE_MALLOC_DEFAULT_THP
> ++# undef DEFAULT_THP_PAGESIZE
> ++#endif
> ++
> + #ifndef DEFAULT_THP_PAGESIZE
> + # define DEFAULT_THP_PAGESIZE	0
> + #endif
> +diff --git a/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h b/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h
> +index 2204112e4e5..27eef7ecca6 100644
> +--- a/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h
> ++++ b/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h
> +@@ -16,6 +16,13 @@
> +    License along with the GNU C Library; see the file COPYING.LIB.  If
> +    not, see<https://www.gnu.org/licenses/>.  */
> +
> ++#ifndef _LINUX_AARCH64_MALLOC_HUGEPAGES_H
> ++#define _LINUX_AARCH64_MALLOC_HUGEPAGES_H
> ++
> ++/* Only define this on the first inclusion, the generic malloc-hugepages.h may
> ++   undefine it if glibc is configured with --disable-malloc-default-thp.  */
> + #define DEFAULT_THP_PAGESIZE	(1UL << 21)
> +
> + #include_next <malloc-hugepages.h>
> ++
> ++#endif
> diff --git a/meta/recipes-core/glibc/glibc_2.43.bb b/meta/recipes-core/glibc/glibc_2.43.bb
> index c962171cf3..1f48ab77f5 100644
> --- a/meta/recipes-core/glibc/glibc_2.43.bb
> +++ b/meta/recipes-core/glibc/glibc_2.43.bb
> @@ -60,6 +60,7 @@ SRC_URI =  "${GLIBC_GIT_URI};branch=${SRCBRANCH};name=glibc \
>              file://0020-fix-create-thread-failed-in-unprivileged-process-BZ-.patch \
>              file://0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch \
>              file://0022-Propagate-ffile-prefix-map-from-CFLAGS-to-ASFLAGS.patch \
> +file://0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch \
>   "
>   B = "${WORKDIR}/build-${TARGET_SYS}"
>   
> @@ -97,6 +98,12 @@ PACKAGECONFIG ??= "nscd memory-tagging"
>   PACKAGECONFIG[nscd] = "--enable-nscd,--disable-nscd"
>   PACKAGECONFIG[memory-tagging] = "--enable-memory-tagging,--disable-memory-tagging"
>   
> +# Since glibc 2.43 malloc defaults to 2MB Transparent Huge Pages on aarch64,
> +# which considerably increases memory usage on embedded systems
> +# (https://bugzilla.yoctoproject.org/show_bug.cgi?id=16490). Keep it disabled
> +# by default, THP can still be enabled at run time with glibc.malloc.hugetlb=1
> +PACKAGECONFIG[malloc-default-thp] = "--enable-malloc-default-thp,--disable-malloc-default-thp"
> +
>   do_patch:append() {
>       bb.build.exec_func('do_fix_readlib_c', d)
>   }
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#250811):https://lists.openembedded.org/g/openembedded-core/message/250811
> Mute This Topic:https://lists.openembedded.org/mt/122368919/3616765
> Group Owner:openembedded-core+owner@lists.openembedded.org
> Unsubscribe:https://lists.openembedded.org/g/openembedded-core/unsub [randy.macleod@windriver.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>

-- 
# Randy MacLeod
# Wind River Linux

--------------LcjX0kQPD10PvXNajlUWnq0F
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <head>

    
  </head>
  <body>
    <div class="moz-cite-prefix">Yoann,&nbsp;<br>
      <br>
      I don't see this in:<br>
      &nbsp;
<a class="moz-txt-link-freetext" href="https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-next">https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-next</a><br>
      &nbsp;
<a class="moz-txt-link-freetext" href="https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-nut">https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-nut</a><br>
      &nbsp;
<a class="moz-txt-link-freetext" href="https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-review">https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-review</a><br>
      <br>
      and I don't see a reply the patch on this list.<br>
      <br>
      Did you miss it ?<br>
      <br>
      ../Randy<br>
      <br>
      On 2026-11-20 11:07, Etienne Cordonnier via openembedded-core
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261120160746.314-1-ecordonnier@snap.com">
      <pre wrap="" class="moz-quote-pre">From: Etienne Cordonnier <a class="moz-txt-link-rfc2396E" href="mailto:ecordonnier@snap.com">&lt;ecordonnier@snap.com&gt;</a>

Since glibc 2.43 malloc on aarch64 defaults to glibc.malloc.hugetlb=1
with a 2MB THP size, which considerably increases memory usage on
embedded systems (an aarch64 system went from 465 MiB to 1105 MiB
AnonPages at idle and started swapping).

The default is a compile-time constant in glibc and GLIBC_TUNABLES does
not reach AT_SECURE programs. Add a configure option to glibc to disable
the default and wire it up as the malloc-default-thp PACKAGECONFIG, off
by default to get the pre-2.43 behavior. THP can still be enabled at run
time with glibc.malloc.hugetlb=1.

Backported to wrynose (glibc 2.43): the glibc patch is the 2.43 backport
of the upstream submission, using the pre-refactor malloc-hugepages.h.

[YOCTO #16490]

Signed-off-by: Khem Raj <a class="moz-txt-link-rfc2396E" href="mailto:khem.raj@oss.qualcomm.com">&lt;khem.raj@oss.qualcomm.com&gt;</a>
Tested-by: Etienne Cordonnier <a class="moz-txt-link-rfc2396E" href="mailto:ecordonnier@snap.com">&lt;ecordonnier@snap.com&gt;</a>
(cherry picked from commit 766b888b41243980b811e848b40fb09894995ea7)
AI-Generated: Uses Claude Code
Signed-off-by: Etienne Cordonnier <a class="moz-txt-link-rfc2396E" href="mailto:ecordonnier@snap.com">&lt;ecordonnier@snap.com&gt;</a>
---
 ...le-malloc-default-thp-configure-opti.patch | 189 ++++++++++++++++++
 meta/recipes-core/glibc/glibc_2.43.bb         |   7 +
 2 files changed, 196 insertions(+)
 create mode 100644 meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch

diff --git a/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch b/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch
new file mode 100644
index 0000000000..9731dc08fd
--- /dev/null
+++ b/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch
@@ -0,0 +1,189 @@
+From f9f37cf138a539263b48e2a6fbe53dce95fe6244 Mon Sep 17 00:00:00 2001
+From: Khem Raj <a class="moz-txt-link-rfc2396E" href="mailto:raj.khem@gmail.com">&lt;raj.khem@gmail.com&gt;</a>
+Date: Sat, 14 Nov 2026 21:11:13 +0100
+Subject: [PATCH] malloc: Add --disable-malloc-default-thp configure option
+
+Since glibc 2.43, malloc on aarch64 defaults to glibc.malloc.hugetlb=1
+with a 2MB THP size and also applies MADV_HUGEPAGE to thread arenas.  On
+memory constrained embedded systems this significantly increases the
+resident memory of every process (BZ #34081).
+
+Add a configure option, --disable-malloc-default-thp, which makes the
+generic malloc-hugepages.h override any target definition of
+DEFAULT_THP_PAGESIZE with 0.  The aarch64 header gets an include guard
+so it cannot redefine DEFAULT_THP_PAGESIZE after the generic header has
+undefined it.  This gives the pre-2.43 behavior (glibc.malloc.hugetlb
+defaults to 0, THP can still be enabled at run time with
+glibc.malloc.hugetlb=1).  The default is unchanged.
+
+Upstream-Status: Submitted [<a class="moz-txt-link-freetext" href="https://github.com/kraj/glibc/commit/f42cbe83a44f816cd1780516d738a8681044e9d7">https://github.com/kraj/glibc/commit/f42cbe83a44f816cd1780516d738a8681044e9d7</a>]
+
+Backported to glibc 2.43 (pre &quot;hugepages abstraction&quot; refactor): the
+sysdeps hunks apply to sysdeps/generic/malloc-hugepages.h and
+sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h using
+DEFAULT_THP_PAGESIZE instead of MALLOC_DEFAULT_THP_PAGESIZE, and the
+manual/tunables.texi hunk is dropped.  Functional change is identical.
+
+Signed-off-by: Khem Raj <a class="moz-txt-link-rfc2396E" href="mailto:raj.khem@gmail.com">&lt;raj.khem@gmail.com&gt;</a>
+---
+ INSTALL                                       |  9 ++++++++
+ config.h.in                                   |  4 ++++
+ configure                                     | 21 +++++++++++++++++++
+ configure.ac                                  |  8 +++++++
+ manual/install.texi                           |  8 +++++++
+ sysdeps/generic/malloc-hugepages.h            |  4 ++++
+ .../sysv/linux/aarch64/malloc-hugepages.h     |  7 +++++++
+ 7 files changed, 61 insertions(+)
+
+diff --git a/INSTALL b/INSTALL
+index 4174c9661fa..b1388784076 100644
+--- a/INSTALL
++++ b/INSTALL
+@@ -250,6 +250,15 @@ passed to 'configure'.  For example:
+      Disable using 'scv' instruction for syscalls.  All syscalls will
+      use 'sc' instead, even if the kernel supports 'scv'.  PowerPC only.
+ 
++'--disable-malloc-default-thp'
++     Do not make 'malloc' use Transparent Huge Pages by default.  This
++     restores the behavior of 'glibc.malloc.hugetlb=0' as the default,
++     which can reduce memory usage on systems with limited memory.  Huge
++     pages can still be enabled at run time by setting the
++     'glibc.malloc.hugetlb' tunable to '1'.  This only affects targets
++     which use Transparent Huge Pages in 'malloc' by default, currently
++     AArch64.
++
+ '--build=BUILD-SYSTEM'
+ '--host=HOST-SYSTEM'
+      These options are for cross-compiling.  If you specify both options
+diff --git a/config.h.in b/config.h.in
+index 2cd8c90eb66..74b1a2824c7 100644
+--- a/config.h.in
++++ b/config.h.in
+@@ -29,6 +29,10 @@
+ /* On powerpc*, define if scv should be used for syscalls (when available).  */
+ #undef USE_PPC_SCV
+ 
++/* Define if malloc should use Transparent Huge Pages by default on
++   targets which define DEFAULT_THP_PAGESIZE.  */
++#undef USE_MALLOC_DEFAULT_THP
++
+ /* Define if _Unwind_Find_FDE should be exported from glibc.  */
+ #undef  EXPORT_UNWIND_FIND_FDE
+ 
+diff --git a/configure b/configure
+index 0cd2269859c..d4c8aee085d 100755
+--- a/configure
++++ b/configure
+@@ -820,6 +820,7 @@ enable_pt_chown
+ enable_mathvec
+ enable_cet
+ enable_scv
++enable_malloc_default_thp
+ enable_fortify_source
+ enable_sframe
+ with_cpu
+@@ -1503,6 +1504,10 @@ Optional Features:
+                           (CET), x86 only
+   --disable-scv           syscalls will not use scv instruction, even if the
+                           kernel supports it, powerpc only
++  --disable-malloc-default-thp
++                          malloc will not use Transparent Huge Pages by
++                          default on targets which enable them,
++                          glibc.malloc.hugetlb=1 can still enable them
+   --enable-fortify-source[=1|2|3]
+                           Use -D_FORTIFY_SOURCE=[1|2|3] to control code
+                           hardening, defaults to highest possible value
+@@ -4872,6 +4877,22 @@ then :
+ 
+ fi
+ 
++# Check whether --enable-malloc-default-thp was given.
++if test ${enable_malloc_default_thp+y}
++then :
++  enableval=$enable_malloc_default_thp; use_malloc_default_thp=$enableval
++else case e in #(
++  e) use_malloc_default_thp=yes ;;
++esac
++fi
++
++
++if test &quot;$use_malloc_default_thp&quot; != &quot;no&quot;
++then :
++  printf &quot;%s\n&quot; &quot;#define USE_MALLOC_DEFAULT_THP 1&quot; &gt;&gt;confdefs.h
++
++fi
++
+ # Check whether --enable-fortify-source was given.
+ if test ${enable_fortify_source+y}
+ then :
+diff --git a/configure.ac b/configure.ac
+index 3e4a601c01f..941babaefd0 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -429,6 +429,14 @@ AC_ARG_ENABLE([scv],
+ 
+ AS_IF([[test &quot;$use_scv&quot; != &quot;no&quot;]],[AC_DEFINE(USE_PPC_SCV)])
+ 
++AC_ARG_ENABLE([malloc-default-thp],
++	      AS_HELP_STRING([--disable-malloc-default-thp],
++			     [malloc will not use Transparent Huge Pages by default on targets which enable them, glibc.malloc.hugetlb=1 can still enable them]),
++	      [use_malloc_default_thp=$enableval],
++	      [use_malloc_default_thp=yes])
++
++AS_IF([[test &quot;$use_malloc_default_thp&quot; != &quot;no&quot;]],[AC_DEFINE(USE_MALLOC_DEFAULT_THP)])
++
+ dnl Build glibc with _FORTIFY_SOURCE
+ AC_ARG_ENABLE(fortify-source,
+               AS_HELP_STRING([--enable-fortify-source@&lt;:@=1|2|3@:&gt;@],
+diff --git a/manual/install.texi b/manual/install.texi
+index 073cda05309..0a6534e3b35 100644
+--- a/manual/install.texi
++++ b/manual/install.texi
+@@ -280,6 +280,14 @@ C++ libraries.
+ Disable using @code{scv} instruction for syscalls. All syscalls will use
+ @code{sc} instead, even if the kernel supports @code{scv}. PowerPC only.
+ 
++@item --disable-malloc-default-thp
++Do not make @code{malloc} use Transparent Huge Pages by default.  This
++restores the behavior of @code{glibc.malloc.hugetlb=0} as the default,
++which can reduce memory usage on systems with limited memory.  Huge pages
++can still be enabled at run time by setting the @code{glibc.malloc.hugetlb}
++tunable to @code{1}.  This only affects targets which use Transparent
++Huge Pages in @code{malloc} by default, currently AArch64.
++
+ @item --build=@var{build-system}
+ @itemx --host=@var{host-system}
+ These options are for cross-compiling.  If you specify both options and
+diff --git a/sysdeps/generic/malloc-hugepages.h b/sysdeps/generic/malloc-hugepages.h
+index ab2690f7b8a..23a4cdd5bce 100644
+--- a/sysdeps/generic/malloc-hugepages.h
++++ b/sysdeps/generic/malloc-hugepages.h
+@@ -41,6 +41,10 @@ enum malloc_thp_mode_t __malloc_thp_mode (void) attribute_hidden;
+ void __malloc_hugepage_config (size_t requested, size_t *pagesize, int *flags)
+      attribute_hidden;
+ 
++#ifndef USE_MALLOC_DEFAULT_THP
++# undef DEFAULT_THP_PAGESIZE
++#endif
++
+ #ifndef DEFAULT_THP_PAGESIZE
+ # define DEFAULT_THP_PAGESIZE	0
+ #endif
+diff --git a/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h b/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h
+index 2204112e4e5..27eef7ecca6 100644
+--- a/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h
++++ b/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h
+@@ -16,6 +16,13 @@
+    License along with the GNU C Library; see the file COPYING.LIB.  If
+    not, see <a class="moz-txt-link-rfc2396E" href="https://www.gnu.org/licenses/">&lt;https://www.gnu.org/licenses/&gt;</a>.  */
+ 
++#ifndef _LINUX_AARCH64_MALLOC_HUGEPAGES_H
++#define _LINUX_AARCH64_MALLOC_HUGEPAGES_H
++
++/* Only define this on the first inclusion, the generic malloc-hugepages.h may
++   undefine it if glibc is configured with --disable-malloc-default-thp.  */
+ #define DEFAULT_THP_PAGESIZE	(1UL &lt;&lt; 21)
+ 
+ #include_next &lt;malloc-hugepages.h&gt;
++
++#endif
diff --git a/meta/recipes-core/glibc/glibc_2.43.bb b/meta/recipes-core/glibc/glibc_2.43.bb
index c962171cf3..1f48ab77f5 100644
--- a/meta/recipes-core/glibc/glibc_2.43.bb
+++ b/meta/recipes-core/glibc/glibc_2.43.bb
@@ -60,6 +60,7 @@ SRC_URI =  &quot;${GLIBC_GIT_URI};branch=${SRCBRANCH};name=glibc \
            <a class="moz-txt-link-freetext" href="file://0020-fix-create-thread-failed-in-unprivileged-process-BZ-.patch">file://0020-fix-create-thread-failed-in-unprivileged-process-BZ-.patch</a> \
            <a class="moz-txt-link-freetext" href="file://0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch">file://0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch</a> \
            <a class="moz-txt-link-freetext" href="file://0022-Propagate-ffile-prefix-map-from-CFLAGS-to-ASFLAGS.patch">file://0022-Propagate-ffile-prefix-map-from-CFLAGS-to-ASFLAGS.patch</a> \
+           <a class="moz-txt-link-freetext" href="file://0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch">file://0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch</a> \
 &quot;
 B = &quot;${WORKDIR}/build-${TARGET_SYS}&quot;
 
@@ -97,6 +98,12 @@ PACKAGECONFIG ??= &quot;nscd memory-tagging&quot;
 PACKAGECONFIG[nscd] = &quot;--enable-nscd,--disable-nscd&quot;
 PACKAGECONFIG[memory-tagging] = &quot;--enable-memory-tagging,--disable-memory-tagging&quot;
 
+# Since glibc 2.43 malloc defaults to 2MB Transparent Huge Pages on aarch64,
+# which considerably increases memory usage on embedded systems
+# (<a class="moz-txt-link-freetext" href="https://bugzilla.yoctoproject.org/show_bug.cgi?id=16490">https://bugzilla.yoctoproject.org/show_bug.cgi?id=16490</a>). Keep it disabled
+# by default, THP can still be enabled at run time with glibc.malloc.hugetlb=1
+PACKAGECONFIG[malloc-default-thp] = &quot;--enable-malloc-default-thp,--disable-malloc-default-thp&quot;
+
 do_patch:append() {
     bb.build.exec_func('do_fix_readlib_c', d)
 }
</pre>
      <br>
      <fieldset class="moz-mime-attachment-header"></fieldset>
      <pre wrap="" class="moz-quote-pre">-=-=-=-=-=-=-=-=-=-=-=-
Links: You receive all messages sent to this group.
View/Reply Online (#250811): <a class="moz-txt-link-freetext" href="https://lists.openembedded.org/g/openembedded-core/message/250811">https://lists.openembedded.org/g/openembedded-core/message/250811</a>
Mute This Topic: <a class="moz-txt-link-freetext" href="https://lists.openembedded.org/mt/122368919/3616765">https://lists.openembedded.org/mt/122368919/3616765</a>
Group Owner: <a class="moz-txt-link-abbreviated" href="mailto:openembedded-core+owner@lists.openembedded.org">openembedded-core+owner@lists.openembedded.org</a>
Unsubscribe: <a class="moz-txt-link-freetext" href="https://lists.openembedded.org/g/openembedded-core/unsub">https://lists.openembedded.org/g/openembedded-core/unsub</a> [<a class="moz-txt-link-abbreviated" href="mailto:randy.macleod@windriver.com">randy.macleod@windriver.com</a>]
-=-=-=-=-=-=-=-=-=-=-=-

</pre>
    </blockquote>
    <p><br>
    </p>
    <pre class="moz-signature" cols="72">-- 
# Randy MacLeod
# Wind River Linux</pre>
  </body>
</html>

--------------LcjX0kQPD10PvXNajlUWnq0F--
