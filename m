Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14559.1797486616710598397
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 21:50:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=XKHN0lSI;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=681126fbb6=deepesh.varatharajan@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bGHQ3920619
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=DdtPLzc5v
	3q/xj7QQaB3kqIzZELOMRoS9sXcjJ0TiOs=; b=XKHN0lSIv2oaH8ctwUsPOrMNb
	7VaW2vY3PVti/JOYrm2JW9q9eIrvqlsvMLcQj/rCGgvHvMeonnvkrGZZe+UYoKEz
	2PHNvOtlKEGpGVbc9tvRHm99vQz80JFkkNV8kCi01+v+krX8hmLs6DtkAl4+iKFs
	yFUqarpYbqw/lvVVXSWj2GUfVy3VJcpAzyCrFVXD7+7EV3Mq7/1UL1N9dii6fzGg
	/5ulR5rSZFLkqP3Ma2TAHcKCqN+pVrDqx0LbTnNErhNrgB6oGV7HCmCuzcVR++Tb
	tBOP4x4KpPINhLI2vn6ZFTcBjo1WB/K1wFey1gCw46UzOEVHEP7eEQ3VBTfRA==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11020132.outbound.protection.outlook.com [52.101.56.132])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat6u22-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:50:15 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vdGs8b7OSAk6rLSmuYGDjFOXNIvSQ0Z5duk5Mjy7HcjZljqFS8ndpcRgezJOiZSDZWoGHm0zqdKC8cAgFdvyk+Ynjs9IVmvg1L+eU9zlilZlvhcyuwbzkAOkyyxhk10bN+FDmnjG7VIvuos2BM+e5uYL4jY7uy8K0az8d/OWJ+nQa6xjYLFTXjs/G4ICg+GcNLoSnsk0aVN5ogGDe35yOPfaZ2qIkm1DiblZDQKZc+t3JpGOTykCYHsquO+SGdxicd5AVc9HdJXqcPSlSbf+stm4ucWq4XV/tRC73Rky6MEbZh0irAHPsS3tWaoJn7KafWsx+rMYiOxpP7fUjjgUCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DdtPLzc5v3q/xj7QQaB3kqIzZELOMRoS9sXcjJ0TiOs=;
 b=ukp2nGBcfCk3mM/UCdnXQin88TFlipl6sJMjg8GiUo2nVZhLM4CN1wgwWRQAuwsJc3Thr+AaGdaaqw1w3hF9Tv9+4r9aO+ygKeyIO42Z2H1QMr+mVXlZNUZEUNgR+++DmDujli8rYqiktynn8UCTQH5FiOW2Cobc4xMgxlzBR6euiEhBlbAs286/A3Yi3/c9itFTU6HhxctG2o3YKu4bQFvw/HPDlIs2bQdMn0ng4PT/Y2fCNExfMbwyWixdpbaIdkrijAtCgRZzZEVcI2pcp52Q8h3exDcGtMZSu4+ha+qe6Bb8OsrHpE170tmQ8xnRnjC4mZjfqBYALBNhKEDhOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from CH3SPRMB0031.namprd11.prod.outlook.com (2603:10b6:610:14d::10)
 by PH8PR11MB7072.namprd11.prod.outlook.com (2603:10b6:510:214::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 05:50:13 +0000
Received: from CH3SPRMB0031.namprd11.prod.outlook.com
 ([fe80::edd3:84b0:a509:60df]) by CH3SPRMB0031.namprd11.prod.outlook.com
 ([fe80::edd3:84b0:a509:60df%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 05:50:13 +0000
From: Deepesh.Varatharajan@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Sundeep.Kokkonda@windriver.com, Deepesh.Varatharajan@windriver.com
Subject: [PATCH] rust: Re-enable passing tests in OE self-test
Date: Wed, 16 Dec 2026 21:49:59 -0800
Message-ID: <20261217054959.1377880-1-Deepesh.Varatharajan@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR10CA0018.namprd10.prod.outlook.com
 (2603:10b6:a03:255::23) To CH3SPRMB0031.namprd11.prod.outlook.com
 (2603:10b6:610:14d::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3SPRMB0031:EE_|PH8PR11MB7072:EE_
X-MS-Office365-Filtering-Correlation-Id: 21da75e2-e717-4ed7-3013-08df5c019e3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|52116014|1800799024|56012099006|11063799006|261009221227099003|261009223027099003|6133799003|18002099003|261022105027099003|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: JD6JzgQbYo0aq7pprsLuxQoE1azVxqN6sre5a7u5dzklJFwIs6tfJrV+mQZ3GlEQfr1spV2nNbFkgdo1mAsbAl9mU5wou/4acuKH7UQqh8JpDBnJ1Xhf0Xfryq432JhQZ3rEqFtJyAv/jTHMV/8yI+fSaD59A2UJM0NO6CvKtNhdoozPbYupdnwlxdORAs+WEGI0r902ZDfLHnLrC03jpHsLReKWpVP19S1JWLyEy46HYt1xfsUaFdxyNS+86snuy15QFxSaVDys10LCxqhMNOITexp4/DidkX2BhWeeIu0RBqHT+pqzT2Yoz/ePW/kt68Wa2pSskzHawCAGMUqKgsmb3//bqgDuhirkcwyMEuCLTBUnasIWJeYGnRtcrEPhi+frJyiEnys0DP5RrB1drTHWnPvalLNPHxwnbGbFjV74mVvsavyvqww8X7oJgMqMgjhJSjgm7cdMaMFfMrlDuc56CPqOKruah1JZBNPIfml0ytZA8vYxaxVwygdccTQbsnT2QNpuMmpdhwPRc/Z8AWMDPtxPfBqybFvDZNLzvxEwixcsrkrZ94H/x676S3ETcy+kdgXYP5kMyT7/5b40zNRJdA6pMEVl0erTHDmnnslYXglhqdx7x9HsyF19gn63nkV2ZBdzfMCp0+2V/JJi3QkPt/7QDIC8VhpqkNUvSD+89HkmyGzIe3fx3YB6AnnPtp0k3hBFyjl4EAs+Q3Ft8t71wMIzmL34jGQE8h66K+4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3SPRMB0031.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(52116014)(1800799024)(56012099006)(11063799006)(261009221227099003)(261009223027099003)(6133799003)(18002099003)(261022105027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?F7UM8xcLBv8/ibUWKHL1NDALHZs7rVY/TR9cZahF8ldjHXs7/dBV1gwv6n1U?=
 =?us-ascii?Q?E38M4H0RLAkVdsmpYBsWy7IRG6jhtW6s8p0x8MMPfZMQ2t31EfMIaEmsblMz?=
 =?us-ascii?Q?nk6Ru7oTaw9ywKdqglgqB99tAPnKnZQ5x9pnTjhabip5soF56kpv908+CMEM?=
 =?us-ascii?Q?hXxAdNDIK7rMWIqnsu8qi6cwKaseBMGVq8O2ApE7VVWARXgh9dxGBTGB53Eg?=
 =?us-ascii?Q?EhBk0Gyfc5C+09yFhXTjAuw37Cy17J/DCoH/Wcoxucb9GtLmp1TGsAZTdzMO?=
 =?us-ascii?Q?sdPzd0MzXZEEppxUOsVGbl4ile4zghWHHyh7ZM7Qev4z44wnEg4UjIFyC3Bx?=
 =?us-ascii?Q?UjtOGq8HXfF2xgqxNsUgh6Dmn2eJXLU97QOrNXuhhrjpLj4CI+agG0feM5QP?=
 =?us-ascii?Q?gAmPhRmQmwyD3B6rhSHNJcHYThSlbdNYyoveGesnDLLwV1nhhVdAJK6wg9Xx?=
 =?us-ascii?Q?/kt3sgALwZ+MSa2U9iSF0Cj0J4nzv5kerZPDcQHAVA7d16+uuuyzcq776Y/X?=
 =?us-ascii?Q?U1LdKlXCMWW/H0XiDGAdd8F3ekR3vJoxqPf3Q0qlREV/HDQiy4ruui0RYWTm?=
 =?us-ascii?Q?ys7YLQkDcfkLQq4kQ3FoJB6x5F9HJiA2q1lTsk6kmzeXSoXw9MumtRn2qOVx?=
 =?us-ascii?Q?49e292hbsIpEFBl61JLWQWbbyr8wGtLrRZSh/nANU4NIO0HpPMCua71QiATC?=
 =?us-ascii?Q?+CQsCxMV6oJZcogYTOd1oZQ8/Jqeh2GngLyJyIU3ylX/2SnsYlRvl+PzjD78?=
 =?us-ascii?Q?CUoFORs+w+d2bGYMJoAQak1OT5ZNt4g8yem3uAiJ8NTkcgnENSbo70bR4mGT?=
 =?us-ascii?Q?b0pP7BdxZaONCvX05CUWgGwTPgmGx4D4+uA+1ooPPwrvU6ku0y0CrAt5Nls7?=
 =?us-ascii?Q?5iTjjLw0GyDGaNCLFWEDjH3crg/sxx4I6fCggps6/uGxaLbFtGL3bNDdK2KQ?=
 =?us-ascii?Q?lr5eWqUiiF3NZycmUC++p8h3UIJhcu5qDywiM3oM8nbsM7F9o+gApxoaQrx0?=
 =?us-ascii?Q?LJW8VS8hQUxIw1QIrfmrnBIRLL50wifzlF6uF9Oasbz0Klk7DY3fpIogm4gv?=
 =?us-ascii?Q?QR4oGTcMJhdoISB5C9bXV84y6TFqOJw7m7lD00X03PcSFKR6zFLJZ97vitiC?=
 =?us-ascii?Q?IRKg6ikm9zCJBB9JJ9dmrBSN4G6FQJhgt5yrOFQdf7QSFiHxBBigQI97KX+b?=
 =?us-ascii?Q?DOCNYCjw73UbGuPZFzcGwDxIU3mW9+V8TQYcv6MBuHaOLaunJUkGVLQt8TAj?=
 =?us-ascii?Q?R+erBudVgQ8UxzXFTK5kkR16je9u/XVV8pNJA9UgfxwSJGbjvrgg/wm6vP0K?=
 =?us-ascii?Q?4A/7EVQOfpy2bM5E4jLA4GnmJI019XUtOgzKlc/C8XpA7iKwNVZAL4vMpv2u?=
 =?us-ascii?Q?Sm2SzciaKolXSUUxJIMa3z/Y8jnOSokIDYGkmDvTfPGqDM9xe3f/0UR0rQK1?=
 =?us-ascii?Q?uEy/mJ1gGRAmcyX1JXPZzsUtVe0u3EOOzMXjoH/oWH0y6IAbDAOJFzn2wNgU?=
 =?us-ascii?Q?VFCis9MV+VoPdZ/iW6cg6qB6z2EvbY+AtFn+KC5Do/QPU29DmFKtOtyFtyf3?=
 =?us-ascii?Q?C9lkkaXRvi6daFc2ukc1S/boMNSwozNvsEbS0k4PnPr7qAneTG1gCETz3ikF?=
 =?us-ascii?Q?qXrHj8NriF9KGT3d1Amdb62mMIG8TtYUUdeY1LNLMSAd1G3R5lq/0fTKHA2o?=
 =?us-ascii?Q?pdcBtkWlPp5+Qzf7wz62rm5Ja0Wf++vhZy8lyLI0QmNLiB3Fq3tEZlRjKtcs?=
 =?us-ascii?Q?CLhW3Pj1LYtZKV/We924t0fFAJbBhOYojr5UZ8N+exvQ6dw/fZbQ?=
X-Exchange-RoutingPolicyChecked: YFSqVKSvDospjjlp1vHiIa6xKil0wFtUoVkCi8jkdSFpX1Fl1PxzVchhvIbLtgqO97VlSge1mdi+uOH0IK8t+JSkp5cKLJpKI046Iz1KAjkcPUyNiFooADxx1LhtsfxJSc21EIsNBnKdHF20URuipRIuKq3HHP1vmInG2DDByNDzIIIozO0QMUS0F+4CUGQDATLeR3olz/e0U3wqDl+o/7NPu8bCAknVOUFksxxR0X0tcLhPKalf+Lx+ZBOk60RuU7MSQH1YVFZ5KNme+TNLAnBrxp0gCPqPFcdGMrqmbYhlk5XY3oSZWFbLHbzKyyfBBK57U0fFWELsIseC6NsvpA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21da75e2-e717-4ed7-3013-08df5c019e3f
X-MS-Exchange-CrossTenant-AuthSource: CH3SPRMB0031.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 05:50:13.0637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MRtUfuwCNj0g0RE1n3lwMRudXyQoy0A964ZYOk5PkVIT0MU8qHm2EmRs5htvxT6ypck+6VBCbDgdNZHH1gppGaT9MoHv3emf7qeJBM8Y1lDS8DFEBYnFTpPDKpxa3DZn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7072
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMiBTYWx0ZWRfXwfLPOtSJBVq5
 VLmQYRZa3zjLNybdpQBVjkd0Z1X29wxRsDBn8wskrEAxlVbNKQVrPph7dL3N3u9udhX9MWmUU9T
 GkbtsTieaghCQ05bMBoUv+J6btJIE0+K5RUbcjI6pQ0SOTwnnAtJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMiBTYWx0ZWRfXx1B8offrYSIp
 JndQQF+J7h0mF8sAg0pTwJ+6PvAnQsj9wL+lrLsDr4vc0og0vDOBTuIeq3b5wa8M8iycSVrZ7bd
 zj2BPNEZ3FOq+tTkkPoFlgMrLQnBtMw5pXq1bnC97LwY1jy1YWD25x/IOodx1xOGinjR4snnEtf
 WiwwiBJvHNvmlznwUQ74jU1r9icidERurEyD+gBII+HSleBaPggCein4pnMr6nA5E0h6//tNOtY
 lVPncUDoPuXOQxoYDDebD2TzzVlVry7Mcx9vnRkIfEsEAof6Hh58F4SyKK/DjOU/8COr6TvEpW5
 p3Y2VOTik7tPXAY7ybL3A9HZ1MUn45hwOR7U7oWc+ccfT8EaRzlkJ8hTWJCusKI9rvIS/LThzt0
 vypaCSH4te8fyZVHwGIW4WrZtExfhQctqHIzUyAQ3ZqgZfag7QY/jNxdVlrrRZWd6NPfju91Qan
 j/q7q88Y+mhg4lxQpKA==
X-Proofpoint-ORIG-GUID: ECI2k7fGJx4bPgIBBrnx9dVGXu9xv9ym
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b237817 cx=c_pps
 a=oUxzVdbD+1nmh9QGDDwSmQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=pGLkceISAAAA:8
 a=t7CeM3EgAAAA:8 a=_w_gaY22mJfia84GEM4A:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: ECI2k7fGJx4bPgIBBrnx9dVGXu9xv9ym
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170022
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:50:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253142
Content-Type: text/plain; charset="utf-8"

From: Sandhya Reddy <sandhyakamasani123@gmail.com>

Several test cases were excluded because they failed on earlier Rust
versions. Many of them now pass, so remove them from the exclude list
and run them again in the test suite.

Tested with rust 1.100.1 on x86, x86-64, arm, arm64 and riscv64.

Signed-off-by: Sandhya Reddy <sandhyakamasani123@gmail.com>
Signed-off-by: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
---
 meta/lib/oeqa/selftest/cases/rust.py | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/rust.py b/meta/lib/oeqa/selftest/cases/rust.py
index 03af98345e..26b9c76fb5 100644
--- a/meta/lib/oeqa/selftest/cases/rust.py
+++ b/meta/lib/oeqa/selftest/cases/rust.py
@@ -81,26 +81,15 @@ class RustSelfTestSystemEmulated(OESelftestTestCase, OEPTestResultTestCase):
                             'src/tools/tier-check',
                             'src/tools/suggest-tests',
                             'src/tools/tidy',
-                            'tests/assembly-llvm/asm/aarch64-outline-atomics.rs',
-                            'tests/assembly-llvm/c-variadic/arm.rs',
-                            'tests/assembly-llvm/x86_64-windows-float-abi.rs',
-                            'tests/codegen-llvm/thread-local.rs',
                             'tests/mir-opt/',
                             'tests/run-make',
                             'tests/run-make-fulldeps',
                             'tests/rustdoc',
                             'tests/rustdoc-json',
                             'tests/rustdoc-js-std',
-                            'tests/ui/abi/stack-probes-lto.rs',
-                            'tests/ui/abi/stack-probes.rs',
                             'tests/ui/asm/arm-high-dregs.rs#baseline',
                             'tests/ui/codegen/huge-stacks.rs',
-                            'tests/ui/codegen/mismatched-data-layouts.rs',
-                            'tests/codegen-llvm/rust-abi-arch-specific-adjustment.rs',
-                            'tests/ui/debuginfo/debuginfo-emit-llvm-ir-and-split-debuginfo.rs',
-                            'tests/ui/feature-gates/version_check.rs',
                             'tests/ui-fulldeps/',
-                            'tests/ui/process/nofile-limit.rs',
                             'tidyselftest'
                         ]
 
-- 
2.49.0

