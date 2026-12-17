Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13648.1797481712826090819
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 20:28:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=JBpUX6p7;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68117d85bd=sunilkumar.dora@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bDT33920490
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 04:28:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=MRRklzf5UKwTalDIgiKNfl4PJTJQdcm6zMef0DlWmzQ=; b=
	JBpUX6p7nvoWlNtcTzSk63w8ioeVzmpylc+zvFY+BrrTvMKUFSft07OexbkTAh6l
	xjkqZiSnkSodeKabwL3n/aUNCJL3oqsd8TdjSxopfhDHo6iPodzSlKVnPIp5/9zb
	JIW96nsg+QlRE8CxjP1bRL+xsRjWn8QD+DFqZWyJ+BiraHp/ICQEdSxexP7ETohN
	lIoBSvPAcRfkWdxM2tJUlq58CXlAe1lnM+Lbm5oZSU4vuzw51PMD+cmAF6GIBSpj
	qt8t650HVT73Qz1wxVE+Pv6cliNl5HwXpTgPHHtJxlSs+Hch5v0dEp166yevfHpP
	wQdtf440Qoy/wh7jxr50RA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022076.outbound.protection.outlook.com [52.101.53.76])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat6s55-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 04:28:31 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kClzL80Cm2SyFTWB/5/T2pH0dqk8UfxAU+wDK5S3dYcqrhde+Svrl00uoWQjNa7AN2+O1g69Lb49rEaPxxlBWsDD88zzgm8pp/kHVG/SYn+upK5Eu8UJ98zOm22hrZFGjRg+5oXFWuFoipZ9PC8M24RjDGk116k34lrM7iPHA0Ff8HRTVQ59b6Etrd0IWb+FY2QxYAEBMbyynB7q92VOjuQ5aXmH+qvegSDiywVUyDF/ZJvGGPtBaMS5eSCAl7kBBADkbY/4DjO6r3F9ODhHtCs++UMRQp6VdqPD975/zPeya6chWH2DLxRAx1idweKGrGmLoyzNcI6Hdp0reaUvtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MRRklzf5UKwTalDIgiKNfl4PJTJQdcm6zMef0DlWmzQ=;
 b=t0oSv3fd9+w4w6BrYr7Qt/l8ygaF1ua+BIsZ6y9v6J9FdRkSrCgjRL8tpFACtNJfYTDIsw8K2czmAiYEx2SFPWTpXAPiUleSSVrPSWQwCtEJ4qVFcg0i4LDavsPxeFMZckQX5JV49qxef3KkcoLZd6Emh7bzYIwFEb2hN6mA2rq8m0uKq3SAXsF3qNikROLZt8D5ekpJe1cU7nVHQ5L12hHc2jiqxDodTAxvd+/j05Bws3qH31WUHCBgM0WADIVFTj8KCbMp1viGvTgjylG0+d3ks8bt6U80WsiQwLxnbvaMQCouLKjTT2zBZY1UoqfLOPJSG8/K7YRnB+bIkSxQQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DS0PR11MB7901.namprd11.prod.outlook.com (2603:10b6:8:f4::20) by
 IA1PR11MB7272.namprd11.prod.outlook.com (2603:10b6:208:428::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Thu, 17 Dec 2026 04:28:26 +0000
Received: from DS0PR11MB7901.namprd11.prod.outlook.com
 ([fe80::4293:7c4b:a0b5:eb5f]) by DS0PR11MB7901.namprd11.prod.outlook.com
 ([fe80::4293:7c4b:a0b5:eb5f%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 04:28:26 +0000
From: sunilkumar.dora@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
        Sundeep KOKKONDA <sundeep.kokkonda@windriver.com>,
        Randy MacLeod <Randy.MacLeod@windriver.com>,
        Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
Subject: [PATCH 2/4] gcc: backport ext-dce fix for multi-register call arguments
Date: Wed, 16 Dec 2026 20:28:05 -0800
Message-ID: <20261217042807.2094352-3-sunilkumar.dora@windriver.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261217042807.2094352-1-sunilkumar.dora@windriver.com>
References: <20261217042807.2094352-1-sunilkumar.dora@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY1P220CA0013.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59d::17) To DS0PR11MB7901.namprd11.prod.outlook.com
 (2603:10b6:8:f4::20)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7901:EE_|IA1PR11MB7272:EE_
X-MS-Office365-Filtering-Correlation-Id: 007086eb-6cde-4f0e-d11f-08df5bf6313d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|23010399003|366016|1800799024|38350700014|11063799006|261026121527099003|261021123027099003|6133799003|261021121427099003|261022075727099003|261026140227099003|261009223027099003|261022105027099003|3023799007|18002099003|22082099003|260925022911599003|56012099006|260925021311599003|260925021911599003|261102123227099003|261102124527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: T78+Yv+Nhbr2yg03hF0leHGegjQBzmOwxJa3mWadBV2sqbX6S+CPpC/PMJWdGTBxMSc4GyAyOv0teM6+/cltw4faBP3A5lwhLH+1pL3cuWQyzMnkE+5YDhNotMKuvfA+5+tHjhiOLRK/HjXVE3EQjpvYSC2KoPngFGImG5YM7T2xBy/j3th9se2p27oQoFJgGWRMzL/pr+I6wWYVzuLVbw3AbsoBN5B9cvtxmLrNMcQk6mlOZQKj0udSSaBJAO67eO8+H7IWSx4Pzso6gxmQc3ApnxK6B3d+Hbcy0djUSX44k5jCH/v4FLaqf0t91eD6NkaNlY7vfoJ2c0fi6hx5kiMZGjCnCbxfvmQb3e+QvuXThpnUjVF9/rjjINMwV0vfKXGloG2yJusGbb/zuKTeJcWmVyIa3RieR3KeZqzhOA62zNIXpkZYXTwkARbz5L2DOTERMlWdK8evkVBd388ZjFMvm4w3zuTLwjHfVqf3XL9CzptQJ0Wyrs7Feh74tPG+18eZhYUOnZJyA4e6SBmO9fb2u3xgdhtWPM9wXMB69tJIAbJtvHwIexFlBI3dQ0mbt3xMvB5nDRGtsN4kYhInGN/LLT8CVuhRywd2Se0PG9dqrWOM2FaM1r6eCtWnAn5W+3ckvVJi8WwgGfSrVf6d0Q4ZF1dXTPV77GTCN+H7OX+Dj5r9LCp9PiFsq/y3zj9/
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7901.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(23010399003)(366016)(1800799024)(38350700014)(11063799006)(261026121527099003)(261021123027099003)(6133799003)(261021121427099003)(261022075727099003)(261026140227099003)(261009223027099003)(261022105027099003)(3023799007)(18002099003)(22082099003)(260925022911599003)(56012099006)(260925021311599003)(260925021911599003)(261102123227099003)(261102124527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?COifB8m2xrXChQeYykN/doAdS9uDgKLEr0eUBBT4l49N5rXzhTLKEeySJK36?=
 =?us-ascii?Q?NDxkBfcc+O8Ow/I7DgLwnZgqfykao8qbXH0FCsI/A0vQm13psG4MOIMU+4OA?=
 =?us-ascii?Q?PHK83WlmnV83krpzT5I7LbWyx75g1PNbNmt1v+Wbk6lxUPx8CpIH+xRAGqXA?=
 =?us-ascii?Q?oO1K/gUpuQhC2njCiHaALrMr+6hgUfwaO/emz5vdR/R1qmItLaIClxjt+bp9?=
 =?us-ascii?Q?sfes2XXgx+GuM/lNsGqsk+jabF3lUg+vqwL+Bdkq9P9xqPvzQ6Vr7QLVCw88?=
 =?us-ascii?Q?ypctLFxjATfZLnhizJ6UKhtgS0IZ4QrKrQNg/sysa/XjVekUd5Va0VFAAn0J?=
 =?us-ascii?Q?hvRrIoK+f8EB273BxDInXQwyMhAaMciTDQB0bc47mL1flkXD9gm4bSDWxIHj?=
 =?us-ascii?Q?+jGBZ8KEi+OSu/jRFXrJBh8Miaog3O7d3UH06inzkAA1IjuMkheKihhpncWg?=
 =?us-ascii?Q?w+ELEzGTX+dQqXgdmNfiqvnOUEwuWWMOGz9NPCnCPSemYP9T2PBO/6/OfwyN?=
 =?us-ascii?Q?Rvxs8mGUAw9jF3bzfCj1svGZcyIEQRgzO6ghgUL2vgNSvL2dhox28wp87Gos?=
 =?us-ascii?Q?CKnuvYrBjLG4JvyPR1Dy2udQ+dSRfoknV4ZdiasQ2iQn++0K3Oqa9+3fWHzC?=
 =?us-ascii?Q?TOmjS7RnuQ70ZMz3f//SL2WHx9duZGPA3M2oGBtdG4LKsnOZCSiVK63EHaoV?=
 =?us-ascii?Q?IbJZglDRsGinccZZCvLw67DAZGSq9DjFW9g405FXLlsjeWVIshCll7aOpBbG?=
 =?us-ascii?Q?0Y5adPShPOCOfPu+gB/FZaIzuvOKwHSC6O1vRA+6rr8JF9yDBiRZ+xOJ/vmQ?=
 =?us-ascii?Q?cJuPRF1rAzDsVS9DZTp7b0DUHAbZJSrZkgx3MlbAYXdwHggOnvJL4wD7t3Cg?=
 =?us-ascii?Q?4Yfhc9Dmyj7hcUV6noH4/k13puO2OnCEoyTNbhWHaTBvyVhNWJCJwSEBcOje?=
 =?us-ascii?Q?SpwVsf5UZyNElwQgD/nli0cwncHDgFig9iHDkcGjOSGIwDVlgz5LCEsGOUuU?=
 =?us-ascii?Q?gaxOWhBGOQY2I9sfPGbT8BgxsjLGmgSi/7dZlw219G9n8meKmnSw9z3zstM7?=
 =?us-ascii?Q?26m1tjVN6q6fqj6Z27taWC1frtHlNzzsHZ0JXyIjGH6w24bt1/JxvavVy8gU?=
 =?us-ascii?Q?1lR/BO3UpK8ka1BBUK69rxXVWjK9d6nt5Xg7a3NEdWPeeWRgU2bWfgsg1v50?=
 =?us-ascii?Q?xv3Qww0qayVWrl/7OqrwkjYq6lp0ViF93dFRHjLL980MlXU5068TELrmf5K0?=
 =?us-ascii?Q?+xDGLrzEyYsj9hVP5ungwCj5di+ezOmfjQF1eYB50V4lBIPU+E4eu9NaxiWk?=
 =?us-ascii?Q?AGGKQrOJJWLu07I3tSwJUFMGa5+gVeyW6dlTsNRF3p5KcyAzQuiotJZ7iSEz?=
 =?us-ascii?Q?6zX3dB0UUD6h0R2YmmgjEtbQciVr6renlZE1z2F3QWfBWqwh3Y3tl8UEMQuJ?=
 =?us-ascii?Q?8uzsvFNudfZ1lfu3BWKA6Sn7my1xAFb6AHYtEp8PCnP7c0aW3aYSdsYQs2BD?=
 =?us-ascii?Q?epeEcgHPwhsFWlVILgFwxrS0jtrR0mgaRvenw/ni5/nDExZIsm+0x3qLT8rp?=
 =?us-ascii?Q?0kzF+fbYT6gbF0PRYNI/H7/3F2P3Y74dcEG1hqfnnL7kqAUXKUxERZdevzPQ?=
 =?us-ascii?Q?QfwVWTrgsn230n7gq87b7Aj9tNm8qN38ewByL9Pz7jzaTeILV4+fSoBAo4sz?=
 =?us-ascii?Q?3khqrMRI5xUt21uM/ereQny7pd6CUCoGoWUKqc9oeEwX4vi74zMDt4JL8tV+?=
 =?us-ascii?Q?4hTUg5LK919h4Lk4tv/6Xk01pIICRRk=3D?=
X-Exchange-RoutingPolicyChecked: E+H9bvA/uPderO84qIBbEb68rm3o9gMZETN0+wMVUuCIEqJUes+e64sJpQTBlNS4xzA9rIzQ0/KddLlCbSjIia1yEwbtLVFCFtaFAORvMyVVm0kcW5G2+FbDX7Xsyehs46Kp9MHw9OS/fBLjLgnjVdpW7A8ndm47Uolak5OeHt4UzxPL5Md8OinF04Tdrs6K980nnLnmyFQulo0ATx8tNEZb31p/5+91wuROmeMkH2t1QiRcsaNo7qHdA2LMqfs6g8byabIyAqTiTi1Yoq6lhY78w5+0Lcbkcyu3IrELU2W2T1hBWsE+2VRFpei8J95UFuv7CbiuHRgJaNsHHcTglA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 007086eb-6cde-4f0e-d11f-08df5bf6313d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7901.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:28:25.7406
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EnrntP6cKokQ5v1MmPRwQITnhqFwAHqpbOYqceEfvRshw2z/C6ilyWLDsSnuUzVWnccOYk8d2+XAIPedtO4R47Ii7veVfY+kNhD1z2NmDCg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7272
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX9lARiPQ6mEco
 rHEaRdTlekWMB1CllNuX4+LlZAIzvTHkPHLugsvJNhDe+fFMYaPKvX0tpwiIt9vA99clUDueJYG
 GobdQUJHSls0eMfDWtoAQn0HwD2uEkzTul97syXaT3dw5MhuDoyA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX3azsmSd6yKNI
 HwRElC9yF+cqloG7weSbuzdnedQxo6tIzIPDtRqWmhL30TJLKYwU5KK9wmIEfmRDg5m3ep2TJVn
 aIIOEWiqcmK5o9Qfv6CXxeMeasWzhlXY4qKSvkisZ2C6rKwz8pYNeXtktwUaCG46XlcWaBK3PrT
 krSqLGK3NkZFatfVL/5WJO8sxgHIm1rIf8BIWHyeaQWlvy5v5g4zfuL263SACLL1cllLZ2APTH0
 umG7MTHXukf1LXBOkiGpZtC9FJ8QlK/ApKolIESRM3CIUdaZM2zQHW+YXz9RI9rFPKojJIMpGGe
 rxYqcKR6skQjfA6iWDulkrtnpb6JnYyE4Wb4BnTReKYKsgNIQ622NCO9Y4+YIXf7iTfyD0sAoaV
 9do3NEIjlri6nzgCOoOIbwomdDnoZM8vV2ZqC1I1XpxvZh+ONIZVI9OBMW1Q0ZRP3BkzgjsEH+/
 0uhrYITAJ8ygkd3v4sg==
X-Proofpoint-ORIG-GUID: EXBzI9NM1FnJsxeOB5FBXPTCaux_NDBX
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b2364ef cx=c_pps
 a=6LX95kau/ZuHJnH6QujO1g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=mDV3o1hIAAAA:8
 a=t7CeM3EgAAAA:8 a=ou4BHMiMAAAA:8 a=pGLkceISAAAA:8 a=1RTuLK3dAAAA:8
 a=z3ZY2wpexUbB4zUCR_8A:9 a=FdTzh2GWekK77mhwV6Dw:22 a=94axVH-EVPlaq34cU_wL:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-GUID: gyOJ_wttrY6Cr0nZTcq-oEujIIxw9U2P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170017
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 04:28:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253135
Content-Type: text/plain; charset="utf-8"

From: Sunil Dora <sunilkumar.dora@windriver.com>

ext-dce only marks the first hard register of a multi-register call
argument as live, so it can drop an extension that feeds the second one.
On aarch64 this miscompiles llvm's ARMLoadStoreOptimizer.cpp at -Os: the
length of an ArrayRef passed in x2:x3 is spilled with a 32-bit store and
reloaded as 64 bits, and llc crashes while generating 32-bit Arm code.

Backport the fix from the gcc-16 branch (PR127367); it will be part of
GCC 16.3.

[YOCTO #16390]

Co-authored-by: Aishwarya Chakali <aishwarya.chakali@blackfigtech.com>
Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
---
 meta/recipes-devtools/gcc/gcc-16.2.inc        |  1 +
 ...-spanned-hard-registers-live-for-mul.patch | 98 +++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0032-ext-dce-Mark-all-spanned-hard-registers-live-for-mul.patch

diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtools/gcc/gcc-16.2.inc
index f6ad0b3ea2..7c2eb3e6d4 100644
--- a/meta/recipes-devtools/gcc/gcc-16.2.inc
+++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
@@ -80,6 +80,7 @@ SRC_URI = "${BASEURI} \
 	   file://0029-CVE-2026-114691.patch \
 	   file://0030-CVE-2026-115455.patch \
 	   file://0031-arm-Limit-NEON-vector-misalignment-handling-to-vecto.patch \
+	   file://0032-ext-dce-Mark-all-spanned-hard-registers-live-for-mul.patch \
 "
 
 UNPACKDIR = "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0032-ext-dce-Mark-all-spanned-hard-registers-live-for-mul.patch b/meta/recipes-devtools/gcc/gcc/0032-ext-dce-Mark-all-spanned-hard-registers-live-for-mul.patch
new file mode 100644
index 0000000000..b584e50f60
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0032-ext-dce-Mark-all-spanned-hard-registers-live-for-mul.patch
@@ -0,0 +1,98 @@
+From 0ae655f455a253be1af00728e1d5097a931640d8 Mon Sep 17 00:00:00 2001
+From: Zhongyao Chen <chenzhongyao.hit@gmail.com>
+Date: Fri, 18 Sep 2026 15:57:01 -0600
+Subject: [PATCH] ext-dce: Mark all spanned hard registers live for
+ multi-reg references [PR127367]
+
+In pr127367, ext-dce sees multi-reg hard regs like (reg:TI a0) in call
+fusage on riscv64.  It fails to record a1 in livenow, so the preceding
+extensions are wrongly eliminated.
+
+This patch uses an iteration over all spanned hard registers (via
+end_hard_regno) to mark their chunks live for HARD_REGISTER_P.
+
+	PR rtl-optimization/127367
+
+gcc/ChangeLog:
+
+	* ext-dce.cc: Include regs.h.
+	(ext_dce_process_uses): Handle multi-register hard regs.
+
+gcc/testsuite/ChangeLog:
+
+	* gcc.dg/torture/pr127367.c: New test.
+
+Signed-off-by: Zhongyao Chen <chen.zhongyao@zte.com.cn>
+(cherry picked from commit a87de1ad7ab071584907f123ffd7940b3f74f17c)
+
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=0ae655f455a253be1af00728e1d5097a931640d8]
+
+Signed-off-by: Sunil Dora <sunilkumar.dora@blackfigtech.com>
+---
+ gcc/ext-dce.cc                          | 12 +++++++++++-
+ gcc/testsuite/gcc.dg/torture/pr127367.c | 26 +++++++++++++++++++++++++
+ 2 files changed, 37 insertions(+), 1 deletion(-)
+ create mode 100644 gcc/testsuite/gcc.dg/torture/pr127367.c
+
+diff --git a/gcc/ext-dce.cc b/gcc/ext-dce.cc
+index a008ec910f35f..78131a41d5522 100644
+--- a/gcc/ext-dce.cc
++++ b/gcc/ext-dce.cc
+@@ -37,6 +37,7 @@ along with GCC; see the file COPYING3.  If not see
+ #include "dbgcnt.h"
+ #include "diagnostic-core.h"
+ #include "target.h"
++#include "regs.h"
+ 
+ /* These should probably move into a C++ class.  */
+ static vec<bitmap_head> livein;
+@@ -1028,7 +1029,16 @@ ext_dce_process_uses (rtx_insn *insn, rtx obj,
+       /* If we have a register reference that is not otherwise handled,
+ 	 just assume all the chunks are live.  */
+       else if (REG_P (x))
+-	bitmap_set_range (livenow, REGNO (x) * 4, group_limit (x));
++	{
++	  if (HARD_REGISTER_P (x))
++	    {
++	      unsigned int end = end_hard_regno (GET_MODE (x), REGNO (x));
++	      for (unsigned int r = REGNO (x); r < end; r++)
++		bitmap_set_range (livenow, r * 4, 4);
++	    }
++	  else
++	    bitmap_set_range (livenow, REGNO (x) * 4, group_limit (x));
++	}
+     }
+ }
+ 
+diff --git a/gcc/testsuite/gcc.dg/torture/pr127367.c b/gcc/testsuite/gcc.dg/torture/pr127367.c
+new file mode 100644
+index 0000000000000..ed87f45e6f85d
+--- /dev/null
++++ b/gcc/testsuite/gcc.dg/torture/pr127367.c
+@@ -0,0 +1,26 @@
++/* PR rtl-optimization/127367 */
++/* { dg-do run { target bitint } } */
++
++#if __BITINT_MAXWIDTH__ >= 96
++_BitInt(5) g;
++_BitInt(65) prod;
++
++__attribute__((noipa)) void
++foo (void)
++{
++  _BitInt(6) t = ~g;
++  _BitInt(96) m = t % (unsigned _BitInt(96))362;
++  _BitInt(5) r = __builtin_mul_overflow(t, m, &prod) ?: prod;
++  if ((long long)m != 297 || (int)r != -9 || (long long)prod != -297)
++    __builtin_abort ();
++}
++#endif
++
++int
++main (void)
++{
++#if __BITINT_MAXWIDTH__ >= 96
++  foo ();
++#endif
++  return 0;
++}
-- 
2.49.0

