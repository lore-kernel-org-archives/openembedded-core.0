Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32134.1796200672316541711
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 00:37:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=Mibcaezm;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=679647ccc8=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qLQS468026
	for <openembedded-core@lists.openembedded.org>; Wed, 2 Dec 2026 00:37:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=imi5KPIcg
	yB99Tkxs9NKGcjqBTlWAoKBTbzXzbpxeJI=; b=MibcaezmgZqb9FK1jxy8zG6Rj
	m8NSB2btz8niI+sYKpMsePqA/TYaLsnrhd2yI+7dNXdR773RqRTUFwG2eDn0bHbo
	Xn+eop80mtPlqxiXMZAkt9ZT+KLBXZdElGH3L9JVkxqvyBKcZ7obmWnXJ3CjOJ4j
	OdMXttyXbzux6CCu9HZ9ycrp0Ouj58LRG1JVmsBrX3hVWf2+AFFyIg75VcLbzxig
	+GkW1E8L2DfdUsUkyCKjY9LrWiJDO/5R/b6yDtP/6kq1o3QdAAbfCzbBsLE2d80r
	MAve8kJ2phwqZotaSl/YlmLOBcA56BOSd+Vu0wHGuY/9ls3YqoAMU6O5zZgDg==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11020083.outbound.protection.outlook.com [52.101.56.83])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhx6r2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 00:37:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tPkvvM1wGX6GpoHmy8Qq3c8fYpWelCcRdvZF6y1zn1Sp0oa6JC70rUYNFtG+Kl/rfNWCOZ637Ma45oTOzLcaq7LaYpTjv9sxSRZXGo8k8l8S87N4fHKNxi+cUDy22S0hxZ/jh2kHVRO7SGRT/OIo3px6jW1hh7T97tvqPokKmzBDa0iqRKYs0m1cZCzCSAnharZGLg6mljMMZMRJmMWzb1B/PfXRQj4afi/aS9vbRMDfnYyscLGMWCt3G18E7z14+O1Sp8xARbH/A3s/62zxjy5x52qaW082jZky74KToizq2JnMhVABkkkdX+YqE2co4Z53vrEHnQSoTyRL311Nyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=imi5KPIcgyB99Tkxs9NKGcjqBTlWAoKBTbzXzbpxeJI=;
 b=ReWkVx/IGJssJJ1nD1sxvMH4A+g6v0lV9jM9tdkk6XMt3VkYa0jVCWy6vkZWKY7zyzwEJVahLLYlw4zP6ezd6oR012tUM/ef/jrGlwBOCjMECH/C+mrwjuEMQ486iDcZ83u1QJes4rjX7WpWvpViDXZ/hizW15cMbwUrgQ7yvO8hK1LZawNFeVMJ8eeB1lhtQlUjrroCPBZT0RvYze0Oy7qWwSqclNS7iEgWhe80eSRfvOSM0tJsXsRrlCokO+h8rGAdApj/BVlr/tmqK5+5owneLQhZ8XMVtkPsQL6uJd1+5AzCztqKYp0CINvvUHbOMFIuBG5ieZt34Xz/sLhtuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by IA3PR11MB643863.namprd11.prod.outlook.com
 (2603:10b6:208:716::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 08:37:49 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 08:37:49 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [PATCH] gcc-testsuite: define the SSH control path in one place
Date: Wed,  2 Dec 2026 00:37:13 -0800
Message-ID: <20261202083713.2946536-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ2P220CA0009.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5da::8) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|IA3PR11MB643863:EE_
X-MS-Office365-Filtering-Correlation-Id: 652cc461-97a4-431e-078a-08df504f8bdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|18002099003|38350700014|10067099003|56012099006|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: rQ+z27LjYXdkeKpc0X0+EknyZGggDZBMMV5VfQUjzNIn3yNhuNSmJKTTXLjNfUkfXkzbSENFyQjq4MHDQ+klWUIYnJQeH4QUHds6fe/wlfdurcVODhN7tuM/+kiTjotdA7n2BT3NSLjv5Gg74NwMMBmsOdIftX6CBEZeb+nP63Znw2GxKgGTN/XQiq5cyCwhmwer2LKE1SnCj5hgjCP2frYzdCZSJ1usjwwYlJa5P1E4MlrccKBCLXpRNBXqNDQ0CvI5DokCEvEz6gKirmmLmIayImBpJQ414RKzPEurY+RmjaxxHuVtC7spVKaR0Rm5CZMW7RzYGCDW2CLKW988MvO0EuUPLD2DYh/5LE7nqnTW7t+MxkZ5LKt9hvCuPLLXTSWJpUtPGgUjvhLbzMFigIuZevVtIWSFLC5jw81I3BlOKe5Csv3jsPLMTqgTm5HDe7c7Jzup/vcy+pmvmMgLTIipBo18lKoRjMBQb5egWQ4BCZ5UdhAdKWMuL/1rUUfwvW9tFbyxMKL9tZshF3HkNGElPdaDhQnh8ybiC0+6wZZ40DWUXSzmYmpgDd9HFQXTmC2sMqGIdPDmp3xGIwdU08CHm7fQF7gAWqJQ19dybcxhT+PI1BQPphxf4SrNGgee5OvS+yTsk132PyIN83JXSthCW07gnEnquP5IRkxw0mZ4Ajmy4FsllkjLEwJsfvjyABeFpvOR4QqRSAxma0N4ZYEg3ZjLFteeISpUcQiWkgE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(18002099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SIjn4oh6ovp6GGbvDe5UEQeGWYcIrKw9Qbu0saEn8wOeINSsaD03oj/PQaFQ?=
 =?us-ascii?Q?DIKUUI0eCzXOUVebJk9jMgwhEI+aUGI8KPtm10Y8hbeS+2hJE81/O2+cANNX?=
 =?us-ascii?Q?/4tlxOkfuPoUZU7fa5yTYDgiVdP8NmaPeIkddktNxOrQIERYLo355b1aVVJn?=
 =?us-ascii?Q?cLumJLjU6sq+ZPUqke/cvLu1jdqbYawTLCubqQTP/zMgXfwLf/fZj5Lu/TQY?=
 =?us-ascii?Q?Zy1/yzGQsL9KMreUSzhqbWd6FYq4oc1O7v/u67z+QvsIjCx7fa/vguABAywf?=
 =?us-ascii?Q?kDI+k2GOv1nC7cABLQPBUDtOJdvH0itQ+GSci8bkMzmcFPKeRDW7wkQxubV0?=
 =?us-ascii?Q?BOoAB95BCU00CipexYAT9VG4BsZ6/JmIz2xJpwebFs0hasGivhd8p54ERxkG?=
 =?us-ascii?Q?6T/n8IbEW7frUjpMqn2UDig5sCxPRag3BEQkwNtR1Khmsc3aaoSLGJg7WVh2?=
 =?us-ascii?Q?qSPUXomtalfTPErjH8flLqiGrVohJj7M4RypJ5yIp+nejZHB7HoKDYWAgRrD?=
 =?us-ascii?Q?4gzXplh8GrahAY1uZus/floV+GAGQdBUKM0sL7egDLV5YiEROEPorHo40axb?=
 =?us-ascii?Q?oFJcsTHZr2ZBcvUWcZU56rMXqXaC1oIT1jdwMuHc4U/L0b5GXOOgkdh6QGxd?=
 =?us-ascii?Q?qBs3Bl6n0qWjPwSDasX96izMnRkKMw9GVa7FJWRC22FmajkRkfSEk8aWtpff?=
 =?us-ascii?Q?TBjMTOdvjt5i9O7qE5g6GjcUo/yelbR+78kd2/mpwglJcC3GOPDyfjtKrOWC?=
 =?us-ascii?Q?ZH9yOBghTzYmSbGtYFh7OlHlcNC0qWhjUXQpwMY62Es7CyJnrDvG+v+swODs?=
 =?us-ascii?Q?Qf0uL6IhG/wCLUPQqOFxFIZFRhFnVq0KVOFsk8igPofllABziHG5oajokqkY?=
 =?us-ascii?Q?SN4lVxFtff0/MNZjvh1JMOZg5LW5SfqbFpEnN1JOOD7jrTwmNLaIcBtCEVue?=
 =?us-ascii?Q?EuyhvlQs2q+o8k+WwHMoIJ97efa6gQMts8526I//Re78btcbOIMOo/W82dx2?=
 =?us-ascii?Q?ljhHW5q9tbDMYo5fe21SiW9qlYixO6NFA1JU6qIr9i3VtPGXLSryuqBxFvJ0?=
 =?us-ascii?Q?f33nR+D52iTqMBUfIyrJEM3kEIRv4HoPl624M103kTLs+KhM+VUT6WQPHT+8?=
 =?us-ascii?Q?ROYTS9qkTgRf6rzKR4BubhPvt3luniF4mt3PlDiVAUTZolhMqIpyKf/jRMob?=
 =?us-ascii?Q?3mgRVV3VjipC0ye1UCZG03oNmaobPtIRNEwgWu+c2soxMLkBayTB7LuHJRn9?=
 =?us-ascii?Q?L2Iqh0S0gXJ4DloD8BLDJEsT8t90rj5o1T7rns3h8jcyyQEbbcEOCxzQcLcE?=
 =?us-ascii?Q?cVKMLSWlUD/xaEGzyaeP7bDamtDt/ZF8nrXXbGlsiPgzpweHuNdavz9dxAQP?=
 =?us-ascii?Q?4B+Ka8Op+DekMCVoDbsfoXV/3k2s3aJyun7IAV+OYKP9iqXg0euKXYdUqWPF?=
 =?us-ascii?Q?4/10fVYmsL+IFFjxqpZjyzUiUXSvqPB131SSmbaviZj2GgxqdPmy8vfLaF7a?=
 =?us-ascii?Q?JqV8LMbkcGcEJgAS1vkqndQOLuuO+rFjt9EbJBcfNrJZY1m6Lc63LRpze8BK?=
 =?us-ascii?Q?+LBhq9gMAyNoyE6t1lFoVDNbRa+7k0e1grpx8CnM2bG2IM5Ot6jIrg07LWtu?=
 =?us-ascii?Q?uWFdqUueHe4RkfuUmvx8tOZeu9xXt10EST/+F3fFjcrfChFVAmieo3WUcTBx?=
 =?us-ascii?Q?bpkvk1XyQii5FIjUEFgJ+RmQ2XSgo+dxySCo4Ztuf3GwbBMKfk5/8hMn60bV?=
 =?us-ascii?Q?HDkUsy+KO5LJW3mrrMi03SENr6BjtT4=3D?=
X-Exchange-RoutingPolicyChecked: RNmkiuJBgC5jgXbGTIedWlJiEnDM+xC6vTyHkV6z/Lsm/Flvfb6cgnAY9GKT3WT8SaPoyimasl3AqZ8vLnFlONfJyHKZ/bzUoJpT9o7QyXcC1tjC1FPQ0rH2BS5Tef7Jc94LVVm/rycOCEeD31IHyYYPJN5OlFjUucyS0AeoyCyYDNF7ShGGoa2nbolqDChoZji7RfnDxQN3AGzF2jqZiHgFJtqoNhIS04DLrTrps887IC1YB77m/DYaiwFlnvOyBUoJtq8oFzgTeujDD9n+tsorpob7zPpdWgdKj2ODuG4zpLJMD6b9mJgGMHGhklp7wTmphrBg3z8ryP1IqKuMLQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 652cc461-97a4-431e-078a-08df504f8bdd
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:37:48.9672
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RX76IApOl8eDtH8j4gKBC1cnLNAmMutO/ataD5nxAdMfpoxIWqRyq18+2EhZcsfSeTR5UtpYM50A0nBVbS8s3V5t6gcApSk3Le4WbPbNBzQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB643863
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0fd8df cx=c_pps
 a=cOoz1jhsny2QjUJnpGqSjA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8
 a=DmtMmBFmtgEM1DP3MHMA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: bQK0mdvkX0LpHu2lfR67oSD5inaWt1gh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXxv3/Wa+8Vj+d
 rDWlCfgzXufWqPYeaebjZGcGfBJzrfa2D/r3qnwZYzWf0Z48MXY6vLJUj1l4krBLh/DR37NfbOq
 Nqa5hlMcb7OtGLPVDRWQS8b7cSOn4s9CAd7E41dPjUm47wOohv3DJk3zOvolCCmFABIRnA4sHwd
 yy9awze1V7/NAIvlhBlwMR2nm+wxoNVpZ1D6foPK1gNhjOJSl4ZLtSSe3O8HOOKVX5c7uKZbukb
 DmLUR0Rkec8Fc5dlAKGcPsxAVkS2HjlGlZGKz6LI6MZzZx/DnzqkWxbh0u/qfExsssGh0OyLZ26
 Yz6St71Nj/4ZfJUacWB5E1eglCZo7t3ipcvvJ+7fj3XrE5hPkj2XjBXivpsRHhShR7+D+VVi/Ub
 WiCQObcmOHqfvoT2oM24/cJyIbdRIkYWHvKtUzqb4AXU2CoOE6FUePn2TthTjGBfba72V0hhcBx
 lgg5r6nOE6dAlWPgWOQ==
X-Proofpoint-GUID: bQK0mdvkX0LpHu2lfR67oSD5inaWt1gh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX0LHFuWEztINo
 4TnScq7MyZH+hEfLyOjg/rPuMRytSxP96C195n8ZNgSXs+VrCrU7tNfbbvHM7/zKnqP18AUgIAS
 i/jhflnbapcYBKK/bWkcUl4XUterW6Je835yQkvtZmnrvflpNg+T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020034
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 08:37:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251801
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

The SSH ControlPath used for connection multiplexing was computed
separately in gcc-testsuite.inc and in the gcc selftest. Both copies
had to hash the same build directory to produce the same socket path,
and any mismatch would leave the master connection unclosed.

Define the path once in the recipe as TOOLCHAIN_TEST_SSH_CONTROLPATH
and have the selftest read that variable instead of recomputing it.

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/lib/oeqa/selftest/cases/gcc.py         | 3 +--
 meta/recipes-devtools/gcc/gcc-testsuite.inc | 6 ++++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/gcc.py b/meta/lib/oeqa/selftest/cases/gcc.py
index efae5bedf4..d651db5272 100644
--- a/meta/lib/oeqa/selftest/cases/gcc.py
+++ b/meta/lib/oeqa/selftest/cases/gcc.py
@@ -3,7 +3,6 @@
 #
 # SPDX-License-Identifier: MIT
 #
-import hashlib
 import subprocess
 import os
 import time
@@ -96,7 +95,7 @@ class GccSelfTestBase(OESelftestTestCase, OEPTestResultTestCase):
 
             # With ControlPersist=yes, never times out on its own, so close it
             # explicitly once all test shards have finished.
-            controlpath = "/tmp/oe-gcc-ssh-" + hashlib.sha1(get_bb_var("B", "gcc-runtime").encode()).hexdigest()[:12]
+            controlpath = get_bb_var("TOOLCHAIN_TEST_SSH_CONTROLPATH", "gcc-runtime")
             try:
                 return self.run_check(*args, ssh=qemu.ip, **kwargs)
             finally:
diff --git a/meta/recipes-devtools/gcc/gcc-testsuite.inc b/meta/recipes-devtools/gcc/gcc-testsuite.inc
index db08a01f3d..19dffb9ea5 100644
--- a/meta/recipes-devtools/gcc/gcc-testsuite.inc
+++ b/meta/recipes-devtools/gcc/gcc-testsuite.inc
@@ -5,6 +5,8 @@ TOOLCHAIN_TEST_HOST ??= "localhost"
 TOOLCHAIN_TEST_HOST_USER ??= "root"
 TOOLCHAIN_TEST_HOST_PORT ??= "2222"
 
+TOOLCHAIN_TEST_SSH_CONTROLPATH ??= "/tmp/oe-gcc-ssh-${@__import__('hashlib').sha1(d.getVar('B').encode()).hexdigest()[:12]}"
+
 MAKE_CHECK_BOARDFLAGS ??= ""
 MAKE_CHECK_BOARDARGS ??= "--target_board=${TOOLCHAIN_TEST_TARGET}${MAKE_CHECK_BOARDFLAGS}"
 
@@ -80,7 +82,7 @@ python check_prepare() {
         return "\n".join(content)
 
     def generate_remote_ssh_linux_config(d):
-        import hashlib, os
+        import os
         content = []
         content.append('load_generic_config "unix"')
         content.append('process_multilib_options ""')
@@ -92,7 +94,7 @@ python check_prepare() {
         # Use SSH multiplexing to share one master connection across GCC tests.
         # Keep the master alive until the selftest explicitly closes it.
         # Use a per-build ControlPath to avoid conflicts between builds.
-        controlpath = "/tmp/oe-gcc-ssh-" + hashlib.sha1(d.getVar("B").encode()).hexdigest()[:12]
+        controlpath = d.getVar("TOOLCHAIN_TEST_SSH_CONTROLPATH")
         # remove stale socket left by a previous stopped run of this build
         if os.path.exists(controlpath):
             os.remove(controlpath)
-- 
2.49.0

