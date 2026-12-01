Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7589.1796118320105095813
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 01:45:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=UHWFoc1x;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=67952fc0ac=abhishek.bachiphale@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16e2G81675351
	for <openembedded-core@lists.openembedded.org>; Tue, 1 Dec 2026 01:45:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=XIxxkEZJW
	wb8UhvLO0QM0hoUpfCj1i1/SQ8AfbCwUTs=; b=UHWFoc1xavdwGlSrgV3pndBcB
	tZM83JyboAOcfmV5oWAVKFKW4o7gUtGz6Cy83V+R9BlVlTj/EKOBEIHPX0p7lG1R
	FqHZus1df5MJ4ERHNmufhogn4z9EyqEYzUSK5CiRwLoAAnlBB/o2V8EJo0jjMJAc
	N72OFdnPk7mo/ak4peGGqYLAVJaQqDd0XiZOpyK9TKwVNkr3p6PTv6Nzktd4L9Zv
	E8+wSRXQNFhO1u1/jLiIGlAQBP9ax88T5ldxQkaBzhP4HSPguD5myJjgG7a9a7U4
	WdkZfOyNOtVytU7uFZWV6CFDg19EH20Suz/Pa8Mef65C9ACq/UQ1idyTTvcWw==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020085.outbound.protection.outlook.com [52.101.46.85])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u4548vu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 01:45:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JL80VKZ/OeIDWjY/He4ysLMtW8Bd4dzb1OZiEStzf5XqLX34hLpxi9Fwshr1Nl+eCJKt9WfNSHBcwiLG2/u9gCwIQHsiz8XvNFn8aWhJ16dt5rFzThG++Xjc9lQQfdq/3AY6UsN5IeRIqMynbdHkP94VeaJCiqUUVSJNYtkZ1Jaue0XH97spexYDWQCA+w9AFAatnbxJSpgse7onluMxCBgjRV030Zw15oD5yY76nU/aepN2JRFGnMytLMtqy7zFg/RXX68mK7mBeJc3B3txKbRh1F2sRcVTd22MOUunR5tzQbHznVFELzAGqcXB7fzG0G63a/v9d7qB9FMUGqK0+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XIxxkEZJWwb8UhvLO0QM0hoUpfCj1i1/SQ8AfbCwUTs=;
 b=HlPq0bZ/HfYbK3+gBvWC1x/6ZFdhmBYjCVASkIkgmKK4Cnuq2LWFHf9dQwoKHB+E1qotycO388Zlag+wBDmC7CdZwYqbWdkRPDi5GkI9+a3Tch8ufrP6QPBLcQ8VtOq1JjTDvzarWyzwjdraDkt6mIZ9iUzaxZXX4bQ5RHrBvyAQHzldMGJilNrPYN9NVCsIbFZZyMnBgElpopk/1XTtZKQU1JVngfXTiU180ml/mgB+Txs/ezS9754ok9mYGSzWdW7eHsBDoJ1CSZSU6JFYdAYcxSLUuNv6JkktR+BIm0y4MXMv/OhTeoDVysKIoxDCjeZhQcoUO470D3MudElYEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from LV3PR11MB8695.namprd11.prod.outlook.com (2603:10b6:408:211::15)
 by DS7PR11MB7739.namprd11.prod.outlook.com (2603:10b6:8:e0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 09:45:15 +0000
Received: from LV3PR11MB8695.namprd11.prod.outlook.com
 ([fe80::ccc3:3fd6:58f5:927]) by LV3PR11MB8695.namprd11.prod.outlook.com
 ([fe80::ccc3:3fd6:58f5:927%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 09:45:14 +0000
From: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
To: openembedded-core@lists.openembedded.org, sumanth.gavini@windriver.com
Cc: Shiva.Komati@windriver.com
Subject: [wrynose][PATCH 1/2] ffmpeg: fix CVE-2026-135736
Date: Tue,  1 Dec 2026 15:14:44 +0530
Message-Id: <20261201094445.4048994-1-Abhishek.Bachiphale@windriver.com>
X-Mailer: git-send-email 2.40.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR01CA0008.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::7) To LV3PR11MB8695.namprd11.prod.outlook.com
 (2603:10b6:408:211::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR11MB8695:EE_|DS7PR11MB7739:EE_
X-MS-Office365-Filtering-Correlation-Id: dbbdcb2c-76e7-46c7-241f-08df4f8fccae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|52116014|376014|23010399003|38350700014|10067099003|11063799006|260925022911599003|260925021311599003|260925021911599003|56012099006|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|12006099003|18002099003|13003099007;
X-Microsoft-Antispam-Message-Info: Dz0dTY08R/FOEkxEFoZI6qTC07vBMzA69BtaTKBjka+/2CHXy+C4O/vuF64pyyNoRORagtDN7jiFwXQiO1AawVEAbyN0ey4AfQiKWoWWeag7T5EQRKhoTkkVPfkeviJaFZ89lVUgL35vu0T62770JYh3uI8QjeK4E8ghzYeW8UkjR3nfEQxPBoY7r8soy9tWeDhaZyFRHjPrGcne1yjEyXurPOnitd75MzUZCuep7VyNGh5BStinWKXOloeLdyMAbzplaP3g2Gbwksq7rVpNzLUOJ2VYcBT0k0/AW3sqeNcIOWsrgqNzgSvDJK8tScvda4DmWgLdm729VvrM4XZDAElNCCNQTg3k0dcM5aWxPEDBf9Odj09vNWl4NQdi+Vv7Itgiws3lVQ2cV7YEyNUNOqWABrXcK9NtXqh9/PjpvmnLsom6kRvx9SpYTECby/TK6IXjRs0ilaA1GfxDgmocvlEG8vMfIYOpYzmla5jDxA+gLX0rdN42twCOBoAX3nBrWGIAeSOsbj2ByC0a1/4FPONLNfEpJetRKjO/pS9hbYwmXYHh5JAFBTBJWSE9OrZiQlk9OqyKcWeDLri13LmGwa+ub+7qWqnPTMb5EcHLZeEThk+JN/T3G1dAHfpCr+QEaWuhbhsBzF3BcuRrKvCMSTzRo9FUPsU7vJ2rvhUJVaw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8695.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(52116014)(376014)(23010399003)(38350700014)(10067099003)(11063799006)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(12006099003)(18002099003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ItGKWv8FqNa15Ul0Aw6G/TvwFwyVA9ns/K4cxOrpl2ezPkmRmNk5Rs0KqSjP?=
 =?us-ascii?Q?N3H75Vd2Pjl2bqCb8rJMB0S//cbygecs7ZcyuSv8DwrgfO8NNk+5VguKUE7a?=
 =?us-ascii?Q?fGfv3J2fVsZ3urj/+G4HkeWF/xIfKP3NdVq3sLfjeAIiSTipOqRiDVEfldb1?=
 =?us-ascii?Q?GWHjELAbFyqUvnfwwgy1kPihmYH90BEWsLNrRjw3GTMqAbiJv24+Q1lDOmp1?=
 =?us-ascii?Q?H00g0g1BsHEeaefimM3HHF2ZLrGnziKq7m3RuE3fPuer+MvSa0f1wsw000+Y?=
 =?us-ascii?Q?e4HaVsFrfquzOeIijYELvEVIZ/BTT66BMKVmKWuwfiICLyeURA0utIn/BuGe?=
 =?us-ascii?Q?tO6vZk/WbEqyV29F9aHXnvOlLWJ/TzgJDGERAgWvD6mtl+uw40CH0Ek+FB/z?=
 =?us-ascii?Q?Rx6KiHikkaimT+24xCrzRJz/ZWU+ynK9M9iwcHLrALZiF7KbWOaLAZsyfOXQ?=
 =?us-ascii?Q?eudXW2twwP0o5XMt04z/v/EBs1Owf5tMgx+x+HmpzScKS74T+efvVHIosQaI?=
 =?us-ascii?Q?4jGB24JBNcEAtrFdTLbqfSoK3AnmXHwFheRqbpXcbvBncWzZn3CbRZvz3mir?=
 =?us-ascii?Q?YIyHLYZ5aaJjWRa4tkOoOhGDn5StCez8hGfYHb2izItvGrXRZWMCzoojxqWZ?=
 =?us-ascii?Q?GAN5lNVfu9yrypMj6Sle8qo5342bLazymy2dceN1FQ32l8o5fqiX9r3OArXo?=
 =?us-ascii?Q?nbvuGH5rN6smuRB2w+JfNm7uvdu201zUMqCGJ1QX7uDV64EmPmcZZn1q0O6c?=
 =?us-ascii?Q?s2gIB4u2u7920Weacxk7O0wTyGWW7kyjn4Dkxr0f4kamMUomIN3T173mcKic?=
 =?us-ascii?Q?echh7Oz9tqrgJ33kabROG0h5jzvdK1Gs/VwGJ4wk/irNq04thZX0RPJPwrY6?=
 =?us-ascii?Q?yXY8F4qoT2Wx8CSRHuIoCu/z1KhQ7zM6Yo9dTMuZOVA+qEVfpiB6ioA89uU0?=
 =?us-ascii?Q?9exT1eVuLkF/xnUlJVKHbpyRGphNS3EBl83veabEu9pU1Ipj78MwSWCAB8AV?=
 =?us-ascii?Q?WMMjklkCTq5NZZ3kzvvtOqaALs98nfTL64hStZ0y8TMBMx0hn5F9aNcdp8NR?=
 =?us-ascii?Q?LPl5B0DRPaLiSEYxYoulLb8C9qjF1XO9ERat7lY97nCxhXWaJV4UElqLSfJQ?=
 =?us-ascii?Q?FjKe+ng36masT7HOtDHQVebiSeT9G08XEqgdNkRfzekApHG7anwYQBNJwEB5?=
 =?us-ascii?Q?el1wy1D/YgDGUHQvYsNZo+b7pNskO0w8X2XwsU0vGo73+rYcwOtJhYkiGwsz?=
 =?us-ascii?Q?WN5shv2uT4ZsFQ4Qr0JoVD/pzuKag3VmyrYxVB5Vo5FY+sJFFQEf65Nz502T?=
 =?us-ascii?Q?262dJS4teGr091WYCxR6w6pfsaAJyjjBpsWuW/as7Xj7D/s8suVbYaOoHWL8?=
 =?us-ascii?Q?tD4LkcXktApCIUAKSVXIKFFD/V8gzfgImTZCdTG0Y0jhG2S00onEbyM7pXK3?=
 =?us-ascii?Q?udageDVWTtoJApVm/hluA4LufIiV8P5POezckk+UJ1XS1q209e1krfzRMgAA?=
 =?us-ascii?Q?bczcGyz1Wan+TPftvy4aHO7dgZk++U/sQpxP+RMwdtUYwktnZezAfyjUT8EP?=
 =?us-ascii?Q?OKHha8C2zppurUd+00vzz8jl9QimkYeoQUVfPQE+VIu3yyULCxpBkrFo8pEv?=
 =?us-ascii?Q?643BbHplUE5/vQFHe5p/bu6qMBLEpTG1cgJNJ6k5bloobjQ244ftuWAtIqWY?=
 =?us-ascii?Q?C/skxdJEBoELxGzwql8gVbs3liO1Bo7hwFHA1MJlKG0/QCkHEpofZeWFNvqg?=
 =?us-ascii?Q?+gTnkXrXLsB8kML6q/bepGGiWGOSzX+6HygqMi+AoEiAReLRbFv9?=
X-Exchange-RoutingPolicyChecked: jUjzS8wAW7UeHwZjCEpvj2up3IsJVChyqOc6viRUhsXQFQ8yl+C1Et1jHNntA8o2yC4xdWc+pdQ+4mqzHx4Mhb3hpP9rEE0fKeHPKPZfKdjo//w5vTJ6sXLvXeRDaSE6IBhTQnWEU5heb+EJVFgNNIKUAyBE8B8INuFEEe0bbqP6AMZ9y/F9p34rbUiCG3UgaLyu+3vJnHKmta5yfNL9Vc7oCRYnI0KPAhDumuMW5AtqQfjRdIcZ7Z9i6zJAp0eQz7d2MCfxSY7xjQwNhcQn1lLuCXmRZEjZs6fgqbRFmLLzKYSi11/JyXS/X1vSG/VjhF/GEK/OsPkV8syyj5wlfg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbbdcb2c-76e7-46c7-241f-08df4f8fccae
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8695.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:45:14.7536
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3N5lKRA1q9JEVijJ7ONKHxCon64T6/VbAQnPHkg4Z+B6tX+gFGEX9lGk+5dfMTkXPjRQc++m2gaF3dUoaV96PqZQU9i8UWLK3hUqySn4FVslXAtd6aNqG7dLcYDuvLd5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7739
X-Proofpoint-GUID: rVQiCCrWzRpPQCnIMngh7b_BRqavFt8A
X-Proofpoint-ORIG-GUID: rVQiCCrWzRpPQCnIMngh7b_BRqavFt8A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXwtaukrxjeK6e
 7gFsLD591UTdBD4CtIAGXwUOWrnwEunFFYRb4r7VhobQCmyDQyM2J0/D2CywiM7wH4Hwhuswssm
 y1yl/SGClTFrAeFPwSbCdLjtNmNwlUVoio8wJ/lO9XAx8myb3dgA
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0e972f cx=c_pps
 a=NH0nRcagBPXjbvxaFUBjlA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=PYnjg3YJAAAA:8
 a=NEAV23lmAAAA:8 a=emhf11hzAAAA:8 a=t7CeM3EgAAAA:8 a=hEZrmcNObazYDD2x4DUA:9
 a=HLUCug_QN4oeKp6PugZw:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX6M+/YJ+4kaHt
 Jt0iKryq1+7dnkOomDe7HmvJBwqGz9pZ60IJmgQSLwFkzRWBvOrKvUPNMCJ9dKWmk9wudau5Rco
 BL0JPk9OXbY+w449duKFJrUo8Wpo7wPUuiYlZfW9txkcDiasf5nNInk2vGEZcHLUMVNriIdbI3b
 wdx+U6/IjSYZgoJ8mIYxaHITHWHkXOM3PyX+BOxER1follrAwS80KOEeUayjoXM8pWPVmKydCC0
 ICp6sGJRsMhYI95GPZ6qlJ5lHP5/HALbBAZ84gMMEEdLXKWFkdA7wKRalY3IdOlt7/okJTZ3TT6
 daLOdhNhe9xnMxx3sapt66JNWkSffKsHoZajN84c6scLaq8uE7/zBYIIkWYCJPOBclll5mE+dXd
 GQQoa5SFBhnQiHY1CnpAmPJSqlt9arIANIuXvrnIGetg/kdvODgvzySr1vH4GPNmv+AzmTc0VF3
 RwLb+nZ7thy9XIRdG6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 09:45:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251698
Content-Type: text/plain; charset="utf-8"

FFmpeg 4.4 before 9.1 contains a heap out-of-bounds read and write
vulnerability in libavfilter/vf_deband.c. Sending a 'deband coupling 1'
command through sendcmd or the zmq filter makes chroma planes be processed
at luma dimensions, which can corrupt heap memory.

Backport patch to fix CVE-2026-135736.

References:
[https://nvd.nist.gov/vuln/detail/CVE-2026-135736]

Upstream fix:
[https://github.com/FFmpeg/FFmpeg/commit/24ad423d908cd595c983b6c503ddb0ee94901ba2]

Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
---
 .../ffmpeg/ffmpeg/CVE-2026-135736.patch       | 48 +++++++++++++++++++
 .../recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch

diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch
new file mode 100644
index 0000000000..317d93a85e
--- /dev/null
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch
@@ -0,0 +1,48 @@
+From 24ad423d908cd595c983b6c503ddb0ee94901ba2 Mon Sep 17 00:00:00 2001
+From: Michael Niedermayer <michael@niedermayer.cc>
+Date: Sat, 14 Nov 2026 05:23:08 +0100
+Subject: [PATCH] avfilter/vf_deband: reject the coupling command for
+ subsampled formats
+
+Fixes: out of array access
+Fixes: QJKTLuAvDBVR
+Fixes: AISLE-2026-0166-00123
+
+Found-by: Joshua Rogers (AISLE)
+
+Out of array read and write Replicated through UnModified FFmpeg with ASAN
+
+CVE: CVE-2026-135736
+Upstream-Status: Backport [https://github.com/FFmpeg/FFmpeg/commit/24ad423d908cd595c983b6c503ddb0ee94901ba2]
+
+Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
+---
+ libavfilter/vf_deband.c | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/libavfilter/vf_deband.c b/libavfilter/vf_deband.c
+index be66cb0958030..502416496fd62 100644
+--- a/libavfilter/vf_deband.c
++++ b/libavfilter/vf_deband.c
+@@ -438,11 +438,18 @@ static int filter_frame(AVFilterLink *inlink, AVFrame *in)
+ static int process_command(AVFilterContext *ctx, const char *cmd, const char *args,
+                            char *res, int res_len, int flags)
+ {
++    DebandContext *s = ctx->priv;
+     int ret = ff_filter_process_command(ctx, cmd, args, res, res_len, flags);
+ 
+     if (ret < 0)
+         return ret;
+ 
++    if (s->coupling && (s->shift[0] || s->shift[1])) {
++        av_log(ctx, AV_LOG_ERROR, "coupling needs a pixel format without chroma subsampling\n");
++        s->coupling = 0;
++        return AVERROR(EINVAL);
++    }
++
+     return config_input(ctx->inputs[0]);
+ }
+ 
+-- 
+2.43.0
+
diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb b/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
index fe6286f7dc..98e7c86906 100644
--- a/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
@@ -44,6 +44,7 @@ SRC_URI = "https://www.ffmpeg.org/releases/${BP}.tar.xz \
            file://CVE-2026-66036_p2.patch \
            file://CVE-2026-66041.patch \
            file://CVE-2026-75143.patch \
+           file://CVE-2026-135736.patch \
            "
 
 SRC_URI[sha256sum] = "6136812ea6d4e68bdba27e33c2a94382711cdf4f8602ffef056ff792bd6f9818"
-- 
2.40.0

