Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7567.1796814416369414566
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 03:06:56 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=ZSusEjqW;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASeSV1860110
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 03:06:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=QT448vX3DD4dtJJywSLhpERaKnVvcfT2nZGDtqhxPjo=; b=
	ZSusEjqW4M/xDTBGROKZp9lBq2QgaxiqTi34Tidr2b1QVfHWnLPLLijiQHzfiFZw
	6KJKWMT03GAqDeLStZZYMc3T4YDgHT8h3hJJmdqtyLS97sFhzYgGyyLQJeLNau7K
	twtj9HEJC6cwcycMVAxZr9KSqGDzG3b/Mwc0wLP3uR6E0M0KMq9XRzhpBGou4hwr
	rW/rA1yZ02UcYtTxqcnq+cPOrk40u6586FVnUifv+qrCjeqlkx+WIjqgGd/qTul3
	1951fDZfWDz376w9p1IfKyrcvS5ywMU/s5noqry1fgLdrfHA4qQFHPmY+rKd6bmz
	VV5caOqpmod6s2PfFhdkKQ==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020121.outbound.protection.outlook.com [52.101.61.121])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j65t5-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 03:06:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MJLKAlC5kSjunnS6p7n0sDUzeDwONctUy39iBHbM9nnoWvgpvD2ZSesW6JPdMFEOJo1GqQgIeQWejuGGP2VmjNFQhKxerfo4FgzuGXjiAgyCU4u+aA8cEB7H72mgNMtbiWlf3LEDYIodS3yJFnEvzy82otM2YKN96JAVN7rCMlDi3SNe8dSAz6D+BVMiRIby+pSN9nqmgMYEYqCYu4vVEKn3Oiqa7B8I9ccjgnRmw2BA04UPE0+PQq9V3p7BicLNVEiT2+h2dppXQ9N0Txd9kKHyhm2EMR7DHYXj2LM4OazcJb2t8gBaxdE1mvupqxIOeSAencKp4jRcmLpqg0ocMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QT448vX3DD4dtJJywSLhpERaKnVvcfT2nZGDtqhxPjo=;
 b=FMjG1fc+RFVc2eUlHQg7jkgo7/Wkr2ks/HG5Cx+9BuDDaKrQdwd/m//7apBCrD6HMQ2gSa+DEaR8apjAHHYkHqM6GhE0taTlvNuHd0B5JhrET7r5phC5yrlkZBJ4hIdJtCzRt+kDb3TUK4KLYdtEwCwNQIXp0bBs9RW+skOofHz9dIgmSjLAHQLQdhg3sLD/XsZqRPY2sGaGjy5lT/SL6cx58yUaaulDW9j0gWHSMGLGM+pw+DTVBRkHkJbslxx3IOtQb812E+cyM2xDJ76lhTW3XFml5S5W+C4ekW0JAPOIxb5wrh0cd/IbqynrfJHGvTYANq+NK5NMj9fDeL5TAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by DS0PR11MB8083.namprd11.prod.outlook.com
 (2603:10b6:8:15e::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 9 Dec
 2026 11:06:51 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:06:51 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [wrynose][PATCH v2 3/3] gcc: Fix for CVE-2026-115455
Date: Wed,  9 Dec 2026 03:06:29 -0800
Message-ID: <20261209110634.1403047-3-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209110634.1403047-1-Harish.Sadineni@windriver.com>
References: <20261209110634.1403047-1-Harish.Sadineni@windriver.com>
Content-Type: text/plain; charset=utf-8
X-ClientProxiedBy: SJ0PR05CA0058.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::33) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|DS0PR11MB8083:EE_
X-MS-Office365-Filtering-Correlation-Id: 79a210c4-dbda-40c2-74b3-08df55e486ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|52116014|366016|22082099003|18002099003|38350700014|261026121527099003|56012099006|260925021911599003|10067099003|260925021311599003|260925022911599003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261022105027099003|261102124527099003|261022075727099003|261028144727099003|261009221227099003|11063799006|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info: bRpNcMBoAA+h+oQ5tmy+b+JBBH7rppaSsYqMIKCBOsc5fNqzLPez3KbeNJG7kxjKTtYapejcVOdCTVj98s9vcbfoEtW5h+Pw11OfGXSKnLH6f9TJUsh26Nl4yL74yiAXY/BLb9y8U10Inx7wIFhftEBLUf/+oTYNPdWla5gFR/gbUAfYlPuYLUP3q0hwlYzK/mVzho5RtsCmE8+4GL5qp+m8XI6ObT7XgufTf0akqVLmvqGf3VW1pq54hWvwX7exmbbb3KkExrOtbInWrr4oPj5Cv7HR5V1sZzx884ljiKKP1y3Ati+7i9w9h9L+pgc3cll1JwJylK3Jkxy1mrJJApOLD0ImpWTVGCohPth+K/vSQNk9UOfxMP4/DQnSH+kvVFThWM7ZAvskAOmadoaiy6mzLetibmiea7LAt9pEGLFVbSiOoU7YVL9JZUapV6JHUDLy8ra15Td57au5Ow6iA2UID2CKu2iLUp7mqJUBlXE8twaEmjmICIyrHew5OA8cwkX1ZLcMKoU07vUWhB3ZqvPMMfXKk0qYxku6Hod9+hPh9fY0N20QEK2fWf8uG5YhA0JDa0uxqUlyHM/4Tq5/zngQe+vGxkr3prWrpgCmy2MPWbaEaXdh4RwcbkDlPDJGkzSkVwyg3dmhKSCe5f3vWwnNnnElXqOUKN6WyY4qZOpUOkFLyk/UD++1kWeGw8dtp0onTdCoCid7UppO7ilaaMzdSTdoFxC9GN9Q67evQhc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(52116014)(366016)(22082099003)(18002099003)(38350700014)(261026121527099003)(56012099006)(260925021911599003)(10067099003)(260925021311599003)(260925022911599003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022105027099003)(261102124527099003)(261022075727099003)(261028144727099003)(261009221227099003)(11063799006)(6133799003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZW5zZUZ4eVBHSG1xT1RRWTRuU2FFRnBaajZCd0tIUDhtNy9IOU1lL3NvRWZ0?=
 =?utf-8?B?akVHTzI3Tm9GTlR1L1BFWUhMWjdVNkw0ck5XZllFT3hmN05SNUxvTkRxRkNH?=
 =?utf-8?B?ekMycHltVHpLczI3UzNGblVQdzBqNkFjaFVNWGdOMWVsc0tlMWs0RUExWWNa?=
 =?utf-8?B?NWExQXNwN2xvTFZyRDk1R0czdmMxbnlLZlNvVTA0NTBvbGlkYkh2cjNmMkt5?=
 =?utf-8?B?Nm1qd1JIUzRGQTh0ZGoraTJPNTk3b0o0Tjh6eS9oM2FZbkJBa2pvUStIdHZR?=
 =?utf-8?B?SzB4dDFnb3RUV013eFJPRkdjc0JSQk96eXZMdVBvcWM4WVdaYXMya3pNMHU5?=
 =?utf-8?B?T2RzUnJzMjVsaHJuZk1keDBtT2VBamNGdUNidCtKcVpMQkgyWW5RaHFWSlAx?=
 =?utf-8?B?SjZNOXJPbm8xd0JBZmlTNkZBOVlLNnpKU2UrcW45dUlPRkp3MGJqWFR3VWxq?=
 =?utf-8?B?TTlOaVRmdngvVHVKU0h5NVRSYW9sNjJKemNQQnArczY1MWZSQ3oxaEJZeklw?=
 =?utf-8?B?UW5CbUQzMjUzNE1BQzhtcmc1UWZYK29nRFcwZDBxNG5OK2xvaUszSUVWVnRM?=
 =?utf-8?B?Q0ZUOHMwNGlzZUJzR1RDbDRhWUhwbGtEMFh3SFM1Qmp4cm8rMkpoR3kyZUhy?=
 =?utf-8?B?NlZDYU0rTVJJVE5jL0F6Szl6RDl3ZU5vUCtGTFpuRjdSSGVOU0tsRS9xNkN2?=
 =?utf-8?B?ZDVhaExIS0ZORkJXQ2JhS1JCaVpYSmluZ3NYT0VmaTFEanhJSHpjRlI1am9P?=
 =?utf-8?B?bVU3SlJLWTZud2NwMjhkWVdHZlMzY0xDMUdvSDB1Z3JlcnJpcThNTkhDbDFU?=
 =?utf-8?B?RElyQVBGNUEzVU5EdXQyWno1QlhRdkdybjYvNVdLanVodW5CR1pydFRNWHVZ?=
 =?utf-8?B?Y2o2ZmN3ZjJwaDVwRlhXZVd6ZGhoTCtMVWwvTW00cEd4ajNsT1lHRVBOMWdq?=
 =?utf-8?B?WnQvSEY3c3BvNGJzLzlDTXBsMUFCNlYzTzZYVU16ZnI1L3E3TzRjbUVBek9E?=
 =?utf-8?B?WUs2dDAwaitzRzhjTU9mTjBnZFJYdFBxVSsrOEJRSllJQmJQQm5qb1U2SGx6?=
 =?utf-8?B?eisyNlN1WmlPL1pmWG84QXFGN04vTG9walNqVlFJbEc2Zmp0YjZodmx4Mkw1?=
 =?utf-8?B?NGhoVytGOHFkZTAyYW9aWFQ0YVNwQkdYVHlqMHg2QzhHQmdkRHV3U0xpR3hU?=
 =?utf-8?B?UGpqU0FmQ0JvcnVGK1AxT1F6Ukxoc2pKTUVuRnU0VWUwbE05VC90dFMrcUFG?=
 =?utf-8?B?YmYrSjMramlYWm9qVHdMSjdtMjNlcXhHdFhqU293L1R2eUZGWGwvR29aK0Ru?=
 =?utf-8?B?YkxtTzI5cWVGOGx0c0lyYm55dFY3eXlRSG9PUnlBZ3loTE1zaWZrTWlzNGRO?=
 =?utf-8?B?OWViZWNra3Fodk1tbytQbU82ckI2K1JLYkN4K2pRd2VUVko4OTdFYnEzbGxT?=
 =?utf-8?B?YVJaaTB5dUxZbTJncDFhSm9IOTBYZ09mTVFidFhHK2hheGRaVUxZOXJ6cXZz?=
 =?utf-8?B?QUY4WHQ4N3hLK05EeWxEdGJ3ajZEY0tBSVR2QTZtdFYxaklDNGpLUlZsZzE4?=
 =?utf-8?B?SWdSNGRTdk9vK3g1QkVaL1p5V3dGeldUcktWWXY3cERLMzRxUFpZOGpVWHRD?=
 =?utf-8?B?TVBOc2FOL04wNWgvOFJxUEx5bzY2V0lhcHROMVc5TVFaNmh3THhrOGVzZGpS?=
 =?utf-8?B?YnVzdThla2ZYZW5DdlJmRDFKUnhLbG1LWHEvc1FuakN2L1h6ZzlwZE9Va3dq?=
 =?utf-8?B?WlF6LzU1bTNoYWoyV0ZGaXZaVHc4VEV6aWdTOWRabGtJeTJUblZiRzJZT3pu?=
 =?utf-8?B?bFdhTDF1aEkwUjhUWjh5enZPSFM3SHl5dmxMV0g5OXR2WmhtVm5Vc3JjaU8r?=
 =?utf-8?B?K1BRZDl6dU9iRmtYUE40OEcvb2pjRnBvTUdRMEM5OVlEc2VHTWhxY3dJQkRQ?=
 =?utf-8?B?Q1NpWm5kWkxuZUJGTFpNK3Z1QmpXemo1R2tVeHFWNFA3cjA1Mnc4SWVBM2px?=
 =?utf-8?B?dnVLVFRJMS92Tjc3SUowSFlrV0IyS1ZSaDM1TGVUeUFzVHRURGFyTmo3Mnoy?=
 =?utf-8?B?cWhlOExaTHBKSk1rL1FlZDY1amJiUVVDZmZ3S2RjMllkYmNQZmdGeWVPM1JS?=
 =?utf-8?B?UW9PNDdmM0c4M3JHMkx4cDE3MmI0c1U4ZERsWWxKTHhMQjdiWjltYWxvV1lq?=
 =?utf-8?B?WDF6bXpFNmFraERlZ2dWN3FpRWtVaFZadk11VVg3cXlVYnYxOGNEcGpjTnRa?=
 =?utf-8?B?K0RGRm52ellXR2V0VFgzSnk5UzQ5TU9YaGpKSEZDbDQzTTVOeXpxaTRCQklE?=
 =?utf-8?B?a1ZTTGRyeDBaL0RzQTNZMU0wampaS0dIV0cyY0ZDdW5sc0dPV29UUXBJRk9M?=
 =?utf-8?Q?l0dyqxfvQCccpArY=3D?=
X-Exchange-RoutingPolicyChecked: b7F86kM282440RSPONOaC0KhvDNsWVHzYXLg2LXzOYIRjxwmXIEtV08LcaC2Zvzmw3xWcN5qlLp66XhOUxBaH+7JmjuPq9kN1f4qYfjLKmrKyg0cY7vygPFZKu/gMHMPIFUNC9YmT15hakb1uB1qVA69Kp0hT9c17JXp9uh2NBqNzXmSqOCDzBVYmTt6Twn5yrQmmXR2sTdfvwa/F8RPgkwwqLb/W4mqUAoX09D/wVxlPjzezo1DgpMwI+wZ/uHhQmPrDQVVZRwFgKgnB9zkD5DQehuWhH3Cs1CEZv/RMtrr2hdb55Midln6DN8kO2zGaG013G0lP7g/SWxZ6UPeKw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 79a210c4-dbda-40c2-74b3-08df55e486ba
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:06:51.2083
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 70v2+fVmVPDZt4Q9e3eVWB5L7PzGFS4HYMLxgPMYe9S8SSTqbNJTQTL9j1ZOBK4s5iupLIaAiIVsw9HHL3jRPMFmkeVHrmuW4gzyxo6jRr0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8083
X-Proofpoint-ORIG-GUID: 2tp5VzaGKh5XBcc8bG-FNqpEgc7DVaHF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX7KYLcx3Zr5iM
 aEEUdwGe2Hs3EhKV26E+me6o5xcSwLiBhpqQTZPeaXRo/rF+CA34wjgQStd05f2lyTMI7sS07Oy
 DinLpLOtAtJxH2QJILwdIyn4uhPu9W5/xr52l1KCNdhYLz31HIts
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX3SQ1y+UB4RFV
 erHdAFlNnuFhjrBxW3ahXVMP5/6WgzIS6Zu/hSlEuFt3oSEsHTkJF9fFzAEiGhKGg40sofwomLs
 UwZnX8yazMW6LzMGzuxVqRSGfBl3IuvPAahNgpVgrdCPJLgFm3gdELKEzpuMimgyUFzfmH2ijwQ
 Vw6DPSpJ/0g1TKpR7LGtzHa0TWSLodu8swNBf/dhYCv6Z07+uphET47GJl5OqdR96ifNzjZw1yO
 Bgci4UGXWfbzNYj8WF1TvlHHVdVESWdmpY4WFfaI3dtxz8OewcedZZWZN3udAG9ggzGtIvN+tQ+
 So8f2kuGLv8h0E4SC6P9WY5/jEmXOYwqPOcRPQ+K9/aPQKpgyBf0Imi3b0FvBR8cgIywB9rHk3C
 Unj0BXkiqaLHd3IwLhy+eN8Jm4xSDf8jHv8HsEPoENMcmXUYsHA1JU0WnjulngQ3U1s6F4iy//S
 UpCScUJZz2hkqxsyebw==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b19364f cx=c_pps
 a=gVSWREVB2+MMVoEXIx77hw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22
 a=PYnjg3YJAAAA:8 a=mDV3o1hIAAAA:8 a=t7CeM3EgAAAA:8 a=20KFwNOVAAAA:8
 a=5uHtDAzNaJ_H4I_E8DUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: 2tp5VzaGKh5XBcc8bG-FNqpEgc7DVaHF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090041
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B9ASeSV1860110
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 11:06:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252374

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
 meta/recipes-devtools/gcc/gcc-15.3.inc        |   1 +
 .../gcc/gcc/0032-CVE-2026-115455.patch        | 147 ++++++++++++++++++
 2 files changed, 148 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.pa=
tch

diff --git a/meta/recipes-devtools/gcc/gcc-15.3.inc b/meta/recipes-devtoo=
ls/gcc/gcc-15.3.inc
index 65988d050f..14a2771e71 100644
--- a/meta/recipes-devtools/gcc/gcc-15.3.inc
+++ b/meta/recipes-devtools/gcc/gcc-15.3.inc
@@ -78,6 +78,7 @@ SRC_URI =3D "${BASEURI} \
 	   file://0029-CVE-2026-102010.patch \
 	   file://0030-CVE-2026-115456.patch \
 	   file://0031-CVE-2026-114691.patch \
+	   file://0032-CVE-2026-115455.patch \
 "
=20
 UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch b/m=
eta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch
new file mode 100644
index 0000000000..b36f9acc39
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch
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
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=3D2ffb=
cde8634f69ae6086e2677bd90ecbad687f9f]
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
+2.53.0
+
--=20
2.55.0

