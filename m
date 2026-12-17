Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13841.1797481713588482438
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 20:28:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=fNWZYznh;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68117d85bd=sunilkumar.dora@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bDT73920490
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 04:28:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=/FseKRGZB
	Tv/vK8u5Rw3z3Qx0+iJSDm0ehOle3qklu8=; b=fNWZYznhcRMRs5ZJJi0aA8wzG
	4qDoFayW25sWRTkRkhhcEv0097D65Z1umJ/irBEl84tLtNIk5N2Z8ZzxsEQsJUh3
	ER4fiEuiZ5VPz1LPNKhZIQmZAoLvld9vM+zgPSdhdcr5AwVpWDb2qc4Hj8tseWWJ
	cwBPzOzj7EF5q2zLC3YKGlrjkdYomS7YYgugmMDI8aBbf4cimWVInP9mKWkBQc3X
	HaIzm9K7xnj1AiQ7cLTU4UZN3W/YvV5afA8r6iv542k63yyDO2IaHQeXPC1S1dj9
	XJmM6pJuL8i7cU8xajQdfHQRMPaehZNEO1GpL9KsGOqeLB32JwbHW5zKh8JdQ==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022076.outbound.protection.outlook.com [52.101.53.76])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat6s55-4
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 04:28:32 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TUDyA/mBeAiZIIZaSSfeiD0puz1MVtE4pnrtQI8V0iswC5cBdLhIuYLuhtIzbEbiYtPVmZEqN/HuAf+foxf4NtpQqk+eYPQxxxcV0Tyn4ls9laPrObCLTTGPS9xEmljhPWQ2InZZruTCYmfcgYWLgaS+GKSWnEqXOQH12yX2XYvpxWrGPFAjUjXqeVooSnNl6gOOr/RWtzO9Zr8RCwhqrFClg0iO4iKRz4fe5a1o+PuzBQrTphAFfxIuAbqLLmkslIocbWfwu46P/O+ovp/GANXNG5bJNY89wGtQDvsN0ElGWPueDb2OCnA15y+aBinc/O02557D9l12DS3nji+NTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/FseKRGZBTv/vK8u5Rw3z3Qx0+iJSDm0ehOle3qklu8=;
 b=f+9WFm+VRTmJL/HYUc4RG8vaTcY5KOrQwK4FKjqbLvECufYB0V85vBuzSA4yGeAD2XalVsbPnGu1vl4yXZNTQLnC8kkyfu0kAXaoEUqFMB8B8s4UV/FJQ5OF/Zvum0VW+2eZrLHaoS3zNDO8xnTcSksWH8WHqdkIsI19SaQmM8KrjICPr6c92AutzwN2S9IxM1lOXtpi6B+eSMUg+vBAExt1WTFkzFJrdqS3I3Am+kAS2sbXK44bzIWp+3T4kmg2ubZ+2U9IynSdcfN5rwsFJOX57bgfFJvadSYyg1t3J5v2HPCZP7z5MYtgnhpebQYAxMX5xXiVK+N9HSyvhC3J9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DS0PR11MB7901.namprd11.prod.outlook.com (2603:10b6:8:f4::20) by
 IA1PR11MB7272.namprd11.prod.outlook.com (2603:10b6:208:428::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Thu, 17 Dec 2026 04:28:25 +0000
Received: from DS0PR11MB7901.namprd11.prod.outlook.com
 ([fe80::4293:7c4b:a0b5:eb5f]) by DS0PR11MB7901.namprd11.prod.outlook.com
 ([fe80::4293:7c4b:a0b5:eb5f%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 04:28:24 +0000
From: sunilkumar.dora@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
        Sundeep KOKKONDA <sundeep.kokkonda@windriver.com>,
        Randy MacLeod <Randy.MacLeod@windriver.com>,
        Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
Subject: [PATCH 0/4] clang: fix a configure race and llc crashes on aarch64
Date: Wed, 16 Dec 2026 20:28:03 -0800
Message-ID: <20261217042807.2094352-1-sunilkumar.dora@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY1P220CA0013.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59d::17) To DS0PR11MB7901.namprd11.prod.outlook.com
 (2603:10b6:8:f4::20)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7901:EE_|IA1PR11MB7272:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f9b9706-7db1-431e-7bca-08df5bf6308d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|23010399003|366016|1800799024|38350700014|5023799004|11063799006|261026121527099003|261021123027099003|6133799003|261021121427099003|261022075727099003|261026140227099003|261009223027099003|261022105027099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 51D/PdoJefBoDuSmqMLXw70p6ucMqmrSEa4Zn+gWwZOroH4ag1cYNjlRuCjWggIdDzvszVgmOPRdaPCNxGH1ofE/ekTVUe4Ghj8t6bUeQKC3e230mOVtJ4TBCF+C/zf+/IFqvWdP3iTVHFq4fiNHtWiLoq1WQVkwdJUvu027YKM3NCNtU9ZrH5D1HgMMUwAOttUaf5urK6ao/39OmcR/omtnejPtttxSq7CG0yalnYm+7YXj+zIe4bqa2jiuFmRlRNRBGsTwZ23tHQBHzeHon8VKw+Rdi8ifwAuPLe685YXB0+XzVl+g28AlsyXkFQHh6u1FwQQuyd/sPLQmui6JcfO9OxD7egTgQ8w05uVFLZGAnvwtE7Wi/gl35qh4kD6y/KVzuqH6zQb22y/9rS76V/9RCIM7S8nZqYlW1lfv7Qd+ms3WOaITDCspavlwfnvXWRsUdePklJmp9rk9y4zdvccvHEmTqyhDHuFavdXSXVYJm2fkKny47IyFOaAkgDj36femWgORWFpAkzndxC9WGjtpioZXRDkcmvGh0cqAGT+FxTB0nOEoGHuNkf8WzMMqWsXznWP5y4jMx6wvHa6ooEs6Nv0tP9uf5kRfyD5mm8s4B67WQNXIQ1OulqZGzPQ7HCmy4goHAu19Zsr+RdE8OY50JOgA4Brdru/f38t1vp3YWgPt7Op9oc/fKhtC1cNz
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7901.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(23010399003)(366016)(1800799024)(38350700014)(5023799004)(11063799006)(261026121527099003)(261021123027099003)(6133799003)(261021121427099003)(261022075727099003)(261026140227099003)(261009223027099003)(261022105027099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BfEyw5aN5GUxKv+5DuwYX9jsX90cbrYay0UlGijZbcnHq4oxab/hjzs1/RHJ?=
 =?us-ascii?Q?jmfJUiByhsmA2FUrcN5LuBlUiiWZtrBCiEk90gZ7HtIQHBWfCXBB8XOISOEv?=
 =?us-ascii?Q?4zPyBrAYiz9/H0P/ssp73AEXd1/Pn52heMJBzR+3TXP/k5V24StdPSbSV7Ll?=
 =?us-ascii?Q?vdCXFkBNcCzUzRLqkkVUtGANatyo0R2IgxxuYaNqG1Bu4BL8/CkE4fQARxJw?=
 =?us-ascii?Q?RDj1C9sM96buyflavfx2z48T8lJyX/ItNnf90pbvxavdm+6jftr5k5fCDZxg?=
 =?us-ascii?Q?UvkDVIQcck7RLZmyWm3DdY2553mdox32XqxcvyqjOkjxBxEz3/b97e2GdA1B?=
 =?us-ascii?Q?kEhvWvd9a5CgzWpFT6nmjoId14hzjTv8J6wGTCgZfTShSi45dp4ZE2VT3W6p?=
 =?us-ascii?Q?8IR4e/1P2REi8NXZ4GJvjER1IK2HTBA338YanCsJNuEqxnnrMbKUpH8l5Ano?=
 =?us-ascii?Q?brawa9g2ywpZedBAU5fIn9Kg+fm1OeSI72voaWE3J7Arlo14H4VeoOD6Wa79?=
 =?us-ascii?Q?5R1L7SgE/SEmZ/QCgZkAzcdmyejCUoYhAGYI5pZlNv1d/Ccmfk7PHxQXEF3h?=
 =?us-ascii?Q?r9nKRr64JPhg5BHQkABp5TAxSMfRh1C3WZT4jy9PHL99RNP0g7L5E8wzVmws?=
 =?us-ascii?Q?lVlSLwrEG3TriMtQOcBR2Bffw8wd6+3K1F6m1sPRUKeVCijsXvsTAasATnc1?=
 =?us-ascii?Q?hLGbKA3o4X7kw3aA95JmpTiO0TBGqLdicKkCvx/gYzOF1W5JZ0pyUqvgnQi3?=
 =?us-ascii?Q?AL59Z63iVngMrVLbwhWVhwvepkdSjhP+6O1s+PYAX1SyLqWvBVhiTSOgPcIQ?=
 =?us-ascii?Q?kuSbyu+rbXCBktWFTVg8REZKFu9DNzGgfIHiDpvgedbWD4kzK/mfWi6vhsWO?=
 =?us-ascii?Q?IZM8892/z0IEqmaiAhrQ41N0ARLyOxdwicchI8EOqrCv8YtlDA+26pj/g9y0?=
 =?us-ascii?Q?7FlEnMNZUuqFfVmKap4HTPD2kCq98NmctRM2xob1ibmlF/5jJyGuJr/GAUv8?=
 =?us-ascii?Q?5F3KeYSO7+OhtS3RFP3GtWqSbLy6CuhOjYpHMTg1NRthOUodRhVHwBiH+WBo?=
 =?us-ascii?Q?TtYUWB2i8Pupeq8bYSpNjfO8h7dwX6OALdM4RsHn/E6LIyie9fnDldG1Xp5W?=
 =?us-ascii?Q?0amm/gljbsRgL79E1J/2jOk5ZqpBc4k09oXeAtCw9ysESmcpTwELC3ugktHA?=
 =?us-ascii?Q?G+DeKEirqF+yigLmI8+Fcb0Ac44jdsZEgHyTRjGxlYIr3YChHuJQ0yCEbzUh?=
 =?us-ascii?Q?Gk9+g4FqwCKpkucc204idj5yinKcmfXxkjX8ZEzgBw3VqhUEM61gKm3i9ITm?=
 =?us-ascii?Q?2udDkTo609QalrrNWDxAV/ulp1T+fTNbMwGZ/c4Si8+XTIYJ4Vq7+QXus4X0?=
 =?us-ascii?Q?h4tF3B5kZFQgVSLqK5rAXpQn72/C2vhVNRe9tilq5dnQ7ULQb4X+e5n5uMpd?=
 =?us-ascii?Q?toleTiT6Mnv2y9m2hJid7ldP+w6GyLfIiM5CrkR+dAiwO8KS2HleXUyb4uyc?=
 =?us-ascii?Q?+706T4Pg5g/5QGEGclVsvDBFFVFdI0m2qZbzqRuQjh50mrPQvgQjpBTn0U8Q?=
 =?us-ascii?Q?tpB0dZgDm5tUIoJfhIKN3d0VFAKDWFeKNZ7zKkU3rOy1Do+hMA1OXELHui97?=
 =?us-ascii?Q?wb9zga0fNvyPRBcuX238hHmsAMxN4MmxQfGwM+eYK8+AeHpfSYvAgiZLkVIU?=
 =?us-ascii?Q?EeZy+MCG1liP1iBabh5eu9oCpJO6xDd8m2Zi0zEDFkz0EECmgsPpGQm7zann?=
 =?us-ascii?Q?3kvZK4oQHR59t18Hm3Z16PcAN3nm/P4=3D?=
X-Exchange-RoutingPolicyChecked: LtaGcsT8Pe8LM8YbcK87ldnzLN7KqQpVIBslwKPiuYHyGeW2n7oGSoSkAXDf1g5ni9/N2mDGhRJN3HtKxzPk1Ev4Wcf851JaPJIumaKQnSQLe99TVd75pVSX+dEvwiO5t7ef8SWi5wywXVIBiJuIlAoCChI5Sut50645L17jtTqootEkrdUEX7ciLuYUSuFfEoMP2zH5xLtZE6bqnQl/pEBIK3DZ9ttBxRLEi+KGp8Jo7XHiMfYK+H/WpCuwrPxCpvR+M1SIUEC/82VQVBtbq+6kwPz5ZauKpo+G9eUhvDcZkY+PN+k3jqk9RwqZfVNWAWiIhlt0lZcJmMQR3ZGd5Q==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f9b9706-7db1-431e-7bca-08df5bf6308d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7901.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:28:24.6012
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sc3x9Uqnvj/zZ2MBQzKhq0j3aq4JW1mUVYr5kUQE9MI8Bn4HwzaWQylC1t/Et0zR+jXscWBxvUTgAvrwWGnUuR+4qvpH1KwHKxghvNfKVoM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7272
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX7LEN2F4FHRjV
 dm1E0hVzz/hEWF1KWC5eB/850HIBKbCX9CRW56V0EksE0XSOL17eUf8tWU9cqtKLz7JEzjAHmSl
 oFIfuWaviYinObnimEAdfLA8/9NrndnaAnxpmQIMTvgn7meddKny
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX88hw2EeO66hu
 os4xcNgJYN3vbtu1ggCXcSJma6uMZj5ukCt79CCMjKPhWmUewrkYjWJWv/xUMA98swUj3z0Z4Gf
 8Qi2ocy0hsMfmtRHZayUzFaDPLBIF2Gnkxq3fy7aVBk54TfYwMSNUUJBfGDl2USyo9tFwVHv0Nh
 xkGHX8TFhx5qqC8kgps4rOxIqugNWrC3XUXgRl/rNuGBiKv4FmZuGx6L3t4t6TQNuz3/GdVr/iy
 yRBVdFO1hizO11teuFU++AuxW+RNfo/rgbrVmbnrjrEYgO+m5p55x3FoyCvIqlkGkxx/P/FTNdX
 1uetxXE8Dmq2aCiXEWhqloOCFUefAGjga4W+lRNhAVNTgHJeHfovVntSAP4VHbc5e/DTekzRKgL
 cO8XmA1WadYdK2kQM4nB4tiPyp7+++SYzHicRVq6Wq61RycVwZtOfOCHYLKn90V4cL7Lp1jWq5W
 O0Rv9fNbHMV7SP/8PgQ==
X-Proofpoint-ORIG-GUID: ChbyhliqQywZN-NkJuYPFcByO8cUnHp1
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b2364f0 cx=c_pps
 a=6LX95kau/ZuHJnH6QujO1g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=mDV3o1hIAAAA:8
 a=t7CeM3EgAAAA:8 a=k4lKfLgtpR8_uFeuQVIA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: FwY6X91cU-608f_3bLBCovpVshqkcqlz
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253138
Content-Type: text/plain; charset="utf-8"

From: Sunil Dora <sunilkumar.dora@windriver.com>

This series fixes two clang related bugs.

1/4 fixes [YOCTO #16381]. clang's do_configure creates a symlink inside
the llvm-project source that clang, clang-native, nativesdk-clang and
lib32-clang all share. When two of them configure at the same time on a
freshly unpacked source, one fails with "File exists". The patch tells
cmake where clang-tools-extra is, so nothing is written into the shared
source any more.

2/4 to 4/4 fix [YOCTO #16390]. On qemuarm64, llc crashes randomly in
the clang selftests, so some Thumb CodeGen tests were added to the
exclude list. This is not an LLVM bug. GCC 16.2 miscompiles llvm's ARM
load/store optimizer at -Os: the ext-dce pass drops a needed zero
extension, so a length argument gets garbage in its upper 32 bits. 
It is GCC PR127367 [1], already fixed on the gcc-16 branch and due in GCC
16.3. 2/4 backports the GCC fix, 3/4 and 4/4 run the excluded tests again.

I split the tests into two patches on purpose. The two ldm-merge tests
in 3/4 were excluded specifically for this crash, so they belong with
the fix. The other 25 in 4/4 came with the first version of the exclude
list without a reason recorded. Most of them crashed with unpatched gcc
in my runs, but not all, so if any of them fails on some builder, 
4/4 can be dropped without touching the fix.

Testing:
- 16381: clang, clang-native and nativesdk-clang build with clangd and
  clang-tidy, no symlink is created in the shared source, and repeated
  parallel configures stay clean.
- 16390, llvm built with the patched gcc: 0 llc crashes in 4165 runs
  (204 before), all Thumb/Thumb2 CodeGen tests pass on qemuarm64 in 5
  runs, the 27 re-enabled tests pass on qemux86-64, and gcc,
  gcc-runtime, libgcc, gcc-sanitizers and gcc-cross-canadian build.

[1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127367


Sunil Dora (4):
  clang: point cmake at clang-tools-extra instead of symlinking it
  gcc: backport ext-dce fix for multi-register call arguments
  oeqa/selftest/clang: run the Thumb ldm-merge tests again
  oeqa/selftest/clang: run the remaining Thumb CodeGen tests again

 meta/lib/oeqa/selftest/cases/clang.py         | 27 -----
 meta/recipes-devtools/clang/clang_git.bb      | 14 +--
 meta/recipes-devtools/gcc/gcc-16.2.inc        |  1 +
 ...-spanned-hard-registers-live-for-mul.patch | 98 +++++++++++++++++++
 4 files changed, 106 insertions(+), 34 deletions(-)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0032-ext-dce-Mark-all-spanned-hard-registers-live-for-mul.patch


base-commit: fae1275f2820f6271163e1c307fda3ab0431feff
-- 
2.49.0

