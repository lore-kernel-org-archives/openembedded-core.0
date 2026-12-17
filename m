Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13649.1797481712976876340
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 20:28:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=LJoHQLrl;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68117d85bd=sunilkumar.dora@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bDT53920490
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 04:28:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=SkT3Zt8Ai+BolhhF5oHpARZKSyUY71OzMK6lC+3I+X0=; b=
	LJoHQLrlOMHwg/dl7rgUWHFX5tVg6frpkGWaOyrG+9fTZQZ3X+rpe/UC2gHFcV0n
	U6WiQ6TkssApnp/GNUjnswBL4WS7ymrDTgEAHOGThrXM357xRbJHkggDIEW2XaGY
	8BeNvVoA4ZADkgivD0M0cFGaZ8oGM+/A6+Q2FGrP/1E+7CpxaTfWYsxEJAbXGOtU
	umbIk2rPrJIamxDUaCILGCxFHw0wGz+zSZ76x0BFqls/A2mEBIjimyxdYNyIt+Ny
	O7rGCrlP662/DoDb+19wwGsYWSAhia70086PR43UFBD3+UfeN/I/F6ZBPLOjop5K
	LNFR2LhCnVo/ytta4ByU/A==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022076.outbound.protection.outlook.com [52.101.53.76])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat6s55-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 04:28:31 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hS01yS/dA2wgNA0ZcfgKH0t/24Bc9ekNZI8xrCW3sANQpRQkNaLnkxgzyCzVztv/rX3Gbe+I8MHBrFybYsurccK7ci6ZJ4iJAmbrUBYsonnEvauW+FBYUJIGApo6qr5hfBXBersca0HGZvZh3JL3AQgtlHjjM1JnKvMG+P8THNlubXP+8n2Q92zbfdK/sCahvWLiP9VdP6XP1jfKamX8tBdmpWsLfjhehdhHtAIdFzk+q/dx2GQMPM1yowQEfBtJdnBYgdiHVFZ1bsR5Y1dn5unymyGJaobcAtvnGwxP6b9SzlC/Krl7FpZMy/Z/4Y4eRpU0rYM+jEh8JmY2JK12gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SkT3Zt8Ai+BolhhF5oHpARZKSyUY71OzMK6lC+3I+X0=;
 b=sdN3MXy3CQMABg7JSYWtJgo1bFZ666l5cM5Aq64ItZIU5qPHjMBOSfoNEr+l92Uv9vxIBKI6M4xU4wJvokgXVLRNGpTklBwkDgHAWTj2nMcmv8vD6YqquVU7acecDHoa0ipcoWnxZcYFiq/RaD7ZxIIhLMp2ID6Dn7JE12G8Ne9GTrJnD/GC5inyE/D0N1h5wBkzZnfaN/QArnE7Zt8/MlnEPiZ6l5pwr9G08rYSu6tyDBV9l5QjIwXu48QUUSA+xrngVBqxJb+BceQLmfPFJ7zOChDg0nslcWHfI251FmjIP1VDf3XVmk9LbklvTRnwd+ncr2ZV+hsDQlv5c5wVmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DS0PR11MB7901.namprd11.prod.outlook.com (2603:10b6:8:f4::20) by
 IA1PR11MB7272.namprd11.prod.outlook.com (2603:10b6:208:428::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Thu, 17 Dec 2026 04:28:27 +0000
Received: from DS0PR11MB7901.namprd11.prod.outlook.com
 ([fe80::4293:7c4b:a0b5:eb5f]) by DS0PR11MB7901.namprd11.prod.outlook.com
 ([fe80::4293:7c4b:a0b5:eb5f%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 04:28:27 +0000
From: sunilkumar.dora@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
        Sundeep KOKKONDA <sundeep.kokkonda@windriver.com>,
        Randy MacLeod <Randy.MacLeod@windriver.com>,
        Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
Subject: [PATCH 3/4] oeqa/selftest/clang: run the Thumb ldm-merge tests again
Date: Wed, 16 Dec 2026 20:28:06 -0800
Message-ID: <20261217042807.2094352-4-sunilkumar.dora@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: c48c04a0-099e-47b4-4f15-08df5bf63195
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|23010399003|366016|1800799024|38350700014|11063799006|261026121527099003|261021123027099003|261009221227099003|261026140227099003|261009223027099003|261022105027099003|18002099003|22082099003|56012099006|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: s6NqazgtFPzkVShNoDUdMSLb0zWY7/+qCWJ//URKz8MjxXVtMhgQ//bawVTX7tSlIY2b2tNGWQ0QAbSWD99naFUHQUhbLcsEobBX4MSYW42Xar8BLOOIRK21w74Mnn5jCWrAI+uWNN4vKrReE5renNLe9nbTcNk5BreUeZTlgMVh6LeZfsSsIdOP0WDZFAEQUwWSfYSFNSD1d1m1fYTX3+ZOlDtiy66gkyc6h/EG7Pn0ddoJEgZzPE9KFQviDmJxfmH/uiJr3/x2eJGIzmyA9zjYflYu+wLdn9lKdU+KyomfstAdYXs9HA2nxHGTAHAiC+iN83ehcs8eOeJ2crm6j6SrlxECrxB4IbLOZVDQT2+lGWxvVOEHO62zycWeWniv3FO7W4WG78DEJCRPN/hTIn3RrifOsErow9IS3KpOANLy6ycs7apUs1D69Ur+hCd5g5pQXnG1HHCbH7IurrOXnFE7lAhO328aiysoOPCrWJWYJkUeZYPUG+2HXn3zF7ZBvDGvcTF3RZRaHDmGf7XyNqKj0abt0bndwKuOey7qEgD/ZCXFEDyKMWrxHAvY7y4daIezYF9TvkK6uW/KEqYnFe8X/SFq/fic4fOuI4NaFwE7bmIURLtL2tjQ2UNDI7rp3Tn+GS2vRmdMWeqihni0Z2Bfdu3yg/C8PnuuQ/7RFv2j8JzzbBMlEzK05ERRgRSW
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7901.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(23010399003)(366016)(1800799024)(38350700014)(11063799006)(261026121527099003)(261021123027099003)(261009221227099003)(261026140227099003)(261009223027099003)(261022105027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XxLP6BpkZSAuGdLLckAzYJ+SlzegBWRNsF8ZdbdeNAnS//PltEIl3JZUia7t?=
 =?us-ascii?Q?SPl08AcAfY9NgiAe0P1PVhOvPgTadFT5dl8BKC8UVxp/fnkhUJaytH7fjRXr?=
 =?us-ascii?Q?b+nO8ExOdSyNCjxJIZz4dx5MJAYKccxGaRM3T1F8sq7KMj2aYwyYoU7bhbVv?=
 =?us-ascii?Q?PME5sTHQPz/yddCnN+uNNPQX2OYkUBqktyt8Zdl+JuazXpEOE6G3xkbNyBMg?=
 =?us-ascii?Q?T9BSCfXRH45rA2mgS18dC9jcDW4LkSuuPHRuqdsMmFfcAcsHkahBj081gLgV?=
 =?us-ascii?Q?LuJ+xDrSjro+8YiPpSUV8TwRuAjdr5asTeGrctRZ1dUlcCpnc9bNLobXlgSR?=
 =?us-ascii?Q?U969NzW+cfFikr0G4RxI7cF2OErqPujiABtT/vyNQTUM3vh2oywKOlAZI7Fz?=
 =?us-ascii?Q?JPuYPLdR0TI+KLWK8l8gXdF8qzR593sMtNST4B61jgb29wHuMNN2HRxd/aOA?=
 =?us-ascii?Q?ZjiEYccfh8aG+doqOjrS0vtpUlE2X1y4C2SVgKoBcZGuUJ0va8tyH/2z/NrZ?=
 =?us-ascii?Q?jlaoWfbab+sFJN7/j9uzsL96r4GsHO51w53JmqOjN3A84E+5r/hdLGm9LPhu?=
 =?us-ascii?Q?ka9KDOORtAXV3xanpfdo4DMpc6FZrrOdcvgE7kjaCKFHlHsFnrx0Dh3nqmVy?=
 =?us-ascii?Q?I4ZANRk/qrX4PARmLVu8Dh4j3KSg24uodxnhQZ1cn5oTmkV4cbniwBpqGXPS?=
 =?us-ascii?Q?wphhLkGRPBArSdWAcaMua5PzAZYI/82wrJ0yXVUeZ1tWuhf+PTgcHZNXRDbe?=
 =?us-ascii?Q?d+9+f/iC1Rm6h7y4lb6qmpLngvhlIOUklyWwDld+3um5b1ENMV9kkrC0Tk55?=
 =?us-ascii?Q?fsPx1ChUvHmRg0G9WNXB2QQPd9Pzjq6X5DaNYerigCx/q0YsTeHKbt1jXLLH?=
 =?us-ascii?Q?aH8z3XzjxNR8rvJEf7wWNfdent81Y0ekz+povnAgyvXm1Nt2UTDQYJ8qJ7y3?=
 =?us-ascii?Q?YuiFUE2EQdbfvX+p5qQF3i5EMOc2kX0lFBfwr5l7GOaqJy00yJfyhZPlT2GD?=
 =?us-ascii?Q?Tc8xJodDwiMYFRUftU0+7HogxWiMJttbsH9p2431jR2RP3qYiPrjFYl2Y3dr?=
 =?us-ascii?Q?y0OLeWePkBGxX4guSdKw9o83gkWoccoO8Mwe9/5d4hqYnIFYuwSOlIu2p15v?=
 =?us-ascii?Q?3NbpyOc8ry94RZ8OZg7p6bQcGxmWX7/uHwRiZ04kKQzLcrMWxRlUgLR7H2Ph?=
 =?us-ascii?Q?nvjABxWGFyKrCdHjc92wDFC2618aiiTgB6uy2hV5Zm8/JkFbeAtT7r5TDYOo?=
 =?us-ascii?Q?Y5ygJS46g6qOSfKjzroT9YFHlDTUncxfHiY+AqzFJg2udqo9PFJqyHqXxP2O?=
 =?us-ascii?Q?fNcuK54s2xpDXJJtuqo7bfJrjMwxxikT3tEiR/25x38cdsBMPmFnEO1WUN8j?=
 =?us-ascii?Q?XEEvNj5sRWQ5EFaH3Gz+voqzB3GQbrSHgr65Jyflerjs/u9U3ISggG+CHtzS?=
 =?us-ascii?Q?0zV079KjnsfqSnkwnA/JgOczwtPku4y5qWidiwkjNSs+ZGUXODJDUXiW7kyn?=
 =?us-ascii?Q?XIFN+yDSWHWv/kV2eIXWqkO1UfimfUO0JFzkm34zxfNgJn9WBbdO1jqdfXMD?=
 =?us-ascii?Q?xXXDak0fL742R5U3RqVNmRvfiImFTx0oWG/kpWaJVZETgXfu/f53qVy3V3Ry?=
 =?us-ascii?Q?k3BsGNUJWNPPR4AVTBZLyQQEupeqbor0+J9FkOV+33h6d/K8fubC/7rghwMa?=
 =?us-ascii?Q?HIEmaLCIkBn7JpYNsFwSy7DgktiFyXdhhwQOgEACxrRXE6tNnmiARINwqI0R?=
 =?us-ascii?Q?1M1Hfq35HWauGX1i6qe/HFLzxqhzJ84=3D?=
X-Exchange-RoutingPolicyChecked: XPEQUxbwsN/TeLmsbcrc8rEy9PLexnIqwTTk9XQUnrisdBpzceTAFPUtTvnC32rblszF8q75KXCbDvSMhE6UIzJiwS0LXcpgL0xJu9GtskxYIejgyvtCBJg/k237cr78sXpT2QOUQM+qKyA3nqzUaYhG/BdK0lEL6lO4KWhrGhEe9APFqKEBuR0OKFSGo8eM4DzuCH42JKU/yAiZL83xlMkoHWW/LiaFxbhNo0wTF/RK5b0ySYVrJN+G2Dt6HL+i3YLINEo6U90VgfhCB/Z/7ktYkNpBMVSVwTWNPASgvRMdDB56p7PMjFPkEFDK9cGbPQpRCzRImyJuDbPRtS2MUA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c48c04a0-099e-47b4-4f15-08df5bf63195
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7901.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:28:26.3533
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RsXFktMpL6d6bEi8RPvQV4gVz1vlXuuqKNIR3jkaoeO6PfpZDWlgDx+4Y5mEIZAPdccXK41lhgfbnEy9MyDuDtqEp2Cci+DaKpU2bo4+gqg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7272
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX6rPdu8TDCJ28
 d49b9KKLHZFqkZtcWYeh9SjeENUE/7bbYM9whOtN5bA9AoCE8AbAVgCr+vegxiFzhNLzjcvPQBf
 8onxqcH5tBbEIqG83tFsgYvkvBkHcsGxzd4Pulw3a1dLIAU5dZCo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX9QVuprFzMS0c
 Z49qU2dq7F0eLTChywPrsA7R0FsaXcXhT0L1V73FDA+DXqQIidRtezdpNmVO5QkM2ri8QZdehW8
 mKJ4g9Ypjkuj5YY8cRITJPxEbatZOtOi3yBHOGPUZm/DtaqNqsJk2qhBNC74MG9BFMIdpliQ+Hb
 RWA3z0AeGbT9s7MjhzslDdy7rBFu5B9fxIJ4yceGnSDXQwMGr48ZXZ+Cb9dKUe3My1dmU+RsSAh
 q3ZBtogyqZ8QJ/uZl2oFQZqeK6D/5TE9nQ5u2V2WJzwZa2qDu5sVFFqLH+PCOMMO90a/l758QSi
 9V3j5Z5GpdaXIZP94wBlUas9gRkQLxTZjINH7/4W1YePyIldJkP9fVC5+Hjqt/kwrq3Z72cTQF7
 JDD39d+q1jqKKxrXFLqlmw7jvoOr29ZbUDaxrUhJQtOt7Z5GXhLSJx0mcy2stri33dfpplPXZMV
 C83mNFquoooJjvN7lMA==
X-Proofpoint-ORIG-GUID: tePCZvL2Of1EWDuDwRhEAOqn8V8EI3Wl
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b2364ef cx=c_pps
 a=6LX95kau/ZuHJnH6QujO1g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=mDV3o1hIAAAA:8
 a=t7CeM3EgAAAA:8 a=ou4BHMiMAAAA:8 a=2dmzcPsu8XcFwdTC3kYA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=94axVH-EVPlaq34cU_wL:22
X-Proofpoint-GUID: voqYIRfwPzMhPUvRlK1EEXYMeoNm6hl6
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253136
Content-Type: text/plain; charset="utf-8"

From: Sunil Dora <sunilkumar.dora@windriver.com>

ldm-merge-call.ll and ldm-merge-struct.ll were excluded because llc
crashed on qemuarm64. The crash was a GCC miscompile of llvm [1], now
fixed by the gcc backport, so run them again.

[1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127367

[YOCTO #16390]

Co-authored-by: Aishwarya Chakali <aishwarya.chakali@blackfigtech.com>
Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
---
 meta/lib/oeqa/selftest/cases/clang.py | 2 --
 1 file changed, 2 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/clang.py b/meta/lib/oeqa/selftest/cases/clang.py
index f186b34562..228745580f 100644
--- a/meta/lib/oeqa/selftest/cases/clang.py
+++ b/meta/lib/oeqa/selftest/cases/clang.py
@@ -121,8 +121,6 @@ class LLVMSelfTestSystemEmulated(ClangFamilyBase):
         "CodeGen/Thumb/dyn-stackalloc\\.ll$",
         "CodeGen/Thumb/frame-access\\.ll$",
         "CodeGen/Thumb/frame-chain\\.ll$",
-        "CodeGen/Thumb/ldm-merge-call\\.ll$",
-        "CodeGen/Thumb/ldm-merge-struct\\.ll$",
         "CodeGen/Thumb/pop\\.ll$",
         "CodeGen/Thumb/pr35836\\.ll$",
         "CodeGen/Thumb/pr35836_2\\.ll$",
-- 
2.49.0

