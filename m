Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13650.1797481713710336259
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 20:28:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=QqfZ5nq8;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68117d85bd=sunilkumar.dora@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bGB13920619
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 04:28:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=H1WGLHU66x521VOFioZ2CJxZK2SRnyp40fG0s+Nkiug=; b=
	QqfZ5nq8wBZ+Ae0uctI5oSQ86PMc6DlNyzCu0SyCgoemEL4nn5IsYqHE9Q30ZJoN
	V2ircQTrUWqbqiw4rw4YRySSt3DSPyypEltFVHSGkBZjCadGtLjUbJoEZ9z6lEXJ
	NMKxLaSyx3eLp0vElcxJhHAATZ8RQnE0x+BHc8KIuN35+igKUPSZsQnLNEpOm7BQ
	isfBhdZWDmFBo++VzHRluY9YK589E4ylN3ffiGC4x9A6/rIpkKT4B5eWjQSINZGS
	cykf3lfbjhMDz6t2nyqcMfL5XUvEc+EuZtPUcJCx+4UkgfU4kGDnpZg4X8Gk4UaB
	4LJxc/WlfhOPvecxlKYCEA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022076.outbound.protection.outlook.com [52.101.53.76])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat6s55-5
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 04:28:32 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sj2kWoQBIlKpN97OTMQBVn1nBIAV2MLludISUpJPOw0S167Oe4Ymm34h9mxgJTdvZrrmEIzT8T+HKaUX12MMqRZy+i07Gc7P2pyGrbqXY+UwOD8ZLLl0ENuI62itxMyitz/9nzdnL2Iys5oq9hgXr0cP99ycWujM3pKL2zoBLAZYHJo/unvyr5XdRTDd8rk9fdsYuKMdHWH9l6B3/P7//MzZx5Bg2qt8xpIqFBSG8zK6L4N5NovK9IpS8bg9IR+0jm52DPdBZTr9fE6uiGIJPFc0s+QpnTHhUPBGNl0IaLCUuJ+pXFluKgbqZ6i+2T3VrRvJxht5o7AWK9l6GwujuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H1WGLHU66x521VOFioZ2CJxZK2SRnyp40fG0s+Nkiug=;
 b=n4HhpwI7Epkm9Nck6d8QPpgmOrDpp2tGucxRy0OwCC3niIEzOsxuDg/4QxVFpBlEtN+Fv13FMEZs81a4mscjdO95bDcuSkaLGe+SnHPjkVSiyF9zlR8bfTSGz+EocONT28xZzwRgSZrlgtPM5GoXDaCA93uYcjXzrc7wZYfc5ImxiUzL7BmdsvTJWQORxBTc24jgd9Eltwomt6cSybOME25IV+utqndmsTCgJfvC0UPl3/9HYQiRwcVu8iLx7qBHLzU5ylNt7TOm1BTB16pz4VjH7wgEKx0gLkimIVJE2VnJcTftemDzSkystpymualp246GEw7CBT5fgoi9MzTM/A==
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
Subject: [PATCH 4/4] oeqa/selftest/clang: run the remaining Thumb CodeGen tests again
Date: Wed, 16 Dec 2026 20:28:07 -0800
Message-ID: <20261217042807.2094352-5-sunilkumar.dora@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2a3fbd7b-0eb9-43df-7e32-08df5bf631f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|23010399003|366016|1800799024|38350700014|11063799006|261026121527099003|261021123027099003|261009221227099003|261026140227099003|261009223027099003|261022105027099003|18002099003|22082099003|56012099006|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: V9skhw2cs1HBgA94rd9RKaOu7iRNuJgxokKU5u8g3Yn38ulZSuh6H2q7EoCiXfiTFtjX10lI5Ed6nMaU7IbqfVgo9ku9lGl5SZVcHUmXG/wEgUcYhN4Jb1ecgcZcPs88Wp/Bg4jBwlMSoLO+xmhyRhX6nVJ0txV+R3aClQqUQwOSHFqqQ3YtsbAUcFdG+mSZPC2thpjA9X6Jn3QUTyfogSZ17GTdYFq1QAQFeyqvH21vVlJ1vEitI0Dn+SobglYDnSPPXP69AffA4TTWVWGS8LAznsYtVO2A5ioluzD/3k2lcOfE2cyK1tPMMO/E2fDyskHB7zrSuE8ldMGhb9tLP42p4TyzZtBEqt0CcDyCFUxehE9Gf7EWgeLr2rNL1MD19e79Yx2X+RIFXdyohx+BT5WPZMvP0WWeen7rW3D6RVcz0scROT1uqULs2F7qOhM6fbrn0wkvG4DV2CjLRLQ3yBTqFISzr5JYbWczNmero8nF+xVa15+QsOxoe4ostQ8X1nT6wxy0u7z7S48bWU9Jg/aNz5hovNlnbHJXQAe+GQHGJ8ktibhHw54jAjPbeavTxO+gTH9m+n+sQpPsM02RIKIRBx+uTKbSSMLsXKB8PoxRkysWtMoo34mtyguaJ4Nv94qBrPtkUpwbbRGCiTjoMxj86LnKetmS0ItkMTgfVR5MGpcBUlFTXqYXm9TEcjdD
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7901.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(23010399003)(366016)(1800799024)(38350700014)(11063799006)(261026121527099003)(261021123027099003)(261009221227099003)(261026140227099003)(261009223027099003)(261022105027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SR10GbMBM12EyjyPsqTlCsj1ixlo0bPhi8G7B9PmKaGr4LkQ2nlRCE5W3y81?=
 =?us-ascii?Q?XxLqjCFyJFAhjfU75deJOcdt3iRsS39K5hZRAOMbXgxABbI06ElYH9QX89wP?=
 =?us-ascii?Q?7HAfNXpoCiiTyBeG8+/JXzT133ETQJXpF0hOjCXuXkKc8dmRSCppatCJ5OKj?=
 =?us-ascii?Q?ZsEHrhNveJgbp7AO7g+bYEokEmDarndLHKpMEn6oMXb6ZbZ8fj63czdEcLry?=
 =?us-ascii?Q?8lAdh1W517ieMiZUY+cfoQchqFLFL3Sn9X39CcstGgBzOt26LZg3V6LQ8vnN?=
 =?us-ascii?Q?sR82Nca7sQlFLb4VQ5m2jsNbm3oAcj1rU3TsPPptwevyuT/umMHvVopu+mS3?=
 =?us-ascii?Q?Q19VZDOzIr2dBsiHiKZ+ulMttWVPta0DvR+VWYzVv9wp6Ml6AVI+ptSdRpxb?=
 =?us-ascii?Q?bw0N8IpNCbWXwa2E6hs4kSPOmtYaqIA1vEPypd0hLzIVHXUDI6TiMlArGGdb?=
 =?us-ascii?Q?BGKx0ZvrEHUTLZaSXoUehX7tinFFhY8mV/g6mNtQgF3jTVhMgv49ci5kC7qR?=
 =?us-ascii?Q?nI/QHeIf1lKXvJb4jiY2cOzr/JZX2QfO2w0xT7u+DKgjGmKIObvqF0kivtVX?=
 =?us-ascii?Q?3UEKajuAql1B97pqqtxfLt+hmwP4/ACE9N2KVoMXYug0ZRoZaBv71NrUbarD?=
 =?us-ascii?Q?zDGUITOLInDe0P1kTSIqYtIaqF9/AG0ArTqRYbTpei5cD1TAt3bSHEtP1PB7?=
 =?us-ascii?Q?Lghxfe7LxUnvo/1aWBR/VqwY3svKfJq0HCi4bns/52ZPSmbzJ31a3D/45Xua?=
 =?us-ascii?Q?FgFw4N3dnN/RTCWRcfCS89wgVT/64DyLnJt+vh87s2Vy4XDO+H/OpyHu1T+l?=
 =?us-ascii?Q?tKuz5xiUAyXoOuZHDL7LfWNbtk5prn/PZGL1y/AkDJtqFN3mgD7yXBaLAz5s?=
 =?us-ascii?Q?FUYJnKRJ6gfD+efqcrydhvXfXj9xfSCVNX6ARn1mdAjw36mt7nADSYjpTfNq?=
 =?us-ascii?Q?i0oXZNXF7z/iQ2oZvOXWgMvZf88zxj5vhdJuKSHWcopCuFcreD05Mj5mToHf?=
 =?us-ascii?Q?SHpXsyO4w9w9zbNdFQeiBVkER+OF6axqz8akVXhp51aiva0FVsiQzIzQ+7tJ?=
 =?us-ascii?Q?LKmZe3NTa2r6rYQJOrGjWmNPjguI3h6lgOdjzR5VjeQtrZFVidC1xp1gmg4/?=
 =?us-ascii?Q?rNJjr6vYtb2fVZOlsJ6vGf8WXFxC8gajYM9wVtBlaBzmAejVcAx2VILP+AKr?=
 =?us-ascii?Q?0HaeYw0fYmjbO5AXJEaO80mvlePDaev8/lZ9AcYc3/X3LbLRVfBFm5GaogOv?=
 =?us-ascii?Q?fzjuSoJONwp7dUbpkigRktgwKbilPG7Ek0IvC9Ov//Vkr3o/HCN6Om/W+yXW?=
 =?us-ascii?Q?IhUPbH8Gb/s2LSbHioARCHCxPivXLq63Hmpu9tQMiQP5y3qLhtBiaZ9muuAe?=
 =?us-ascii?Q?nG2hLF79PT5ejWEJLlXvj/Z+MPM3B2VesixKFedNOdq1cr/K350Y2vz/nRAx?=
 =?us-ascii?Q?6NahjnZz3P1DZEcKiQqo9FBWBWojd4rIWJE2k9HWbDp1q/PNt1hwHakYxX/3?=
 =?us-ascii?Q?E83rFFjqm5Xq//aweYMH0tQ2oS26zRegfOG5K/gC8V5P/TLKmeoefSX1Ol5Q?=
 =?us-ascii?Q?gvNgXpdwqsU4rWtJ8io2odeL1VmtJYftZ7hwAFeZGDkaRYRrQKiQmuOJsiWH?=
 =?us-ascii?Q?1Um6Bc2Edy4AlJf7M4eth0EB5zDOEt0BVgc4/sf9xpx7CxmFt4+3NmoTJ5D5?=
 =?us-ascii?Q?9g2FCcs/qFMyuZTZmrCIAXXHKXboNANXckklaDHk2zt2rqTzOXm5UY0eo3My?=
 =?us-ascii?Q?oUIegpk6jPyS+rka0JaPvc9arilGxio=3D?=
X-Exchange-RoutingPolicyChecked: YyrYw6aX26Inrrwr3YwnvVSZeupIt1H1jRwcUYRCSAnYQKQzIU7iFMTNuUUhES7+wJuIzaOEwzgTVFO+xmn3vIqgBPPC15z336dhYFwNMQrsJA/j/ILH9sQZFgFE9TNiN9UCXtZcwHqldZmLsmCnJW3gJADlWwzQ3uNLTbfncTrHIEQjtNxLeapYv2vvs7hQ+PdSSMxU1319gL1AsGxc/4Ln2SNlMmIyAmtCEn5BrnYD3JZjBt5ZSg3yybgub9hBzJUYF1W/veoUEwSOTo2GUVs18YNUxhYLERN/y9qE6vKH+q+04nh8bbhQjkviWeAHvPFxGmb1MWGth6uwMrxT7w==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a3fbd7b-0eb9-43df-7e32-08df5bf631f1
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7901.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:28:26.8785
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /85i/wQ72ay4ZqWTcDUgTpVw2Cqb0AETTsfLxvqkyn5+SJexYrlUqo4yJOJ0n6E0v54MfM5mAuEnvcC+c1Xn/DWXJ/ytMF6Etg2glp+FMzk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7272
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX1sqmaf0cH+Fc
 qXVZsPDh9hjTSPweNFbdjrc/R7kvp/lw+k0lSs4AJ46NVLGkSCDPxHTsZkiVVyaySIN8HEBi/nz
 ZPeeod2avAg5cFW3zdCkV/3npt7Ft1+YQsGw+nq2eaLhYCfYpWzm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX+tyikzxy4cWk
 aYAAgYwIvLOIRZjnW1AdarSorurqrd3c/EiEfDSufUPHujnoS5EkJaZ/SckaK+6DIu/kfl6XsGf
 H3SuUfdVoZo8j+wSNhsQtQM2i5C+nzApbhzB9CmdGp7iJr47kCKKAds/Rpj2S9pww7Ri0KMlGDJ
 /TWzX89fjb7Ix5Eq6mksZN12YMomXPl62Cdbu6jQ16i4/zuqAUyz2zePCMtDPANs574JE2m0+1s
 sBxKMyOMSs2Y/B7Rvb99xFFOjEohaa8meNl9R9TWBQrLGLV962JFZE0t2RiPm3tondqUd0FTRQL
 yfQgcAF1NyGaDXmydXXV0NUllOuy8/acXyhHL5Tn/yhXL4epEWFdVTQEa4zJtq9SxSwSh4zd2nb
 yEto1jaxMUMx+x0i4Vd4PVETokt0SLUo1fD4kqaYF4eH1xT4fRaM9PwyF8Idg7kXmf7cYPjB5uT
 dM0PUORkSMx2cz7If3A==
X-Proofpoint-ORIG-GUID: WYgJHdkXHfxi4LKq9UWxR_xmH18Bfq98
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b2364f0 cx=c_pps
 a=6LX95kau/ZuHJnH6QujO1g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=mDV3o1hIAAAA:8
 a=t7CeM3EgAAAA:8 a=ou4BHMiMAAAA:8 a=5k9ICK7cJuSWn7kwBhgA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=94axVH-EVPlaq34cU_wL:22
X-Proofpoint-GUID: Va8cLZ2-feCvY8esqPI_0WlEHJT7MLUd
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253137
Content-Type: text/plain; charset="utf-8"

From: Sunil Dora <sunilkumar.dora@windriver.com>

These 25 Thumb and Thumb2 tests came with the first version of the
exclude list, without a reason recorded. Most of them crashed llc on
qemuarm64 when llvm was built with unpatched gcc 16, because of the
ext-dce miscompile [1] fixed by the gcc backport. With the fix in
place all of them pass, on qemuarm64 and on qemux86-64, so run them
again.

[1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127367

[YOCTO #16390]

Co-authored-by: Aishwarya Chakali <aishwarya.chakali@blackfigtech.com>
Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
---
 meta/lib/oeqa/selftest/cases/clang.py | 25 -------------------------
 1 file changed, 25 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/clang.py b/meta/lib/oeqa/selftest/cases/clang.py
index 228745580f..b63e76d67f 100644
--- a/meta/lib/oeqa/selftest/cases/clang.py
+++ b/meta/lib/oeqa/selftest/cases/clang.py
@@ -114,31 +114,6 @@ class LLVMSelfTestSystemEmulated(ClangFamilyBase):
         "CodeGen/AMDGPU/lds-run-twice-absolute-md\\.ll$",
         "CodeGen/AMDGPU/lds-run-twice\\.ll$",
         "CodeGen/Generic/fp128-math-libcalls\\.ll$",
-        "CodeGen/Thumb/2009-08-20-ISelBug\\.ll$",
-        "CodeGen/Thumb/2010-07-15-debugOrdering\\.ll$",
-        "CodeGen/Thumb/2014-06-10-thumb1-ldst-opt-bug\\.ll$",
-        "CodeGen/Thumb/PR17309\\.ll$",
-        "CodeGen/Thumb/dyn-stackalloc\\.ll$",
-        "CodeGen/Thumb/frame-access\\.ll$",
-        "CodeGen/Thumb/frame-chain\\.ll$",
-        "CodeGen/Thumb/pop\\.ll$",
-        "CodeGen/Thumb/pr35836\\.ll$",
-        "CodeGen/Thumb/pr35836_2\\.ll$",
-        "CodeGen/Thumb/scmp\\.ll$",
-        "CodeGen/Thumb/smul_fix\\.ll$",
-        "CodeGen/Thumb/stack-guard-xo\\.ll$",
-        "CodeGen/Thumb/stm-deprecated\\.ll$",
-        "CodeGen/Thumb/stm-merge\\.ll$",
-        "CodeGen/Thumb/thumb-ldm\\.ll$",
-        "CodeGen/Thumb/ucmp\\.ll$",
-        "CodeGen/Thumb/vargs\\.ll$",
-        "CodeGen/Thumb2/2009-08-21-PostRAKill4\\.ll$",
-        "CodeGen/Thumb2/2009-09-01-PostRAProlog\\.ll$",
-        "CodeGen/Thumb2/constant-islands\\.ll$",
-        "CodeGen/Thumb2/ldr-str-imm12\\.ll$",
-        "CodeGen/Thumb2/pacbti-m-varargs-1\\.ll$",
-        "CodeGen/Thumb2/pacbti-m-varargs-2\\.ll$",
-        "CodeGen/Thumb2/thumb2-ldm\\.ll$",
         "ExecutionEngine/JITLink/Generic/llvm-jitlink-option-show-addrs\\.test$",
         "ExecutionEngine/JITLink/Generic/sectcreate\\.test$",
         "ExecutionEngine/JITLink/Generic/waiting-on-graph-capture-replay\\.test$",
-- 
2.49.0

