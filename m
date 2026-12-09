Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7445.1796813858852274546
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 02:57:39 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=qdCR3VDp;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASBJ91388782
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 02:57:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=iuzWCZwJ67v1QqUNhhlmL7RnwditkfFLHItFSQBzmAU=; b=
	qdCR3VDpH3U5hGyChzPXrPo+wyYxutV+f2s69yhbq0A6Xg9omXE99n3KZWSDP6vU
	aXaNTNWZub00W+6NlmDrpPOoDuyagUgxntx8EYnECYe6qzdG6wW784wpzGUfrjZP
	083sUFUtWTnTLD5/6kOmPgygTVj+pSFZsX4xGU8K+nCmz1RV2IaqUFCnXiiV+k55
	QDS3wJryVvJKFg/m854gjhERFMhYXhzncLkgkdQj64MQBlBoM6yT6xQ4Z8Ry345d
	thS6H0AuN/GyXepPS707XRVy20e27Ag+qocjY2ec3OXQfP1d6Gb/ge6wIMy3cle2
	bHbL9Jjij5igDdGGOWkqDQ==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020121.outbound.protection.outlook.com [52.101.85.121])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jces56c86-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 02:57:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ird4xAD/w09d0F+5pZ2FiQH6UqNP/Tk7GHCImut2htXy2FPYxaMgrrSVbyVepXcZBJFoLA4A2HSf48R8GfZ+imYLSSkeL8YXOPlu12r91Yod6+yD+cvSqpOTbx5kwMPBpLdVoKkDOhCLC7YE6hrEDB7Gduw6vhuE5E5XH+N8UZyxbZNYmaUoSi+0f9D1MncLu9LBLadMK8HTkaXw04TeNHF8nFomxNic34rcvtzBnZkg0jX8CEaypINn9gF/i94d2rMDEAQuNXVB40dydcsUhvR/FSp+/Oi4SJX38+2Mz/WhqPcrwGnsUmVr5g6wVtS+DKz0alCwzT0GWaj+Hw/g0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iuzWCZwJ67v1QqUNhhlmL7RnwditkfFLHItFSQBzmAU=;
 b=Sz0k0VO6JbaJ1gM2SfYB8kY2CHULbcc1fd4mfspC3g8CS54QyIO0346bdg+qntTDZg8ENkE+IfBVR0QznaIZvTVvNiEa73u9ers5vV+lCSfhLPSwHZsPwvilr7+hIDdl4vOTMAysW7Xb6rC97N8ub7+ltI+FcoZ0M38pvktK6S8xIOAb5hRipRr/J8oNJ6VpJLYlfac6wWOKu36GrCXot15y9tGMQ+fMrtL8n5tgcg6/xf+r1PFCHqwj/Mflfc+pvgOL4WiL3AFGm6S5KKL+YwyjX2yF8qSgDib6nrvI8aN6Ky7pkWBW/FMhcfjTJOmYf2ACAkJKW2p25G7iV83axg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by SJ5PPF183C9380E.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::815) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:57:35 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:57:35 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [blacksail][PATCH v2 2/3] gcc: Fix for CVE-2026-114691
Date: Wed,  9 Dec 2026 02:56:39 -0800
Message-ID: <20261209105707.999121-2-Harish.Sadineni@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 3be837a1-cdc5-4559-c620-08df55e33b90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|52116014|1800799024|23010399003|38350700014|10067099003|260925021911599003|260925021311599003|56012099006|260925022911599003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|22082099003|18002099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: eLEqhqJvKSbtBfZCGWD2UqIV7mHuxD6+6ToIuxvvnyhKQ9XCqk0P9R/IRNCiDk1gyVOi3jWAAcv3wSkDHdzt/6X0Dwkk7N2i0QdkkxB6cHlaaExoI5aD8sW1pmxVTyLpGv7N6ARV6p4boHktpw8N8ZEieJOTLybqY55xskgZkUtzVjZTDbWpqxbNRtHFdvamX947qdO+KInYfVZH3C3Z3hnY9FFIXUl5g0dY316t4PvsP49W/xbrDWYWrdn3IMqkL/rSAaaSeNkhr/G9AiUl9HPbqmMVO3+p8CizTTGCWN3/Sa7O0yyCunVm9TjFricq0aWDVCP4YHuZToJ3g9T0Ne3s68OVGiVJh9UZNVoMm/Dl+eRuupc3NxIw3GVtvQMGHur2UcYFNZNztru6VgrKh9eyBCJOd22eFbbisONBSacp6JoPGqcdTeUhOm0x5MF7smi9a2qBau5WZIGDnjruIAmK4BAyAyavxtb9e6Q6dNNQUiIhmE3dFEUomIUdANdKgqjdJawNakuMh/aSb7rWq7rP6FnBG1rirQwvXLK9KUcfb/vfHz8Qgw0iKCe4nfJRNf1V70NHzTkax0+gtJzZQeZ2Kad3wkxdOL0gT6k5G0azjhVTYu4uZ12F1Gxu221sYs3ZCYqRVq2GUmP2XimV2/l0MN6IP9oOCcoqVAX+B6cYnE50Qs8MbLgrdaus/d4EEFzY4tHnUR7ZU1ObHYQkieskB0kSVpGM6TjEuVj6Ru0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(52116014)(1800799024)(23010399003)(38350700014)(10067099003)(260925021911599003)(260925021311599003)(56012099006)(260925022911599003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(22082099003)(18002099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OU8xb1Qzblg2NUkreGExY1NmL0s4YzdvTGFOQmcvWFVzVnFWVHZCTERTclN5?=
 =?utf-8?B?WVV5OFpQRXVVSlA5R0xMd0pQVkhlekp6SHVjMVJ4L3FtckJPRzVZY0l0bXpu?=
 =?utf-8?B?U0JvQkdtRGg3U2tQQktzWVdzb21vd0taMHZXSmliK3FyQnhuUEFiWjBYUVg2?=
 =?utf-8?B?QjVuM3psRE1ibXowck4xZVlORDh3S2ZNcmlWa1VxS1BSVkM5ZXJaT25xQWdl?=
 =?utf-8?B?amUzOVI5UlBnVUlzaFVqTW9QVUZjM25QK0o0S05GUFVLUkk4NytBREppK2Uz?=
 =?utf-8?B?bTAyenFua1I1MVY0dTVXT0JtNU1oRFE1a250MVg5d2VYU0pTK0VQbDUyUVdR?=
 =?utf-8?B?OGwvaG4yZkltOVpUNVFjWTlVMGdvbVBhV1duVUU1VUpTOVM3ZC9ZaDIxVktS?=
 =?utf-8?B?ckdKVUJ5OUNneVpRczdJUkY0d0d3TkhJdnZSUk43SEMzaTdEL093T2RZN3Iz?=
 =?utf-8?B?NjJVNGllV2Npc3E5Q3QwYWIySGYyWDJQNmluWUNOdmMxOWNUeW9DekRQZFJv?=
 =?utf-8?B?WmhncllXRWcwT0kzNHZMZ0J5ZUFlb0FocElqbHVuRjhCc2hmenNaYXpNRm1x?=
 =?utf-8?B?V1BOYW5wOWZEVnJ5ODRETXBITWlXd0VqSGZnM2hBOHFtc2I4ME9YN1Z5aWh0?=
 =?utf-8?B?eUlPeTBsTUFPbERpUVZKcWV5R3BtL0p3N05qNTFWRE1ScGYvVzc1NlYrbGVR?=
 =?utf-8?B?azZ5WEhPdVJBNS9RNWJBTWdJQjlVbUVQN3g2ZVFER3Z2Mm1adE9KeTQwd3c3?=
 =?utf-8?B?T1JIRW1SeUtDeGFzeHJWKzVqb1RpaythdHVxSHdPRUFZVDdnaDVuYXVLOVFT?=
 =?utf-8?B?VGhxQk51YXlSSFM0SitiSHpKMUJRTnY1U1BEWFg0akRpbWtzaUtXbHEwTUtq?=
 =?utf-8?B?cHhPSFRNWGJSNDl1NjhQd1RMU2phSEJ0b2VxdkNMd3VJV1hYZEZVcnVPcFY2?=
 =?utf-8?B?bkdhTlhwcFFCdHNzQksxNWxCMWpybHlPTnRsUnFKeHRuNFdUUWFIQ01MRUFS?=
 =?utf-8?B?K3NlWUE0bFJJRVI3cTZya25EK2lnZmgzS01YanAyZkNhUHl1dWNtMlRLaWtR?=
 =?utf-8?B?aGJZVkErbW5pUllIWDVyTXdDZGxiRCtRdWxzUk5LTEZJUDVEQWJ5SWNmSG44?=
 =?utf-8?B?c29UTHpWRkZDSEtabkkwRUprNDZYUGlCeDI0d1hqdnE5ZEMzRDJCS0xJUlN2?=
 =?utf-8?B?dG1idWRWVk1pWXBBc0M1N2pmbjhwSmttM3RhMXljOURUakk4QWkrWnc0VUtH?=
 =?utf-8?B?YlFDZTNSQXVkWGN2dE10ejN1NDFOUGN0UnNOK0ZVelBSZWRJMTNraWVEOXlQ?=
 =?utf-8?B?MW1TZ1hsa2pZc2MzZlJxZEtjdWlVejQyalJhc2xtQldhSmZDOEhOaFFQM0F4?=
 =?utf-8?B?L1NyWVdPdXZTaml0bkJuNFliTE55NEt3RTVKZkROZlVoQk53NXorSXRSeDhZ?=
 =?utf-8?B?TDNtYlZrWWRDNDBsSWZHcUFjKzRXV05UT2t5b2tPaHlBSHl3TGk4bnR6b0lQ?=
 =?utf-8?B?RnN5V2NsQk5WMGpzalgxbTAvSVNuMFBKTnhJK1U0c0RZODBBc2IydVJCKzRU?=
 =?utf-8?B?VHRsQTNVSStubTgycmNIY0VYa0QraEs2cTVEa0tYQ2pQOENuaHdBYURKSkdB?=
 =?utf-8?B?SHFtMVlRMHVNZGtwMkRNbk9LcTh0N05ROGJtT1FPRzVkQ1ZQKzhqcE55NjQw?=
 =?utf-8?B?VERSdmF6dmY4ejJsczVlZFVJQVRsR1FablJBak5pY0ZVeHhmc3hodTFGaWVp?=
 =?utf-8?B?T3UwcWhNMk5VRXdXMFJUb1puYjVEa1c4T2srK1FGUk04aFJ1SHNiY3VzZmpD?=
 =?utf-8?B?V3BqVzEvcVFoaWI4TkcyWGVRaGpFWWtqSmNObHQ0NGlTV3pGQjY3dTEwb2M2?=
 =?utf-8?B?MGNvRlFZSktVcHZpZU1rNVlOQi9EaG0zMnp5YXZOSnhlc2NzZEgrSHRmUEEr?=
 =?utf-8?B?d2tTQUR4NjNQYjA0TE50WmY1NGtEbk5XczJSSU9LRkhnN0h1WlBYSUdvdVQ5?=
 =?utf-8?B?cEs0Y3lyaWpZdzJyNlhOak1ITEQwNmdHRit3RHNXZThkVGR6R3dNSmJGeFA0?=
 =?utf-8?B?UjZ0cllnYlRndCtkVFBiMXkvZWxneStvYnR3bUN6ZmM3R2IzVWdDYTB2OURv?=
 =?utf-8?B?dHBlRlloczl0WS9WQTQ0NTdaYnFoTXJHTDVDWEpwbEVnMUIxOWlJUEQzQmk4?=
 =?utf-8?B?S2kxZi9xYloxRHRkdlNYT2ErMTJxQjJXektWc2E0bDZmdTBhZ2dIWHF6dlUr?=
 =?utf-8?B?Z3JZREtUZkUvcytZRU55TnByOFBNR3ZvQ29TMFBjU1k2TXBCSTI2TzdWRGU4?=
 =?utf-8?B?eU4xRkhxcU9GR0FYYkJJSTZSOExPa2MvTmxLdU1XVGRhQldERmowZ21LOE82?=
 =?utf-8?Q?WF1CBaV+kVNoJ8v8=3D?=
X-Exchange-RoutingPolicyChecked: jY5LIwVhX7OPKFYiexUkXRk0MK+UHmWlrTyINgCQWdXt0WU/3CKAJ4X9Lh3CnRN1dClybAHgf45CEza8nIZCqVGBoJo3Efy9g4iOKK2gqBs9PDEigxq/RxSjW5C/NcmkE0bDy/+DJiAI2TV1cVna536kGEu53IqoeyFc2EX9UAB1i78jdPDch7B3j99goK9RRpmaQWfDd8FS4FOyODILxFSNU+8iNk4VXnYljbKWewo4dDjh9vZp5rLGVYVZsKCIbAGH51LsOkwpLYDwK2LBSw2MqMnGPdsBD9oUCmJuv+1JAy54yeyPOCMTUO5W2woinFAuaYCOVVPbcYDsLoe8Jw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3be837a1-cdc5-4559-c620-08df55e33b90
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:57:35.5896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: egu4lSLP95fyc8M8bnLbmAJTeMef7e5+Y3YygmEV1/SLcI3l7kWeQ27MjbpMjBKJhclEuuvOl5Nq+OUn4HTCv7SD/mQJQRjKrJoGFjWJWhU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF183C9380E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfXy/2an0McZbIB
 nrQH69/+Dd8nh8dbdd06GfSy/xKiZigWr1zDJ9ApMaGLiz4s0EEMSo794EC2nGM1snT1tuKL4Pg
 c5BqY10X/Taozjb2SqAu4+oA67pa9HQCyLInLnGn5TT301dvcx71
X-Proofpoint-ORIG-GUID: 0or7gvQk0C-wGA-k8BxsK_5yaFTRluyV
X-Authority-Analysis: v=2.4 cv=HJFWhYtv c=1 sm=1 tr=0 ts=6b193422 cx=c_pps
 a=Yi5XoY1Pvk1/bV4Hj+lk7Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22
 a=PYnjg3YJAAAA:8 a=mDV3o1hIAAAA:8 a=t7CeM3EgAAAA:8 a=20KFwNOVAAAA:8
 a=Ts-6AtMENj6w9u1THSIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: 0or7gvQk0C-wGA-k8BxsK_5yaFTRluyV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX9zsW62gm4wDx
 QoX0D4GEt5AFnpxvHynUR/zl9ZWH5WyD0zeKE+ka9YfqiIYk1E7CKRaJvg+nRohPq4CVdZMdwfo
 uBt7pxr3gbSVglaZdzXbFUQqB/ZM1XOOFEjgvzSuPxftbabm2yVByJYrP07Wcfq0fTWRaKl3pfb
 JgTjhNYonmEm7tNWXBzXtsEb2G7xsk+mt2hqo4adg2FTuo/10ktNdQUojpemlJ0FSXDR1arRRvU
 wD/qAZ4N03xw8KnzFx0ut2YZxM6Fu3Y3x7Ej8A2b5xlyA0xMlA79hu5oTAY7gX/pvStYs89cxO/
 shLhZqrs2FGGjBSgwFOYCYWEEfx7EPRIVHwI/2gqR2ubp3YucmKmMHyaZv6jBnsGvp/WRk18RMY
 J/RgLBLsqS6i553HxUsmTChu9AMHjxgkldAl0XKbUWsbJLIb5hHAW0VcdRRgVFRv3OCTPsrjyUu
 R8wNTX10GVQhrTxnFCQ==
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
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B9ASBJ91388782
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 10:57:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252370

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix overflow in std::vector<bool> constructors (CVE-2026-11469=
1)

Some std::vector<bool> constructors pass a user-provided size (or a
distance derived from user-provided range) to the _S_nword function
which does addition to find the number of words (of type unsigned long)
that are needed for that number of bits. If the size is close to
SIZE_MAX the addition wraps to zero and the number of words needed is
incorrect.

This adds a new function for initializing from user-provided sizes which
checks against max_size() so that out-of-range values are rejected
before any call to _S_nword.

The new function rejects negative values as well as large ones. For an
invalid range the result of ranges::distance or std::distance could be a
very large negative value that would become smaller than max_size() when
converted to size_t. This detects some invalid inputs (last before
first) at minimal cost.

References:
https://nvd.nist.gov/vuln/detail/cve-2026-114691
https://gcc.gnu.org/cgit/gcc/patch/?id=3D2ab9ded76e8714b1654260ac68a815c2=
0567cc09

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
 .../gcc/gcc/0028-CVE-2026-114691.patch        | 296 ++++++++++++++++++
 2 files changed, 297 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0028-CVE-2026-114691.pa=
tch

diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtoo=
ls/gcc/gcc-16.2.inc
index ea7b25b6f5..2ddab20fe3 100644
--- a/meta/recipes-devtools/gcc/gcc-16.2.inc
+++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
@@ -76,6 +76,7 @@ SRC_URI =3D "${BASEURI} \
            file://0001-Fix-check-for-working-assembler-gdwarf-4-option.p=
atch \
 	   file://0026-CVE-2026-102010.patch \
 	   file://0027-CVE-2026-115456.patch \
+	   file://0028-CVE-2026-114691.patch \
 "
=20
 UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0028-CVE-2026-114691.patch b/m=
eta/recipes-devtools/gcc/gcc/0028-CVE-2026-114691.patch
new file mode 100644
index 0000000000..12d3dcc4b2
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0028-CVE-2026-114691.patch
@@ -0,0 +1,296 @@
+From 2ab9ded76e8714b1654260ac68a815c20567cc09 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Mon, 26 Oct 2026 17:21:01 +0000
+Subject: [PATCH] libstdc++: Fix overflow in std::vector<bool> constructo=
rs
+ (CVE-2026-114691)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+Some std::vector<bool> constructors pass a user-provided size (or a
+distance derived from user-provided range) to the _S_nword function
+which does addition to find the number of words (of type unsigned long)
+that are needed for that number of bits. If the size is close to
+SIZE_MAX the addition wraps to zero and the number of words needed is
+incorrect.
+
+This adds a new function for initializing from user-provided sizes which
+checks against max_size() so that out-of-range values are rejected
+before any call to _S_nword.
+
+The new function rejects negative values as well as large ones. For an
+invalid range the result of ranges::distance or std::distance could be a
+very large negative value that would become smaller than max_size() when
+converted to size_t. This detects some invalid inputs (last before
+first) at minimal cost.
+
+libstdc++-v3/ChangeLog:
+
+	* include/bits/stl_bvector.h (_M_check_and_initialize): New
+	function.
+	(vector(size_type, const bool&, const allocator_type&))
+	(vector(from_range_t, R&&, const Alloc&))
+	(_M_initialize_dispatch, _M_initialize_range): Use new function
+	instead of _M_initialize.
+	(_M_initialize): Add debug assertion.
+	* testsuite/23_containers/vector/bool/prX.cc: New test.
+
+CVE: CVE-2026-114691
+
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=3D2ab9=
ded76e8714b1654260ac68a815c20567cc09]
+
+Reviewed-by: Tomasz Kami=C5=84ski <tkaminsk@redhat.com>
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+(cherry picked from commit 2fd8866591b5aea7098835f80ab7e176382175ae)
+---
+ libstdc++-v3/include/bits/stl_bvector.h       |  24 ++-
+ .../23_containers/vector/bool/prX.cc          | 160 ++++++++++++++++++
+ 2 files changed, 179 insertions(+), 5 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/23_containers/vector/bool/prX=
.cc
+
+diff --git a/libstdc++-v3/include/bits/stl_bvector.h b/libstdc++-v3/incl=
ude/bits/stl_bvector.h
+index f190d1be5ce..24e5e7bf042 100644
+--- a/libstdc++-v3/include/bits/stl_bvector.h
++++ b/libstdc++-v3/include/bits/stl_bvector.h
+@@ -715,6 +715,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       { _M_impl._M_move_data(std::move(__x._M_impl)); }
+ #endif
+=20
++      // Caller must ensure the addition won't overflow.
+       _GLIBCXX_CONSTEXPR
+       static size_t
+       _S_nword(size_t __n)
+@@ -811,7 +812,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ #endif
+       : _Base(__a)
+       {
+-	_M_initialize(__n);
++	_M_check_and_initialize(__n);
+ 	_M_initialize_value(__value);
+       }
+=20
+@@ -909,7 +910,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	{
+ 	  if constexpr (ranges::forward_range<_Rg> || ranges::sized_range<_Rg>=
)
+ 	    {
+-	      _M_initialize(size_type(ranges::distance(__rg)));
++	      _M_check_and_initialize(ranges::distance(__rg));
+ 	      ranges::copy(__rg, begin());
+ 	    }
+ 	  else
+@@ -1553,6 +1554,9 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       void
+       _M_initialize(size_type __n)
+       {
++	// Caller must ensure this, to avoid overflow in _S_nword.
++	_GLIBCXX_DEBUG_ASSERT(__n <=3D (size_t)-_S_word_bit);
++
+ 	if (__n)
+ 	  {
+ 	    _Bit_pointer __q =3D this->_M_allocate(__n);
+@@ -1563,6 +1567,17 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	  }
+       }
+=20
++      template<typename _SizeT>
++	_GLIBCXX20_CONSTEXPR
++	void
++	_M_check_and_initialize(_SizeT __n)
++	{
++	  if (__n > max_size() || __n < 0)
++	    __throw_length_error(
++	      __N("Cannot create std::vector<bool> larger than max_size()"));
++	  _M_initialize(static_cast<size_type>(__n));
++	}
++
+       _GLIBCXX20_CONSTEXPR
+       void
+       _M_initialize_value(bool __x) _GLIBCXX_NOEXCEPT
+@@ -1588,7 +1603,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	void
+ 	_M_initialize_dispatch(_Integer __n, _Integer __x, __true_type)
+ 	{
+-	  _M_initialize(static_cast<size_type>(__n));
++	  _M_check_and_initialize(static_cast<size_type>(__n));
+ 	  _M_initialize_value(__x);
+ 	}
+=20
+@@ -1616,8 +1631,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	_M_initialize_range(_ForwardIterator __first, _ForwardIterator __last,
+ 			    std::forward_iterator_tag)
+ 	{
+-	  const size_type __n =3D std::distance(__first, __last);
+-	  _M_initialize(__n);
++	  _M_check_and_initialize(std::distance(__first, __last));
+ 	  std::copy(__first, __last, begin());
+ 	}
+=20
+diff --git a/libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc b/l=
ibstdc++-v3/testsuite/23_containers/vector/bool/prX.cc
+new file mode 100644
+index 00000000000..bc97b9bfde5
+--- /dev/null
++++ b/libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc
+@@ -0,0 +1,160 @@
++// { dg-do run }
++
++#include <vector>
++#include <ranges>
++#include <stdexcept>
++#include <testsuite_hooks.h>
++
++static void
++test_n_element_ctor()
++{
++  try {
++    std::vector<bool> v(-15, true);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++}
++
++static void
++test_n_element_ctor_dispatch()
++{
++  try {
++    std::vector<bool> v(-15, 1); // in C++98 this calls vector(Iter, It=
er) ctor
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++}
++
++// A Cpp17RandomAccessIterator for which std::distance always returns a=
n
++// impossibly large distance. This implements the Cpp17RandomAccessIter=
ator
++// API but doesn't meet the semantic requirements.
++// For the test below, all that matters is that the huge value from
++// std::distance(first, last) causes std::length_error to be thrown.
++struct FakeIterator
++{
++  typedef std::random_access_iterator_tag iterator_category;
++  typedef bool value_type;
++  typedef std::size_t difference_type; // should be a signed type
++  typedef const bool* pointer;
++  typedef const bool& reference;
++
++  FakeIterator() : val(true) { }
++
++  reference operator*() const { return val; }
++  pointer   operator->() const { return &val; }
++  reference operator[](difference_type) const { return val; }
++
++  FakeIterator& operator++() { return *this; }
++  FakeIterator  operator++(int) { return *this; }
++  FakeIterator& operator--() { return *this; }
++  FakeIterator  operator--(int) { return *this; }
++
++  FakeIterator& operator+=3D(difference_type) { return *this; }
++  FakeIterator& operator-=3D(difference_type) { return *this; }
++
++  FakeIterator operator+(difference_type) const { return *this; }
++  FakeIterator operator-(difference_type) const { return *this; }
++
++  friend FakeIterator operator+(difference_type, FakeIterator i) { retu=
rn i; }
++
++  // Return an impossibly large distance
++  difference_type operator-(FakeIterator) const { return (std::size_t)-=
8; }
++
++  // These are meaningless results but not actually used by this test.
++  bool operator=3D=3D(const FakeIterator&) const { return false; }
++  bool operator!=3D(const FakeIterator&) const { return true; }
++  bool operator<(const FakeIterator&) const { return true; }
++  bool operator>(const FakeIterator&) const { return false; }
++  bool operator<=3D(const FakeIterator&) const { return true; }
++  bool operator>=3D(const FakeIterator&) const { return false; }
++
++private:
++  bool val;
++};
++
++#ifdef __cpp_lib_ranges
++// Wraps a std::random_access_iterator as a Cpp17RandomAccessIterator
++// except for having an integer-like class type as difference_type.
++// This one is _almost_ a real Cpp17RandomAccessIterator, except for th=
e
++// difference_type. Again, we only care that the huge distance is
++// detected and std::length_error is thrown.
++class Iterator
++{
++  using View =3D std::ranges::iota_view<std::size_t, std::size_t>;
++  using ViewIter =3D std::ranges::iterator_t<View>;
++
++public:
++  using iterator_category =3D std::random_access_iterator_tag;
++  using value_type =3D bool;
++  using difference_type =3D std::iter_difference_t<ViewIter>;
++
++  Iterator() =3D default;
++
++  explicit Iterator(ViewIter iter) : iter(iter) { }
++
++  const bool& operator*() const { return val; }
++  const bool* operator->() const { return &val; }
++  const bool& operator[](difference_type n) const { return *(*this + n)=
; }
++
++  Iterator& operator++() { ++iter; return *this; }
++  Iterator  operator++(int) { return Iterator(iter++); }
++  Iterator& operator--() { --iter; return *this; }
++  Iterator  operator--(int) { return Iterator(iter--); }
++
++  Iterator& operator+=3D(difference_type n) { iter +=3D n; return *this=
; }
++  Iterator& operator-=3D(difference_type n) { iter -=3D n; return *this=
; }
++
++  Iterator operator+(difference_type n) const { return Iterator(iter + =
n); }
++  Iterator operator-(difference_type n) const { return Iterator(iter - =
n); }
++
++  friend Iterator operator+(difference_type n, Iterator i) { return i +=
 n; }
++  difference_type operator-(Iterator i) const { return iter - i.iter; }
++
++  bool operator=3D=3D(const Iterator& i) const { return iter =3D=3D i.i=
ter; }
++  auto operator<=3D>(const Iterator& i) const { return iter <=3D> i.ite=
r; }
++
++private:
++  ViewIter iter =3D ViewIter();
++  bool val =3D true;
++};
++
++static_assert( std::random_access_iterator<Iterator> );
++#endif
++
++static void
++test_range_ctors()
++{
++  try {
++    FakeIterator x;
++    std::vector<bool> v(x, x);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++
++#ifdef __cpp_lib_ranges
++  const std::size_t min =3D 0, max =3D -8;
++  auto i =3D std::views::iota(min, max);
++  try {
++    Iterator first(std::ranges::begin(i));
++    Iterator last(std::ranges::end(i));
++    std::vector<bool> v(first, last);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++
++#ifdef __cpp_lib_containers_ranges
++  try {
++    std::vector<bool> v(std::from_range, i);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++#endif
++#endif
++}
++
++int main()
++{
++  test_n_element_ctor();
++  test_n_element_ctor_dispatch();
++  test_range_ctors();
++}
+--=20
+2.49.0
+
--=20
2.55.0

