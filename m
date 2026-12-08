Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1515.1796751537434051387
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 09:38:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=icBO6HO3;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68021ce63b=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HN10J3980573
	for <openembedded-core@lists.openembedded.org>; Tue, 8 Dec 2026 17:38:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=uBPJ0OPjoYAywt69mpKwOLhPa6WokbhbDqNnYo2XqPQ=; b=
	icBO6HO3e+rC2tyH44Mq4uJztJR9UCEfj5gDK5kUvZuZCFyhOyyOTkyefRbctLV8
	HChL6Big1+MfWFLW7nXXieD+UYfktHzjfIGBKi8WxAj8UcBkGWP+CpVThJbsCrMf
	55KKDG5vuuhrIMFEdkpysaUGleYjYQhevufQCzZyJ7l4yJyZft4VUQ9PL+ML/aqL
	huctbGBUsJ101r65oeLUkpEJwc/MA3SFvOCiiDSqe/WlKBjHJ0ufIehJ1MOeVbqX
	q44lDgfRqRqnv8ssmxlyxqpYKok30oNSTxzHAdWZixVEqZONC+IPUp9tvrfnJ6co
	oudQrK+0r8U9MYjhwGM9qQ==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022113.outbound.protection.outlook.com [40.107.200.113])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jc7tvvxc5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 17:38:55 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UcAvgLG/Yg9svx9RHPOTuInBu2DpU9mNWCnP22GlOcOHKvJ3Ud6HsZSWs9YtI2caxOtpzrQBILnPqI88tUPrS5OOYQfE8mLhYgZ1JbdDpg/Mff63O1ch7gAXND7/p6aIlAqp/oL2Pnu9JrvKuPtjdQGY8M0xm5w85Deox3H57Gu35V/1vW2V0P1giy2wI2OJrgcsPGybIKpp5QJnoLl5XW4TrTISquu8DPJSCd64CcNdJgF6NvQt3JAVIHWykEM3cYKudYkwQ9pMZpHzp9/OHwY/lLwk3css6X13ibzaVHm7zcFsBj4z40mLXam7dKzfSOdc1XKBU8QNP1MH3g44vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uBPJ0OPjoYAywt69mpKwOLhPa6WokbhbDqNnYo2XqPQ=;
 b=YgARtsKEWpwC5ggu3iP1wAgF+cl7XFn8XJ8aPy1DBtdaRg8fpHjU76p+6LSZJFcwSt6c4rBJhgqMMaa/uRosp8/blAv41ohBTQuHr0m3IzEeGp2hIDWRY0RHs6cf1O8YLJ6fbcpTKRHGDr8HYTTMQVZ6hdp04xGrlst9PsgMGSl5poDtlNzS9ewpPUA10QGvllNutvAWAWIJH/aWJKfr3eWjHpmmwGMyiQ3AC00c1sLKDJntImHJFENPV+ftoXD0Oeic6l3jys4dNcVihogVKauk7xPnzBuCj9Id0On1nlHwCEyiiU2dszFTLANPwX0unZm850xP+WXd+7iuXFv8OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by DS7PR11MB6101.namprd11.prod.outlook.com
 (2603:10b6:8:86::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:38:52 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:38:52 +0000
Message-ID: <8dc25e9e-a929-4a7a-b547-69f77e23539a@windriver.com>
Date: Tue, 8 Dec 2026 23:08:46 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [wrynose][PATCH] gcc: Fix for CVE-2026-115456
To: Bastien Jauny <bastien.jauny@smile.fr>,
        openembedded-core@lists.openembedded.org
Cc: Sundeep.Kokkonda@windriver.com
References: <20261124082639.4060759-1-Harish.Sadineni@windriver.com>
 <DNFG8I407IB8.16T9S3XE231CO@smile.fr>
Content-Language: en-US
From: Harish Sadineni <Harish.Sadineni@windriver.com>
In-Reply-To: <DNFG8I407IB8.16T9S3XE231CO@smile.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN2PR01CA0047.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:22::22) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|DS7PR11MB6101:EE_
X-MS-Office365-Filtering-Correlation-Id: cfa2b40a-d61a-44ea-5c08-08df55521fd3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|10070799003|1800799024|376014|10067099003|261102123227099003|56012099006|261009223027099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: aOvL6KVaLi2RLu3gqgvVXurzKS0PaK4/F6T7SqGTraDDx5vY9xbQzvV2loNiBUlhmlc30H60mRDDQ9wz8Q8EXEjJfwUwXa4wZvvfk8Xi2powojCEp7HZSQtUwlYdlvw5P4A6/hbRoYwdG2G7h7mrpeNe809VwmhByqBqXmssSsr6CEWspm3aHAXdtP+Y5lCZFmmrPFsi2/+xdwhpY9gYuaaAJtiOl88s+6g0KjSVftq5YKNX+rx9wirwb7Ei0jv3lHsNIzwdsQNve/45xBxmfAjgtdJOJ2Y6NSGy9ZAokQ783CRtbIWA5kw3CV7Jy/1pgZ/m77cFE41MqGUtjOVnScaxfUjUB3FdZrhBug7fOaJtnuCwUkPDmI9Zog2LtJjz+IjssrCPwgn8MKXeQ++fohF3zL+ScFftoNfVA05aqNrpmKIl3iOUu3CEGrxFf06pLQsBxRbO7IKOx0HOOjyqKyY007KFREne20SxbrUgGIFc6c2xt5obkJc/7Y7qDQp7Gcgbh9Xs/q+4VOOFLiVADl5bL+LeLvA4jMsxZ1aNsYVLN4AYNuiGa6l9cAEwuxpD8H3T7XqVUaHFJUPU8ubf1bigGmzprjjqSaJiR8yvGQk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(10070799003)(1800799024)(376014)(10067099003)(261102123227099003)(56012099006)(261009223027099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YkxSUSt4bzJGU3FKTUMxSTF5dU1KbU1xby9tcTBYMXkwL1VVQ0g3U2tCNGZY?=
 =?utf-8?B?Q1ZqOEpLc2RPcHhFQlpMYzArWXdRNG1FbGxZUFY0NTdmcmZDVnlDSjhSaTM3?=
 =?utf-8?B?K2UxOHplTGpwdnNBaFdOaHdlc3RiU1NZZmpYMFV4SEVyRXpCNnp3d014RXdF?=
 =?utf-8?B?R2VUeE5ZYUZxMUk3dEhOcHdxZEltVXNzcGJ3bjdZS3kwZENtRVc3Y3EvZldy?=
 =?utf-8?B?OHNFYW5wRjJ6QmJSakpSaGxlSFlWaDgrSWZXcGlLL3EvNkxsZStxazB4ZUdl?=
 =?utf-8?B?SmhsRnZ6ZjI5TTA5ck0xRDgvcFc4QzJ5WHNVdVBsNWJ6R0tqZjhJZGRRRGdt?=
 =?utf-8?B?bFhWZld2UE5kUUlVdWtJRG5QNG50d3B6QS84Wmp2S0dXbXNyYjgrcUtmYW9q?=
 =?utf-8?B?UTlISGtUSHZTTnhMN1RsOWR0dENFSndmWm1aTmFCa2RCcVJUUmJibUhBTkJx?=
 =?utf-8?B?b2ZBRy9uTWRwTmtldS96dzJQZGQ3MFlHRmlmT0l6bDRCTmxkb2lRZEJaRHhm?=
 =?utf-8?B?ZGhsVFVpcnlVN0xVSkJ6MGk1ODJ6UWFwWU01SUxET3laaWVuVXZkQU5JR2tB?=
 =?utf-8?B?b1JPMlZDNlRWaFBUMTFscUJ1RVl0T01aQ2g2NGpnTHBsR1VXMGdOK0srcDV3?=
 =?utf-8?B?TUxUMTBVZXBNcHRFZG1CREpwZWNsR1I2Ym1QdnRoTVArTTFZQ0JzY0w1VVBB?=
 =?utf-8?B?WkhLZHI5S1Vkdjg1SkFEWmFlMXo2TTRNdnpRem8vcFdHQ0Ewem5Sb0VlMFA2?=
 =?utf-8?B?dlNnVm9UelBoWlpPQXFaa3dUK0RNaHg2SEt3VGpDeHFkOHlqY0ZFNlNWQk43?=
 =?utf-8?B?bTAxNE9NOEwrK2hKWkZKYlpjTjZBbHRodXl5VjM4T2RXeDJDeDZUd3FSaEhr?=
 =?utf-8?B?d0d5SlFjTjVySTY0dDJuMUpTWEpHT1JvSXU1alJPYzluM3hKdjQ2MnU3N1hX?=
 =?utf-8?B?eUZIK1dEVGFXQUVZb1VHdGswcTB3VFF5ckVPOC8raFVmemMxMEN2VWIvYnVr?=
 =?utf-8?B?amRZZXByUzVmbE5HVFREVjdNdFNwR2t2cjRFUWZqenVpM1AvamcyS3VnS1gz?=
 =?utf-8?B?YW5qOUl0dHByOFBQaFBqMzNSaEIvTVNYREFVRTlzOVp0d0IzQm5VQkZJOVFa?=
 =?utf-8?B?NlZPNUtKUUlhTXBnL2tnMkdjWG5aTHBteVMvK1lrZmphamE4blplQlVQOHlp?=
 =?utf-8?B?QWVTOHNjOXFObGhBV1lVQVZXU3kwQW40Yy9oemNDRTlRTU1US3NBbEwxU2ZL?=
 =?utf-8?B?VnR0TVcwUkxPaUF3M1lTdW5nUU84K0tPdVVaQ2dSQjA0M2dmQ0RQM0ZqTmR2?=
 =?utf-8?B?TFVndFk4c094azdxTm50YmZ1TWtpbnhyVzVqNzBNOFVPSEM0dnZqZDg2dEdR?=
 =?utf-8?B?aDhaTEVzQVZnMW5GSWpjVlFIczV4ckk3WlVWMzN5MTZ0Z3JVMWp1ZkxJcVpx?=
 =?utf-8?B?a2R2VFpNQ3RDUkZEV3M3SythTUZ2M04vZkhXSXN1eWx1VDF0SGpDamtXVDRl?=
 =?utf-8?B?ZHdsM0wxUXhRQVgyRy9LN3p1KzVtQW9ZQ3FwLytTTmhvMmw1WkxTNzhtZmdl?=
 =?utf-8?B?ZitVdHYrd09LOUFWSlZERmlnYzM2dWd0U0JUK2Ftd0NpTTdXKzVJWEhvR3dE?=
 =?utf-8?B?cHp3UXY5ZWl4dnFmL05KRHJtc0JUN3R0SHFrVElVVENrTFlBelVkSGlDYkNo?=
 =?utf-8?B?M2VMbGt5eWlLU0pjNWJoM0VCRFdwQzlnQjBUN2FoUXcybEMxZkFERE9TclRw?=
 =?utf-8?B?VDFtcjYzazNOUzEvZExraTVZbHV0MWVUOXNOMi9mVWVLM3BLMmpnWFh3NEpC?=
 =?utf-8?B?R2V2RmpMdzlHL2NEa0xweGFMOWgyUEF1eUs3d2pCTWVicHZDZ283d29IZzN2?=
 =?utf-8?B?TW1ETmkxaEtUZ2tsT1htNjJJaE9TeTJTUE5TZkNQRVQzeU5pTkFrRFg3aFY2?=
 =?utf-8?B?algvSzgzRUVqVk5FREJoYTNITCszcFdRN0xYVmh0aDVrNysvbHZyYWZjeFpw?=
 =?utf-8?B?TEZjWEdsU0RrejZTRjJPMkQwZDFXL0tBTGxvNjBJZlpyY21PZGNROXpQbDFx?=
 =?utf-8?B?SUU1MHgrY2N5Zy9aU0VVaXBpSmUzLzVOT2NjYUxVWnJ6eTZqSkxyOTZDSldm?=
 =?utf-8?B?Qnl6eXFOekYrcmluS3Y1MS9jMk9HUHlCR3Y4WHM5WEtrd3U3endYYUl6MUcv?=
 =?utf-8?B?M0VZMGE1dmVxRmxGTFJjd0xuSU5reXRDOS9HbHJ3OUg5T2hwc3d1TS9ZZXVz?=
 =?utf-8?B?SEJXaGdVSlloenFIRGN3Y0FnOEZyakxWN2ljcUpyZEFnRnZObHNGOHFENklW?=
 =?utf-8?B?YW9XUXRtSHlFakQ5cnRBWVNZYUdhcnc4enVSakNqcWppelVjUTVCMXRFS1RD?=
 =?utf-8?Q?vmaNdmRvDU239e6n6mqRbFSwCYI1E74BHVq5z+8aV2v1j?=
X-MS-Exchange-AntiSpam-MessageData-1: DMB7QRV4cHYybrimvEpjk67dTW1NIUJmqF8=
X-Exchange-RoutingPolicyChecked: Yvm9bTHTsi26SMsL5TysPnqrTDY6WIFopxBiadRw/6PaIndp1KzfGKd1/5rYPeTvkIdUp5nBtyL3kGRSTmhKG+vLY6s5M6ULREq7WOTMfrXiDxZSF/vQeJ2sqM/2892kPZKSg/voHJlDHa6V6zikasMm6fxeLESaVeJkS1yck3yyRvrqVtfyyCm9nCHaciOpbtNcr/pHz6D7Dm6xkFx+LkOoe8NMT8nFKgYV9MDzpzuC/JbdCrL0DBUjJif2i2FtN8ddIdfE74nhZP8Q+xlJOHYuG0YZTX92LaeMjb9dZQrkbQ7fwoThh5MNXPq7ueAM3/SiDqm2u5GL1O/tizNj5Q==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cfa2b40a-d61a-44ea-5c08-08df55521fd3
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:38:52.3141
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PZz4wCCmngBkDuB8TJWZ6yH4S98kmsnR7EPl7Giw8+F6a3IPKDlbGx0BzKZrj3R98grVqppbDgqOgQ/+ou37inlXS71wjoWkf+Dgww8DfwY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6101
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX41Dpf6PIY+9I
 /DKkXH73iGcxE+jKRhjeSSLVoGQGxGrmDpAO9KWF6G5bVtlemwTvDtD5PRflbWmKWiYEURomzhe
 P/6hH3KK+tTInrhvLya2JG+MbXg9baP6pexVJ7fjfFKmW2QobW4j/06oOmzCcyDTCL2ZQV/Wznn
 2kB9b/7eV8Ttj8G+e5WvMwh3eUtSrrh4XZaDnYYHso9+rbis4hnNSWszxb3Fqc/hmekxaqM0dv8
 ba1TiVwHcUStG2uXdBROmPoJvpO6IUjE+w7AU5lA2jtPzHhvASQ3dcRNR4t57WElHS87qm3b+Mi
 lH+tObK9zRJFlWtrmZ2KoH+ZRJOUuzU77tJ45JFrXJrlBcojN2KTi8l5YrD9N35SgXV7WdjkMQk
 bhVmxyAjSTRae+S2jGHh/lOFXBLGZL1UPK6Xu1DSLckGmDuG8zO54DCouGL6hA2s6G16bOnzvF6
 cYfIZNDP8ZqMWPBNz+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX+3AAx5IksC4X
 m7SxuGIECtn7HzXR63Y62w5decegBJT8EWth7UXIJSonFBi8YkKuiwxtOkSDdf5or862y5Q8nfl
 ygiw8+ebsvDxoZ0Od9KPeXELq4khtgYU9oUAbGCVIU+EQSfQQ7sc
X-Proofpoint-ORIG-GUID: stUH8qDz6nKy15Zos5lFo_QLpTQsnPck
X-Authority-Analysis: v=2.4 cv=L5aI0OT8 c=1 sm=1 tr=0 ts=6b1840b0 cx=c_pps
 a=ypcO1grc5O9jTiuCy4hLbQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22
 a=PYnjg3YJAAAA:8 a=20KFwNOVAAAA:8 a=mDV3o1hIAAAA:8 a=xNf9USuDAAAA:8
 a=t7CeM3EgAAAA:8 a=KuZgF-8nznzu7ahPWccA:9 a=QEXdDO2ut3YA:10
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: SQCLJBuJdhbM2SuzwzZVQPWNvNjHtcmZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 clxscore=1015 bulkscore=0
 spamscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080063
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 17:39:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252300


On 08-12-2026 08:46 pm, Bastien Jauny wrote:
> CAUTION: This email comes from a non Wind River email account!
> Do not click links or open attachments unless you recognize the sender and know the content is safe.
>
> Hi Harish,
>
> On Tue Nov 24, 2026 at 9:26 AM CET, Sadineni, Harish via openembedded-core wrote:
>> From: Harish Sadineni <Harish.Sadineni@windriver.com>
>>
>> libstdc++: Fix std::from_chars to not read past end of input [PR127666]
>>
>> The bug report points out one out-of-bounds read and the second was
>> found by an LLM. The testcase was generated by an LLM. The code fixes
>> are artisanal handwritten code.
>>
>> References:
>> https://nvd.nist.gov/vuln/detail/cve-2026-115456
>> https://bugzilla.redhat.com/show_bug.cgi?id=2563044
>> https://gcc.gnu.org/cgit/gcc/commit/?id=816c1a39ca9b656ba2d001c7b6fa421ebe44b3a0
>>
>> Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
>> ---
>>   meta/recipes-devtools/gcc/gcc-15.3.inc        |   1 +
>>   .../gcc/gcc/0030-CVE-2026-115456.patch        | 141 ++++++++++++++++++
>>   2 files changed, 142 insertions(+)
>  From what I can see on the NVD report, wrynose version of gcc (15.3.0) is not
> affected by this CVE (versions up to 15.2.1 are though). Can you double check?
Hi Bastien,

I checked again, and gcc 15.3.0 is affected as well.

The "up to 15.2.1" range on NVD comes from Red Hat's CNA data. It refers 
to RHEL gcc-toolset rpm versions (e.g. fixed in 15.2.1-8.2.el10_3), 
which carry a backport.
It doesn't refer to upstream GCC releases.

Upstream, GCC 15.3 was released on 2026-06-12. The CVE was published on 
2026-10-30, and the fix went into releases/gcc-15 after that as commit 
816c1a39ca9b656ba2d001c7b6fa421ebe44b3a0. So the fix is not part of the 
15.3.0 release.

Debian's tracker shows the same thing. gcc-15 is only marked fixed from 
15.3.0-5, which includes Debian's backport of the fix:
https://security-tracker.debian.org/tracker/CVE-2026-115456

So I think we should carry the backport for gcc 15.3.0 in wrynose.

Thanks,
Harish

>
> Thanks,
> --
> Bastien Jauny
> Smile
