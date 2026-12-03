Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10085.1796288651460956636
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 01:04:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=KOPNfzH7;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6797917a50=kris.gavvala@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kxEc2597905
	for <openembedded-core@lists.openembedded.org>; Thu, 3 Dec 2026 01:04:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=3iyUxoQDH
	hpCTvkDByekhFaF4hbeZgmRsw5qyvw6ovQ=; b=KOPNfzH7/W9qJchaw0o5sUeuV
	k1GKJEajncB3C10DZ9xdkb+5WDLTfhcCKaEQi5EaZZOymgyGW2yDFm1V/DRjmzAT
	he8ynsUyybYBFqvaQaTGTDROOEZKzP4moMzguYSnz2SXLo9XaJRf1kpiyeX6a3eo
	f4l9ZgkqY5/aCMFhzelESg3SwXOVzw4/jqOa1QVCJOg3dZp2r75mSkPc3vbEKs3I
	/6Rm3h/kakA0qm2fK4jcf/V0u4qr+t8HAhKpmS/LUqg9oTHiBUeuiQ8WjmW65QR4
	AUbf4dejftj/SzdP2VanOHp61EAtlmO9/RvnE1nalZiuYi/nkHWAwVqzReJWw==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11021082.outbound.protection.outlook.com [52.101.52.82])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u458nru-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 01:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eQW19EQEhTsIZ0f8azKtJrM8JLMuG1ucWCUmZB3cpx00hBSf67CddtHNhrvvOQC7buvc2/iOEGBrayr+aBKt1AWwPYRJ8Vj6APNVrfcwryvlNevDwneGG+uAee6k1LopKURrxWxxrlJ06Ot5h8gpOkiLbRxf6UfsBfIpJ+SZSQ4dQKr1PzWdnJ3V2m64QdxLBGdOGSN6fayYpgmRh/XGRyRjtbGw5OW15wFX8g40T2QHS8rUSbIyVW7Q2gC6/4Fbxu2YFUNrW+L0A/zzdPZ+8BiO4QMk7CHDVjk3KX//7bMGLZzZDKrShDB79yMhWjSphf6m6vgNj+ltATvbrQyRGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3iyUxoQDHhpCTvkDByekhFaF4hbeZgmRsw5qyvw6ovQ=;
 b=Zl3YUCRK3e/jig2584kGs6u0vaLO7yKc60vMVA3UJDhGSBGc/HzFfu5nA5RysXgdi7LZDRzCKqNyyk1xMrU2bASSgLEqOBPp+7+n82e/VKILh90FMAeDPrBZdKskbzVeB3Bg0RABPVUZkWyvDx3hgHvowB+IkxTAqmYy1U4mak5XgJW15Rmutp8/W/NrHfvebvi9Io7kNdrBTSjO7zVwJmEcsqoYHPWiW9wxbNT7pkGdymugvtLecngvic/vOCCAMADwOsaTHiHDQxu/l95hrndldVdW/gcv0FcHoryltbWfR8vFQzqesvYm3l1VnuT4AUegBkStl01xtoowWJmYvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DS6PR11MB854799.namprd11.prod.outlook.com (2603:10b6:8:4f4::8)
 by MN2PR11MB4758.namprd11.prod.outlook.com (2603:10b6:208:260::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 09:04:07 +0000
Received: from DS6PR11MB854799.namprd11.prod.outlook.com
 ([fe80::18cd:5694:cf98:cafa]) by DS6PR11MB854799.namprd11.prod.outlook.com
 ([fe80::18cd:5694:cf98:cafa%3]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 09:04:07 +0000
From: Kris Gavvala <kris.gavvala@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: kris.gavvala@windriver.com
Subject: [OE-core][PATCH] strace: skip .gen ptests after do_compile_ptest
Date: Thu,  3 Dec 2026 03:03:46 -0600
Message-ID: <20261203090346.1386672-1-kris.gavvala@windriver.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH7P221CA0023.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:32a::34) To DS6PR11MB854799.namprd11.prod.outlook.com
 (2603:10b6:8:4f4::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB854799:EE_|MN2PR11MB4758:EE_
X-MS-Office365-Filtering-Correlation-Id: 17e0c9d0-a50a-4a1c-d014-08df511c631f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|52116014|376014|23010399003|38350700014|10067099003|56012099006|261026121527099003|261028144727099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003|261022075727099003|261026140227099003|261009223027099003|11063799006|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 4Fii+Rsc8H3GSDKw0fZ+LIezLrquv6WwHS46tKMUEUR8nwQuVEt5LAHpK+vVJbvXnowWqPCat6NnKApmc5Uw0XPcarDmFju6Qy9Frnp3BBDKSTCcpenmWxrzw/14ABDhAmGYSuKaebPoLaDfVeg+WIur3XioKGMaUMvn3WPdCclutMCAXHEnbB4UsrDyISHRw75d+IHEuQ9X63obzEWt1dPBaGdgWtsMjZCIzkSXxuQVP+M9Z//aTgf4nN1aFE682fb02gDvHqTNcipAk+rrVBnXYiE6jD8udLgLAJa6viEq+h6xE9ji+XbwIU0C2bc/Umj7zSh49QmOV763gL5dYaXv4zg0HP2XVitkhVKGg5YCo0iV8kxFJ4GXOWiDJ1RPqf+mXkxcoYVJ8fpOPQc8pWAsyHP4JeW4mhmfc9baHLZ/sbL9UaOqVNRBNWMM7L4qUQhgXCjz17+YghQiqGesPxWQPw3v1okNfArF/iTlqvknSkV0TD6iMC1Oj8Fes5Ew19zmFWgE54mfJz0a+9PDN43NmOUKbOwzT2iu9F51EesdcsPFq543KqIS570fGy+FvPkzIJgxBoDT0IBPyCLQe2S9Ms3cfWeEW6oJbIo2UxMkfJowgVggIJg+zFC0eYIwbqCvZwjd3TSDJLw7xmiG0Ffq4yXEjE3Wz3Mt5Fas7TQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB854799.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(52116014)(376014)(23010399003)(38350700014)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261009223027099003)(11063799006)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZhAH+XWuF7Uhkwed2rMEi3nslAyyASz3EJ7ld03aN08jKTnA0TD1FOR2qg8S?=
 =?us-ascii?Q?tCbT1RtVduxxjYkD+ubR8qTSBGA2rWVRbZJL38pd0ya6p6MlxMCu+8VKr81a?=
 =?us-ascii?Q?phMyKPw3A2sGFmqsyjts7LY4wxiHgSUFAqesHlXzncIhlP7a31ukIbHDBolr?=
 =?us-ascii?Q?d0AObT9e30gDyoVPG6b4003HQ1zbgw8VhMG2tEXF5+oStFOl3Z8bmqPN1STf?=
 =?us-ascii?Q?g6RkNh3NetRMcOxbm1WoWb0Zv9v5RzlMjEbjkW2w9kI/v4BZVVUGYBLhL5X6?=
 =?us-ascii?Q?TKGVJ1bHfRlS+I6YfiHeZfOLIHuCf397mEGzWGNPpMnfQkuH1cNWBv72aTni?=
 =?us-ascii?Q?CTbSS7Toxz02LU4hXoT4RnZokXScyEOkIxpvYb/G0g9mJs+8s41Zfmoa9Urv?=
 =?us-ascii?Q?10t2J8f63GNNGlP4vVm8i1sVV87Q7XEINHlVY4BChcDTH/allZq4i84mruPd?=
 =?us-ascii?Q?gpgomqcJfsu7a7XCd1AMdVzS6wHU7yVnqQ3IxldR6Zw//gQVB+xVrDUNXPeQ?=
 =?us-ascii?Q?lzExMbhVXPdBbEFdUXmmWBhHzYWvvzEJGk2fXDxOAvjB9aopadx1TOh9E2tU?=
 =?us-ascii?Q?P+/4tM7eDBnYTjwzrDKWxGujWJ4kOTWTVDUY3/tGdjqXcofr05/yA3xIX4Rg?=
 =?us-ascii?Q?KmQyivftICeYSpT4Ut4SvHtCQ3FTR6y93A6PZm1sGE2tpqb7oUMMjzUDFCyH?=
 =?us-ascii?Q?r2kwtRJOzrAr+hxTmoG2y0AfRPRhrSZ3NHKg3mIe9mf7JMIB1ra54nmyJf+c?=
 =?us-ascii?Q?pczNzFWoMm81kKF/6pS5+8lB7XIgZNa/9cdCN5b1xl96LwtMhUlqovfF3nuo?=
 =?us-ascii?Q?itUliuMO368csF7PRSQhd7SPdK6m9YFIpEm9ACJ4OCsYXKw2sQDbf6pY08rz?=
 =?us-ascii?Q?XX0X1CDUrTrED0RHsi0808gsG36Jxbj0r3nrz/NS/D2kJ9mb9ZdJaAscyqo0?=
 =?us-ascii?Q?DGVnLLboL/XYxNH7tMyyyvREOQunIbohVrmp3PxqozwfO1n3X6BTbwHo+AYD?=
 =?us-ascii?Q?hcbN/bWP8qscR0KQVGcNMw5slIRBP55ojUWdK0jakH6iL9eLizbrKOjLqyHZ?=
 =?us-ascii?Q?NwmBl+W6yi8oHNFHfkLWv5LECrSsCxrsex5daxvAV7/OtxRftB2axxxMi19L?=
 =?us-ascii?Q?YteDS7yRdoeuXArzgd/MU6vX9xJCRDFe26F68J2+R6EMI6Jr4m6eMFDu+muY?=
 =?us-ascii?Q?ivaF60MwVg91tkSkThePKHJtm/F266uGJWHNqDcM9hOfDrS+7K8gWgYLUOey?=
 =?us-ascii?Q?sCYaR4WC2XZmlO/hAKjRw1WQ/t868uCKNE8/MOCACTafxiFahZkhvYcHf3A8?=
 =?us-ascii?Q?AFk3509/Ja0jK/7fURwgb4ooAwEjc44nYAt3k0bAD67oOWgEwWtKuzWZo6QQ?=
 =?us-ascii?Q?4vTX5/qFrOnacCdIocBb5lzGnewPx4juxEgNCuSt9eBKnS703SNgnR1xeeCj?=
 =?us-ascii?Q?QwEovdwNxArfpp8I6yXB7ZpSLjSj0S7HGyf4JuM2igKvOT6MfL3qaBEMddf8?=
 =?us-ascii?Q?piYKv5CpTTBj/i3mD3EAgKES0AYlbEl7tAY0hJkXZV3L5SLlEfSurXwzc1sq?=
 =?us-ascii?Q?tINPmBuHTOsGgTNoSqllL4bwegRETADwr1wba1yMmj+C/ifE05XlKC/gLHGB?=
 =?us-ascii?Q?GbJkcI5EL03Tf5rovwoJEyUVJTuBA9O7lQ+13rZA1joNBTpHT/hfg7ERDX9+?=
 =?us-ascii?Q?XZOaaQUNOGH1pAAjFV2oqHF3vYErwrBeMxfFNT1u324P4maNo1qX3KCRCzBO?=
 =?us-ascii?Q?rK2Wf14h2pODqZEuooqVsE6iW5rzGNk=3D?=
X-Exchange-RoutingPolicyChecked: ZYmpmWMdstx66AIt5HW/ogSP1nOZwd3+F9tGLz5cYJjXbt2f7rN1UOwIHfMoJTPsJQ+b/x1aQ9f4LZseEo3UbwAOMBj9aiRMjp6yZ6cogenhs+w4N5Ltf6upyRnjgDUTrAo5uErxu0qILTU2Bh3mOGi3AOH1Wlc1JtsSJXFGcRfTvQZEi9+1aEcRpxPMB+wBMVsZV0mb1w8V07pK1IJ6lzVRqwcmtTWY1u+LkJtIPfjEncWPIjAGZ17gO97ELpdMS3YyusPp94nLU2/QTlh2CC2tkp2oQbkbvAgOgcZ3Uh5Ykb8Zbe97pvkbe9i/NIWNyinSg1+7Blf58K+CZBNang==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17e0c9d0-a50a-4a1c-d014-08df511c631f
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB854799.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:04:07.4615
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 24T/Hw9q1n07e4EKGdozL76NdnPbWNRqmETjuu9KhIzEBwP7AZnwkGShi34GNgXii+K2PNxoZ/4U0YKWAM/lJfp/I44byJiCLLfRFc1ja9E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4758
X-Proofpoint-GUID: sP3WCVI_9LWwvBIEtJfvhTjzBRSByFhq
X-Proofpoint-ORIG-GUID: sP3WCVI_9LWwvBIEtJfvhTjzBRSByFhq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX1ESNjdTFWxLH
 7waAOO9Z/ZS6bdPAVH6D4qKQP8QQhRatra2/x0PiIUGCWb2mQ5f5AVgFbTHcRdm0/MdJ22XqSDT
 /LYFLIqsPbIxRMdswIeFtXSAj81J7JEMV9efxmsUvKP8DMFtlcVn
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b11308a cx=c_pps
 a=+c9WoxDyotZMqfRYVVLQHg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=iGHA9ds3AAAA:8
 a=t7CeM3EgAAAA:8 a=7CQSdrXTAAAA:8 a=pGLkceISAAAA:8 a=recAO5SjGfLMyxtMsVEA:9
 a=nM-MV4yxpKKO9kiQg6Ot:22 a=FdTzh2GWekK77mhwV6Dw:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfXxHZ+rBAKZ6qB
 mADfViwQZ0nYvlBj0BHY6ujR7pOG7cfe153GKDczYThqDgYDoNj2QfvgBRfQ7GzSuDd0Y1tiKzD
 2G6lXZEZ860ig0BYVBR0Za++Ucs0ShXa0Ny9B82p+J5hWLidgwP1IXr2GLcZ2oTEpM7OT41Y6z8
 GVk+rictrjqDP3C9CIVwkFeSSNKvFXwinlRNZmlvTRBZR5hX8yWMKuyBpGF9CdyBUqgiEgdsPFh
 XVggw62pEEERWC8MOlToGOMebh8evFtNXPQ1OemVmMDw5NjMzBPuPDB1MhlF8DmpUujJo3gYWjA
 1Wz8OqfG/6cIp8LNVlZE+1dbUQEpCXQ8qFfMQz1Gr/+bZyz3wh6rDxRb8oBo8Y2L/Q0Mc9GI7+6
 0LA3wave+JbKBb0g0l2QcXRXICFw22rQ7RMzX74zmCn3kjjACWU1RYyV6VsZhekIzB5Yhs0ZqrM
 CXsBgEWpYIR7fV+jKzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030035
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 09:04:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251880
Content-Type: text/plain; charset="utf-8"

skip-load.patch is not sufficient to skip nanosleep.gen.test, and
clock_nanosleep.gen.test, which fail intermittently in ptests.

nanosleep.gen.test, and clock_nanosleep.gen.test, are regenerated by
gen_tests.sh during compilation after patches are applied.
The changes from skip-load.patch are lost and the tests on the target are not skipped.

This fix adds the "skip_" directive to the .gen tests after do_compile
and after any .gen test files are regenerated.

Fixes YOCTO #15524 [https://bugzilla.yoctoproject.org/show_bug.cgi?id=15524]

Signed-off-by: Kris Gavvala <kris.gavvala@windriver.com>
---
 .../strace/strace/skip-load.patch             | 35 +++++--------------
 meta/recipes-devtools/strace/strace_7.3.bb    |  7 ++++
 2 files changed, 16 insertions(+), 26 deletions(-)

diff --git a/meta/recipes-devtools/strace/strace/skip-load.patch b/meta/recipes-devtools/strace/strace/skip-load.patch
index cab890f148..d545d0f29e 100644
--- a/meta/recipes-devtools/strace/strace/skip-load.patch
+++ b/meta/recipes-devtools/strace/strace/skip-load.patch
@@ -1,4 +1,4 @@
-From 5c9048988e5000fb0f175afde05a23be2ef0fa15 Mon Sep 17 00:00:00 2001
+From 006dffd23c4067b12ca9c9ef3ae6b20138d646de Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@arm.com>
 Date: Sat, 30 Aug 2025 00:47:03 +0200
 Subject: [PATCH] strace: skip a number of load-sensitive tests
@@ -9,23 +9,13 @@ care about timing.
 Upstream-Status: Inappropriate
 Signed-off-by: Ross Burton <ross.burton@arm.com>
 Signed-off-by: Osama Abdelkader <osama.abdelkader@gmail.com>
+Signed-off-by: Kris Gavvala <kris.gavvala@windriver.com>
+
 ---
- tests/clock_nanosleep.gen.test | 1 +
- tests/delay.test               | 1 +
- tests/nanosleep.gen.test       | 1 +
- tests/strace-r.test            | 1 +
- 4 files changed, 4 insertions(+)
+ tests/delay.test    | 1 +
+ tests/strace-r.test | 1 +
+ 2 files changed, 2 insertions(+)
 
-diff --git a/tests/clock_nanosleep.gen.test b/tests/clock_nanosleep.gen.test
-index 7a6025b..f0e6dbb 100755
---- a/tests/clock_nanosleep.gen.test
-+++ b/tests/clock_nanosleep.gen.test
-@@ -1,4 +1,5 @@
- #!/bin/sh -efu
- # Generated by ./tests/gen_tests.sh from ./tests/gen_tests.in (clock_nanosleep -e trace=clock_nanosleep,clock_gettime); do not edit.
- . "${srcdir=.}/init.sh"
-+skip_ "Test not reliable under load"
- run_strace_match_diff -e trace=clock_nanosleep,clock_gettime
 diff --git a/tests/delay.test b/tests/delay.test
 index f74e27f..1510c76 100755
 --- a/tests/delay.test
@@ -38,16 +28,6 @@ index f74e27f..1510c76 100755
  while read -r denter dexit denter_us dexit_us; do
  	[ -n "$denter" ] || continue
  
-diff --git a/tests/nanosleep.gen.test b/tests/nanosleep.gen.test
-index 41928de..f8a87cb 100755
---- a/tests/nanosleep.gen.test
-+++ b/tests/nanosleep.gen.test
-@@ -1,4 +1,5 @@
- #!/bin/sh -efu
- # Generated by ./tests/gen_tests.sh from ./tests/gen_tests.in (nanosleep -a20 ); do not edit.
- . "${srcdir=.}/init.sh"
-+skip_ "Test not reliable under load"
- run_strace_match_diff -a20 
 diff --git a/tests/strace-r.test b/tests/strace-r.test
 index a85558d..9ae9677 100755
 --- a/tests/strace-r.test
@@ -60,3 +40,6 @@ index a85558d..9ae9677 100755
  r_opt="${1:--r}"
  
  run_prog ../sleep-timing 0 "$TIMING_FILE"
+-- 
+2.43.0
+
diff --git a/meta/recipes-devtools/strace/strace_7.3.bb b/meta/recipes-devtools/strace/strace_7.3.bb
index 8f1cc5fb93..a1d5187bbd 100644
--- a/meta/recipes-devtools/strace/strace_7.3.bb
+++ b/meta/recipes-devtools/strace/strace_7.3.bb
@@ -61,11 +61,18 @@ do_install_ptest() {
 STRACE_PTEST_SKIP ?= ""
 STRACE_PTEST_SKIP:riscv64 = "qual_fault-syscall"
 
+STRACE_PTEST_SKIP_LOAD = "nanosleep.gen clock_nanosleep.gen"
+
 do_install_ptest:append() {
 	for t in ${STRACE_PTEST_SKIP}; do
 		sed -i -e '1a . "${srcdir=.}/init.sh"\nskip_ "Too slow under QEMU on riscv64"' \
 		    ${D}${PTEST_PATH}/${TESTDIR}/$t.test
 	done
+
+	for t in ${STRACE_PTEST_SKIP_LOAD}; do
+		sed -i -e '1a . "${srcdir=.}/init.sh"\nskip_ "Test not reliable under load"' \
+		    ${D}${PTEST_PATH}/${TESTDIR}/$t.test
+	done
 }
 
 RDEPENDS:${PN}-ptest += "make coreutils grep gawk sed locale-base-en-us"
-- 
2.43.0

