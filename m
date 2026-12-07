Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14548.1796644195876214894
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 03:49:56 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=hKoWtU/r;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6801c82961=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQndb717785
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 11:49:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=yfGWMSci8
	cB/P58lvlWT3KASvhxl6np0Y2pArfVjjFo=; b=hKoWtU/r6d0BHvxPXQc3u/2DO
	fAOcied1dHUsrhu0i3LaQKglCoEcr9eG1E/twxuFLfUWf0FS2AZqz1cLjchJEpr5
	M++yWK83GLYZezjzIqezmDJ15zk03+24GNha9Q/X/ODAaXMrGwZJZWDQ5ea4coKb
	sMtX4KOFrDPCmml0AxNXUo1p1fC+gHIIqaM9ZOwbf3G/1EfkFszi1Uric8JEvERy
	9hhJ8LyrqpAmJcXEQiaPUanGCwdf/+ZOi9msSIfHCyy7S996R7WHrXXFt+BAM4nn
	V1RguaavYgvzKDFkNu91oZvn3SEecXddF0KDW164dpFm8w5bWm5B7Rhp2qQIw==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022121.outbound.protection.outlook.com [52.101.53.121])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jc7tvtg6j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 11:49:54 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xT5DBmgNvIJm8z2J2WWwtpLDri9cN1NdHexuEdQdTfeeK+JwoKiZkwwGhtzpIxJNc0qDkpTrXwSV7kxaS3CR3FdJDJ4QQ17BSbS4zJHmywi7mE/AJAcTVi3Ro3tHNcn9p19MoPYENv2p/ykrNkNCWHV4vbN+HQ71iRQs7R2BTcbpvFOvHKWVrsEajBjjnXU50VmD1MFDXFaND85wDlxkoRlLYwYkUqGDsWPrNZ1u5WiGpC4k3NM5gekQWR4k3bTSfKf9aszssNld0OVQrVpdpf32oeWZsiyKgkkLBwra7oyoIB2i5AKRHBR8aCReXdtt0oKcilFsI9yZM0RJpjUIJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yfGWMSci8cB/P58lvlWT3KASvhxl6np0Y2pArfVjjFo=;
 b=USdHxPvPi+Q6in6YADefa0j8uSrwEP+SowDqznVXyYZugqQru7PaAguuv8Gn1fnFw8v8BZZS5acnjgeM/gL8fOhInH51bmv0ZaY1IrmXlCO/cKJ2jXCGXvLYGTClJuRuT6javpy/gAvwqDAvaa093VYFeEge+qCcoDsoUI0nDErg9s0EtDv2cP9dpdqmRqexaG6kksFp0/7kTaq4aRQPxfa543YUZWiNdrW0mU9sCbNAyL7S1k83KYvO+yri+JtmXm9ovP1A12DcCUp3jgozafYDu8q1quErtdexw7NK1jMtMq4ut+4bXBp0nVo/4Sry+jFytvewepSbBsm2umG/pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MW5PR11MB5812.namprd11.prod.outlook.com
 (2603:10b6:303:193::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:49:51 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:49:51 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Sundeep.kokkonda@Windriver.com, sunilkumar.dora@windriver.com
Subject: [PATCH] gcc: Fix for Wstringop-overflow test failures for arm
Date: Mon,  7 Dec 2026 03:48:43 -0800
Message-ID: <20261207114849.2509679-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Type: text/plain; charset=UTF-8 
X-ClientProxiedBy: BY5PR04CA0020.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::30) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|MW5PR11MB5812:EE_
X-MS-Office365-Filtering-Correlation-Id: 29b9b801-4363-47bf-68a6-08df54583392
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|11063799006|6133799003|261009223027099003|261009223327099003|261009220027099003|261009221727099003|261009221227099003|13003099007|18002099003|56012099006|260925022911599003|260925021911599003|260925021311599003|10067099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|38350700014;
X-Microsoft-Antispam-Message-Info: jcHYw5DsktIUGCPmn/m4gD/KDONyia8m3JP1iftajsziNhCUajwvQC+RJqQ8rL2HkDIBIBXxjbCkwber6IdD2OSONcWUyubY1H1XsuJzvOJ0Zh9zFeMRBNCVtyBceM0zrLOz5Wmr/1gE3KMpVTgmO9LUqSRRhchI9yqTu0deifhqWrlPCgVYnWevaCAQPuwjWxMNbEuDqcuwk/s8e8MKBsQT2JKM9TWydrvMQtEf9UY74Jo+CWfumAuOatOmZVIopCFrtA5tLmsC7Qtkj9OUXDEm6rpxUn2Ky7HXDaiL44B2fjrEOkb8DGZvAwII+IkJbegK7yoAEjB+B4b6VSCK+lFEstWY2ZNtXYGtMA1BiRjFTogZrGapN2Pu4mFmo1Wk5TA35rlNaNWWhe+9gxUuXhlb81OwjWNUJV/dxdkEBtDYrHysuSSZ9n42eN5nA8q5Q2cxz/NMswWKEKuxd1r0wHlBdCQmQz15hGMbHsUNOTj+7DujHxA0G4uArD8MaVMTEa2Da9veQ9hGNYNfk6arf1/4vWa1RglG0T/IXDBEqRam5YszI0SO4TbCB1pMlImE/CPWQGMl+sZXjRYA3JGV6SWrrNjtvzmFh5gCX/C9qG5F4m2ENBV44wDPymuAoxP7RPIxcNxLlApEE9SIac/9lWYNYlbmdHJja6f+ezILZubGW6eVV1qieaMW58SE99FIoSuZkAcsQuJLBaI1goJZIvWUe0pLhXXG6l8GICkxbxo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(11063799006)(6133799003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(13003099007)(18002099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dnlHMHljcGRRN2RaYm5NZkJ1M3lpVE56UDl0NWE2SWlxVDAyTFdqamlWUDVG?=
 =?utf-8?B?R010RHRKaDNPR3lWS012b1NiYWFxdjNuYXNhV0dTM1NsSXIyTTVsZEV4NWhl?=
 =?utf-8?B?SjhNWXIraWgyNkFRWWZzQ3JvRm1XQW1nb3dTalZIQTd3Z3hSTE9jaVN5S2p1?=
 =?utf-8?B?ellsSHlxWXpvVmViVVhEbGI0K3dpOHFDZUYwbS9vT2JsdEFVaUNILytYNzcy?=
 =?utf-8?B?cU90R2ljaWl4UzhwMTNxVXBVTmdHQmYyTTJGQmw2Zml1YXlFR2RWZW5HQmFW?=
 =?utf-8?B?K2w1MUYwOUM3NGNuMjJRalhsbXN2RzZmVkJ0MzZlZnExZElLSjJSSVpnd3lX?=
 =?utf-8?B?bGY4K1k3Y2Z5NVc4RktYejZCcldJcHRZVC9IZjh0Y3ZxTW1vcEE5azlrZ1Bm?=
 =?utf-8?B?bTdDY0tBamNXcXlWY08zQkNsd3VweTgxVjNFcWtkZFZ1MG1CdStzVU5IdHRx?=
 =?utf-8?B?cnhQZENXcGdibVFIOHppL1d2cHh0cmwzMS9pZzAvWE1XU09aN1dxNXBOVjVB?=
 =?utf-8?B?TWhlSy9seEpSQ2ZhMlZBZ1VRVE0xYUsyNlh4NmpBcW1QK1NSR3VMTHhySm9i?=
 =?utf-8?B?M1JOTmhYdDVJOE9tTnA2bC9SWHBJc1YwTFpIcndDdnR6SnlvVWRZTWc1Lzll?=
 =?utf-8?B?bGRpN1kxcUhwQXlLMlZ5V29XakFpNU1Ya0M4RVEvcnBmZUhnOHdMOHZMdUpC?=
 =?utf-8?B?K2JseGtJQnNBajVNVUcrU0k2aHgvZjhVSVBBa2hOSloyRnhsL1Z1RWYxL0c5?=
 =?utf-8?B?eHdVaG92V1pUc3JBVnJZK0tBYUJ0aC9RVHRvSlZvdWpjNzN3QjhQbnNXbU5C?=
 =?utf-8?B?SnlLb2UxNFlRakNvUWtickpYZ2RBd2J2RDBJcWVHenZFUmRyRTRBeTNONFVs?=
 =?utf-8?B?cmx1NWErVklQZThlN0ZRdW1tTVZKSlhJYW16NjhOV0k2WnZjdTVCU3lQRnpU?=
 =?utf-8?B?eElEUG41NC9kU2RGcU1FamhpdmJMWkYwNEszZ1JXRTIvSnlLZy8rZ1Ixamw3?=
 =?utf-8?B?VitEbktGOWNiOXJ4N0hyTGpEVVRnK1dsRWtZY0toZ09RSVl1Um1ZZlFkTGtX?=
 =?utf-8?B?YWVBdjRxVURwTXlXRDJZREtRT1l5OFlxSnZzSjAydER4b3R5RHNxdkNQMlYy?=
 =?utf-8?B?bC9ldEI1RHRDamVDSk1XQ1RiSkd0R3E5Y1ozOUlRNFo5N2xDaTQ4b0lXU3Q1?=
 =?utf-8?B?OGZlVmVQVHh2cTJUNUFCZnhhblVPOTlidWZwZ0swVmt2MEFLNnVaWi81Y0d3?=
 =?utf-8?B?cXFBR0NFUFJub0dNalFOQ0hlc2xMOFU0eWZ2U3JWNnV1R05USVlRTUFIN1Bh?=
 =?utf-8?B?bXQySytvdlpOSUVuZlp4RVIzbGlvNitSUkMxMDRFS1NCMWhvMDBoRWx6T1ZW?=
 =?utf-8?B?dWU2RllZczloRER2VE5UeU15Q0YyR21VMTJIMkhpU1QwY296bkFNRVEvVnQ4?=
 =?utf-8?B?cUszUEx3QW15a2dwWkF5ZUxMQlV6Vld6UzRnSm5sK05xczJINTBEbEVTQnl6?=
 =?utf-8?B?UVd6Q0lpaTNPSFFqQ2VZazBIOWM2eDZ5RWZBTDJha000UkdtaURleGNsWmZR?=
 =?utf-8?B?QnZPQ2Y0UVJwUDFOdllxdVNPR1o5TUxDR1dTSG04cG1yLzhBaUphZ2VsYStD?=
 =?utf-8?B?ekZoZitFTk03OGxCeXBhRjVzYXh5ZXhqRlk0ejQ0UnVzNlVuQVhZSlJzbE0y?=
 =?utf-8?B?anVZQ1NNUWttWElZbmQwc2lMUE5RYS9xeXJHYUNGUGl4Y0haQkhhRndCZWRp?=
 =?utf-8?B?NkZMWVIrdUJ6NUJ2SllSeXA0UWdNWjlzNWY3aWF3amhjL3lxMnVzK01aN2gy?=
 =?utf-8?B?dmNrejBpZ3EydTBHZjFFaWh4Z0o5ZGxmSWdHd1g2bGdMa0dCT1Q5L2dOdnJn?=
 =?utf-8?B?ZzdQRVJxdHlsd0wrVkNRMnB4dDN2TmZJeDlEODZPN0hUMTllSUdpOHA4T3Vs?=
 =?utf-8?B?VWYxdnpiczFTWk9NQ1B4QkdUY0h0cy9sZmV6VkYxWWVxWk9sR2w4ME1wcmF2?=
 =?utf-8?B?bzhBUDNSU1hJdjEzWThOVHV4aTFNVWo1S0w0WE04SDdZSWdWZEhHei91a0FY?=
 =?utf-8?B?eHNIYjdGcmozejVZSGhTWjZUNkZVTkVNQWtRNERVUy9IVXJVWjlRdHBNZWlL?=
 =?utf-8?B?dG8vYUtaUlo5VVZmS1g4L3dhSWVQR1EwL0RRYVh6eXRwVjk4M0VHYWNNQU5I?=
 =?utf-8?B?ei8raWhzNVMvN3MwUTNwM2c5elk3a2Rka1NQUWxLV1R0SS9WQjBNbnRWaFpj?=
 =?utf-8?B?SnVxamNnQU1GWnNYdTdTQS9RcEpxc1NrenRURU5uNnhCczB4SnNXdlFIZWI2?=
 =?utf-8?B?U0RpYUFLdU9OU1dlelplZlkxcDZkTEdjNUlhcnVDN0IyN0dZUGpOOUpqbFZI?=
 =?utf-8?Q?i9aSpv4aBji2yRFM=3D?=
X-Exchange-RoutingPolicyChecked: WH7XrCZgFSz3m3olr2MdRWhwuR2eTlw6mFpz/gq67liTy1SUs8kWyOvpoLaXgkI9dqNFI0vOAOLMeY7N0mk0gf4AK9zzTHY3TqkHGdR63FxaZHpywVqHazY2HU+Y7itmswTXuMQhIbEE4BUla9Hi81DzJuDapg+DPj8YLulC80yDIiYY5s29EU+2vC5JRUNl2y/xkN7xZu2t/Ya0RSJgLot+ga8Q9DcT4qyI1SnzZGtyBGAUjlC6fx8D0JieFrTFFepKA/yq0s0Ur0Q35lwXCDPhOq4hhFqPOvhHyjyNqQ2b9ltMlBJP2ltBC7AEqaAsrUHDn1DncD99r1n3QUqDfw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29b9b801-4363-47bf-68a6-08df54583392
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:49:50.9726
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vm/NQdVTkb62vOrEU9gspfh8UxNfNg2amOhGmV3BOGhWyUN4DQDhrLQu9fARFomABNohiwQAZWI5TYF0E36O0r8JxcFu7vMqhaxZ/xOLDdE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5812
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXzocHN4Lpq6y0
 qUdVrGtPCSezEjsbT9KJ7c6xcCkEQm8+IvidkqR8nd197cphPVKyJ5zZhn6yOQVlRo3vx0maY2W
 7mKITe+0QKf5+X/WONYat0AJjgbnpCmqNo6W1R4WN3tlJgrXAT/fohuXlJ8kpKx/Ji2wSsLpc3Y
 j3NIyObslVHj74kANOKoNPPhf/hk8aDblNFNjU7uerKz2g/OUsyKP68a8sQC6awCmvMjFODoY1O
 hvRmbUhygw0PlHurTIefYjJbX+mKrSChSwknTatntAwHbHH/njSehhEm1m10KznwydUtXtDNabM
 f7pNnqYgk2REDUfr8PdfjUtKl90V6G/l3pyPoti4+TRZbcUVvzUmAr3yazMyvQKT1LvjFm1cC03
 foXEjqs0fVOHzDRZ9WjEqG/I5TUJdsJ+8tTmhfnSYpD/QrI8E/kCJcTvfPTe8r3RXtC7LZwEBjp
 hSJNjKQo6b5+mspaEOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXxV2S5KYhAvtb
 Wsxlb69ZxTRqf0rOe4kBLZbEh34Q5E0XJlv5UH913gYMkd05YZqm8E/RWpftnnFFylwfgMrWbC/
 OKlIx+hXANXd6bDKllB2QK5vrhbwjlw260vNmVkpSQWUIlCLgao0
X-Proofpoint-ORIG-GUID: V6ZBdfw8xrm5m5k9tkwZkNbydowcmLn3
X-Authority-Analysis: v=2.4 cv=L5aI0OT8 c=1 sm=1 tr=0 ts=6b169d62 cx=c_pps
 a=oNnptLBqb5AYfyJu2OfE3A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22
 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8 a=t7CeM3EgAAAA:8 a=8b9GpE9nAAAA:8
 a=7CQSdrXTAAAA:8 a=SoSShgEZbR-Ouzm73W4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FdTzh2GWekK77mhwV6Dw:22 a=T3LWEMljR5ZiDmsYVIUa:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: V6ZBdfw8xrm5m5k9tkwZkNbydowcmLn3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 clxscore=1015 bulkscore=0
 spamscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070036
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B7AQndb717785
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 11:50:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252190

From: Sowmya Sathram <sowmyasathram12@gmail.com>

YOCTO [#16343]

Fixes Wstringop-overflow failures for arm.

Only use the NEON-specific misalignment checks for vector modes and
let the default hook handle non-vector modes. This fixes the
FAIL/XPASS results in g++.dg/warn/Wstringop-overflow-*.C on 32-bit
ARM with NEON.

Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=3Dd903a=
af3911b3ea91cf0b587add7815025883660]

Signed-off-by: Sowmya Sathram <Sowmyasathram12@gmail.com>
Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/recipes-devtools/gcc/gcc-16.2.inc        |  1 +
 ...ector-misalignment-handling-to-vecto.patch | 46 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0031-arm-Limit-NEON-vec=
tor-misalignment-handling-to-vecto.patch

diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtoo=
ls/gcc/gcc-16.2.inc
index f0779b14a9..f6ad0b3ea2 100644
--- a/meta/recipes-devtools/gcc/gcc-16.2.inc
+++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
@@ -79,6 +79,7 @@ SRC_URI =3D "${BASEURI} \
 	   file://0028-CVE-2026-115456.patch \
 	   file://0029-CVE-2026-114691.patch \
 	   file://0030-CVE-2026-115455.patch \
+	   file://0031-arm-Limit-NEON-vector-misalignment-handling-to-vecto.pat=
ch \
 "
=20
 UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0031-arm-Limit-NEON-vector-mis=
alignment-handling-to-vecto.patch b/meta/recipes-devtools/gcc/gcc/0031-ar=
m-Limit-NEON-vector-misalignment-handling-to-vecto.patch
new file mode 100644
index 0000000000..76ff4000db
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0031-arm-Limit-NEON-vector-misalignme=
nt-handling-to-vecto.patch
@@ -0,0 +1,46 @@
+From d903aaf3911b3ea91cf0b587add7815025883660 Mon Sep 17 00:00:00 2001
+From: Torbj=C3=B6rn SVENSSON <torbjorn.svensson@foss.st.com>
+Date: Mon, 19 Oct 2026 18:26:11 +0200
+Subject: arm: Limit NEON vector misalignment handling to vector modes
+ [PR124342,PR124619]
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+Only use the NEON-specific misalignment checks for vector modes.
+Let the default hook handle non-vector modes.
+
+	PR testsuite/124342
+	PR testsuite/124619
+
+gcc/ChangeLog:
+
+	* config/arm/arm.cc (arm_builtin_support_vector_misalignment):
+	Only use the NEON-specific path for vector modes.
+
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=3Dd903=
aaf3911b3ea91cf0b587add7815025883660]
+
+Signed-off-by: Torbj=C3=B6rn SVENSSON <torbjorn.svensson@foss.st.com>
+Co-authored-by: Tamar Christina <tamar.christina@arm.com>
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+(cherry picked from commit 76a0390cadd09eecee4886c1845d19f185517258)
+---
+ gcc/config/arm/arm.cc | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/gcc/config/arm/arm.cc b/gcc/config/arm/arm.cc
+index 41808e42ab15..9f83e36d20c0 100644
+--- a/gcc/config/arm/arm.cc
++++ b/gcc/config/arm/arm.cc
+@@ -30745,7 +30745,8 @@ arm_builtin_support_vector_misalignment (machine=
_mode mode,
+ 					 bool is_packed,
+ 					 bool is_gather_scatter)
+ {
+-  if (TARGET_NEON && !BYTES_BIG_ENDIAN && unaligned_access)
++  if (TARGET_NEON && !BYTES_BIG_ENDIAN && unaligned_access
++      && VECTOR_MODE_P (mode))
+     {
+       HOST_WIDE_INT align =3D GET_MODE_UNIT_SIZE (mode);
+=20
+--=20
+cgit=20
--=20
2.49.0

