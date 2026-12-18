Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4248.1797628720837354504
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 13:18:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=VmEfLc92;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6812f97bd8=saisireesha.t@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQm3J4091177
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 13:18:40 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=MYDR1CRcw
	fXLKDrvUNzqZZZJxvAjWy8ungG5kRBjqGs=; b=VmEfLc921vEMinekezI52tCXg
	rmkP4io7eF8OcT5dpthViX38cpczQKHYObiPQGnNod1d2+2Ey5DOz7bH2bIiOoxY
	qYu81au6Qew7NFzvwYVl10Eq1157gMm9hM1VwrNBE3KBmePsW7wk2RKPoID+0w5A
	1YRilkkXrdFHastKNDwCx6yJgnDqSROrTcD6+55ZvBSisbX2JNeNNLbIBu+cxDBG
	PFvYOfUBMPi/tYB0MyNTdEu2+pULZiMvfX3hbeX0exbhRrqlLtPzN9nI2DJl24FL
	5EvVjqCfkSdBFFQv2y99TR5ViLOigaG8/n51Vgdnam7kCnS6+J/CMo4HVMMVA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021090.outbound.protection.outlook.com [40.93.194.90])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e4181g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 13:18:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P91jUmqlZHTAcSwehSQYyHAiPZglWNgoZ3dcR/BTilbgENPbKzLX90sk6B5YnEBBWP3kcmWe1Zyw3fOSFtyfdWaolp+Nhg1/zNz1qwFlfbe8PMivTmy7ikluYFao8LJX8xpxdggQQ2g4m9BqYAA+pwYbc9TpXJwEpAJjUbqQX5RAi5To594CT5TMwJygK2GIRSHNW80jrHRHXP+msH8fgTszkdiYVmPLIJ+dCJBHcZnffGhciaG1Wlz6ssIcoAGhZAtwJDmQarOULvYBMNHxLTh61EUv8+4aL60ZFmy0v59vwphHjH9zl5rHgRn7LB+FO8AYpylegwPfitJZ3gAXkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MYDR1CRcwfXLKDrvUNzqZZZJxvAjWy8ungG5kRBjqGs=;
 b=wL7nboee9qNONsHMcz06OZwv2XBE+5XQLCkN+nJR7veUO+PPICTr5l0vC+Ztt4IFn6BZie0ie01/rHUN2eMIbiz2hfC9aI0tZ4p/a2J9LbfCOZ+/iV97T5dhNwjwhAbDw1/imerTCq9vBhnrNNZE35sAv1A9RJzwYUreS5BOrg0j3Rn+hWOt5wFQCEXdeZegrKmFOPRicsme9T0yLLF7vSU0tasU+YValnVLfsaEYBUxikqaAOWWDFChSEwU1iDdrNGobPTIr+DjnMVeNmoO0H0PTQF3Rjp2GJu3/TodLL20um8xhT641IAR7duDIWo/6NUVenvK8D31jsI72456CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA7PR11MB9594.namprd11.prod.outlook.com (2603:10b6:806:4cf::24)
 by SN7PR11MB8065.namprd11.prod.outlook.com (2603:10b6:806:2de::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 21:18:36 +0000
Received: from SA7PR11MB9594.namprd11.prod.outlook.com
 ([fe80::8471:23b1:c4ab:7102]) by SA7PR11MB9594.namprd11.prod.outlook.com
 ([fe80::8471:23b1:c4ab:7102%2]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 21:18:36 +0000
From: Sai Sireesha T <saisireesha.t@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: Randy.MacLeod@windriver.com, quic_vkraleti@quicinc.com
Subject: [PATCH] systemd: upgrade 262.2 -> 263
Date: Fri, 18 Dec 2026 15:18:24 -0600
Message-ID: <20261218211825.3485636-1-saisireesha.t@windriver.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MN2PR07CA0030.namprd07.prod.outlook.com
 (2603:10b6:208:1a0::40) To SA7PR11MB9594.namprd11.prod.outlook.com
 (2603:10b6:806:4cf::24)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA7PR11MB9594:EE_|SN7PR11MB8065:EE_
X-MS-Office365-Filtering-Correlation-Id: 44194f94-0737-4bbb-f330-08df5d4c7a57
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|1800799024|10070799003|23010399003|366016|18002099003|261026121527099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261022115727099003|261009223027099003|261022075727099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 7M1DJ9l/h++sT02/4iyreggnhLT5w4L1yLwks4znlpSFcGkaRxDrjGOWyiPdl4iPNue7R4tc/+4U94Ue7X3jguSbZVLtPP1qbDUAS4P/Hq9pjLyPDkYj9ZZrkKBnWWDHh6Pi2IuEMnHy48JvNNi292jbd+H6d8Z3LCwBVRUpNdl1QcCmzm1NF3Ss0WwmkbuZ0Mq4UYdjGOoJoaVb5+b3qDmmXKWeKkpHy28AFC1c6EWYqqO/KpezvWUVvADMPWf3J1oQdz2E3B8RUSLhOJnIXk2WoKxET3SdqJz814DiH0+VyAmA05HuO9yGdo+wZyH3dH7QtoB1q2bGhIGnFKUYI77gdIuSJi+igKWi6FRcDlTj0b7zA9R/pQiYawzdEaI52lKD7JVH6qiYNtDkGbqZoYPLO3TPQ96GeUsDEBWw9nBUVZGicghIPc1vYEelUnlsJ8Ua8OK6cKpfCPAT/x8fNh/v5YQGmXJAWWxM3pW5+dgkMcv/zERimGPN8jwzlytx+kW1P4D+xgrYQaWer/CADq0A92ILSBz80QdmRv/zw5P5ujH98Bx1HZd/HfZQWJB0uNlk3csQ0EW9vV7wBOZBbu2/O7yF6+OtDYBPpBGGOBzF5WK/oq7JWz18raJZr4++QOKnAff/snmo/irgu94sn10qJI4IlNv/tRv7A8XhyfI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA7PR11MB9594.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(1800799024)(10070799003)(23010399003)(366016)(18002099003)(261026121527099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022115727099003)(261009223027099003)(261022075727099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?naIdhqJ+Y1Fw7BmUAISVpn373xEQ3G9STc5+dBW0rU9KHaaJlq0UtyPiJhye?=
 =?us-ascii?Q?2ApuofV5DqbPPaoUovAZ9CIvHGm4ZiOevp82NSpI7jZohzImgqtiqnIL3pFG?=
 =?us-ascii?Q?y6IlrHuDJEqHnAukqg7u8xdLRc5/YCIwHLv+E7Ux76BWpJXJvIO2DSSrr2Pr?=
 =?us-ascii?Q?/d/aIA6AhqCLbdWB7FcKyrPOTFmrjWjc7RG0vBg2sAL6YcjGS9xG+WtmiWjn?=
 =?us-ascii?Q?hajJaDwkJaFEtb8YW8e8zif1pqKoIAfJTdF/k4AB1afhsQWktw/HUlMatQuO?=
 =?us-ascii?Q?RKj3N/woDm/896fjQoxyM+fRDeWxDZY7AZ8amo2byoTpUFnHwwbrd8kA5Ies?=
 =?us-ascii?Q?v6XldqpSiQo5bDMLtnx147Ej+Fmj//Cjvi7CLjJNRvEDvzMdT2RyBlHMk8Tq?=
 =?us-ascii?Q?/JIvwgTsLRKGgkbUipPU4YObzfVHtHvq1cKHbtvsd1LlXIFuOyvdXQFgZHy2?=
 =?us-ascii?Q?dZWEThEpQpyy4V2AMKn5OnqtH3IkBNao+HT2Lw7/STPvjCWI4bNJByOSiTuy?=
 =?us-ascii?Q?1mhgS4zEXQjZCpHyvhZECZG6TvJuxvxkn2QfTXtYiN+HTEL4wL87HEJL3PvW?=
 =?us-ascii?Q?MUl0BtXraLsJtQtbwqPIhW6hbMxeE6WX9kfSvlAhSSuvoZl4c2k8FtsGJZtu?=
 =?us-ascii?Q?mL3WbJ8YIl40fZvixfSHZG82MACpefv2on7Q8rWy05nBE0FfFm4mAYj2k/Es?=
 =?us-ascii?Q?0ZfsFCLQ4o8TNnJUexJaQpyF6RVTERXNhPB+bdy9WD9SsFwzOYzgoUuxHlNX?=
 =?us-ascii?Q?/DGo+OUa/svqWuWEqDpEsdd+WZbMlF1YA1Z0jy1nsgzqeqGHqXiKOHYnvPcf?=
 =?us-ascii?Q?nFjUY2A/HVSIcH5XoAG7hwT9SGy1P2Wi31iFMfl0rCs3IaO60hEoNzrcNXSj?=
 =?us-ascii?Q?beCiuzzJJzdNH/qjmM0+Pf2DTq5mKJ2eeTtPg2tILadH9NJZiAHmmyjCFRKp?=
 =?us-ascii?Q?6xsTYaGjl46nc+1xre+UZTEGSjHQpkmiIIVy6ODVo4Y/WfzAiCWuFCT/Swl9?=
 =?us-ascii?Q?lKQaEWSQ+HRpyQ6CQEiuRQ+Hg6NhAVqqehBIM2Wc6QuihAnViUWz3uyfec6+?=
 =?us-ascii?Q?klfhK8jtX97A0kAdyVcjJu4T3qTfqSjO9WFlIozzh8LVTeF+t8znTNQ/fN90?=
 =?us-ascii?Q?UBX8Ka8+9Aj9asXILXQsTPIARlskW2MyymzCu1sy5RxgFTes43HWcxjCckPe?=
 =?us-ascii?Q?AWLf+fbbOMhKucRAtLLimGaV3WdtegkLE27Yoyn2mbQGiIg7/cQOAqZeOOfA?=
 =?us-ascii?Q?85MuDELt1Z/U+EWmzBC3GsrT2KOzwKrrk4SFAAzltm668mrPmESdSyEEiggP?=
 =?us-ascii?Q?4D2EFfGUwvltTaD0jQ7WXzrxR/iBdpjMwyIc33UpwE7ZRhg2NYkm0UDOW/6/?=
 =?us-ascii?Q?66mbd9a7k1DgtKqUO79NXTyMiqpnbFsEihtE2TB18n0SAOkIjzl/2SfJrXh+?=
 =?us-ascii?Q?mthnSrXNkTcafmdARm4xsS0rNz/od+yqEH1JbXk/qJ48kNruVygPJw1snDgL?=
 =?us-ascii?Q?OA/7r0o8Jb0jbvE/evO5/tcHYS4g0dY2UzREm7wv7nPy+CWsuoQEw7kZ3uNA?=
 =?us-ascii?Q?u/1I9J3n1zYN5fnTAzkZ4Cp1eWwRCba+Sj2Ivb5EnqYZOAAPrwM/zB5UZjEP?=
 =?us-ascii?Q?be0hYdIqWtM9yCwxq5/L5hMl/pYkf/2jH4ZfYRhhwSBj0srAZUPtc7oGfZuB?=
 =?us-ascii?Q?7g7vZ9uIAlbjNmBAwiasUyP0aoAI2g0RZIIFBA+BXdnL7xL1vORmldnvGzxq?=
 =?us-ascii?Q?67a/CZCbN6O49Srxbm1Mjz43fG2KMl3sYPYRRgnXD2QlR8uBIxkMJrpauxIR?=
X-MS-Exchange-AntiSpam-MessageData-1: WbNteRVi4DgyTxT0guPiS5hYmetM5Em9TpM=
X-Exchange-RoutingPolicyChecked: Egolv+oeaJ0lFOeuGFx2NTBy3aivsJ1LB4jnBSnDZFZFdk/Ujunvmo5SNag85elCdY6fF4ca/YczcrFKcAF3gRMUbzWpZUZuf4fShyadZwvHQXO5RtcYRMdf2AFezYN/a5Omk9uLXkjFEXAzSyoLmk6Jv5cLMcUTGZm1rQyTJoeM8zKT+SsIV6W4niXQxnH7sWuC/pPwgyYbmgUNKZq0+reof8A8bM0Vy2FE42VB/e4Qodai6xLXKqiFlu9jT+YjjRnyYAyhUGXIxugXW6hH6je1J9errzUcxBRyG80GV1XnZIKsyKYanI6qODFv8wYO6RYIzqiJhYtWW6qx2sQBpQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44194f94-0737-4bbb-f330-08df5d4c7a57
X-MS-Exchange-CrossTenant-AuthSource: SA7PR11MB9594.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:18:36.2128
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S2LwDXzsX7FrGPXbuVQj6LdAfPBRKfnBR4lxgjTY4c/wSCUFYQLRLFRsAVsR6FAfQDVEC+StdPSMV75GEcCOuKQpVlZLnnCd4XGNYFDem0A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8065
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b25a330 cx=c_pps
 a=1SMuVRNdJx3IktO2ty4UNg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=NEAV23lmAAAA:8
 a=t7CeM3EgAAAA:8 a=0FD05c-RAAAA:8 a=bEZxtW5vny_EwoRTHLgA:9
 a=fpRwuGM0qLoYkC5b:21 a=FdTzh2GWekK77mhwV6Dw:22 a=l1rpMCqCXRGZwUSuRcM3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4NCBTYWx0ZWRfX/d2wol7fjqrX
 vv8nntkC8PdPzpFGn9b9Hp/kRZ8R+wo68dOyNAGq/7dAJYeqDeDEi37IT9OMpBqdWM+404VO7m9
 otMbHEJo83EUz78Js+EXUovFC2XhOfqG0FSycqOqYaToPtHoD37klax7ovjyZ/q1CXmD6gXU3/X
 8HmVan7m/jg5RHxAdsJ5vf0hUsejcx7ACD3HaQsoHb3a/nJiCbNfjP5c08JHoPmXNSWcNexSdej
 kgmiBlbmCNawMerIIX1w/sCeeFjh/wzdzKQKz6PBtbs054s6TbBeNg3m6Kr4Enp4977BNvqyy+t
 PM6rCIy3lSQrbIiWRMjOPV/iuIFuiDhzGOKkZhi5Q66MlGBZiSsmcTQZXXwZkOkTkDDluwbIQZy
 iXqq5TvwIF3dRJHS2Aopw1JaL+EZjgr39e39/3iz+e87F3gFFqDaebYB+0Qc/GUToUQp0DkEdgh
 RVRELUcsK9Xj0f7OFRw==
X-Proofpoint-ORIG-GUID: iFKYDv3P7KUfbZ0TXVLYxCWbpkF8CM7U
X-Proofpoint-GUID: 8ZoqoOnF1NEAGG2kuuO-iuYb6pDVqiu3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4NCBTYWx0ZWRfX/K96frdiQl+A
 k1Fe32HB1ZayOBLhvN60COx6x8Dj41Jw3Ur3Xc92d715Ty9Km8uiNpRZy7ZB0euk+mtb2CrOAvE
 uVPg7yGWYnhha/Iplcyup+/pBDWAkAZRwrcQGEBuObUUAHGwLcvl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180084
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 21:18:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253332
Content-Type: text/plain; charset="utf-8"

Compare: https://github.com/systemd/systemd/compare/v262.2...v263

- Refresh Handle-missing-STATX_MNT_ID patch context (chase.c gained
  CHASE_MUST_BE_REGULAR_FS between 262.2 and 263)
- Add FILES entries for new installed paths:
    - ${sysconfdir}/machine-tags.d, ${nonarch_libdir}/machine-tags.d
    - udev rules: 60-persistent-usb, 61-block-hwdb, 80-thunderbolt

Signed-off-by: Sai Sireesha T <saisireesha.t@windriver.com>
---
 ...ve_262.2.bb => systemd-boot-native_263.bb} |  0
 ...temd-boot_262.2.bb => systemd-boot_263.bb} |  0
 ...e_262.2.bb => systemd-tools-native_263.bb} |  0
 meta/recipes-core/systemd/systemd.inc         |  4 ++--
 ...issing-STATX_MNT_ID-on-older-kernels.patch | 24 +++++++++----------
 .../{systemd_262.2.bb => systemd_263.bb}      |  5 ++++
 6 files changed, 19 insertions(+), 14 deletions(-)
 rename meta/recipes-core/systemd/{systemd-boot-native_262.2.bb => systemd-boot-native_263.bb} (100%)
 rename meta/recipes-core/systemd/{systemd-boot_262.2.bb => systemd-boot_263.bb} (100%)
 rename meta/recipes-core/systemd/{systemd-tools-native_262.2.bb => systemd-tools-native_263.bb} (100%)
 rename meta/recipes-core/systemd/{systemd_262.2.bb => systemd_263.bb} (99%)

diff --git a/meta/recipes-core/systemd/systemd-boot-native_262.2.bb b/meta/recipes-core/systemd/systemd-boot-native_263.bb
similarity index 100%
rename from meta/recipes-core/systemd/systemd-boot-native_262.2.bb
rename to meta/recipes-core/systemd/systemd-boot-native_263.bb
diff --git a/meta/recipes-core/systemd/systemd-boot_262.2.bb b/meta/recipes-core/systemd/systemd-boot_263.bb
similarity index 100%
rename from meta/recipes-core/systemd/systemd-boot_262.2.bb
rename to meta/recipes-core/systemd/systemd-boot_263.bb
diff --git a/meta/recipes-core/systemd/systemd-tools-native_262.2.bb b/meta/recipes-core/systemd/systemd-tools-native_263.bb
similarity index 100%
rename from meta/recipes-core/systemd/systemd-tools-native_262.2.bb
rename to meta/recipes-core/systemd/systemd-tools-native_263.bb
diff --git a/meta/recipes-core/systemd/systemd.inc b/meta/recipes-core/systemd/systemd.inc
index ec21358d19..fca4c345ee 100644
--- a/meta/recipes-core/systemd/systemd.inc
+++ b/meta/recipes-core/systemd/systemd.inc
@@ -13,8 +13,8 @@ LICENSE:libsystemd = "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE.GPL2;md5=c09786363500a9acc29b147e6e72d2c6 \
                     file://LICENSE.LGPL2.1;md5=be0aaf4a380f73f7e00b420a007368f2"
 
-SRCREV = "63511d7283d7d0e2a2fc28075481afaf1a7be8f5"
-SRCBRANCH = "v262-stable"
+SRCREV = "43cffb16c8aa4da3a4511c8636e3ec925fab15c3"
+SRCBRANCH = "v263-stable"
 SRC_URI = "git://github.com/systemd/systemd.git;protocol=https;branch=${SRCBRANCH};tag=v${PV}"
 
 CVE_PRODUCT = "systemd"
diff --git a/meta/recipes-core/systemd/systemd/Handle-missing-STATX_MNT_ID-on-older-kernels.patch b/meta/recipes-core/systemd/systemd/Handle-missing-STATX_MNT_ID-on-older-kernels.patch
index 10b1b258ae..83767515db 100644
--- a/meta/recipes-core/systemd/systemd/Handle-missing-STATX_MNT_ID-on-older-kernels.patch
+++ b/meta/recipes-core/systemd/systemd/Handle-missing-STATX_MNT_ID-on-older-kernels.patch
@@ -28,11 +28,11 @@ Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
  3 files changed, 81 insertions(+), 4 deletions(-)
 
 diff --git a/src/basic/chase.c b/src/basic/chase.c
-index ff879aefa5..1d6199d17b 100644
+index 7535fca..964da18 100644
 --- a/src/basic/chase.c
 +++ b/src/basic/chase.c
-@@ -45,7 +45,7 @@
-         (CHASE_MUST_BE_DIRECTORY|CHASE_MUST_BE_REGULAR|CHASE_MUST_BE_SOCKET)
+@@ -50,7 +50,7 @@
+         (CHASE_MUST_BE_DIRECTORY|CHASE_MUST_BE_REGULAR|CHASE_MUST_BE_SOCKET|CHASE_MUST_BE_REGULAR_FS)
  
  static int chase_statx(int fd, ChaseFlags chase_flags, struct statx *ret) {
 -        int statx_flags = 0;
@@ -40,7 +40,7 @@ index ff879aefa5..1d6199d17b 100644
  
          /* Querying fresh attributes of a mount point root on a network file system (e.g. NFS) makes
           * the kernel revalidate them with the server, which blocks if the server is unreachable.
-@@ -53,7 +53,7 @@ static int chase_statx(int fd, ChaseFlags chase_flags, struct statx *ret) {
+@@ -58,7 +58,7 @@ static int chase_statx(int fd, ChaseFlags chase_flags, struct statx *ret) {
          if (FLAGS_SET(chase_flags, CHASE_NO_SYNC))
                  statx_flags |= AT_STATX_DONT_SYNC;
  
@@ -49,7 +49,7 @@ index ff879aefa5..1d6199d17b 100644
                          /* path= */ NULL,
                          statx_flags,
                          XSTATX_MNT_ID_BEST,
-@@ -61,6 +61,23 @@ static int chase_statx(int fd, ChaseFlags chase_flags, struct statx *ret) {
+@@ -66,6 +66,23 @@ static int chase_statx(int fd, ChaseFlags chase_flags, struct statx *ret) {
                          /* optional_mask= */ 0,
                          /* mandatory_attributes= */ 0,
                          ret);
@@ -74,10 +74,10 @@ index ff879aefa5..1d6199d17b 100644
  
  static int chase_statx_is_root(const struct statx *stx, const struct statx *root_stx) {
 diff --git a/src/basic/fd-util.c b/src/basic/fd-util.c
-index 5c07983782..a4dc9f04e6 100644
+index 70b1db2..ee640d5 100644
 --- a/src/basic/fd-util.c
 +++ b/src/basic/fd-util.c
-@@ -12,9 +12,11 @@
+@@ -13,9 +13,11 @@
  #include "dirent-util.h"
  #include "errno-util.h"
  #include "fd-util.h"
@@ -89,7 +89,7 @@ index 5c07983782..a4dc9f04e6 100644
  #include "path-util.h"
  #include "process-util.h"
  #include "sort-util.h"
-@@ -1107,6 +1109,38 @@ int path_is_root_at(int dir_fd, const char *path) {
+@@ -1160,6 +1162,38 @@ int path_is_root_at(int dir_fd, const char *path) {
          return fds_inode_and_mount_same(dir_fd, XAT_FDROOT);
  }
  
@@ -128,7 +128,7 @@ index 5c07983782..a4dc9f04e6 100644
  int fds_inode_and_mount_same(int fd1, int fd2) {
          struct statx sx1, sx2;
          int r;
-@@ -1117,7 +1151,20 @@ int fds_inode_and_mount_same(int fd1, int fd2) {
+@@ -1170,7 +1204,20 @@ int fds_inode_and_mount_same(int fd1, int fd2) {
          r = xstatx(fd1, /* path = */ NULL, AT_EMPTY_PATH,
                     STATX_TYPE|STATX_INO|STATX_MNT_ID,
                     &sx1);
@@ -150,7 +150,7 @@ index 5c07983782..a4dc9f04e6 100644
                  return r;
  
          if (fd1 == fd2) /* Shortcut things if fds are the same (only after validating the fd) */
-@@ -1126,7 +1173,19 @@ int fds_inode_and_mount_same(int fd1, int fd2) {
+@@ -1179,7 +1226,19 @@ int fds_inode_and_mount_same(int fd1, int fd2) {
          r = xstatx(fd2, /* path = */ NULL, AT_EMPTY_PATH,
                     STATX_TYPE|STATX_INO|STATX_MNT_ID,
                     &sx2);
@@ -172,10 +172,10 @@ index 5c07983782..a4dc9f04e6 100644
  
          r = statx_mount_same(&sx1, &sx2);
 diff --git a/src/basic/fd-util.h b/src/basic/fd-util.h
-index caf948a218..0d7b89e6c2 100644
+index 0c5fb87..4a1b88b 100644
 --- a/src/basic/fd-util.h
 +++ b/src/basic/fd-util.h
-@@ -188,6 +188,7 @@ static inline int dir_fd_is_root_or_cwd(int dir_fd) {
+@@ -189,6 +189,7 @@ static inline int dir_fd_is_root_or_cwd(int dir_fd) {
  }
  
  int fds_inode_and_mount_same(int fd1, int fd2);
diff --git a/meta/recipes-core/systemd/systemd_262.2.bb b/meta/recipes-core/systemd/systemd_263.bb
similarity index 99%
rename from meta/recipes-core/systemd/systemd_262.2.bb
rename to meta/recipes-core/systemd/systemd_263.bb
index 17f493797b..84b59cf05e 100644
--- a/meta/recipes-core/systemd/systemd_262.2.bb
+++ b/meta/recipes-core/systemd/systemd_263.bb
@@ -706,6 +706,8 @@ FILES:${PN} = " ${base_bindir}/* \
                 ${sysconfdir}/sysctl.d/ \
                 ${sysconfdir}/systemd/ \
                 ${sysconfdir}/tmpfiles.d/ \
+                ${sysconfdir}/machine-tags.d/ \
+                ${nonarch_libdir}/machine-tags.d/ \
                 ${sysconfdir}/user-tmpfiles.d/ \
                 ${sysconfdir}/xdg/ \
                 ${sysconfdir}/init.d/README \
@@ -844,6 +846,9 @@ FILES:udev += "${base_sbindir}/udevd \
                ${nonarch_libdir}/udev/rules.d/90-image-dissect.rules \
                ${nonarch_libdir}/udev/rules.d/90-vconsole.rules \
                ${nonarch_libdir}/udev/rules.d/90-iocost.rules \
+               ${nonarch_libdir}/udev/rules.d/60-persistent-usb.rules \
+               ${nonarch_libdir}/udev/rules.d/61-block-hwdb.rules \
+               ${nonarch_libdir}/udev/rules.d/80-thunderbolt.rules \
                ${nonarch_libdir}/udev/rules.d/README \
                ${sysconfdir}/udev \
                ${sysconfdir}/init.d/systemd-udevd \
-- 
2.43.0

