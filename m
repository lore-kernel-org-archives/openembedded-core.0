Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13840.1797481713326573458
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 20:28:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=KclzLtGM;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68117d85bd=sunilkumar.dora@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bcBW3921301
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 04:28:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=Rf5WxvvVowjEtIX4hGlqkPmDFJBsi9kpimzFUkvfQps=; b=
	KclzLtGMa6R4dDdyfouP0fpzvMMlPXTeI5QUL0tGI0AtHhiMRNphMiOUvIACXXNz
	YgGqpDtVAkLD2OiaHR/nYf2IcBv3O1ejU8aa3So4aQGSPZgPm7TAEI1s4B3TP7bI
	GUwImHNMv7kPmcJBMrWk2Xfq+UYKfkXLSccwTfny4wilcV1orKiXcZNFx5iT+7u/
	n4YHU7CR2dmZzjXrFlTIHWbKQkL6PvKQcHyJj6+1aHIlRndxE1j7qwh9cGjLLhYq
	/wkc+tYtJ/SJA/oncQvVFCYhibKx4SoFTFwfu+udOgBuv0SMIDJ1nX7HUwc92VZ4
	Htl0o7Z8Lnz2fQmf0dTWUg==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022076.outbound.protection.outlook.com [52.101.53.76])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat6s55-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 04:28:31 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xgP8lZ9s6AUnn6DCo79EA3oD+lJweXbxKtoGLQ9RirBHOLUB1efJIsRBlLjXBhHt6ULnfMgzAaSTzISU3eyVR2Edh2z4NImypEqLR8v684+YEMxosE3oBRjlV58FRXED9Vbs4Y3SagXQdAYN/2wArStAr33E0aYeH6+kQ52aT0n0zVuDz+rCqQv/lIJXeGn0pfBIEWQzdldL/B4XX7J3n45nkPH/veaOQGwoTjN6k2A6JEYE9FROlO7bD5MVtdcWtk1ImAY6Plqi4UuaLLggSholt1VblIyPYfyefxkh/a1ETV/E954Z9V3NDLWcpQxURKFb0e6W5iGSuDF9YeCadQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rf5WxvvVowjEtIX4hGlqkPmDFJBsi9kpimzFUkvfQps=;
 b=tw0TDeoejJSZu9Gp+AXcZGJGLdO2z53Cs8ftWdsBq4wdK7lT4KmFcHyxWjRJ46OCG0euBanapdLQoL7JIodw3rwP9H1G9H3YbFKEIzQzqQMlv5gKLN3oelW1p3Hm01M5fcf2b+3rxqdlhGoFr/9fjneY9klbuNne09sNgcLOHfwZgVizmjr8qenIkN1INfa0cjnh2Qp7W0b3q+QmUXDUbX8qUnoOZ09dHsJrcsa6Gp44wHiGQXz1X/kXY4Y5mzFr2R/VS7851OxuklzB9eJZyoggCCzfcRyXUO7Yx4Fj0D+5N1oY6JW9ZWQhhVm1jns/NeeH6jp2rWx49EamcOnoQg==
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
Subject: [PATCH 1/4] clang: point cmake at clang-tools-extra instead of symlinking it
Date: Wed, 16 Dec 2026 20:28:04 -0800
Message-ID: <20261217042807.2094352-2-sunilkumar.dora@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: b2cac5f5-7a1f-44fd-430e-08df5bf630e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|23010399003|366016|1800799024|38350700014|5023799004|11063799006|261026121527099003|261021123027099003|6133799003|261009221227099003|261021121427099003|261026140227099003|261022113327099003|261009223027099003|261022105027099003|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: zSbsu93LvG5/Ems4se1/YyDOfF1OSAEK4qVjZ2FJc9D2xxIa9iR64hq74iQVze6SHXjqwuxKfy7cCkrfktP28khO01a9QbnYoGCCKz8hrGahCQRkUPTOI5TvweVNPiVxQv7jUdpSFoYthM3fyqwI5yKELBZVf8HRA/bkAkusZQPhFk5fQekpoghlCO0wnPEIpQDwA6r1xGvk2ytYmhIOcwey62MmUqzkMLtu/+W+X3e8KkKGeqFhpceFoKMQSLcadU0OxZ97zf8eHi/HK4adbLtO2a8JWMUky3ZlVlJ28I22HW+au3kpmDGPpX7nXIVmUlORcaa6qeirbi2eEDh70ZFn/QUJ43UhAXHCjoWn5aDInutJUYqxBmItT40S5tWAJ2buFkut0Fueh3SNhjgWK4mFQkVZY/QbQYX8YL8nsV04lEhLhCaWqZOkF7RYp0Z++CHGk89U2wW1TWsHhBIPE98LxDVRdnzdFROuglJcsEHM0SUjJ6SpRh8e4SAreLcTFvPTprHXfoeAnPpIUO4bBhprW3sA4m/qeLDppMWeYGxzvUVXmplmLCRiFu5ElRDsYevd7NEtnhFVfQTtp6HhhdWSjQJNOlchIhvrtx6XcxuoHMRyWR4zxIt8VOakfLRX+G/jbZeFy6iQEMPa73RQ9guwFt8xT3Km6gK1jhDlLvM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7901.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(23010399003)(366016)(1800799024)(38350700014)(5023799004)(11063799006)(261026121527099003)(261021123027099003)(6133799003)(261009221227099003)(261021121427099003)(261026140227099003)(261022113327099003)(261009223027099003)(261022105027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5UhvRgdY2U2Z4iKmyDF6JPFtdbPFaDdxM7k1p5wqVlHOg2G87pXhb2/2pOmS?=
 =?us-ascii?Q?dekoZOaU5FZUiixEbBnn5B6Xm2pRBveC+tksaCo4Jm9ryfdTpzig/noIQeLP?=
 =?us-ascii?Q?bEl/yZ+Px9m+wa9OupxnkrLDWXzPcw3eKP5zuQkFU4WAGvVRIJbxM5aGm8Su?=
 =?us-ascii?Q?Yd7pwwv9bEbSboTQaYx72x/wlD4UV6gD509LPSP3Cc7Od3icccOCSn2O2sps?=
 =?us-ascii?Q?io1174/Rt6B8afyayWiokHImZPROP30FIfK/jaqy2XIm0/WsVyt/Xlxczm9L?=
 =?us-ascii?Q?h79WfKMQhnE0v2HZ5Huw/jpQrOkfwrRvPBVWiTmdkD5OLSNUzukecSmPJt/U?=
 =?us-ascii?Q?/UKqLqo0o7yhXAsrhVkyjudjKUrVsvWbc54999ApSLmEgKUdY0W9QzlCewI4?=
 =?us-ascii?Q?lEdpEsdTQ3xcU0Btunbr2MSN7GHAv9vf04+IT4DtdRLEBQHfYEOr8bRtcsn1?=
 =?us-ascii?Q?pxHqy5m2dnAAq4Yyd49W5ZOkZkWHR6u4wCOvLqPZpjJOD1R3YJERSANkn7bW?=
 =?us-ascii?Q?d1ansXzhF9CE8dxMdLDvPbUIAN6etG1CX3dtkP2HOoXQh7BJQENv4eOQZBb/?=
 =?us-ascii?Q?nQi+xLlqOwvHh5Sb6694Ou/QgrrsBr5KtLPGkIcs1cqRNR2600oTxN3f4ejg?=
 =?us-ascii?Q?cy1bPh4Dqy+bLZqsLzVc63qipiuBYNjN2JafpjWSLd5zWvH6bB/EInRzFpK6?=
 =?us-ascii?Q?qnDefgQchdmvAjzRqQdfV3YeENNBUzdI5fpCPPStZwYa8oW0jzuwPf0y2tES?=
 =?us-ascii?Q?MIQhIzIeDq9Wqx4B1+HpzTlUR3yZy1/ulDd0BUKPzPk0zWKh5n9ENaACwM3f?=
 =?us-ascii?Q?0vXZHBiL+jxWOH33dnHYX1qC1y7yGAyi5Sx30xQ81g/BKWmcX9kZ25fJeG2J?=
 =?us-ascii?Q?FWBW+sv7HSlFlRxYeF6T7teIA7UVpvrkOazOJ7NxAHWwTT44E+OOU+hCIWon?=
 =?us-ascii?Q?UFuf1eeYN2KMqFp88TAxp2d1DrZJaBFpukVjNz500nAQqHStRjltQNGwcycC?=
 =?us-ascii?Q?0gOUv35yxWYh7I4OxytsQnaLdDxdxj/CxlzuxTR3DUhGUwzgWX1voe/BlF5u?=
 =?us-ascii?Q?WH9BXmE2CX16zF1ilnR184g6Of1lCH1C81Vth4Ss73j9HtAQ7TP5VXlLy6PM?=
 =?us-ascii?Q?28tC5hzEcGdFs8Tceh2RInQ4q/G973+Rl9ww+Lj/QlGLiTfB960enTZJSper?=
 =?us-ascii?Q?8A/KPlOOprWCjXdtOyFk5bGjPWHrneIhM8O8m5+ca5OZDQzqDltaoyoiusFz?=
 =?us-ascii?Q?UvcBlRzq0g4/FBGVqzXe12dyi+PvF0+SIgyHi++b/zcehsa+UcTSar6F+vRJ?=
 =?us-ascii?Q?kfLMjDYMMEhffXrBUkv14PqSyII3++sHt69IUu4fQwVy74MEeVq98HHhUuxP?=
 =?us-ascii?Q?BlnorBJ0I95CAyV8oC4Uat1Fv9N+p/VCT0CHYYhIHoSKCnQF1hz8OkOmi46D?=
 =?us-ascii?Q?WsH3V6CfLyHESOsIvUwn0+QiLwJHrUOnFXfQAN2AELcfX2McQmQOfSmjVI/7?=
 =?us-ascii?Q?7+i0322qZ7cLnji9w/vRGUClLd6X741gzr0X/EXrRHiLE2GHV/BHDQbVN853?=
 =?us-ascii?Q?lenfku7mnj4/SER/e3GIVMuNQ4VJzQDg3Vk2EBX+7Xvko33Zb9ZfHP1+HWEJ?=
 =?us-ascii?Q?IsEmKjIzcd4hBgbipaw6QJlE/w4JfsUlYjOzdArPrKswNsq6kF6cMRtcee/O?=
 =?us-ascii?Q?61Fx+BN22nWVJFvOsmwuzlN85FGxUmGAbVLGWK771nEvgohCG4o4WKAG2rmP?=
 =?us-ascii?Q?0sjXx2Gd6eSLn94RU98ROiDtIiVMT84=3D?=
X-Exchange-RoutingPolicyChecked: C1uswquKdbuR4nFZO0t+RNuc/uvPwSZvXNpBb2q02Qumb0EN27xitWoIf7E9z7Jg+Mlk7v1cEz2duOvfNPI7j/x4w86gBGQbVaAy8G76lpD8WWP90Xl/9lyqKT97n88uC1fspb0rsvI63qvtuQn6BbdWAo82p0OrCI7hY4yUu1dUjEiErSSRKtpKqo/53fTx8S1NSxcCO73k7wj6m7CAp9eU8zCdU8aaEDDVKHACboBuWqqDAFBd1KNOv1p3tt68qHJU+m81JtShY/+mKN2MYl18Qmg02AAGBU1FsRnHKrA7DxwCA0WHJyM9rersq1z8SyinNx1Z+rgn2GKTNFDPGQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2cac5f5-7a1f-44fd-430e-08df5bf630e9
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7901.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:28:25.1603
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t9TdlynKa+n12QAeyOoF7L7MkurO+5b7SilEUFOw76DNuNoLvbi+eLCIzoqsbwGOSehwJwAv0OTMEovT4wRPcQmdmrxSP4IJSe6X7a+mOH0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7272
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX8t38S6xpv53y
 LcsV6SncMjBXIJIjj9NJHPM9gDdVInk0cDsAy6+6Qd+rljNRB7dz8VgpI9PHZkP+xJCIoxEyu2V
 ZRE480j3HK4n77g2ODhV//GqG9R2Moz+ofgycoOc4bG0W+PWS0/+
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX2KNw8R/4TKjz
 C+5q8WxbNJDhBYlxf9cGwbD52xFEpT4BsGAonalfEh4X4edwAL/tP4GVR/TDvZZfCwpeLvuArvk
 8siHLWFVHfFDGRONlrq4QTaeSG8tm2sD/lx3Dm4m8ApzjKDcyJcmHl1Xl41mTn4is6OCedxlmSi
 XxuWD6ojOkW7Toryw1VAbqfztOg+t1ApRBO1WYtA0JSOArS5mD8eMpltM+I52vUg+lql+wZgk6B
 +7H2rQKojh1fgLwXzRN5jROdgPWJgiHUuj3jZAsmTbF7+5Vy6VihjgKhfRDGyIdnXPZgzS1MNrI
 ZnnQ2F2MjokdBwFMCuF3LZvN9QiT/LMMCJ6uNi+HiglWlAifimNYHF3gsiE4qptgik3aUiUFDx6
 nb6yOl3xa/ksw8YENvYCnA7/hkemJNg5bo0JrlcI2Xd9Q+myuTEv1E8dCh60mYAtQRKUHpnoyTa
 XmfriLXRHFFzjoW/pGQ==
X-Proofpoint-ORIG-GUID: 5meJUrXMgp2m6Yz-_zpFlVu30CM3rRnu
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b2364f0 cx=c_pps
 a=6LX95kau/ZuHJnH6QujO1g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=Q4-j1AaZAAAA:8
 a=t7CeM3EgAAAA:8 a=VT3dbnR5Gcyuy_KEeIEA:9 a=9H3Qd4_ONW2Ztcrla5EB:22
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: pOXZKE45mPDNn52F9awhrFGiZXGST3JY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170017
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 04:28:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253139
Content-Type: text/plain; charset="utf-8"

From: Sunil Dora <sunilkumar.dora@windriver.com>

Since commit d76dc362c8 ("clang: use llvm recipe") [1], do_configure
creates a symlink ${S}/clang/tools/extra in the shared llvm-project
source. clang, clang-native, nativesdk-clang and multilib variants like
lib32-clang all use the same source tree, so all of them run this ln.

When the link already exists, ln follows it and creates
clang-tools-extra/clang-tools-extra inside the source instead.
If two recipes do this at the same time, one of them fails with
"File exists". This was seen on the autobuilder when clang and lib32-clang
ran do_configure together. It can happen only on a freshly unpacked source,
so the failure is rare.

Fix this by passing LLVM_EXTERNAL_CLANG_TOOLS_EXTRA_SOURCE_DIR to cmake
and dropping the symlink, so nothing is written into the shared source.
Pass the same flag through CROSS_TOOLCHAIN_FLAGS_NATIVE as well.
The nested native build, which makes host tools such as
clang-tidy-confusable-chars-gen, gets only those flags.

[1] https://git.openembedded.org/openembedded-core/commit/?id=d76dc362c8e18779cc4ddc6a778fb423c0e66a65

[YOCTO #16381]

Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
---
 meta/recipes-devtools/clang/clang_git.bb | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/meta/recipes-devtools/clang/clang_git.bb b/meta/recipes-devtools/clang/clang_git.bb
index f394a8f409..7f7ec02d2c 100644
--- a/meta/recipes-devtools/clang/clang_git.bb
+++ b/meta/recipes-devtools/clang/clang_git.bb
@@ -54,6 +54,11 @@ OECMAKE_SOURCEPATH = "${S}/clang"
 # linux hosts (.so) on Windows .pyd
 SOLIBSDEV:mingw32 = ".pyd"
 
+# Standalone clang builds look for clang-tools-extra here. The nested native
+# build for host tools only gets CROSS_TOOLCHAIN_FLAGS_NATIVE, so it needs the
+# location as well.
+CLANG_TOOLS_EXTRA_FLAGS = "-DLLVM_EXTERNAL_CLANG_TOOLS_EXTRA_SOURCE_DIR=${S}/clang-tools-extra"
+
 EXTRA_OECMAKE += "-DLLVM_ENABLE_ASSERTIONS=OFF \
                   -DLLVM_ENABLE_PIC=ON \
                   -DCLANG_DEFAULT_PIE_ON_LINUX=ON \
@@ -68,7 +73,8 @@ EXTRA_OECMAKE += "-DLLVM_ENABLE_ASSERTIONS=OFF \
                   -DCLANG_TABLEGEN_EXE=${STAGING_BINDIR_NATIVE}/clang-tblgen \
                   -DLLVM_INCLUDE_TESTS=OFF \
                   -DCLANG_TOOLS_EXTRA_INCLUDE_TESTS=OFF \
-                  -DCROSS_TOOLCHAIN_FLAGS_NATIVE='-DCMAKE_TOOLCHAIN_FILE=${WORKDIR}/toolchain-native.cmake' \
+                  ${CLANG_TOOLS_EXTRA_FLAGS} \
+                  -DCROSS_TOOLCHAIN_FLAGS_NATIVE='-DCMAKE_TOOLCHAIN_FILE=${WORKDIR}/toolchain-native.cmake;${CLANG_TOOLS_EXTRA_FLAGS}' \
                   -DLLVM_LIBDIR_SUFFIX=${LLVM_LIBDIR_SUFFIX} \
                   -DCMAKE_AR=${STAGING_BINDIR_NATIVE}/llvm-ar \
                   -DCMAKE_NM=${STAGING_BINDIR_NATIVE}/llvm-nm \
@@ -94,12 +100,6 @@ DEPENDS:append:class-target = " ${@bb.utils.contains('TC_CXX_RUNTIME', 'llvm', '
 RDEPENDS:${PN}:append:class-target = "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-lld', ' lld', '', d)}"
 RRECOMMENDS:${PN}:append:class-target = "binutils ${@bb.utils.contains('TC_CXX_RUNTIME', 'llvm', ' libcxx-dev', '', d)}"
 
-do_configure:prepend() {
-  # Link clang-tools-extra into the clang tree as clang will look for it here
-  # if it's doing a standalone build.
-  ln -srf ${S}/clang-tools-extra ${S}/clang/tools/extra
-}
-
 # The tests run on the target, so lit must use the target python.
 clang_lit_target_python() {
     sed -i 's|^config.python_executable = .*|config.python_executable = "${bindir}/python3"|' \
-- 
2.49.0

