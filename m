Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34231.1796211887737885745
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 03:44:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=bG4ZOxYv;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6796927703=mandarmahesh.kamble@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26putO049662
	for <openembedded-core@lists.openembedded.org>; Wed, 2 Dec 2026 03:44:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=avjOdbCzIWor2R5lpYUUV86mjzs6+FkMIMuS4vacnOQ=; b=bG4ZOxYviiPc
	JxXYoJugDbpHnAEKQcClrseknkc2PAoD/Ibr6oAGivYTMi17pLZf3iKdfvXcFfia
	CXK6xv+hsST6Y3ylxMY7jZfu/A18ypwgJKSvwwHMaa1YRiuYMO4/94gXgwbOQzVv
	Hm2R3B6rsjPFCnAkZ3RfV08iUJu8xJhD46y3soxxyDLkatd3k71RydLDmpRt28wJ
	qjweFcAorxeVtR60m5AaXlH4Lu1noeMt9rXeFN/wvlA5I2q6EyDyXFxUDv+0Y2Ms
	0iWzegGcxwycHVv8+rhfF0uhbIYlWRyYyW8RhfsJsqjccxmcg+90jbFXcx9Ws4x9
	LlEO5GKMMQ==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11022077.outbound.protection.outlook.com [52.101.48.77])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u456ps1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 03:44:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r/SRySIg5rMHhl5JZ71H86ywo1tdHGKg4TLInx1dmZxka2NSxHHMGRKuvwNCfFE+ayuOiS4LCw9kvX2SbNZIq3TMEkcqRK7zAuMcCTbYnd9U6T6ASseTbXorUBb2nd5wFFx3pTYzvjWOAneUSjIND3IhgmEU6YfVClheUQqjxt8jUIT5AMBba32g3wFD/nFvkdgshO0Hr6yF32TNiGmQPGpDNAWt+aUIJWZRmtVNwzzoiQ6ANDIU23onxGc9V4gxn6gbGNP7AEyrxibmmPRMEA9kC1iTs/bf/7O4Q16mxJ0pu5doakPT4AztyPIk/tDR7byQ8B40jYgdcNaOZeZNvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=avjOdbCzIWor2R5lpYUUV86mjzs6+FkMIMuS4vacnOQ=;
 b=juy9O9cQuNvF8IUVvzROfmR7ZlNpO7UVwUGbt3xQDxlTbLA/AXsgkJG/X20dRGdJyBneVVGU8qymPzwjbZtHu4UHhtwODHoxqvbvJGNJM4mZq3DHoGPQDC0yteCldLXM/AYgUZLphYAkld1EAEkNzEFe+eF/REcIU1MeH2g6KqBWwE3WjuHeHIkcQTIYWd1UtNSuyngaLJLVWbJDU74M6McV4SunWpLqfxuhnUTp7JaEGRk3nQGbhfeFdxcjrvedy4FkobUNRqTppBTDN4LbYTYt7zShx8ejyJnHwWX9b50oR1wRvNicz8xTg5L39o5hcI3vwlDqoAfwwJsx2Bn+9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from BL0PR11MB3124.namprd11.prod.outlook.com (2603:10b6:208:30::10)
 by DM4PR11MB6041.namprd11.prod.outlook.com (2603:10b6:8:60::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:44:44 +0000
Received: from BL0PR11MB3124.namprd11.prod.outlook.com
 ([fe80::7bc9:aa5d:a164:da5b]) by BL0PR11MB3124.namprd11.prod.outlook.com
 ([fe80::7bc9:aa5d:a164:da5b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:44:44 +0000
From: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
To: openembedded-core@lists.openembedded.org, sumanth.gavini@windriver.com
Subject: [wrynose][PATCH 1/3] u-boot: Fix CVE-2025-70290
Date: Wed,  2 Dec 2026 17:14:14 +0530
Message-Id: <20261202114416.2749848-2-MandarMahesh.Kamble@windriver.com>
X-Mailer: git-send-email 2.35.5
In-Reply-To: <20261202114416.2749848-1-MandarMahesh.Kamble@windriver.com>
References: <20261202114416.2749848-1-MandarMahesh.Kamble@windriver.com>
Content-Type: text/plain; charset=UTF-8
X-ClientProxiedBy: SI1PR02CA0019.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::15) To BL0PR11MB3124.namprd11.prod.outlook.com
 (2603:10b6:208:30::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR11MB3124:EE_|DM4PR11MB6041:EE_
X-MS-Office365-Filtering-Correlation-Id: 091e0f40-b944-49ce-cf2f-08df5069a8de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|52116014|376014|366016|23010399003|11063799006|6133799003|18002099003|22082099003|13003099007|260925021311599003|10067099003|260925022911599003|260925021911599003|56012099006|261028144727099003|261102123227099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info: U0pT6seRY3agPAocNHPqByqAk5nNZ6jSfDgCDuXrz8bYh9domtqHE01C9iK4SWGeIyNYZAgTaemUDKvD75p4WNd9Lr2MmMu/HV6qP3tM0a1sQ4djV57G92xeSUJThsNypMt35ZYRuJWP3x53vABlQzXY4H2+ym/GLPMEbbMtBBnRUO7yGoPd9qIIj4J+yrQptZ8UinEF/0trUOK9l2gwkEMRf2XCS8SObPBhKizMnyAGITuoJtK9OLnj53TNyrznvxDDbjeYyJYBh+x0huZCMM61dMdWwH+BTGTs/JRC9MQyATRpBgoecPgEmQ+Tng3uDo1dWTzZ5fHYjqpv/XIbWbDCg8JAusc239r3Ked//aCkizle7rPKCOxc8GbzM15LArscN0RDMUumYoHU58XLWgLA3CDYUdDjYAuzFYDO+31WHgAjy688HPRBQkOqbKQtyk1g+iDGs+kP4F1pDNLMy1wqYc+kcAoxOd8Oaqh3VqEhXHtIWPSZ+4LCk/dhByxP3f12xmRkZOkmXQIr/a6Mm+EmHFy0K5hbh7PkHXAbvlVoo4inWcmPWTxFKUNShCKYOua5dgv5RzcPkwXdV3j4VfO/k0uGsUJ0BOmz6TjStz6/S9CkEW6xH9TmBhrzjy1W4zZSKTWPuTCTr/kRnWlQjEORcxb/yRoJMGWzDinubwI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR11MB3124.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(13003099007)(260925021311599003)(10067099003)(260925022911599003)(260925021911599003)(56012099006)(261028144727099003)(261102123227099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U1NDdzRFRUtibU9PRlVubUd0NFZodDlwSkp2WHlOVnIrY2t5WiszMTdRWHBo?=
 =?utf-8?B?d2F4aU9HUSs5aS93VzRYYXVBeUdHV1QvR3ZLaWZnemhOaGJyNmVEaUhER2pa?=
 =?utf-8?B?ZFZ2VExwT0UwUjZFU0dBVFJ6YlErZURJRXJBQXZZVnZPSTFVYkpycVNEMTRS?=
 =?utf-8?B?dkJ4VXNVUVJRbTlxSHNBc3RzcnJnaDhQQWFCU3FXWk9qZ29CUWZWOXVqZEt6?=
 =?utf-8?B?bkhBN2l3WDJBSWNzOWltNWZtb2N2S3YzSm1oSDVCZHA4QlNVZTBPWHRocWNN?=
 =?utf-8?B?Wm9OREZDTW9xa0tBa0phdEtuK2d3WHpKWEE5c285dzdseDJmNzVTb3NHTmdC?=
 =?utf-8?B?a3BYWmtKa2llSE9vdVAvUld6UXlRUHBtdTJCRjd4WjhMbnB5OVdOVnJwditr?=
 =?utf-8?B?YTVjQ09FSklUWk4wd0wwUVdZUnlWTlhUQTVLSTI3aXJjUllRRkxNeWlWNXdH?=
 =?utf-8?B?UlR1em1OR3hlcUFnV1FJKzltcTRseW96T1VRODZWemp2ZSszeEdkUzRnYSt1?=
 =?utf-8?B?VitHY09mUTg5WVlTTWQ2NTgxVmFFS1N0clhuQ1A3cEV2SDZEU0hCRE1KK1Nt?=
 =?utf-8?B?SXdGVzdNOE5UMEtxZWpkN0M2MmlrbXVDOWRObWNyV1Y3L3J0MkhXYTd0ODd5?=
 =?utf-8?B?NzUvbUZEWEgyRi9aUmV4dlkzTER1U24vNml2ZE9SVjcrV2FiWkpWNFJmbUkv?=
 =?utf-8?B?NWNIVGVhdG5maUQ5OWsvaHAxdXI0R1hkajFnZW5vblpTUTRxckhJdkdBdTYv?=
 =?utf-8?B?aFc0R1prUjNxRW15MVVhT2RIajlZQnhFbzJsbnFEY2JUQ0o3b3pnd0N1WWFl?=
 =?utf-8?B?eG9nYXpUdVJkaU1wWUs2OHMyWnEyRnJobVp3S2VBdDhkWU5jN3Fzb0hQQnZj?=
 =?utf-8?B?U0JVKy9XS2VOSUc5bExHQ3kya3ZOQWJuRWFDUjZKMmswYVpGck9RdjZjUWdv?=
 =?utf-8?B?QkpValFqNVlxWStQcUZlRE5FVEVia0pHbmtjTmZRNFgvRjhQYURiNkRGTDNs?=
 =?utf-8?B?QW42M2xITWFCekRuOHVXQmVLeVNjZE1aZGdSdlh3QXlBRVhINDl2TkZYcEtG?=
 =?utf-8?B?TGZ3ZElMSGI3NmlLRFllMzRPSFRncjRjOEtGQ1VidDRpSzRWRC94QjZBcGgr?=
 =?utf-8?B?WE1vN2lnVW1yQnFodU5DMzM3T2FpNmlHcEFuSDhLZG5QNDRhVytuVUx1alhO?=
 =?utf-8?B?OFlPKzcxZTNPTHY5bUZ6S3lFTkh0akI5b29hc2RHQnkwbmV1djJPMjE2NXhs?=
 =?utf-8?B?QmVXeWQ5am81K0crWldxalI0SVFGSlI0dUllR3lrQkFNSlNuVUhhMTc4OHhV?=
 =?utf-8?B?dzRlTUFnbVJRekFVZmdUcG1NNXg4WDhyeE9RQUd5UXFRSWVaeTZ2NDNTWHl4?=
 =?utf-8?B?NDRVRXBCeVFHYjg3NUdHdmVqa2wzMm96S1BvdTE2R0JDR0tVSVREc3Y5QVZO?=
 =?utf-8?B?YVRXeWRJUHcyTUE1cGpycXJoZDYwZUhIeXorS2ozaStzMWFJODMrK3FQVXJo?=
 =?utf-8?B?OFhjUk45cFhLNjV3SEYrYzdPZXQzZEVOcWJKdnBFRTVxcXBwUytQZ0IzZGNI?=
 =?utf-8?B?endROFpLbXQzVmFrY1Vpa1NxV1cvcGw0OVVSdlFYbFFqYm51cUhENndxSzdp?=
 =?utf-8?B?RFo1VG9CUFBDWU9xWERKOW0xYkpBOHVDUG80enpyVTZaTStFaUxDSjV4M0Uy?=
 =?utf-8?B?MVF5QzBQUVJWaW5VdkdGaU1EenZtMDJYL1B2eFpHN0pyZ2lpUVVFTVNvYnFS?=
 =?utf-8?B?QXZ1N1BYZVRBM09FYklVSjBOTVFLelZGajF1U3IrUk9NRU1ZTjdzMEhsODBh?=
 =?utf-8?B?N0p3NVRPSENWWkhxRUw2dSt4aE9UcWlncVhCVzBXc0NoTXAyV0FrTmRUZHB0?=
 =?utf-8?B?dnRrM0lWQXZVMG5jSVIvUkxaU041cnBJUFpQeWlhY3oyYUZuZ1kza0RzQVNz?=
 =?utf-8?B?SW41UjY0QWZjaWNDMFgyUG5CUWFBODJwRU9PM01Jb3RKdS9NbFhIaW1LMTZx?=
 =?utf-8?B?YnlsQndmWTdheTFGem9xNkc3TGQ5WVFMSnlWdlBYUC9FOWY2TSttQ3NQQ0t2?=
 =?utf-8?B?cXF1V3YwQ2lxbUdqWEN0a3R0Nkk5ampvZjlpd1RKZVNHTjJnR0cyMUJVTlhV?=
 =?utf-8?B?eXFyNWNyMkVHczIyZ2t6RzN2SW5ZSzJ3eTdvQmdzMWl0anQ2UEtYT3NmaVVl?=
 =?utf-8?B?YytKTFFrOHAydlFWeTh0OElLV1NUTGlGcHk4MHNVZFBGTStDNjVpQ1dEZ1NO?=
 =?utf-8?B?UEJJWFhyWjREbFA4MEVHM0pDWEtUNXdJbXdOUzJlZVVKUXUvc0FSVVYrRlZF?=
 =?utf-8?B?SGZSNEFQVXpRbVd2MGdHSEFaTFBuWEZiditZc215SWlvNW9MV1JHTllmVEwx?=
 =?utf-8?Q?qyZmCs1ASl2MfHkEDg+Ct5dFjWhYkQR9H8xcr?=
X-Exchange-RoutingPolicyChecked: TUuIsQjRBjdd0CQqMhzz4MBhsPfGDprmJBNLokVmpIrDzkcxTZ24AkZhn93nmCuTDsAeqAXZUmSRG2XZXzeuEwLox8M0PtbmVNjbGnYnrvOavRqxMuo5409+JWLZ3vXP9uUIh7cj8M+YG+IEO1cL3SU7qzeZWB3sTOAxMBSQiR7OG3ioiPf/vsQ+KMITX4QBtDLYsqa3n+FgT6vp2ExBlvljMbKF0foJvTg0ka/BbtzztvxfeOmfOf/TGhZbU+j/wEEgbua5GxoOltzZFT3EbztzhR1QHOk1rm0AyR40MJbPYfihjG7EN3e+Vht8OUuQ5oTqKL3rdRk31JwIDEn43A==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 091e0f40-b944-49ce-cf2f-08df5069a8de
X-MS-Exchange-CrossTenant-AuthSource: BL0PR11MB3124.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:44:44.6918
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KYrDoU0sP+Hn2/2IdfK1Wv9DjvWYxcSrJkvLb52YjDrldi7VV+TSv7ZPoJbAKaVidl94VVktCEiRCU9Rq+/wMsjFovQWAuo6yR/4V4Uf+j8b0G6VAvi63gwsgd1y8xTa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6041
X-Proofpoint-GUID: anFmHGWR_jqJP7ULCbIgM1Lx1hyWfK5v
X-Proofpoint-ORIG-GUID: anFmHGWR_jqJP7ULCbIgM1Lx1hyWfK5v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX/oh4Q+aMkypC
 WbHq+tpJmLXp0sIXwfJz3fYJdhh2wNNk82yFYj6isZr0YhBJqMIwKfJtsMDFxBODF87N3cGwmj0
 snqdA2WzWUio9Fq+RFShLbiXmYNEbTd/i+nsdelDetXY8DZ4yJJ+
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b1004af cx=c_pps
 a=PNgX5FSHJLFuI9i88Gvv6w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22
 a=1VxDqnHFAAAA:8 a=PYnjg3YJAAAA:8 a=xNf9USuDAAAA:8 a=t7CeM3EgAAAA:8
 a=DfNHnWVPAAAA:8 a=k-42gJp3AAAA:8 a=0kR_mx8TIw-k_x3_Z3wA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=aZ5uHUMKh6B-zo3GvD48:22 a=FdTzh2GWekK77mhwV6Dw:22
 a=rjTVMONInIDnV1a_A2c_:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfXy0btCQIU4gRM
 cklSdJKnx+BeSChyH4hsGWXemQ+AJdbMlKxIlCMjXLSh3xT437i1mntbMBoWJit/3xhdMeNILpB
 KbrDLW3JVOppAmOmswhWedcpcZft7HyZlW/F2ZQAAUFK2AVad4KKY1Gzb3axLk7zQljxAYa1NU/
 CZ7PDXydY+P9FGRDr1pOZrdC15SDJ1E7E6oKnzZBpcTaotzvVNvqtvtHq9QPT5Jh4AHq579jNzk
 oQHf8gmcTjERSqfUzS+klvjHY0cK7PTdihPvi+Ja/grjccaMTz6UQjkjUvn+z9p/yLY4M0rh2t9
 QV/wmztH8osimy9fmUWCjbg4hymIBbqPiiwuQFKZ6HY/eBp4Ev5LuCnKFDvZTBBizfIx+Cx4QYv
 njA+yHOjlkLnZLxCJEsRRV7xvXsMMiS0kG3Cx20dm2SKjaURhmipzbd8AWLgr0Aqzf3Nir6qGKT
 yGUFb+368RALD4MDF7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B26putO049662
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:44:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251818

An issue was discovered in Denx U-Boot before 2026.04. An integer
overflow vulnerability in the ZFS filesystem support can be triggered by
malformed on-disk metadata. The issue may result in incorrect memory
allocation followed by out-of-bounds memory access, potentially leading
to a crash or arbitrary code execution during the boot process.

Upstream patch:
[https://git.u-boot-project.org//u-boot/u-boot/-/commit/c8f0294285f658832=
2363e1711bc57118e6fc9a3]

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2025-70290]
[https://security-tracker.debian.org/tracker/CVE-2025-70290]

Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
---
 .../u-boot/files/CVE-2025-70290.patch         | 48 +++++++++++++++++++
 meta/recipes-bsp/u-boot/u-boot_2026.01.bb     |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2025-70290.patch

diff --git a/meta/recipes-bsp/u-boot/files/CVE-2025-70290.patch b/meta/re=
cipes-bsp/u-boot/files/CVE-2025-70290.patch
new file mode 100644
index 0000000000..f9ae8f11ed
--- /dev/null
+++ b/meta/recipes-bsp/u-boot/files/CVE-2025-70290.patch
@@ -0,0 +1,48 @@
+From c8f0294285f6588322363e1711bc57118e6fc9a3 Mon Sep 17 00:00:00 2001
+From: =3D?UTF-8?q?Timo=3D20tp=3D20Prei=3DC3=3D9Fl?=3D <t.preissl@proton.=
me>
+Date: Fri, 9 Jan 2026 11:24:51 +0000
+Subject: [PATCH] fs: prevent integer overflow in zfs_nvlist_lookup
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+An integer overflow in nvlist size calculation could lead
+to under-allocation and heap buffer overflow.
+
+Signed-off-by: Timo tp Prei=C3=9Fl <t.preissl@proton.me>
+Reviewed-by: Simon Glass <simon.glass@canonical.com>
+Reviewed-by: Tom Rini <trini@konsulko.com>
+
+CVE: CVE-2025-70290
+
+Upstream-Status: Backport [https://git.u-boot-project.org//u-boot/u-boot=
/-/commit/c8f0294285f6588322363e1711bc57118e6fc9a3]
+
+Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
+---
+ fs/zfs/zfs.c | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/fs/zfs/zfs.c b/fs/zfs/zfs.c
+index 410a61aa..c7502c34 100644
+--- a/fs/zfs/zfs.c
++++ b/fs/zfs/zfs.c
+@@ -1617,6 +1617,7 @@ zfs_nvlist_lookup_nvlist(char *nvlist, char *name)
+ 	char *ret;
+ 	size_t size;
+ 	int found;
++	size_t alloc;
+=20
+ 	found =3D nvlist_find_value(nvlist, name, DATA_TYPE_NVLIST, &nvpair,
+ 							  &size, 0);
+@@ -1627,7 +1628,10 @@ zfs_nvlist_lookup_nvlist(char *nvlist, char *name=
)
+ 	 * nvlist to hold the encoding method, and two zero uint32's after the
+ 	 * nvlist as the NULL terminator.
+ 	 */
+-	ret =3D calloc(1, size + 3 * sizeof(uint32_t));
++	if (__builtin_add_overflow(size, 3 * sizeof(uint32_t), &alloc))
++		return 0;
++
++	ret =3D calloc(1, alloc);
+ 	if (!ret)
+ 		return 0;
+ 	memcpy(ret, nvlist, sizeof(uint32_t));
diff --git a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb b/meta/recipes-bsp=
/u-boot/u-boot_2026.01.bb
index 8dd15cf9cd..409e5b6790 100644
--- a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
+++ b/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
@@ -5,6 +5,7 @@ DEPENDS +=3D "bc-native dtc-native gnutls-native python3-=
pyelftools-native"
=20
 SRC_URI +=3D "file://CVE-2026-46728.patch \
             file://CVE-2026-29009.patch \
+            file://CVE-2025-70290.patch \
 "
=20
 CVE_STATUS[CVE-2026-33243] =3D "cpe-incorrect: NVD currently maps this C=
VE to denx:u-boot, but that mapping is incorrect for U-Boot; the U-Boot-s=
ide FIT issue is tracked separately as CVE-2026-46728 and is fixed by the=
 included U-Boot backport."
--=20
2.35.5

