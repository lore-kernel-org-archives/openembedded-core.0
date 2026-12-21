Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.45422.1797836689243402969
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 23:04:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=GI+LG9tm;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6815b9f39f=hemanth.kumarmd@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4vkP21631439
	for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 23:04:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PPS06212021; bh=nDr4C0oZUyk3Bc/1F3iR
	Xx+TofoZpBV4VE2LxRecVvA=; b=GI+LG9tmgemDlPfPnbR+HiSrJSylaR59Uw35
	a6VzjUzbQmxoxuv+0PJft/y2PN6hryKGqhmSa8iG9T2BgwmzRMAk+3ZPocB3zAE4
	IAUUXfhjTtpmOSbWO/E/DP2lv0ZRWMSIXyboeoi6KFdlEP+IYSM3XbSbpAFpgndZ
	FAwq+BtMhIKPTfN8pfMkZd+i9nLbd72SCg5WfcNYU1Hg6trWUIpIQrkqtk46GZs6
	UI55j1awUcPtGjRGDj+6KBkiABNp8sd+CLMHVR7dwDEqAZbMFTsLfk1EGHwu2Ht6
	gh5o2nmMiq70FZ7B33liVvOytWk+sB9EevsZHAmCkysKNaMklQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023091.outbound.protection.outlook.com [40.107.201.91])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jnp359e75-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 23:04:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A4Wh6laIQr+A1mrAqr0O6Y2MIjzYzhs7NApfQA5o9aXXvTNMoLD7YPaMGi6m2y3U6uLXEoOdekzFXLHhgERkDGcx0wyg8++1bfdBwGg18cVOx4wClJ1TbL7/PyKiAyGzJqD7mmELfoDrB9WuD83kVMGDs1DqjqpuznWC28VcQ5gjvzSkJPmjukn492RdIJji635pkbHKF1oQ8BZjN299KiWdqZYP7Sh03XkGwj8LMEaGZvegoZjxhdoPzJvrjz67ROTJHBjUeR+YlZbQFuEwK/fLTJ2yJ0lJ73ynVZuJ80UcR0kVhaWnZMtAjkutz/OoDhCAWBhTR1ckIXvpeFgCVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nDr4C0oZUyk3Bc/1F3iRXx+TofoZpBV4VE2LxRecVvA=;
 b=sP7Fl/VUhGZ0pdabSfO5Sg/bBE81nxDGlTICIh9uWaQD4dXk2esto8IgdFepLdnjA/Wu5m6pHqSYSIx93WgvLeKcO65k4NjMZAQiPGiBnO6LZSqutlcyp2tGYWnz4K66SKIM/2z8uCRYjUvAmVaLkTozBtafALynu2yGbUHchRMnPlz5BEKZXthg6XsvCcqRYhDlzHJU5+9Fwag4fq6cek0zmpu5ZyATNYrBLZs7AAczNPUt3VIVjAAu5cU5JVOtEJmmvNFN8LvntuwvYqbNrDpH7JAdWOElXSPeUoTTE2mkAKDJFgwNDQS7kcfBMKpcCajfcCMLca+bkzVIFk1Tzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DM6PR11MB4564.namprd11.prod.outlook.com (2603:10b6:5:2a0::7) by
 DS0PPF28CD1E1EE.namprd11.prod.outlook.com (2603:10b6:f:fc02::506) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 07:04:44 +0000
Received: from DM6PR11MB4564.namprd11.prod.outlook.com
 ([fe80::21dd:5cab:fc47:1dfe]) by DM6PR11MB4564.namprd11.prod.outlook.com
 ([fe80::21dd:5cab:fc47:1dfe%5]) with mapi id 15.21.0709.014; Mon, 21 Dec 2026
 07:04:44 +0000
From: Hemanth.KumarMD@windriver.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] glibc: Drop tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch
Date: Sun, 20 Dec 2026 23:04:30 -0800
Message-ID: <20261221070430.803687-1-Hemanth.KumarMD@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BYAPR01CA0042.prod.exchangelabs.com (2603:10b6:a03:94::16)
 To DM6PR11MB4564.namprd11.prod.outlook.com (2603:10b6:5:2a0::7)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR11MB4564:EE_|DS0PPF28CD1E1EE:EE_
X-MS-Office365-Filtering-Correlation-Id: a9073c78-6990-4780-338a-08df5f30b0f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|23010399003|1800799024|366016|11063799006|56012099006|38350700014|260925021911599003|18002099003|260925022911599003|260925021311599003|10067099003|261021123027099003|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 6HoI7V61cXga7Cw4YSeL63jICB70r568ZslSVL8g0bNuXAKwy16thDuOZdHH4wu6BZ/i2mWhJnIN652FEPHubMiWOanFApNCFThJvkscGx0NtOkCYNSWSZ3ao/xAZexYLtYBDP2p1vPeUWYRMZwkKiUGsWP1BS1u5fM5O35JMZGSACVDf86ghr8IpdLT19DdDQdUxtfhafO2A9hZ6yMpj85NGAgcGU8L7L+812SgAfuFdW706691BSZjfFopFV8qxlR04z9KXbI04KowPO3aFc7OJFQrCkwzR/k1JZPAnFrTIkqHyWX8gPo90L5tfreLo6DRHnhU7OhYMJAnoPm3X+ZTaPWgo5uurtSKio75Z76VLmyRFGsar1QhQTZdI3I2WKLUB7B44I4txLQjC7ZfYiRuo47Mm3VAsFJHpCFQ9lj886hmweOS1sZMF4TkX32uGfkYHlzjYjQ64SpW8wiHG+CHgfFcR3vn7YAG/bmucHczGgp3EVeKTQUCBJIaIiPgA6C8ogO/42JxWJRRy28vaoHsiOqVXbvRQqa0w43NGT1vyABZKGqk6iD0kOFDCpjRZNj/QbAK8M1rPf/D/eGhBQizJjxWA12LddJuMU3WLYLaJIj3XZwUN4SpuhaU3dGnkADKithBvIrhHToZRI1by6u7xUrF2LIPg/VilvSH2Ro=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB4564.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(38350700014)(260925021911599003)(18002099003)(260925022911599003)(260925021311599003)(10067099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?u/0Hrq0b5Nflc4Pzmecj/LEqVEu2OU8ANYf7RVx30Y7Lqccf0FDyQjJvZAvm?=
 =?us-ascii?Q?8UA9zYABTSxbpHFGGzSuJfDKgGj2sFtgdAOP+jMLRL0Pk1WMnIy4qn/eDz5N?=
 =?us-ascii?Q?MQy6oVrH7V2kXjOkWyLIqJtH1ot3xYxXLb2rQ3GzTkkXoqR8hHS2L/MANeDF?=
 =?us-ascii?Q?zE9Py8hG1P4yfn4GLnxNJwqq+Jd9hlNaFOt1tdHju8/EEDz52GJp9fgES1p/?=
 =?us-ascii?Q?3q2V5m+vEYXiJ/OBXIB7Y1nup8I1wlQXRXWHyWk+rmtOouhnDuikZ5O9WiD1?=
 =?us-ascii?Q?FB37yH97OP2G0L4KM3TYiwA4SEXwMm6tZxEHnaiL7Xs5hGRueRapG1cfG2dR?=
 =?us-ascii?Q?UP+2+1LtOOG4tQ341jt9dsl2XeCQNKbBZBODUUT9SgVp4Fv4gvtYng2Brgm1?=
 =?us-ascii?Q?WfjZkU0aG6nttsaFtrXID6vg3OEpeyHQREnRZKlXHGnSL9dwrpy0BqhIYEm9?=
 =?us-ascii?Q?QXVaHic0ZmX4C3YdfZTktCTV/xZkmvb3YypG6GkCTXfTIAAmfD066E+5tyRg?=
 =?us-ascii?Q?vcWMh9V5yZmf4rLKpo0D54hTqjCR/5LUO8D4kAdcBOSyUdxEyhaRn/ThJYH5?=
 =?us-ascii?Q?wabBocI0e/WaRM5FxIEMQi1aM/9pJgoPTrwkHO2w8LbIOdyrNrm26+TOwj7l?=
 =?us-ascii?Q?SwVKOt3sNWW3vlR5uBcgON3UBjMEaZgfccLBBaLk+t31FEbB/UCXjiJipQWx?=
 =?us-ascii?Q?aP+yYEWIehobDl5NcBkvPd0YgVpd0ckJKxiMatWSOlu8Z3Ch9oZokwMk09zp?=
 =?us-ascii?Q?oTSm+lrbv0ok5cJxS2xiAu9vb3tgvkSClEhD3Ss3PiGvNU0VzC7iWmSBzyIz?=
 =?us-ascii?Q?F3RJnu2srKxHv0MU+1XA/QXifu01OtSKXvCmOu2Lgxc5q4JmDTMjY2WvDRgA?=
 =?us-ascii?Q?2clWi0TInzSuxy73UbT0dWL2uUglk/EqCRHWATMGNERNtiJBVi4/ui/t7OLm?=
 =?us-ascii?Q?34SGPuCdB2VNf94Pttfi7edzxngiVUZOnQbL1NNpNBtQ5ed4Qi7irWIkwPKk?=
 =?us-ascii?Q?sjLX2C5tfmLfZWWch2HKxmUAEclgBn4qG68Jb5zlrovcichuxGbGYcLg1FdX?=
 =?us-ascii?Q?Nn27FOa9q+52P6BW9mH/nVKtUFltEPmSwpj4Bzr5zeOR7GNN90h+FWeHEnss?=
 =?us-ascii?Q?ZRPNEJG3UqUU5tjZ9TEibbrAZGmK4Sks947mSLDATrfcxRQr1V/Oc78tfBKO?=
 =?us-ascii?Q?PiZKT6lPt6h7tPB4eTVfNs3g9D0d1jZWdlqwNaC+MhjiuuTs9g3m2jIkMaPg?=
 =?us-ascii?Q?G2W6m9totAVgMTV7hb0pT+T4Pz8oxCDNKORwZ/h8Ex8eyXkueQZ1XTD0cdwC?=
 =?us-ascii?Q?5k4ajdNWrA9jhrPYJQPiojJ2J+2pjM2l1+hJVYDQYkIDKlef+OTE8ZLWQG9N?=
 =?us-ascii?Q?VYPPn21Z64on5yxTM4bMKGp6vyHyjom6c2d03UE8TSJjYMO1JatabDEC7XsH?=
 =?us-ascii?Q?qGMvHfmm1Xn4aF4uowfMykOXSBGwvoiN2dl7MD8OhLlN9puPQ1k02Ad7jZT1?=
 =?us-ascii?Q?RjmA/pWlgCZdwHrHPxoj/b9ZM8/jntH7khmUbLwxwBPnPD8zczQHg1xVIkDE?=
 =?us-ascii?Q?bs5gpnBtY1DENvXAKWSR/d5Cc8I1Kd8RSfHdl2/h2BVHzM46RnkEd5HXdSHI?=
 =?us-ascii?Q?QICEtxve2s4xQjRGtJkVroDrkbnjRsZi0fQnTcXjCqfgJT2PYR3o18opNgGC?=
 =?us-ascii?Q?kTb395+ALlE6jjogh3WZLQNcbuXm272t554rHAGUZ/7Vj8gjK3/keLJChc2M?=
 =?us-ascii?Q?G0Pzim/g9okKR6NFcrq/8pcttI5Fkgw=3D?=
X-Exchange-RoutingPolicyChecked: bGKggtFrZOQwXL2KzdNIGTXCjmheZ8F3ERKwhWQ3v8pS/XBrlzlW90LMDah5DJISgtYsOrsPobgdVOD6ED6stthulg+ygUVOYwpaJWwv5pU9fKRVmkTzRWUIWnY+/LW6QT1uT2/bqnDJyxLpQL6KtEjvZhSOnKy7jh8eOMYtOUDkzdsLxV0G21KnN9Mtl0rtdionZNP+42L3CWItcXV8jCmbwUF495kuF+L+496HE8h8xcLnJawqiO2QXGDlED8hUgDgycZy91NCv6DzDL2XkVr3iVETNIFqo0goZz83T/Q8O+zvZy1K0+kE0aRo2mzSc61O9bH6rdQKKWwKeLYDuw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9073c78-6990-4780-338a-08df5f30b0f7
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4564.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 07:04:44.3143
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PeVa8NZBMJ63EdU3xxbt7UHIwVWTE0JSDlR3HNu8btD8V538zPtiJuE0S+orHnwpmsNJOJBBQLdCoZWektRnonGi+1xln4bo3LLD6I+hePo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF28CD1E1EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXzzeQIEb4wc7a
 KvXDmJMI63d1EeFKg0JmlEIw6wPoubNQGxXXsgbW4q076pr6Ez7hjffgZ/Ci9YCbxc+CCZsEekM
 O2+3lyMKajdarzvtwIXj37AASacLj4M//svsUYTKTxAJHCfMA+NHMoNeDyCBFTePCDZAGJULWb4
 oe4P+vkSD6ripgj5vtght0Sr27kPA0W83QmpLPXt5fKGpYR9l3CCYgZ+ZWvdkImFumxSomday5p
 qhxrMBIvQCB3F0wse4vX5+EQO9CETs1E0S9ovXb0QShW4JQgmmCR2JA3io681nXRqwAfWvk0GGj
 N2FVfZeKfK4aUekcaHfmsqwP6aTSg2hsaTCQbpmsONChPRle+cxXNvdGuVHwv/xqmkZ2tpMUHwn
 ykUDB0KXlBw+Vj/532xjap08Gr8vpZpfxbc9e0le0Z4QjvHlx6OSN/M2mHKMDZRdS36GMe8g8ks
 y/EJZMR13QkREF7NOfw==
X-Proofpoint-GUID: PbkwUozoKNzWfJGfkTZcOvtCq6-o0-g2
X-Authority-Analysis: v=2.4 cv=QO/91QLL c=1 sm=1 tr=0 ts=6b28cf90 cx=c_pps
 a=yYYKAKAKl8D9GxIYT1WzoA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=iGHA9ds3AAAA:8
 a=t7CeM3EgAAAA:8 a=pGLkceISAAAA:8 a=OnZJN1PyYm_BsUr4vDcA:9
 a=nM-MV4yxpKKO9kiQg6Ot:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: PbkwUozoKNzWfJGfkTZcOvtCq6-o0-g2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX9EXtcjQjTJIA
 5FckGutNPx/iGDECHo3zQ2Ajhbky1g6Qc6O0t8GFCZ4B+Ykw/fAJtRbLRIQ1GMmRM+wcmVbSwpA
 VVdoN1HEdqst+2hKF/cTQ2KbL7zK6cx5q+TF++xItLUAJ91IarVo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 07:04:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253445
Content-Type: text/plain; charset="utf-8"

From: Hemanth Kumar M D <Hemanth.KumarMD@windriver.com>

This patch skipped tst-scm_rights and tst-scm_rights-time64, which left
stale qemu processes behind after glibc oe-selftest on some 32-bit
architectures on older AB workers.

Drop it to re-enable the tests. Local glibc oe-selftest runs with limited
threads and CPU load to mimic a stressed AB worker left no stale qemu
processes. AB test runs also showed no stale qemu processes.

[YOCTO #15423]

Signed-off-by: Hemanth Kumar M D <Hemanth.KumarMD@windriver.com>
---
 ...u-tests-that-can-hang-in-oe-selftest.patch | 54 -------------------
 meta/recipes-core/glibc/glibc_2.44.bb         |  1 -
 2 files changed, 55 deletions(-)
 delete mode 100644 meta/recipes-core/glibc/glibc/0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch

diff --git a/meta/recipes-core/glibc/glibc/0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch b/meta/recipes-core/glibc/glibc/0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch
deleted file mode 100644
index 07ebfdb3f5..0000000000
--- a/meta/recipes-core/glibc/glibc/0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From 193c11764fb6e3a1fd9f5bf33a25d0e0139ac6d1 Mon Sep 17 00:00:00 2001
-From: Yash Shinde <Yash.Shinde@windriver.com>
-Date: Fri, 5 Apr 2024 08:24:36 -0700
-Subject: [PATCH] tests: Skip 2 qemu tests that can hang in oe-selftest
-
-qemumips and qemuppc were leaving stale processes behind after
-running glibc oe-selftest. During analysis, it was found that
-it was due to "tst-scm_rights" and "tst-scm_rights-time64" tests.
-Disable them so that there are no stale processes left behind.
-
-[YOCTO #15423]
-https://bugzilla.yoctoproject.org/show_bug.cgi?id=15423
-
-Upstream-Status: Inappropriate [oe-core specific]
-
-Signed-off-by: Yash Shinde <Yash.Shinde@windriver.com>
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- sysdeps/unix/sysv/linux/Makefile | 6 ++++--
- 1 file changed, 4 insertions(+), 2 deletions(-)
-
-diff --git a/sysdeps/unix/sysv/linux/Makefile b/sysdeps/unix/sysv/linux/Makefile
-index 14a56d5cc3..5b31dc0ef7 100644
---- a/sysdeps/unix/sysv/linux/Makefile
-+++ b/sysdeps/unix/sysv/linux/Makefile
-@@ -226,7 +226,6 @@ tests += \
-   tst-sched-affinity-inheritance \
-   tst-sched_setattr \
-   tst-sched_setattr-thread \
--  tst-scm_rights \
-   tst-sigtimedwait \
-   tst-sync_file_range \
-   tst-syscall-restart \
-@@ -238,6 +237,8 @@ tests += \
-   tst-timerfd \
-   tst-ttyname-direct \
-   tst-ttyname-namespace \
-+  # Skip this test to avoid stale qemu process
-+  # tst-scm_rights \
-   # tests
- 
- # process_madvise requires CAP_SYS_ADMIN.
-@@ -280,9 +281,10 @@ tests-time64 += \
-   tst-ntp_gettimex-time64 \
-   tst-ppoll-time64 \
-   tst-prctl-time64 \
--  tst-scm_rights-time64 \
-   tst-sigtimedwait-time64 \
-   tst-timerfd-time64 \
-+  # Skip this test to avoid stale qemu process
-+  # tst-scm_rights-time64 \
-   # tests-time64
- 
- tests-clone-internal = \
diff --git a/meta/recipes-core/glibc/glibc_2.44.bb b/meta/recipes-core/glibc/glibc_2.44.bb
index 6b2494a944..23cbb7a2a9 100644
--- a/meta/recipes-core/glibc/glibc_2.44.bb
+++ b/meta/recipes-core/glibc/glibc_2.44.bb
@@ -58,7 +58,6 @@ SRC_URI =  "${GLIBC_GIT_URI};branch=${SRCBRANCH};name=glibc \
            file://0017-sysdeps-gnu-configure.ac-Set-libc_cv_rootsbindir-onl.patch \
            file://0019-tzselect.ksh-Use-bin-sh-default-shell-interpreter.patch \
            file://0020-fix-create-thread-failed-in-unprivileged-process-BZ-.patch \
-           file://0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch \
            file://0022-Propagate-ffile-prefix-map-from-CFLAGS-to-ASFLAGS.patch \
            file://0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch \
 "
-- 
2.49.0

